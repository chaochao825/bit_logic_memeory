#!/usr/bin/env python3
"""Run the frozen multi-layer fixed-PQ context-prior comparison."""

from __future__ import annotations

import argparse
import csv
import hashlib
import json
import math
import shutil
import time
from pathlib import Path
from typing import Mapping, Sequence

import numpy as np

if __package__:
    from . import context_index_priors
    from . import entropy_task_pq
    from . import vq_attribution
    from . import vq_core
else:
    import context_index_priors
    import entropy_task_pq
    import vq_attribution
    import vq_core


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--repo-root", type=Path, default=Path(__file__).resolve().parents[1]
    )
    parser.add_argument(
        "--protocol",
        type=Path,
        default=Path("configs/context_prior_multilayer_v1.json"),
    )
    parser.add_argument(
        "--output-dir",
        type=Path,
        default=Path("results/context_prior_multilayer_v1_crop"),
    )
    parser.add_argument("--permutations", type=int)
    parser.add_argument("--layers", type=int, nargs="+")
    parser.add_argument("--projections", nargs="+")
    return parser


def _resolve(path: Path, root: Path) -> Path:
    return path.resolve() if path.is_absolute() else (root / path).resolve()


def _sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as handle:
        for chunk in iter(lambda: handle.read(1 << 20), b""):
            digest.update(chunk)
    return digest.hexdigest()


def _array_digest(values: np.ndarray) -> str:
    return hashlib.sha256(np.ascontiguousarray(values).tobytes()).hexdigest()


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


def _find_weight(
    root: Path, pattern: str, layer: int, projection: str
) -> Path:
    rendered = pattern.format(layer=layer, projection=projection)
    matches = sorted(root.glob(rendered))
    if len(matches) != 1:
        raise ValueError(
            f"expected one source for layer{layer}/{projection}, found {len(matches)}"
        )
    return matches[0]


def _load_weight(path: Path) -> tuple[np.ndarray, dict[str, object]]:
    with np.load(path, allow_pickle=False) as data:
        if "weights" not in data:
            raise ValueError(f"weight artifact lacks weights: {path}")
        weights = np.asarray(data["weights"], dtype=np.int8)
        metadata = (
            json.loads(str(data["metadata_json"]))
            if "metadata_json" in data
            else {}
        )
    source = vq_core.validate_ternary(weights, "multi-layer context source")
    if source.ndim != 2 or source.shape[1] % 16:
        raise ValueError("multi-layer source must be a 16-divisible matrix")
    if metadata.get("fallback_used") not in (None, False):
        raise ValueError("synthetic/fallback source is forbidden by the protocol")
    return source, metadata


def _row_split(rows: int, fraction: float, seed: int) -> tuple[np.ndarray, np.ndarray]:
    if not 0.0 < fraction < 1.0:
        raise ValueError("row split fraction must lie in (0,1)")
    count = int(math.floor(rows * fraction))
    if count <= 0 or count >= rows:
        raise ValueError("row split leaves an empty partition")
    order = np.random.default_rng(seed).permutation(rows)
    return np.sort(order[:count]), np.sort(order[count:])


def _fit_representation(
    weights: np.ndarray, contract: Mapping[str, object], seed: int
) -> tuple[vq_attribution.QuantizedRepresentation, dict[str, object]]:
    blocks, layout = vq_core.blockify_rows(
        weights, int(contract["vector_dim"])
    )
    flat, group_ids = vq_core.flatten_blocks(blocks)
    started = time.perf_counter()
    fit = vq_core.fit_product_ternary_vq(
        flat,
        group_ids,
        subvector_dim=int(contract["subvector_dim"]),
        k=int(contract["requested_k"]),
        distortion_type=str(contract["distortion"]),
        entropy_lambda=float(contract["entropy_lambda"]),
        seed=int(seed),
        max_iterations=int(contract["max_iterations"]),
        max_train_blocks=int(contract["max_train_blocks"]),
        chunk_size=int(contract["chunk_size"]),
    )
    representation = entropy_task_pq.canonicalize_representation(
        vq_attribution.representation_from_product_fit(fit, layout)
    )
    reconstructed = vq_attribution.reconstruct_representation(representation)
    difference = reconstructed.astype(np.int16) - weights.astype(np.int16)
    metadata = {
        "fit_seconds": time.perf_counter() - started,
        "active_ks": [book.shape[0] for book in representation.codebooks],
        "index_sha256": _array_digest(representation.indices),
        "reconstruction_sha256": vq_attribution.matrix_digest(
            reconstructed
        ).hex(),
        "ternary_accuracy": float(np.mean(reconstructed == weights)),
        "weight_mse": float(np.mean(difference.astype(np.float64) ** 2)),
    }
    return representation, metadata


def _save_representation(
    path: Path,
    representation: vq_attribution.QuantizedRepresentation,
    metadata: Mapping[str, object],
) -> None:
    arrays: dict[str, object] = {
        "indices": np.asarray(representation.indices, dtype=np.int32),
        "valid_dims": np.asarray(representation.layout.valid_dims, dtype=np.int32),
        "metadata_json": json.dumps(metadata, sort_keys=True),
    }
    for component, codebook in enumerate(representation.codebooks):
        arrays[f"codebook_{component}"] = np.asarray(codebook, dtype=np.int8)
    np.savez_compressed(path, **arrays)


def _aggregate(
    rows: Sequence[Mapping[str, object]],
    *,
    methods: Sequence[str],
    scope: str,
) -> list[dict[str, object]]:
    result: list[dict[str, object]] = []
    selected = [row for row in rows if row["evaluation_scope"] == scope]
    for method in methods:
        method_rows = [row for row in selected if row["method"] == method]
        weight_count = sum(int(row["weight_count"]) for row in method_rows)
        heldout_weight_count = sum(
            int(float(row["heldout_weight_count"])) for row in method_rows
        )
        gain_bits = sum(int(row["physical_gain_bits"]) for row in method_rows)
        heldout_gain_bits = sum(
            float(row["heldout_net_gain_bits"]) for row in method_rows
        )
        result.append(
            {
                "evaluation_scope": scope,
                "method": method,
                "endpoint_count": len(method_rows),
                "weight_count": weight_count,
                "aggregate_physical_gain_bits": gain_bits,
                "aggregate_physical_gain_bpw": gain_bits / weight_count,
                "positive_endpoint_count": sum(
                    float(row["physical_gain_bpw"]) > 0.0 for row in method_rows
                ),
                "positive_endpoint_fraction": sum(
                    float(row["physical_gain_bpw"]) > 0.0 for row in method_rows
                )
                / len(method_rows),
                "aggregate_heldout_net_gain_bits": heldout_gain_bits,
                "aggregate_heldout_net_gain_bpw": heldout_gain_bits
                / heldout_weight_count,
            }
        )
    return result


def _split_row_permutation(
    rows: int,
    fit_rows: np.ndarray,
    heldout_rows: np.ndarray,
    seed: int,
) -> np.ndarray:
    result = np.arange(int(rows), dtype=np.int64)
    rng = np.random.default_rng(seed)
    result[fit_rows] = rng.permutation(fit_rows)
    result[heldout_rows] = rng.permutation(heldout_rows)
    return result


def _render_report(
    output_dir: Path,
    gate: Mapping[str, object],
    aggregates: Sequence[Mapping[str, object]],
) -> None:
    lines = [
        "# Multi-Layer Context Prior Crop Report",
        "",
        "## Decision",
        "",
        f"- Crop gate: **{gate['verdict']}**",
        f"- Selected context: `{gate['winner']}`",
        f"- Confirmation physical gain: {float(gate['confirmation_physical_gain_bpw']):.6f} bpw",
        f"- Confirmation held-out net gain: {float(gate['confirmation_heldout_gain_bpw']):.6f} bpw",
        f"- maxT permutation p: {float(gate['familywise_permutation_p']):.6f}",
        "- Scope limit: deterministic 256-row crops; no full-matrix or joint-ECVQ claim.",
        "",
        "## Aggregate Results",
        "",
        "| Scope | Method | Physical gain (bpw) | Held-out net gain (bpw) | Positive endpoints |",
        "|---|---|---:|---:|---:|",
    ]
    for row in aggregates:
        lines.append(
            "| {evaluation_scope} | {method} | {aggregate_physical_gain_bpw:.6f} | {aggregate_heldout_net_gain_bpw:.6f} | {positive_endpoint_count}/{endpoint_count} |".format(
                **row
            )
        )
    lines.extend(
        [
            "",
            "## Interpretation",
            "",
            "Every method used the same fixed canonical PQ representation. Physical gains are differences in actual decoder-tested CTXPQ file lengths, including side latents and all frequency tables.",
            "",
            "The 999-permutation maxT test includes selection among row histogram, decision tree, and learned hyperprior. Component-AR and local-group AR are reported as causal baselines but are not part of that side-context selection family.",
            "",
            "Passing this crop gate only freezes one candidate for the full-matrix stage. Conditional ECVQ remains closed until the separate full gate passes.",
        ]
    )
    (output_dir / "CONTEXT_PRIOR_CROP_REPORT.md").write_text(
        "\n".join(lines) + "\n", encoding="utf-8"
    )


def main(argv: Sequence[str] | None = None) -> int:
    args = build_parser().parse_args(argv)
    repo_root = args.repo_root.resolve()
    protocol_path = _resolve(args.protocol, repo_root)
    protocol = json.loads(protocol_path.read_text(encoding="utf-8"))
    if int(protocol.get("protocol_version", -1)) != 1:
        raise ValueError("unsupported multi-layer context protocol")
    output_dir = _resolve(args.output_dir, repo_root)
    if output_dir.exists() and any(output_dir.iterdir()):
        raise FileExistsError(f"output directory is not empty: {output_dir}")
    output_dir.mkdir(parents=True, exist_ok=True)
    stream_root = output_dir / "streams"
    representation_root = output_dir / "representations"
    partition_root = output_dir / "partitions"
    stream_root.mkdir()
    representation_root.mkdir()
    partition_root.mkdir()

    representation_contract = protocol["representation_contract"]
    context_contract = protocol["context_candidates"]
    crop_contract = protocol["crop_stage"]
    split_contract = protocol["row_split"]
    permutation_contract = protocol["permutation_contract"]
    methods = tuple(context_contract.keys())
    development_layers = tuple(int(value) for value in crop_contract["development_layers"])
    confirmation_layers = tuple(
        int(value) for value in crop_contract["confirmation_layers"]
    )
    layers = (
        tuple(args.layers)
        if args.layers
        else development_layers + confirmation_layers
    )
    projections = (
        tuple(args.projections)
        if args.projections
        else tuple(str(value) for value in crop_contract["projections"])
    )
    expected_layers = set(development_layers + confirmation_layers)
    if set(layers) != expected_layers or set(projections) != set(crop_contract["projections"]):
        raise ValueError("crop decision run must include every frozen layer/projection")
    permutation_count = (
        int(args.permutations)
        if args.permutations is not None
        else int(permutation_contract["count"])
    )
    if permutation_count != int(permutation_contract["count"]):
        raise ValueError("decision run cannot change the frozen permutation count")

    result_rows: list[dict[str, object]] = []
    inputs: list[dict[str, object]] = []
    permutation_endpoints: list[dict[str, object]] = []
    source_pattern = str(crop_contract["source_glob"])
    for layer in layers:
        evaluation_scope = (
            "development" if layer in development_layers else "confirmation"
        )
        for projection_index, projection in enumerate(projections):
            endpoint = f"layer{layer}_{projection}"
            source_path = _find_weight(repo_root, source_pattern, layer, projection)
            weights, source_metadata = _load_weight(source_path)
            source_digest = vq_attribution.matrix_digest(weights).hex()
            fit_rows, heldout_rows = _row_split(
                weights.shape[0],
                float(split_contract["fit_fraction"]),
                int(split_contract["seed"]),
            )
            fit_seed = int(representation_contract["seed"])
            representation, fit_metadata = _fit_representation(
                weights, representation_contract, fit_seed
            )
            active = tuple(book.shape[0] for book in representation.codebooks)
            representation_path = representation_root / f"{endpoint}.npz"
            representation_metadata = {
                "endpoint": endpoint,
                "layer": layer,
                "projection": projection,
                "source_path": str(source_path),
                "source_file_sha256": _sha256(source_path),
                "source_matrix_sha256": source_digest,
                "source_metadata": source_metadata,
                "fit_contract": representation_contract,
                **fit_metadata,
            }
            _save_representation(
                representation_path, representation, representation_metadata
            )
            inputs.append(
                {
                    "endpoint": endpoint,
                    "evaluation_scope": evaluation_scope,
                    "source_path": str(source_path),
                    "source_file_sha256": _sha256(source_path),
                    "source_matrix_sha256": source_digest,
                    "representation_path": str(
                        representation_path.relative_to(output_dir)
                    ),
                    "representation_sha256": _sha256(representation_path),
                }
            )
            endpoint_rows: list[dict[str, object]] = []
            partition_by_method: dict[str, np.ndarray] = {}
            endpoint_stream_dir = stream_root / endpoint
            endpoint_partition_dir = partition_root / endpoint
            endpoint_stream_dir.mkdir()
            endpoint_partition_dir.mkdir()
            for method_index, method in enumerate(methods):
                candidate = context_contract[method]
                partition = context_index_priors.fit_context_partition(
                    method,
                    weights=weights,
                    indices=representation.indices,
                    group_count=representation.layout.group_count,
                    active_ks=active,
                    fit_rows=fit_rows,
                    classes=int(candidate.get("classes", 16)),
                    seed=int(candidate.get("seed", 2026080203)),
                    decision_tree_max_leaves=int(candidate.get("max_leaves", 16)),
                    decision_tree_min_leaf_rows=int(candidate.get("min_leaf_rows", 8)),
                )
                if partition.labels is not None:
                    partition_by_method[method] = partition.labels.copy()
                    np.savez_compressed(
                        endpoint_partition_dir / f"{method}.npz",
                        labels=partition.labels,
                        fit_rows=fit_rows,
                        heldout_rows=heldout_rows,
                        metadata_json=json.dumps(partition.metadata, sort_keys=True),
                    )
                score = context_index_priors.score_heldout_context(
                    representation.indices,
                    rows=representation.layout.rows,
                    group_count=representation.layout.group_count,
                    active_ks=active,
                    method=method,
                    labels=partition.labels,
                    fit_rows=fit_rows,
                    heldout_rows=heldout_rows,
                )
                started = time.perf_counter()
                stream, reconstructed, accounting, canonical = (
                    context_index_priors.encode_context_pq_stream(
                        weights,
                        representation,
                        method=method,
                        labels=partition.labels,
                        verify=True,
                    )
                )
                stream_path = endpoint_stream_dir / f"{method}.ctxpq"
                stream_path.write_bytes(stream)
                if (
                    not np.array_equal(canonical.indices, representation.indices)
                    or not np.array_equal(
                        reconstructed,
                        vq_attribution.reconstruct_representation(representation),
                    )
                ):
                    raise AssertionError("context method changed the fixed representation")
                endpoint_rows.append(
                    {
                        "endpoint": endpoint,
                        "evaluation_scope": evaluation_scope,
                        "layer": layer,
                        "projection": projection,
                        "projection_family": (
                            "ffn" if projection in {"up_proj", "down_proj"} else "attention"
                        ),
                        "method": method,
                        "rows": weights.shape[0],
                        "cols": weights.shape[1],
                        "weight_count": weights.size,
                        "active_ks": "|".join(str(value) for value in active),
                        "source_matrix_sha256": source_digest,
                        "fixed_index_sha256": _array_digest(representation.indices),
                        "fixed_reconstruction_sha256": fit_metadata[
                            "reconstruction_sha256"
                        ],
                        "ternary_accuracy": fit_metadata["ternary_accuracy"],
                        "weight_mse": fit_metadata["weight_mse"],
                        "total_bits": accounting["total_bits"],
                        "total_bpw": accounting["total_bpw"],
                        "codebook_bits": accounting["codebook_bits"],
                        "context_index_bits": accounting["context_index_bits"],
                        "side_model_bits": accounting["side_model_bits"],
                        "context_model_bits": accounting["context_model_bits"],
                        "side_rans_bits": accounting["side_rans_bits"],
                        "index_rans_bits": accounting["index_rans_bits"],
                        "context_model_count": accounting["context_model_count"],
                        **score,
                        "physical_encode_decode_seconds": time.perf_counter()
                        - started,
                        "complete_stream_path": str(stream_path.relative_to(output_dir)),
                        "complete_stream_sha256": accounting["stream_sha256"],
                        "complete_stream_roundtrip": accounting[
                            "decoder_exact_reconstruction"
                        ],
                    }
                )
            global_row = next(row for row in endpoint_rows if row["method"] == "global")
            for row in endpoint_rows:
                row["physical_gain_bits"] = int(global_row["total_bits"]) - int(
                    row["total_bits"]
                )
                row["physical_gain_bpw"] = int(row["physical_gain_bits"]) / weights.size
                result_rows.append(row)
            if evaluation_scope == "confirmation":
                permutation_endpoints.append(
                    {
                        "endpoint": endpoint,
                        "indices": representation.indices,
                        "rows": representation.layout.rows,
                        "group_count": representation.layout.group_count,
                        "active_ks": active,
                        "fit_rows": fit_rows,
                        "heldout_rows": heldout_rows,
                        "row_counts": context_index_priors.prepare_row_index_counts(
                            representation.indices,
                            representation.layout.rows,
                            representation.layout.group_count,
                            active,
                        ),
                        "labels": partition_by_method,
                    }
                )

    aggregates = _aggregate(
        result_rows, methods=methods, scope="development"
    ) + _aggregate(result_rows, methods=methods, scope="confirmation")
    side_methods = tuple(str(value) for value in permutation_contract["candidate_methods"])
    real_confirmation = {
        row["method"]: float(row["aggregate_heldout_net_gain_bpw"])
        for row in aggregates
        if row["evaluation_scope"] == "confirmation" and row["method"] in side_methods
    }
    winner = max(side_methods, key=lambda method: (real_confirmation[method], method))
    real_max = max(real_confirmation.values())
    permutation_rows: list[dict[str, object]] = []
    seed_base = int(permutation_contract["seed_base"])
    for offset in range(permutation_count):
        seed = seed_base + offset
        gain_by_method = {method: 0.0 for method in side_methods}
        heldout_weights = 0.0
        for endpoint_index, endpoint in enumerate(permutation_endpoints):
            endpoint_weight = float(
                len(endpoint["heldout_rows"])
                * int(endpoint["group_count"])
                * int(representation_contract["vector_dim"])
            )
            heldout_weights += endpoint_weight
            row_permutation = _split_row_permutation(
                int(endpoint["rows"]),
                endpoint["fit_rows"],
                endpoint["heldout_rows"],
                seed + endpoint_index * 1009,
            )
            for method in side_methods:
                null_labels = np.asarray(
                    endpoint["labels"][method], dtype=np.int32
                )[row_permutation]
                score = context_index_priors.score_side_partition_heldout(
                    endpoint["indices"],
                    rows=int(endpoint["rows"]),
                    group_count=int(endpoint["group_count"]),
                    active_ks=endpoint["active_ks"],
                    labels=null_labels,
                    fit_rows=endpoint["fit_rows"],
                    heldout_rows=endpoint["heldout_rows"],
                    row_counts=endpoint["row_counts"],
                )
                gain_by_method[method] += float(score["heldout_net_gain_bits"])
        aggregate_by_method = {
            method: gain_by_method[method] / heldout_weights
            for method in side_methods
        }
        permutation_rows.append(
            {
                "permutation_seed": seed,
                **{
                    f"{method}_aggregate_heldout_net_gain_bpw": value
                    for method, value in aggregate_by_method.items()
                },
                "maxT_aggregate_heldout_net_gain_bpw": max(
                    aggregate_by_method.values()
                ),
            }
        )
    null_max = np.asarray(
        [float(row["maxT_aggregate_heldout_net_gain_bpw"]) for row in permutation_rows]
    )
    familywise_p = (1 + int(np.count_nonzero(null_max >= real_max))) / (
        1 + permutation_count
    )

    confirmation_rows = [
        row
        for row in result_rows
        if row["evaluation_scope"] == "confirmation" and row["method"] == winner
    ]
    winner_aggregate = next(
        row
        for row in aggregates
        if row["evaluation_scope"] == "confirmation" and row["method"] == winner
    )
    gate_contract = protocol["crop_gate"]

    def grouped_gain(key: str, value: object) -> float:
        selected = [row for row in confirmation_rows if row[key] == value]
        return sum(int(row["physical_gain_bits"]) for row in selected) / sum(
            int(row["weight_count"]) for row in selected
        )

    attention_gain = grouped_gain("projection_family", "attention")
    ffn_gain = grouped_gain("projection_family", "ffn")
    layer_gains = {str(layer): grouped_gain("layer", layer) for layer in confirmation_layers}

    def required(condition: bool, key: str) -> bool:
        return condition if bool(gate_contract.get(key, True)) else True

    checks = {
        "all_complete_streams_roundtrip": required(
            all(row["complete_stream_roundtrip"] for row in result_rows),
            "all_complete_streams_roundtrip",
        ),
        "minimum_confirmation_aggregate_physical_gain": float(
            winner_aggregate["aggregate_physical_gain_bpw"]
        )
        >= float(gate_contract["minimum_confirmation_aggregate_physical_gain_bpw"]),
        "minimum_positive_confirmation_endpoint_fraction": float(
            winner_aggregate["positive_endpoint_fraction"]
        )
        >= float(gate_contract["minimum_positive_confirmation_endpoint_fraction"]),
        "positive_attention_aggregate": required(
            attention_gain > 0.0, "require_positive_attention_aggregate"
        ),
        "positive_ffn_aggregate": required(
            ffn_gain > 0.0, "require_positive_ffn_aggregate"
        ),
        "positive_each_confirmation_layer": required(
            all(value > 0.0 for value in layer_gains.values()),
            "require_positive_each_confirmation_layer_aggregate",
        ),
        "positive_confirmation_heldout_net_gain": required(
            float(winner_aggregate["aggregate_heldout_net_gain_bpw"]) > 0.0,
            "require_positive_confirmation_heldout_net_gain",
        ),
        "familywise_permutation_p": familywise_p
        <= float(gate_contract["require_familywise_permutation_p_at_most"]),
    }
    gate_pass = all(checks.values())
    gate = {
        "scope": "multi_layer_256_row_crop",
        "winner": winner,
        "selection_metric": "confirmation aggregate heldout net gain bpw",
        "confirmation_physical_gain_bpw": winner_aggregate[
            "aggregate_physical_gain_bpw"
        ],
        "confirmation_heldout_gain_bpw": winner_aggregate[
            "aggregate_heldout_net_gain_bpw"
        ],
        "confirmation_positive_endpoint_fraction": winner_aggregate[
            "positive_endpoint_fraction"
        ],
        "attention_physical_gain_bpw": attention_gain,
        "ffn_physical_gain_bpw": ffn_gain,
        "layer_physical_gain_bpw": layer_gains,
        "real_maxT_heldout_gain_bpw": real_max,
        "null_maxT_mean_bpw": float(null_max.mean()),
        "null_maxT_q95_bpw": float(np.quantile(null_max, 0.95)),
        "familywise_permutation_p": familywise_p,
        "permutation_count": permutation_count,
        "permutation_scheme": "shared row permutation across candidates per endpoint",
        "checks": checks,
        "combined_gate_pass": gate_pass,
        "verdict": "PASS_TO_FULL_MATRIX_GATE" if gate_pass else "STOP_BEFORE_FULL_MATRIX_GATE",
        "conditional_ecvq_status": (
            "CLOSED_PENDING_FULL_GATE" if gate_pass else "CLOSED_CROP_GATE_FAILED"
        ),
    }

    _write_csv(output_dir / "context_prior_results.csv", result_rows)
    _write_csv(output_dir / "context_prior_aggregates.csv", aggregates)
    _write_csv(output_dir / "permutation_maxT.csv", permutation_rows)
    (output_dir / "crop_gate.json").write_text(
        json.dumps(gate, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    (output_dir / "input_manifest.json").write_text(
        json.dumps(inputs, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    shutil.copyfile(protocol_path, output_dir / "protocol.json")
    _render_report(output_dir, gate, aggregates)
    artifacts = []
    for path in sorted(output_dir.rglob("*")):
        if path.is_file() and path.name != "artifact_manifest.json":
            artifacts.append(
                {
                    "path": path.relative_to(output_dir).as_posix(),
                    "bytes": path.stat().st_size,
                    "sha256": _sha256(path),
                }
            )
    (output_dir / "artifact_manifest.json").write_text(
        json.dumps(artifacts, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print(json.dumps(gate, sort_keys=True))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
