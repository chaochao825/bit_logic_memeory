#!/usr/bin/env python3
"""Evaluate a fully charged row-conditioned prior for fixed ETPQ indices."""

from __future__ import annotations

import argparse
import csv
import hashlib
import json
import math
import shutil
from pathlib import Path
from typing import Mapping, Sequence

import numpy as np

if __package__:
    from . import entropy_task_pq
    from . import row_conditioned_index_prior
    from . import vq_attribution
else:
    import entropy_task_pq
    import row_conditioned_index_prior
    import vq_attribution


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--repo-root", type=Path, default=Path(__file__).resolve().parents[1]
    )
    parser.add_argument(
        "--protocol",
        type=Path,
        default=Path("configs/row_conditioned_index_prior_v1.json"),
    )
    parser.add_argument("--scope", choices=("crop", "full"), required=True)
    parser.add_argument("--etpq-root", type=Path)
    parser.add_argument("--weight-dir", type=Path)
    parser.add_argument("--output-dir", type=Path)
    parser.add_argument(
        "--projections", nargs="+", default=("q_proj", "k_proj", "v_proj")
    )
    return parser


def _resolve(path: Path, repo_root: Path) -> Path:
    return path.resolve() if path.is_absolute() else (repo_root / path).resolve()


def _sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as handle:
        for chunk in iter(lambda: handle.read(1 << 20), b""):
            digest.update(chunk)
    return digest.hexdigest()


def _write_csv(path: Path, rows: Sequence[Mapping[str, object]]) -> None:
    if not rows:
        raise ValueError(f"refusing to write empty table {path}")
    fields: list[str] = []
    for row in rows:
        for key in row:
            if key not in fields:
                fields.append(key)
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=fields)
        writer.writeheader()
        writer.writerows(rows)


def _find_stream(root: Path, projection: str, candidate_id: str) -> Path:
    direct = root / "streams" / projection / f"{candidate_id}.etpq"
    if direct.is_file():
        return direct
    matches = sorted(
        path
        for path in root.rglob(f"{candidate_id}.etpq")
        if projection in path.parts
    )
    if len(matches) != 1:
        raise ValueError(
            f"expected one ETPQ stream for {projection}/{candidate_id}, "
            f"found {len(matches)} under {root}"
        )
    return matches[0]


def _load_matching_weights(
    root: Path,
    projection: str,
    rows: int,
    cols: int,
    expected_digest: str,
) -> tuple[np.ndarray, Path]:
    candidates = sorted(root.glob(f"layer0_{projection}_rows*.npz"))
    candidates += sorted(root.glob(f"*{projection}*.npz"))
    unique = list(dict.fromkeys(path.resolve() for path in candidates))
    diagnostics: list[str] = []
    for path in unique:
        with np.load(path, allow_pickle=False) as data:
            if "weights" not in data:
                diagnostics.append(f"{path.name}: no weights field")
                continue
            raw = np.asarray(data["weights"])
        if raw.ndim != 2 or raw.shape[0] < rows or raw.shape[1] != cols:
            diagnostics.append(f"{path.name}: shape={raw.shape}")
            continue
        weights = raw[:rows].astype(np.int8, copy=False)
        digest = vq_attribution.matrix_digest(weights).hex()
        if digest == expected_digest:
            return weights, path
        diagnostics.append(f"{path.name}: digest={digest}")
    raise ValueError(
        f"no same-source weight artifact for {projection}; "
        + "; ".join(diagnostics[:8])
    )


def _row_split(rows: int, fraction: float, seed: int, max_classes: int) -> tuple[np.ndarray, np.ndarray]:
    if not 0.0 < fraction < 1.0:
        raise ValueError("row-class fit_fraction must be in (0,1)")
    fit_count = max(int(math.floor(rows * fraction)), int(max_classes))
    if fit_count >= rows:
        raise ValueError("row split leaves no held-out rows")
    order = np.random.default_rng(seed).permutation(rows)
    return np.sort(order[:fit_count]), np.sort(order[fit_count:])


def _result_row(
    *,
    scope: str,
    projection: str,
    candidate_id: str,
    source_kind: str,
    requested_classes: int,
    null_seed: int | str,
    etpq_metadata: Mapping[str, object],
    accounting: Mapping[str, object],
    heldout: Mapping[str, float],
    stream_path: str,
    index_stream_bytes: int,
    index_stream_sha256: str,
    original_etpq_sha256: str,
    integrated_etpq_stream_path: str = "",
    integrated_etpq_total_bits: int | None = None,
    integrated_etpq_stream_sha256: str = "",
) -> dict[str, object]:
    weights = int(etpq_metadata["weight_count"])
    old_index_bits = int(etpq_metadata["index_storage_bits"])
    replacement_bits = int(accounting["integrated_index_bits"])
    total_bits = int(etpq_metadata["total_bits"])
    replacement_total_bits = total_bits - old_index_bits + replacement_bits
    standalone_bits = int(accounting["standalone_total_bits"])
    if index_stream_bytes * 8 != standalone_bits:
        raise ValueError("standalone index stream length disagrees with accounting")
    if len(index_stream_sha256) != 64 or len(original_etpq_sha256) != 64:
        raise ValueError("stream SHA-256 fields must contain 64 hexadecimal digits")
    if (
        integrated_etpq_total_bits is not None
        and int(integrated_etpq_total_bits) != replacement_total_bits
    ):
        raise ValueError("integrated ETPQ file length disagrees with replacement total")
    gain_bits = old_index_bits - replacement_bits
    return {
        "scope": scope,
        "projection": projection,
        "candidate_id": candidate_id,
        "source_kind": source_kind,
        "requested_class_count": requested_classes,
        "actual_class_count": int(accounting["class_count"]),
        "null_seed": null_seed,
        "rows": int(etpq_metadata["rows"]),
        "cols": int(etpq_metadata["cols"]),
        "weight_count": weights,
        "block_count": int(accounting["block_count"]),
        "product_count": int(accounting["product_count"]),
        "class_sizes": accounting["class_sizes"],
        "original_etpq_total_bits": total_bits,
        "original_etpq_total_bpw": total_bits / weights,
        "original_index_bits": old_index_bits,
        "replacement_index_bits": replacement_bits,
        "index_gain_bits": gain_bits,
        "index_gain_bpw": gain_bits / weights,
        "replacement_etpq_total_bits": replacement_total_bits,
        "replacement_etpq_total_bpw": replacement_total_bits / weights,
        "complete_physical_gain_bpw": gain_bits / weights,
        "class_header_bits": int(accounting["integrated_class_header_bits"]),
        "class_assignment_storage_bits": int(
            accounting["class_assignment_storage_bits"]
        ),
        "index_model_storage_bits": int(accounting["index_model_storage_bits"]),
        "index_framing_bits": int(accounting["index_framing_bits"]),
        "index_rans_bits": int(accounting["index_rans_bits"]),
        "ideal_index_mutual_information_bits": float(
            accounting["index_mutual_information_bits"]
        ),
        "ideal_index_mutual_information_bits_per_block": float(
            accounting["index_mutual_information_bits_per_block"]
        ),
        "component_mutual_information_bits_per_block": accounting[
            "component_mutual_information_bits_per_block"
        ],
        **heldout,
        "index_roundtrip": bool(accounting["index_roundtrip"]),
        "fixed_codebooks": True,
        "fixed_indices": True,
        "fixed_sparse_corrections": True,
        "reconstruction_unchanged": True,
        "distortion_and_ppl_unchanged_by_recode": True,
        "original_etpq_sha256": original_etpq_sha256,
        "index_stream_path": stream_path,
        "index_stream_bytes": index_stream_bytes,
        "index_stream_accounted_bits": standalone_bits,
        "index_stream_sha256": index_stream_sha256,
        "integrated_etpq_stream_path": integrated_etpq_stream_path,
        "integrated_etpq_total_bits": (
            "" if integrated_etpq_total_bits is None else integrated_etpq_total_bits
        ),
        "integrated_etpq_stream_sha256": integrated_etpq_stream_sha256,
        "integrated_etpq_roundtrip": integrated_etpq_total_bits is not None,
    }


def _summaries(
    rows: Sequence[Mapping[str, object]], primary_k: int
) -> list[dict[str, object]]:
    summaries: list[dict[str, object]] = []
    projections = sorted({str(row["projection"]) for row in rows})
    requested = sorted(
        {
            int(row["requested_class_count"])
            for row in rows
            if row["source_kind"] == "row_conditioned"
        }
    )
    for projection in projections:
        for class_count in requested:
            real = next(
                row
                for row in rows
                if row["projection"] == projection
                and row["source_kind"] == "row_conditioned"
                and int(row["requested_class_count"]) == class_count
            )
            null = [
                row
                for row in rows
                if row["projection"] == projection
                and row["source_kind"] == "permuted_label_null"
                and int(row["requested_class_count"]) == class_count
            ]
            null_gains = np.asarray(
                [float(row["complete_physical_gain_bpw"]) for row in null],
                dtype=np.float64,
            )
            real_gain = float(real["complete_physical_gain_bpw"])
            summaries.append(
                {
                    "projection": projection,
                    "requested_class_count": class_count,
                    "is_primary_class_count": class_count == primary_k,
                    "real_complete_physical_gain_bpw": real_gain,
                    "real_replacement_etpq_total_bpw": float(
                        real["replacement_etpq_total_bpw"]
                    ),
                    "real_heldout_index_gain_bits_per_block": float(
                        real["heldout_index_gain_bits_per_block"]
                    ),
                    "real_heldout_index_gain_bpw": float(
                        real["heldout_index_gain_bpw"]
                    ),
                    "real_ideal_mutual_information_bits_per_block": float(
                        real["ideal_index_mutual_information_bits_per_block"]
                    ),
                    "null_count": int(null_gains.size),
                    "null_mean_complete_physical_gain_bpw": (
                        float(null_gains.mean()) if null_gains.size else math.nan
                    ),
                    "null_q95_complete_physical_gain_bpw": (
                        float(np.quantile(null_gains, 0.95))
                        if null_gains.size
                        else math.nan
                    ),
                    "real_minus_null_mean_gain_bpw": (
                        real_gain - float(null_gains.mean())
                        if null_gains.size
                        else math.nan
                    ),
                    "empirical_upper_tail_p": (
                        (1 + int(np.count_nonzero(null_gains >= real_gain)))
                        / (1 + null_gains.size)
                        if null_gains.size
                        else math.nan
                    ),
                    "real_beats_null_q95": (
                        bool(real_gain > np.quantile(null_gains, 0.95))
                        if null_gains.size
                        else False
                    ),
                }
            )
    return summaries


def _aggregate_primary(
    rows: Sequence[Mapping[str, object]],
    *,
    primary_k: int,
    minimum_gain_bpw: float,
    scope: str,
) -> dict[str, object]:
    real = [
        row
        for row in rows
        if row["source_kind"] == "row_conditioned"
        and int(row["requested_class_count"]) == primary_k
    ]
    if not real:
        raise ValueError("primary row-conditioned results are missing")
    weight_count = sum(int(row["weight_count"]) for row in real)
    gain_bits = sum(int(row["index_gain_bits"]) for row in real)
    heldout_gain_bits = sum(float(row["heldout_index_gain_bits"]) for row in real)
    heldout_weight_count = sum(int(row["heldout_weight_count"]) for row in real)
    null_by_seed: dict[int, int] = {}
    for row in rows:
        if (
            row["source_kind"] == "permuted_label_null"
            and int(row["requested_class_count"]) == primary_k
        ):
            seed = int(row["null_seed"])
            null_by_seed[seed] = null_by_seed.get(seed, 0) + int(row["index_gain_bits"])
    null_gains = np.asarray(
        [value / weight_count for value in null_by_seed.values()], dtype=np.float64
    )
    physical_gain = gain_bits / weight_count
    heldout_gain = heldout_gain_bits / heldout_weight_count
    null_q95 = float(np.quantile(null_gains, 0.95)) if null_gains.size else math.nan
    beats_null = bool(null_gains.size and physical_gain > null_q95)
    empirical_upper_tail_p = (
        (1 + int(np.count_nonzero(null_gains >= physical_gain)))
        / (1 + null_gains.size)
        if null_gains.size
        else math.nan
    )
    gate = physical_gain >= minimum_gain_bpw and heldout_gain > 0.0 and beats_null
    if scope == "crop":
        verdict = "EXPLORATORY_ONLY"
    else:
        verdict = "SUPPORTED" if gate else "NOT_SUPPORTED"
    return {
        "scope": scope,
        "primary_class_count": primary_k,
        "projection_count": len(real),
        "weight_count": weight_count,
        "complete_physical_gain_bits": gain_bits,
        "complete_physical_gain_bpw": physical_gain,
        "heldout_index_gain_bits": heldout_gain_bits,
        "heldout_weight_count": heldout_weight_count,
        "heldout_index_gain_bpw": heldout_gain,
        "null_seed_count": int(null_gains.size),
        "null_mean_complete_physical_gain_bpw": (
            float(null_gains.mean()) if null_gains.size else math.nan
        ),
        "null_q95_complete_physical_gain_bpw": null_q95,
        "empirical_upper_tail_p": empirical_upper_tail_p,
        "minimum_resolvable_empirical_p": (
            1.0 / (1 + null_gains.size) if null_gains.size else math.nan
        ),
        "real_beats_null_q95": beats_null,
        "minimum_gain_gate_bpw": minimum_gain_bpw,
        "minimum_gain_gate_pass": physical_gain >= minimum_gain_bpw,
        "heldout_gain_gate_pass": heldout_gain > 0.0,
        "null_gate_pass": beats_null,
        "combined_gate_pass": gate,
        "verdict": verdict,
    }


def _render_report(
    output_dir: Path,
    protocol: Mapping[str, object],
    summaries: Sequence[Mapping[str, object]],
    aggregate: Mapping[str, object],
) -> None:
    lines = [
        "# Row-Conditioned PQ/VQ Index Prior Experiment",
        "",
        "## Decision",
        "",
        f"- Scope: `{aggregate['scope']}`",
        f"- Verdict: **{aggregate['verdict']}**",
        f"- Primary row classes: {aggregate['primary_class_count']}",
        f"- Complete physical gain: {float(aggregate['complete_physical_gain_bpw']):.6f} bpw",
        f"- Held-out index gain: {float(aggregate['heldout_index_gain_bpw']):.6f} bpw",
        f"- Permuted-label null q95: {float(aggregate['null_q95_complete_physical_gain_bpw']):.6f} bpw",
        f"- Combined locally pre-specified gate: {'PASS' if aggregate['combined_gate_pass'] else 'FAIL'}",
        f"- Aggregate permutation upper-tail p: {float(aggregate['empirical_upper_tail_p']):.6f}",
        "",
        "## Fixed-Representation Contract",
        "",
        "The ETPQ codebooks, indices, sparse corrections, reconstruction, distortion, and PPL are unchanged. Only the lossless probability model for the fixed indices is replaced.",
        "",
        "Every row-class ID, conditional count model, byte padding, stream length, and rANS state is charged. The K=1 replacement is required to equal the original ETPQ index storage bit-for-bit in accounting.",
        "",
        "## Results",
        "",
        "| Projection | K | Physical gain (bpw) | Held-out gain (bpw) | Ideal I(Z;C) (bits/block) | Null q95 (bpw) |",
        "|---|---:|---:|---:|---:|---:|",
    ]
    for row in summaries:
        lines.append(
            "| {projection} | {requested_class_count} | {real_complete_physical_gain_bpw:.6f} | {real_heldout_index_gain_bpw:.6f} | {real_ideal_mutual_information_bits_per_block:.6f} | {null_q95_complete_physical_gain_bpw:.6f} |".format(
                **row
            )
        )
    lines.extend(
        [
            "",
            "## Interpretation",
            "",
            "A positive ideal mutual information alone is not evidence of a deployable gain. Support requires a complete physical gain of at least 0.01 bpw, positive held-out cross-entropy gain, and a real-label gain above the class-size-preserving null q95 on full projections.",
            "",
            "The protocol was locally pre-specified before these outputs, but was not frozen in a public registry or immutable commit. With 16 permutations, the smallest resolvable randomized p-value is 1/17 = 0.0588, so this gate is not a claim of p < 0.05 significance.",
            "",
            "Crop results are exploratory even when all numerical gates pass. A supported full-layer result is evidence for this predictor, not a claim of model-wide novelty, PPL improvement, or hardware PPA improvement.",
            "",
            "## Artifacts",
            "",
            "- `row_conditioned_index_results.csv`: every real/global/null physical encoding and held-out score.",
            "- `row_conditioned_index_summary.csv`: per-projection K sweep and null comparison.",
            "- `aggregate_primary.json`: locally pre-specified aggregate decision.",
            "- Null rows record the actual encoded byte length and SHA-256 even though the large per-seed null streams are not retained.",
            "- `streams/*.rcpidx`: executable global and row-conditioned index streams.",
            "- `streams/*.rcetpq`: complete executable ETPQ files with the original codebooks/corrections and replaced conditional indices; file size equals replacement accounting exactly.",
            "- `artifact_manifest.json`: SHA-256 digests.",
        ]
    )
    (output_dir / "ROW_CONDITIONED_INDEX_PRIOR_REPORT.md").write_text(
        "\n".join(lines) + "\n", encoding="utf-8"
    )


def main(argv: Sequence[str] | None = None) -> int:
    args = build_parser().parse_args(argv)
    repo_root = args.repo_root.resolve()
    protocol_path = _resolve(args.protocol, repo_root)
    protocol = json.loads(protocol_path.read_text(encoding="utf-8"))
    if int(protocol.get("protocol_version", -1)) != 1:
        raise ValueError("unsupported row-conditioned prior protocol")
    scope_config = protocol["scopes"][args.scope]
    etpq_root = _resolve(
        args.etpq_root or Path(scope_config["etpq_root"]), repo_root
    )
    weight_dir = _resolve(
        args.weight_dir or Path(scope_config["weight_dir"]), repo_root
    )
    output_dir = _resolve(
        args.output_dir
        or Path(f"results/row_conditioned_index_prior_v1_{args.scope}"),
        repo_root,
    )
    output_dir.mkdir(parents=True, exist_ok=True)
    stream_output = output_dir / "streams"
    stream_output.mkdir(parents=True, exist_ok=True)

    row_contract = protocol["row_class_contract"]
    null_contract = protocol["null_contract"]
    decision_contract = protocol["decision_contract"]
    class_counts = tuple(int(value) for value in row_contract["class_counts"])
    primary_k = int(row_contract["primary_class_count"])
    if primary_k not in class_counts or class_counts[0] != 1:
        raise ValueError("protocol must include global K=1 and the primary K")
    if int(row_contract["integrated_class_header_bits"]) != row_conditioned_index_prior.INTEGRATED_CLASS_HEADER_BITS:
        raise ValueError("protocol and codec class-header accounting disagree")
    null_class_counts = {int(value) for value in null_contract["class_counts"]}
    fit_fraction = float(row_contract["fit_fraction"])
    split_seed = int(row_contract["split_seed"])
    null_seeds = [
        int(null_contract["seed_base"]) + offset
        for offset in range(int(null_contract["seed_count"]))
    ]

    result_rows: list[dict[str, object]] = []
    inputs: list[dict[str, object]] = []
    for projection in args.projections:
        candidate_id = str(scope_config["candidates"][projection])
        etpq_path = _find_stream(etpq_root, projection, candidate_id)
        etpq_bytes = etpq_path.read_bytes()
        etpq_sha256 = hashlib.sha256(etpq_bytes).hexdigest()
        representation, etpq_metadata = entropy_task_pq.decode_entropy_pq_representation(
            etpq_bytes
        )
        weights, weight_path = _load_matching_weights(
            weight_dir,
            projection,
            representation.layout.rows,
            representation.layout.cols,
            str(etpq_metadata["source_sha256"]),
        )
        if int(scope_config["rows"]) != representation.layout.rows:
            raise ValueError(f"protocol row count mismatch for {projection}")
        active_ks = tuple(book.shape[0] for book in representation.codebooks)
        fit_rows, heldout_rows = _row_split(
            representation.layout.rows,
            fit_fraction,
            split_seed,
            max(class_counts),
        )
        inputs.append(
            {
                "projection": projection,
                "candidate_id": candidate_id,
                "etpq_path": str(etpq_path),
                "etpq_sha256": etpq_sha256,
                "weight_path": str(weight_path),
                "weight_sha256": _sha256(weight_path),
                "source_sha256": etpq_metadata["source_sha256"],
            }
        )
        projection_output = stream_output / projection
        projection_output.mkdir(parents=True, exist_ok=True)

        for requested_k in class_counts:
            if requested_k == 1:
                assignments = np.zeros(representation.layout.rows, dtype=np.int32)
            else:
                assignments, _ = (
                    row_conditioned_index_prior.fit_assign_row_histogram_classes(
                        weights, requested_k, fit_rows
                    )
                )
            prior_stream, accounting = (
                row_conditioned_index_prior.encode_index_prior_stream(
                    representation.indices,
                    rows=representation.layout.rows,
                    group_count=representation.layout.group_count,
                    active_ks=active_ks,
                    assignments=assignments,
                )
            )
            heldout = row_conditioned_index_prior.heldout_index_cross_entropy(
                representation.indices,
                rows=representation.layout.rows,
                group_count=representation.layout.group_count,
                active_ks=active_ks,
                assignments=assignments,
                fit_rows=fit_rows,
                heldout_rows=heldout_rows,
                alpha=float(row_contract["smoothing_alpha"]),
            )
            heldout = {
                **heldout,
                "fit_row_count": int(fit_rows.size),
                "heldout_row_count": int(heldout_rows.size),
                "heldout_weight_count": int(
                    heldout_rows.size * representation.layout.cols
                ),
                "heldout_index_gain_bpw": float(
                    heldout["heldout_index_gain_bits"]
                )
                / (heldout_rows.size * representation.layout.cols),
            }
            output_path = projection_output / f"row_hist_k{requested_k}.rcpidx"
            output_path.write_bytes(prior_stream)
            if requested_k == 1 and int(accounting["integrated_index_bits"]) != int(
                etpq_metadata["index_storage_bits"]
            ):
                raise AssertionError(
                    f"K=1 index accounting does not reproduce ETPQ for {projection}"
                )
            integrated_path_text = ""
            integrated_total_bits: int | None = None
            integrated_stream_sha256 = ""
            if requested_k > 1:
                integrated_stream, integrated_reconstruction, integrated_accounting = (
                    row_conditioned_index_prior.encode_row_conditioned_etpq_stream(
                        etpq_bytes, assignments
                    )
                )
                original_reconstruction, _ = entropy_task_pq.decode_entropy_pq_stream(
                    etpq_bytes
                )
                if not np.array_equal(
                    integrated_reconstruction, original_reconstruction
                ):
                    raise AssertionError(
                        f"integrated ETPQ reconstruction changed for {projection}/K{requested_k}"
                    )
                integrated_path = (
                    projection_output / f"row_hist_k{requested_k}.rcetpq"
                )
                integrated_path.write_bytes(integrated_stream)
                integrated_path_text = str(integrated_path.relative_to(output_dir))
                integrated_total_bits = int(integrated_accounting["total_bits"])
                integrated_stream_sha256 = hashlib.sha256(
                    integrated_stream
                ).hexdigest()
            result_rows.append(
                _result_row(
                    scope=args.scope,
                    projection=projection,
                    candidate_id=candidate_id,
                    source_kind=(
                        "global" if requested_k == 1 else "row_conditioned"
                    ),
                    requested_classes=requested_k,
                    null_seed="",
                    etpq_metadata=etpq_metadata,
                    accounting=accounting,
                    heldout=heldout,
                    stream_path=str(output_path.relative_to(output_dir)),
                    index_stream_bytes=len(prior_stream),
                    index_stream_sha256=hashlib.sha256(prior_stream).hexdigest(),
                    original_etpq_sha256=etpq_sha256,
                    integrated_etpq_stream_path=integrated_path_text,
                    integrated_etpq_total_bits=integrated_total_bits,
                    integrated_etpq_stream_sha256=integrated_stream_sha256,
                )
            )

            if requested_k not in null_class_counts:
                continue
            for seed in null_seeds:
                null_assignments = (
                    row_conditioned_index_prior.permute_class_assignments(
                        assignments, seed
                    )
                )
                null_stream, null_accounting = (
                    row_conditioned_index_prior.encode_index_prior_stream(
                        representation.indices,
                        rows=representation.layout.rows,
                        group_count=representation.layout.group_count,
                        active_ks=active_ks,
                        assignments=null_assignments,
                    )
                )
                null_heldout = (
                    row_conditioned_index_prior.heldout_index_cross_entropy(
                        representation.indices,
                        rows=representation.layout.rows,
                        group_count=representation.layout.group_count,
                        active_ks=active_ks,
                        assignments=null_assignments,
                        fit_rows=fit_rows,
                        heldout_rows=heldout_rows,
                        alpha=float(row_contract["smoothing_alpha"]),
                    )
                )
                null_heldout = {
                    **null_heldout,
                    "fit_row_count": int(fit_rows.size),
                    "heldout_row_count": int(heldout_rows.size),
                    "heldout_weight_count": int(
                        heldout_rows.size * representation.layout.cols
                    ),
                    "heldout_index_gain_bpw": float(
                        null_heldout["heldout_index_gain_bits"]
                    )
                    / (heldout_rows.size * representation.layout.cols),
                }
                result_rows.append(
                    _result_row(
                        scope=args.scope,
                        projection=projection,
                        candidate_id=candidate_id,
                        source_kind="permuted_label_null",
                        requested_classes=requested_k,
                        null_seed=seed,
                        etpq_metadata=etpq_metadata,
                        accounting=null_accounting,
                        heldout=null_heldout,
                        stream_path="",
                        index_stream_bytes=len(null_stream),
                        index_stream_sha256=hashlib.sha256(null_stream).hexdigest(),
                        original_etpq_sha256=etpq_sha256,
                    )
                )

    summaries = _summaries(result_rows, primary_k)
    aggregate = _aggregate_primary(
        result_rows,
        primary_k=primary_k,
        minimum_gain_bpw=float(
            decision_contract["minimum_complete_physical_gain_bpw"]
        ),
        scope=args.scope,
    )
    _write_csv(output_dir / "row_conditioned_index_results.csv", result_rows)
    _write_csv(output_dir / "row_conditioned_index_summary.csv", summaries)
    (output_dir / "aggregate_primary.json").write_text(
        json.dumps(aggregate, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    (output_dir / "input_manifest.json").write_text(
        json.dumps(inputs, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    shutil.copyfile(protocol_path, output_dir / "protocol.json")
    _render_report(output_dir, protocol, summaries, aggregate)
    artifacts = []
    for path in sorted(output_dir.rglob("*")):
        if path.is_file() and path.name != "artifact_manifest.json":
            artifacts.append(
                {
                    "path": str(path.relative_to(output_dir)).replace("\\", "/"),
                    "bytes": path.stat().st_size,
                    "sha256": _sha256(path),
                }
            )
    (output_dir / "artifact_manifest.json").write_text(
        json.dumps(artifacts, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print(json.dumps(aggregate, sort_keys=True))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
