#!/usr/bin/env python3
"""Run the preregistered ternary VQ/PQ information-attribution experiment."""

from __future__ import annotations

import argparse
import csv
import json
import math
import time
from pathlib import Path
from typing import Callable, Mapping, Sequence

import numpy as np

if __package__:
    from . import vq_attribution
    from . import vq_core
    from . import vq_experiment
else:
    import vq_attribution
    import vq_core
    import vq_experiment


PRIMARY_RATE_KEY = "stream_bpw"
PRIMARY_SELECTION_KEY = "selection_weighted_output_nmse"
PLANNED_PILOT_NULL_SEEDS = 8
SELECTION_TRACKS = {
    "weight_mse": "selection_weight_mse",
    "task_weighted_output": PRIMARY_SELECTION_KEY,
}


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--repo-root", type=Path, default=Path(__file__).resolve().parents[1]
    )
    parser.add_argument("--weight-dir", type=Path, required=True)
    parser.add_argument("--signal-dir", type=Path, required=True)
    parser.add_argument(
        "--output-dir",
        type=Path,
        default=Path("results/vq_information_attribution_pilot"),
    )
    parser.add_argument("--layer-index", type=int, default=0)
    parser.add_argument(
        "--projections", nargs="+", default=["q_proj", "k_proj", "v_proj"]
    )
    parser.add_argument(
        "--source-kinds", nargs="+", choices=vq_attribution.SOURCE_KINDS,
        default=list(vq_attribution.SOURCE_KINDS),
    )
    parser.add_argument("--null-seed-base", type=int, default=2026072801)
    parser.add_argument("--null-seed-count", type=int, default=8)
    parser.add_argument("--vector-dim", type=int, default=16)
    parser.add_argument("--pq-subvector-dim", type=int, default=4)
    parser.add_argument("--vq-codebook-sizes", nargs="+", type=int, default=[16, 64, 256])
    parser.add_argument(
        "--pq-codebook-sizes", nargs="+", type=int, default=[4, 8, 16, 32, 64]
    )
    parser.add_argument(
        "--rate-targets", nargs="+", type=float, default=[0.5, 0.75, 1.0, 1.25, 1.5]
    )
    parser.add_argument("--calibration-samples", type=int, default=256)
    parser.add_argument("--selection-samples", type=int, default=128)
    parser.add_argument("--final-test-samples", type=int, default=128)
    parser.add_argument("--max-rows", type=int)
    parser.add_argument("--restarts", type=int, default=1)
    parser.add_argument("--max-iterations", type=int, default=8)
    parser.add_argument("--max-train-blocks", type=int, default=50_000)
    parser.add_argument("--chunk-size", type=int, default=4096)
    parser.add_argument(
        "--methods",
        nargs="+",
        choices=["scalar", "vq", "pq", "task_pq"],
        default=["scalar", "vq", "pq", "task_pq"],
    )
    parser.add_argument("--resume", action=argparse.BooleanOptionalAction, default=True)
    return parser


def resolve_path(path: Path, repo_root: Path) -> Path:
    return path if path.is_absolute() else repo_root / path


def find_single_artifact(root: Path, pattern: str) -> Path:
    matches = sorted(root.glob(pattern))
    if len(matches) != 1:
        raise ValueError(f"expected one artifact for {pattern!r}, found {len(matches)}")
    return matches[0]


def load_signal(
    path: Path,
    *,
    expected_projection: str,
    expected_layer_index: int,
    expected_cols: int,
    row_indices: np.ndarray,
    calibration_samples: int,
    selection_samples: int,
    final_test_samples: int,
) -> tuple[np.ndarray, np.ndarray, np.ndarray, np.ndarray, dict[str, object]]:
    with np.load(path, allow_pickle=False) as data:
        raw_activations = np.asarray(data["activations"])
        raw_importance = np.asarray(data["row_importance"])
        metadata = json.loads(str(data["metadata_json"].item()))
    activations = np.asarray(raw_activations, dtype=np.float64)
    all_importance = np.asarray(raw_importance, dtype=np.float64)
    if activations.ndim != 2 or activations.shape[1] != expected_cols:
        raise ValueError("task-signal activations do not match the weight input width")
    required_metadata = {
        "signal_type": "calibration_lm_loss_gradient_fisher_diag",
        "projection": expected_projection,
        "layer_index": expected_layer_index,
        "row_importance_scope": "calibration_only",
        "importance_loss_scope": "selected_calibration_positions",
        "sequence_disjoint_calibration": True,
        "sequence_disjoint_calibration_selection_heldout": True,
    }
    for key, expected in required_metadata.items():
        if metadata.get(key) != expected:
            raise ValueError(
                f"task-signal metadata {key!r} is {metadata.get(key)!r}, "
                f"expected {expected!r}"
            )
    if int(metadata.get("activation_samples", -1)) != activations.shape[0]:
        raise ValueError("task-signal activation_samples metadata does not match payload")
    required = calibration_samples + selection_samples + final_test_samples
    if activations.shape[0] < required:
        raise ValueError(f"task signal has {activations.shape[0]} samples, needs {required}")
    declared_calibration = int(metadata.get("importance_activation_samples", -1))
    declared_selection = int(metadata.get("selection_activation_samples", -1))
    declared_heldout = int(metadata.get("heldout_activation_samples", -1))
    if int(metadata.get("gradient_samples", -1)) != declared_calibration:
        raise ValueError("task-signal gradient sample count is not calibration-only")
    expected_heldout = activations.shape[0] - declared_calibration - declared_selection
    if declared_heldout != expected_heldout or expected_heldout <= 0:
        raise ValueError("task-signal held-out sample count is inconsistent")
    expected_activation_split = {
        "calibration": [0, declared_calibration],
        "selection": [declared_calibration, declared_calibration + declared_selection],
        "heldout": [declared_calibration + declared_selection, activations.shape[0]],
    }
    if metadata.get("activation_split") != expected_activation_split:
        raise ValueError("task-signal activation split is not an exact disjoint partition")
    importance_sequences = int(metadata.get("importance_sequence_count", -1))
    selection_sequences = int(metadata.get("selection_sequence_count", -1))
    total_sequences = int(metadata.get("calibration_sequences", -1))
    expected_sequence_split = {
        "calibration": [0, importance_sequences],
        "selection": [
            importance_sequences,
            importance_sequences + selection_sequences,
        ],
        "heldout": [importance_sequences + selection_sequences, total_sequences],
    }
    if (
        importance_sequences <= 0
        or selection_sequences <= 0
        or total_sequences <= importance_sequences + selection_sequences
        or metadata.get("sequence_split") != expected_sequence_split
    ):
        raise ValueError("task-signal sequence split is not an exact disjoint partition")
    if calibration_samples > declared_calibration:
        raise ValueError("requested calibration samples cross the declared calibration split")
    if selection_samples > declared_selection:
        raise ValueError("requested selection samples cross the declared selection split")
    heldout_start = declared_calibration + declared_selection
    if heldout_start + final_test_samples > activations.shape[0]:
        raise ValueError("requested final-test samples cross the held-out split")
    calibration = activations[:calibration_samples].copy()
    selection = activations[
        declared_calibration : declared_calibration + selection_samples
    ].copy()
    final_test = activations[heldout_start : heldout_start + final_test_samples].copy()
    if np.any(row_indices < 0) or np.any(row_indices >= all_importance.size):
        raise ValueError("weight row indices do not match task-signal importance")
    row_importance = all_importance[row_indices].copy()
    positive_mean = float(row_importance.mean())
    if positive_mean <= 0.0 or not np.isfinite(positive_mean):
        raise ValueError("row importance has invalid mean")
    row_importance /= positive_mean
    loaded_metadata = dict(metadata)
    loaded_metadata.update(
        {
            "activation_sha256_16": vq_experiment.matrix_sha256_16(
                raw_activations
            ),
            "row_importance_sha256_16": vq_experiment.matrix_sha256_16(
                raw_importance
            ),
        }
    )
    return calibration, selection, final_test, row_importance, loaded_metadata


def write_rows(path: Path, rows: Sequence[Mapping[str, object]]) -> None:
    if not rows:
        raise ValueError(f"refusing to write empty table {path}")
    vq_experiment.write_csv(path, rows)


def read_rows(path: Path) -> list[dict[str, str]]:
    with path.open(newline="", encoding="utf-8") as handle:
        return list(csv.DictReader(handle))


def fit_best(
    factory: Callable[[int], object],
    *,
    restarts: int,
    seed: int,
) -> object:
    fits = [factory(seed + restart * 10_000_019) for restart in range(restarts)]
    return min(fits, key=lambda fit: float(np.mean(fit.block_error)))


def evaluate_representation(
    *,
    representation: vq_attribution.QuantizedRepresentation,
    source: np.ndarray,
    calibration: np.ndarray,
    selection: np.ndarray,
    row_importance: np.ndarray,
) -> tuple[np.ndarray, dict[str, object], dict[str, object]]:
    reconstructed = vq_attribution.reconstruct_representation(representation)
    approximate_stream, rate = vq_attribution.encode_representation_stream(
        representation,
        source,
        exact_residual=False,
    )
    exact_stream, exact_rate = vq_attribution.encode_representation_stream(
        representation,
        source,
        exact_residual=True,
    )
    if not approximate_stream or not exact_stream:
        raise AssertionError("empty attribution stream")
    calibration_metrics = vq_attribution.task_metrics(
        source,
        reconstructed,
        calibration,
        row_importance=row_importance,
    )
    selection_metrics = vq_attribution.task_metrics(
        source,
        reconstructed,
        selection,
        row_importance=row_importance,
    )
    row: dict[str, object] = dict(rate)
    row.update({f"calibration_{key}": value for key, value in calibration_metrics.items()})
    row.update({f"selection_{key}": value for key, value in selection_metrics.items()})
    exact_row: dict[str, object] = {
        f"exact_{key}": value for key, value in exact_rate.items()
    }
    return reconstructed, row, exact_row


def candidate_seed(
    base: int,
    *,
    projection_index: int,
    source_seed: int,
    method_index: int,
    codebook_size: int,
) -> int:
    return int(
        base
        + projection_index * 100_000_007
        + (source_seed % 2_000_000_000) * 101
        + method_index * 1_000_003
        + codebook_size * 1009
    ) % (2**32 - 1)


def run_source_case(
    *,
    projection: str,
    projection_index: int,
    reference: np.ndarray,
    source_kind: str,
    source_seed: int,
    calibration: np.ndarray,
    selection: np.ndarray,
    final_test: np.ndarray,
    row_importance: np.ndarray,
    output_dir: Path,
    args: argparse.Namespace,
) -> tuple[list[dict[str, object]], list[dict[str, object]], list[dict[str, object]], dict[str, object]]:
    source = vq_attribution.generate_source(
        reference,
        source_kind,
        seed=source_seed,
    )
    audit = {
        "projection": projection,
        **vq_attribution.audit_source(
            reference,
            source,
            kind=source_kind,
            seed=source_seed,
        ),
        **vq_attribution.source_statistics(source),
    }
    if not bool(audit["invariant_pass"]):
        raise AssertionError("source-control invariant audit failed")

    direct_stream, direct_rates = vq_attribution.encode_direct_stream(source)
    decoded_direct, _ = vq_attribution.decode_representation_stream(direct_stream)
    if not np.array_equal(decoded_direct, source):
        raise AssertionError("canonical direct stream failed to reconstruct source")
    direct_row: dict[str, object] = {
        "projection": projection,
        "source_kind": source_kind,
        "source_seed": source_seed,
        "source_sha256_16": audit["source_sha256_16"],
        "method": "direct_lossless",
        "candidate_id": "direct_base3",
        **direct_rates,
    }

    blocks, layout = vq_core.blockify_rows(source, args.vector_dim)
    flat, groups = vq_core.flatten_blocks(blocks)
    full_covariance = vq_core.covariance_from_activations(
        calibration,
        args.vector_dim,
        diagonal_only=False,
    )
    sample_weights = np.repeat(row_importance, layout.group_count)

    candidates: list[dict[str, object]] = []
    exact_rows: list[dict[str, object]] = []
    representations: dict[str, vq_attribution.QuantizedRepresentation] = {}

    def add_candidate(
        candidate_id: str,
        method: str,
        representation: vq_attribution.QuantizedRepresentation,
        hyperparameters: Mapping[str, object],
    ) -> None:
        _, metrics, exact_metrics = evaluate_representation(
            representation=representation,
            source=source,
            calibration=calibration,
            selection=selection,
            row_importance=row_importance,
        )
        common = {
            "projection": projection,
            "source_kind": source_kind,
            "source_seed": source_seed,
            "source_sha256_16": audit["source_sha256_16"],
            "method": method,
            "candidate_id": candidate_id,
            **hyperparameters,
        }
        candidates.append({**common, **metrics})
        exact_rows.append(
            {
                **common,
                **exact_metrics,
                "direct_stream_bpw": direct_rates["stream_bpw"],
                "direct_zlib_stream_bpw": direct_rates["zlib_stream_bpw"],
                "exact_minus_direct_bpw": float(exact_metrics["exact_stream_bpw"])
                - float(direct_rates["stream_bpw"]),
                "exact_zlib_minus_direct_bpw": float(
                    exact_metrics["exact_zlib_stream_bpw"]
                )
                - float(direct_rates["zlib_stream_bpw"]),
            }
        )
        representations[candidate_id] = representation

    if "scalar" in args.methods:
        for candidate_id, representation in vq_attribution.scalar_representations(source):
            add_candidate(
                candidate_id,
                "scalar",
                representation,
                {"vector_dim": 1, "subvector_dim": 1, "requested_k": representation.codebooks[0].shape[0]},
            )

    if "vq" in args.methods:
        for requested_k in args.vq_codebook_sizes:
            seed = candidate_seed(
                args.null_seed_base,
                projection_index=projection_index,
                source_seed=source_seed,
                method_index=1,
                codebook_size=requested_k,
            )
            fit = fit_best(
                lambda fit_seed: vq_core.fit_ternary_vq(
                    flat,
                    groups,
                    requested_k,
                    seed=fit_seed,
                    max_iterations=args.max_iterations,
                    max_train_blocks=args.max_train_blocks,
                    chunk_size=args.chunk_size,
                ),
                restarts=args.restarts,
                seed=seed,
            )
            representation = vq_attribution.representation_from_vq_fit(fit, layout)
            add_candidate(
                f"vq_d{args.vector_dim}_k{requested_k}",
                "vq",
                representation,
                {
                    "vector_dim": args.vector_dim,
                    "subvector_dim": args.vector_dim,
                    "requested_k": requested_k,
                    "active_k": fit.active_k,
                    "fit_seed": fit.seed,
                    "fit_objective": float(np.mean(fit.block_error)),
                },
            )

    product_count = args.vector_dim // args.pq_subvector_dim
    if product_count * args.pq_subvector_dim != args.vector_dim:
        raise ValueError("pq-subvector-dim must evenly divide vector-dim")
    for method, method_index, distortion_type in (
        ("pq", 2, "mse"),
        ("task_pq", 3, "activation_full"),
    ):
        if method not in args.methods:
            continue
        for requested_k in args.pq_codebook_sizes:
            seed = candidate_seed(
                args.null_seed_base,
                projection_index=projection_index,
                source_seed=source_seed,
                method_index=method_index,
                codebook_size=requested_k,
            )
            fit = fit_best(
                lambda fit_seed: vq_core.fit_product_ternary_vq(
                    flat,
                    groups,
                    args.pq_subvector_dim,
                    requested_k,
                    distortion_type=distortion_type,
                    covariance=full_covariance if method == "task_pq" else None,
                    sample_weights=sample_weights if method == "task_pq" else None,
                    seed=fit_seed,
                    max_iterations=args.max_iterations,
                    max_train_blocks=args.max_train_blocks,
                    chunk_size=args.chunk_size,
                ),
                restarts=args.restarts,
                seed=seed,
            )
            representation = vq_attribution.representation_from_product_fit(
                fit,
                layout,
                method=method,
            )
            add_candidate(
                f"{method}_d{args.vector_dim}_s{args.pq_subvector_dim}_k{requested_k}",
                method,
                representation,
                {
                    "vector_dim": args.vector_dim,
                    "subvector_dim": args.pq_subvector_dim,
                    "product_count": product_count,
                    "requested_k": requested_k,
                    "active_k": "|".join(str(int(value)) for value in fit.active_ks),
                    "fit_seed": fit.seed,
                    "fit_objective": float(np.mean(fit.block_error)),
                    "task_covariance": "calibration_full_block_diagonal"
                    if method == "task_pq"
                    else "none",
                },
            )

    matched_rows: list[dict[str, object]] = []
    heldout_cache: dict[str, dict[str, float]] = {}
    for method in args.methods:
        method_rows = [row for row in candidates if row["method"] == method]
        for selection_track, selection_key in SELECTION_TRACKS.items():
            for target in args.rate_targets:
                selected = vq_attribution.select_under_rate(
                    method_rows,
                    target_bpw=target,
                    rate_key=PRIMARY_RATE_KEY,
                    distortion_key=selection_key,
                )
                if selected is None:
                    matched_rows.append(
                        {
                            "projection": projection,
                            "source_kind": source_kind,
                            "source_seed": source_seed,
                            "source_sha256_16": audit["source_sha256_16"],
                            "method": method,
                            "selection_track": selection_track,
                            "target_bpw": target,
                            "selection_status": "NO_ELIGIBLE_CANDIDATE",
                        }
                    )
                    continue
                candidate_id = str(selected["candidate_id"])
                if candidate_id not in heldout_cache:
                    reconstructed = vq_attribution.reconstruct_representation(
                        representations[candidate_id]
                    )
                    heldout_cache[candidate_id] = vq_attribution.task_metrics(
                        source,
                        reconstructed,
                        final_test,
                        row_importance=row_importance,
                    )
                matched_rows.append(
                    {
                        **selected,
                        "selection_track": selection_track,
                        "selection_metric": selection_key,
                        "target_bpw": target,
                        "selection_status": "SELECTED_ON_SELECTION_SPLIT",
                        **{
                            f"final_test_{key}": value
                            for key, value in heldout_cache[candidate_id].items()
                        },
                    }
                )

    case_dir = output_dir / "cases" / (
        f"{projection}__{source_kind}__seed{source_seed}"
    )
    case_dir.mkdir(parents=True, exist_ok=True)
    write_rows(case_dir / "candidate_results.csv", candidates)
    write_rows(case_dir / "matched_rate_results.csv", matched_rows)
    write_rows(case_dir / "exact_residual_results.csv", exact_rows)
    write_rows(case_dir / "direct_lossless.csv", [direct_row])
    vq_experiment.write_json(case_dir / "source_audit.json", audit)
    vq_experiment.write_json(
        case_dir / "complete.json",
        {
            "status": "PASS",
            "projection": projection,
            "source_kind": source_kind,
            "source_seed": source_seed,
            "candidate_count": len(candidates),
            "matched_rate_count": len(matched_rows),
        },
    )
    return candidates, matched_rows, exact_rows, {**audit, **direct_row}


def merge_case_outputs(output_dir: Path) -> tuple[list[dict[str, str]], ...]:
    candidates: list[dict[str, str]] = []
    matched: list[dict[str, str]] = []
    exact: list[dict[str, str]] = []
    direct: list[dict[str, str]] = []
    audits: list[dict[str, str]] = []
    for case_dir in sorted((output_dir / "cases").glob("*")):
        if not (case_dir / "complete.json").exists():
            continue
        candidates.extend(read_rows(case_dir / "candidate_results.csv"))
        matched.extend(read_rows(case_dir / "matched_rate_results.csv"))
        exact.extend(read_rows(case_dir / "exact_residual_results.csv"))
        direct.extend(read_rows(case_dir / "direct_lossless.csv"))
        audit = json.loads((case_dir / "source_audit.json").read_text(encoding="utf-8"))
        audits.append({key: str(value) for key, value in audit.items()})
    if not candidates:
        raise ValueError("no completed attribution cases were found")
    write_rows(output_dir / "candidate_results.csv", candidates)
    write_rows(output_dir / "matched_rate_results.csv", matched)
    write_rows(output_dir / "exact_residual_results.csv", exact)
    write_rows(output_dir / "direct_lossless.csv", direct)
    write_rows(output_dir / "source_audit.csv", audits)
    return candidates, matched, exact, direct, audits


def summarize_attribution(
    matched: Sequence[Mapping[str, object]],
) -> list[dict[str, object]]:
    valid = [
        row
        for row in matched
        if row.get("selection_status") == "SELECTED_ON_SELECTION_SPLIT"
    ]
    keys = sorted(
        {
            (
                str(row["projection"]),
                str(row["method"]),
                str(row["selection_track"]),
                float(row["target_bpw"]),
            )
            for row in valid
        }
    )
    summaries: list[dict[str, object]] = []
    for projection, method, selection_track, target in keys:
        metric = (
            "final_test_weight_mse"
            if selection_track == "weight_mse"
            else "final_test_weighted_output_nmse"
        )
        group = [
            row
            for row in valid
            if str(row["projection"]) == projection
            and str(row["method"]) == method
            and str(row["selection_track"]) == selection_track
            and float(row["target_bpw"]) == target
        ]
        real_rows = [row for row in group if row["source_kind"] == "real"]
        if len(real_rows) != 1:
            continue
        real_value = float(real_rows[0][metric])
        for null_kind in vq_attribution.SOURCE_KINDS[1:]:
            null_values = np.asarray(
                [float(row[metric]) for row in group if row["source_kind"] == null_kind],
                dtype=np.float64,
            )
            if not null_values.size:
                continue
            null_mean = float(null_values.mean())
            null_std = float(null_values.std(ddof=1)) if null_values.size > 1 else math.nan
            z_score = (
                (real_value - null_mean) / null_std
                if null_values.size > 1 and null_std > 0.0
                else math.nan
            )
            empirical_p = float(
                (1 + np.count_nonzero(null_values <= real_value))
                / (null_values.size + 1)
            )
            exploratory_flag = bool(math.isfinite(z_score) and z_score <= -2.0)
            summaries.append(
                {
                    "projection": projection,
                    "method": method,
                    "selection_track": selection_track,
                    "target_bpw": target,
                    "metric": metric,
                    "null_kind": null_kind,
                    "null_seed_count": int(null_values.size),
                    "real_value": real_value,
                    "null_mean": null_mean,
                    "null_std": null_std,
                    "real_minus_null_mean": real_value - null_mean,
                    "real_relative_improvement": (
                        (null_mean - real_value) / null_mean if null_mean else math.nan
                    ),
                    "real_vs_null_z": z_score,
                    "lower_tail_empirical_p": empirical_p,
                    "exploratory_z_le_minus_2": exploratory_flag,
                    "formal_expansion_gate": bool(
                        null_values.size >= PLANNED_PILOT_NULL_SEEDS
                        and exploratory_flag
                    ),
                }
            )
    return summaries


def task_aware_difference_in_differences(
    matched: Sequence[Mapping[str, object]],
    *,
    metric: str = "final_test_weighted_output_nmse",
) -> list[dict[str, object]]:
    lookup: dict[tuple[str, str, int, float, str], dict[str, float]] = {}
    for row in matched:
        if row.get("selection_status") != "SELECTED_ON_SELECTION_SPLIT":
            continue
        if row.get("selection_track") != "task_weighted_output":
            continue
        key = (
            str(row["projection"]),
            str(row["source_kind"]),
            int(row["source_seed"]),
            float(row["target_bpw"]),
            str(row["method"]),
        )
        lookup[key] = {
            "metric": float(row[metric]),
            "stream_bpw": float(row[PRIMARY_RATE_KEY]),
        }
    base_keys = sorted({key[:4] for key in lookup})
    improvements: dict[tuple[str, str, int, float], dict[str, float]] = {}
    for key in base_keys:
        pq_key = (*key, "pq")
        task_key = (*key, "task_pq")
        if pq_key in lookup and task_key in lookup:
            improvements[key] = {
                "gain": lookup[pq_key]["metric"] - lookup[task_key]["metric"],
                "pq_stream_bpw": lookup[pq_key]["stream_bpw"],
                "task_pq_stream_bpw": lookup[task_key]["stream_bpw"],
            }
    rows: list[dict[str, object]] = []
    projection_targets = sorted({(key[0], key[3]) for key in improvements})
    for projection, target in projection_targets:
        real = [
            value
            for key, value in improvements.items()
            if key[0] == projection and key[1] == "real" and key[3] == target
        ]
        if len(real) != 1:
            continue
        for null_kind in vq_attribution.SOURCE_KINDS[1:]:
            null_rows = [
                value
                for key, value in improvements.items()
                if key[0] == projection
                and key[1] == null_kind
                and key[3] == target
            ]
            if not null_rows:
                continue
            null = np.asarray(
                [value["gain"] for value in null_rows], dtype=np.float64
            )
            std = float(null.std(ddof=1)) if null.size > 1 else math.nan
            did = float(real[0]["gain"] - null.mean())
            rows.append(
                {
                    "projection": projection,
                    "target_bpw": target,
                    "metric": metric,
                    "null_kind": null_kind,
                    "null_seed_count": int(null.size),
                    "real_task_pq_gain": float(real[0]["gain"]),
                    "null_mean_task_pq_gain": float(null.mean()),
                    "difference_in_differences": did,
                    "null_std": std,
                    "did_z": (
                        did / std if math.isfinite(std) and std > 0.0 else math.nan
                    ),
                    "real_pq_stream_bpw": real[0]["pq_stream_bpw"],
                    "real_task_pq_stream_bpw": real[0]["task_pq_stream_bpw"],
                    "real_method_rate_gap_bpw": abs(
                        real[0]["pq_stream_bpw"]
                        - real[0]["task_pq_stream_bpw"]
                    ),
                    "null_max_method_rate_gap_bpw": max(
                        abs(
                            value["pq_stream_bpw"]
                            - value["task_pq_stream_bpw"]
                        )
                        for value in null_rows
                    ),
                }
            )
    return rows


def write_theory_curve(
    output_dir: Path, references: Mapping[str, np.ndarray]
) -> None:
    hamming = np.ones((3, 3), dtype=np.float64) - np.eye(3)
    betas = np.concatenate(([0.0], np.geomspace(1e-3, 100.0, 96)))
    rows: list[dict[str, object]] = []
    for projection, reference in references.items():
        counts = vq_attribution.ternary_counts(reference).astype(np.float64)
        probabilities = counts / counts.sum()
        empirical = vq_attribution.blahut_arimoto_curve(
            probabilities,
            hamming,
            betas=betas,
        )
        rows.extend(
            {
                "projection": projection,
                "source_family": "empirical_marginal_memoryless",
                **row,
            }
            for row in empirical
        )
    for distortion in np.linspace(0.0, 2.0 / 3.0, 101):
        rows.append(
            {
                "projection": "all",
                "source_family": "uniform_ternary_closed_form",
                "beta": "",
                "distortion": float(distortion),
                "rate_bpw": vq_attribution.uniform_ternary_hamming_rate(
                    float(distortion)
                ),
            }
        )
    write_rows(output_dir / "rate_distortion_bounds.csv", rows)


def render_report(
    output_dir: Path,
    summaries: Sequence[Mapping[str, object]],
    did_rows: Sequence[Mapping[str, object]],
    exact_rows: Sequence[Mapping[str, object]],
    args: argparse.Namespace,
) -> None:
    gates = [row for row in summaries if bool(row["formal_expansion_gate"])]
    exploratory_flags = [
        row for row in summaries if bool(row["exploratory_z_le_minus_2"])
    ]
    exact_wins = [
        row for row in exact_rows if float(row["exact_zlib_minus_direct_bpw"]) < 0.0
    ]
    lines = [
        "# Ternary VQ/PQ Information Attribution Pilot",
        "",
        "## Status",
        "",
        f"- Completed source/method attribution rows: {len(summaries)}",
        (
            f"- Formal real-better-than-null expansion gates (`z <= -2`): {len(gates)}"
            if args.null_seed_count >= PLANNED_PILOT_NULL_SEEDS
            else f"- Exploratory real-better-than-null `z <= -2` flags: {len(exploratory_flags)} (not formal gates)"
        ),
        f"- Exact-residual candidates beating canonical direct lossless after zlib: {len(exact_wins)} / {len(exact_rows)}",
        f"- Null seeds per null family: {args.null_seed_count}",
        "- Primary rate: complete canonical stream bits per weight.",
        "- Selection tracks: weight MSE and selection-split weighted output NMSE.",
        "- Final-test metrics are computed only after candidate selection.",
        "",
        "## Interpretation Contract",
        "",
        "- `real` versus `matched_marginal_iid` mixes row marginals, zero geometry, local dependence, and task alignment.",
        "- `real` versus `per_row_shuffle` preserves every row histogram but destroys column order and task-coordinate alignment.",
        "- `real` versus `zero_mask_sign_shuffle` preserves the exact zero mask and row sign counts, isolating sign organization plus task alignment.",
        "- These contrasts are overlapping controls; their effects must not be added as percentages.",
        "- Task-aware PQ uses calibration-only row Fisher weights and a block-diagonal activation covariance. It is not a full Hessian method.",
        "- Synthetic-source task metrics keep the real activation/Fisher metric fixed; they are attribution probes, not valid synthetic models.",
        "",
        "## Expansion Decision",
        "",
    ]
    if args.null_seed_count < PLANNED_PILOT_NULL_SEEDS:
        lines.append(
            "This is an exploratory screening run. Fewer than eight null seeds do not evaluate the preregistered expansion gate; z-scores are effect-size diagnostics only."
        )
    elif gates:
        lines.append(
            "At least one preregistered effect-size gate fired. Expand only the gated projection/method/rate contrasts to 32 null seeds before a significance claim."
        )
    else:
        lines.append(
            "No preregistered effect-size gate fired. Do not expand the sweep; the pilot does not show a strong trained-structure signal."
        )
    lines.extend(
        [
            "",
            "## Claim Limits",
            "",
            "This pilot does not establish full-model perplexity, downstream accuracy, hardware speed, or an additive decomposition of information sources.",
            "",
            "## Artifacts",
            "",
            "- `source_audit.csv`: preserved-statistic checks for every null realization.",
            "- `candidate_results.csv`: calibration and selection metrics for all candidates; no final-test columns.",
            "- `matched_rate_results.csv`: independently selected weight/task operating points and one final-test evaluation per winner.",
            "- `attribution_summary.csv`: real-versus-null effects and empirical lower-tail tests.",
            "- `task_aware_difference_in_differences.csv`: functional-alignment contrast.",
            "- `exact_residual_results.csv`: executable exact-stream rate versus direct lossless.",
            "- `rate_distortion_bounds.csv`: memoryless marginal bound and uniform ternary closed form.",
        ]
    )
    (output_dir / "ATTRIBUTION_REPORT.md").write_text(
        "\n".join(lines) + "\n", encoding="utf-8"
    )


def main() -> int:
    args = build_parser().parse_args()
    if args.null_seed_count <= 0 or args.restarts <= 0:
        raise SystemExit("null-seed-count and restarts must be positive")
    if args.vector_dim <= 0 or args.pq_subvector_dim <= 0:
        raise SystemExit("vector dimensions must be positive")
    repo_root = args.repo_root.resolve()
    weight_dir = resolve_path(args.weight_dir, repo_root).resolve()
    signal_dir = resolve_path(args.signal_dir, repo_root).resolve()
    output_dir = resolve_path(args.output_dir, repo_root).resolve()
    output_dir.mkdir(parents=True, exist_ok=True)

    protocol = {
        "experiment": "ternary_vq_information_attribution_v1",
        "generated_at": time.strftime("%Y-%m-%d %H:%M:%S"),
        "layer_index": args.layer_index,
        "projections": args.projections,
        "source_kinds": args.source_kinds,
        "null_seed_base": args.null_seed_base,
        "null_seed_count": args.null_seed_count,
        "planned_pilot_null_seed_count": PLANNED_PILOT_NULL_SEEDS,
        "formal_expansion_gate_eligible": (
            args.null_seed_count >= PLANNED_PILOT_NULL_SEEDS
        ),
        "methods": args.methods,
        "vector_dim": args.vector_dim,
        "pq_subvector_dim": args.pq_subvector_dim,
        "vq_codebook_sizes": args.vq_codebook_sizes,
        "pq_codebook_sizes": args.pq_codebook_sizes,
        "rate_targets": args.rate_targets,
        "calibration_samples": args.calibration_samples,
        "selection_samples": args.selection_samples,
        "final_test_samples": args.final_test_samples,
        "max_rows": args.max_rows,
        "restarts": args.restarts,
        "max_iterations": args.max_iterations,
        "max_train_blocks": args.max_train_blocks,
        "chunk_size": args.chunk_size,
        "weight_dir": f"external://weights/{weight_dir.name}",
        "signal_dir": f"external://task_signals/{signal_dir.name}",
        "artifact_provenance": [],
        "primary_rate": PRIMARY_RATE_KEY,
        "selection_tracks": SELECTION_TRACKS,
        "split_policy": "declared calibration/selection/final-test; no candidate final-test evaluation before selection",
        "task_metric": "fixed real activation covariance and calibration Fisher row weights",
        "task_pq_approximation": "block-diagonal across d-vectors and product-subspaces",
        "matched_marginal_iid_definition": "global empirical-count-conditional permutation; exchangeable with O(1/n) dependence",
        "expansion_gate": (
            "z <= -2 in the eight-seed pilot; expand only gated contrasts to 32 null seeds"
            if args.null_seed_count >= PLANNED_PILOT_NULL_SEEDS
            else "not evaluated; fewer than eight null seeds, so z-scores are exploratory diagnostics"
        ),
        "claim_limit": "controls overlap; no additive percentage attribution",
    }
    vq_experiment.write_json(output_dir / "protocol.json", protocol)

    theory_references: dict[str, np.ndarray] = {}
    for projection_index, projection in enumerate(args.projections):
        weight_path = find_single_artifact(
            weight_dir, f"layer{args.layer_index}_{projection}_rows*.npz"
        )
        weights, row_indices, weight_metadata = vq_experiment.load_weight_artifact(
            weight_path
        )
        if (
            weight_metadata.get("projection") != projection
            or int(weight_metadata.get("layer_index", -1)) != args.layer_index
        ):
            raise ValueError("weight artifact metadata does not match requested case")
        if args.max_rows is not None:
            weights = weights[: args.max_rows].copy()
            row_indices = row_indices[: args.max_rows].copy()
        theory_references[projection] = weights
        signal_path = signal_dir / f"layer{args.layer_index}_{projection}_task_signals.npz"
        calibration, selection, final_test, row_importance, signal_metadata = load_signal(
            signal_path,
            expected_projection=projection,
            expected_layer_index=args.layer_index,
            expected_cols=weights.shape[1],
            row_indices=row_indices,
            calibration_samples=args.calibration_samples,
            selection_samples=args.selection_samples,
            final_test_samples=args.final_test_samples,
        )
        protocol["artifact_provenance"].append(
            {
                "projection": projection,
                "layer_index": args.layer_index,
                "weight_artifact": vq_experiment.repo_relative(
                    weight_path, repo_root
                ),
                "weight_crop_shape": list(weights.shape),
                "weight_crop_sha256_16": vq_experiment.matrix_sha256_16(weights),
                "row_indices_sha256_16": vq_experiment.matrix_sha256_16(
                    row_indices
                ),
                "task_signal_artifact": vq_experiment.repo_relative(
                    signal_path, repo_root
                ),
                "activation_sha256_16": signal_metadata["activation_sha256_16"],
                "row_importance_sha256_16": signal_metadata[
                    "row_importance_sha256_16"
                ],
                "row_importance_scope": signal_metadata["row_importance_scope"],
                "activation_split": signal_metadata["activation_split"],
                "sequence_split": signal_metadata["sequence_split"],
            }
        )
        vq_experiment.write_json(output_dir / "protocol.json", protocol)
        realizations = []
        if "real" in args.source_kinds:
            realizations.append(("real", 0))
        for source_kind in args.source_kinds:
            if source_kind == "real":
                continue
            realizations.extend(
                (source_kind, args.null_seed_base + index)
                for index in range(args.null_seed_count)
            )
        for source_kind, source_seed in realizations:
            case_dir = output_dir / "cases" / (
                f"{projection}__{source_kind}__seed{source_seed}"
            )
            if args.resume and (case_dir / "complete.json").exists():
                print(f"ATTRIBUTION_SKIP={case_dir.name}", flush=True)
                continue
            started = time.time()
            run_source_case(
                projection=projection,
                projection_index=projection_index,
                reference=weights,
                source_kind=source_kind,
                source_seed=source_seed,
                calibration=calibration,
                selection=selection,
                final_test=final_test,
                row_importance=row_importance,
                output_dir=output_dir,
                args=args,
            )
            print(
                f"ATTRIBUTION_CASE={case_dir.name} elapsed={time.time() - started:.3f}",
                flush=True,
            )

    _, matched, exact, _, _ = merge_case_outputs(output_dir)
    summaries = summarize_attribution(matched)
    did_rows = task_aware_difference_in_differences(matched)
    if summaries:
        write_rows(output_dir / "attribution_summary.csv", summaries)
    if did_rows:
        write_rows(output_dir / "task_aware_difference_in_differences.csv", did_rows)
    if not theory_references:
        raise AssertionError("no projections were processed")
    write_theory_curve(output_dir, theory_references)
    render_report(output_dir, summaries, did_rows, exact, args)
    protocol["provenance_validation"] = {
        "status": "PASS",
        "validated_artifact_count": len(protocol["artifact_provenance"]),
        "checks": [
            "weight_projection_and_layer_identity",
            "calibration_only_row_importance",
            "disjoint_activation_and_sequence_splits",
            "payload_counts_and_shapes",
            "input_payload_hash_binding",
        ],
    }
    vq_experiment.write_json(output_dir / "protocol.json", protocol)
    print(f"ATTRIBUTION_OUTPUT={output_dir}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
