#!/usr/bin/env python3
"""Run entropy-constrained task-PQ with executable indices and sparse correction."""

from __future__ import annotations

import argparse
import csv
import json
import math
import platform
import time
from pathlib import Path
from typing import Mapping, Sequence

import numpy as np

if __package__:
    from . import entropy_task_pq
    from . import run_vq_information_attribution as attribution_run
    from . import vq_attribution
    from . import vq_core
    from . import vq_experiment
else:
    import entropy_task_pq
    import run_vq_information_attribution as attribution_run
    import vq_attribution
    import vq_core
    import vq_experiment


EXPERIMENT = "entropy_constrained_task_pq_v2"
PRIMARY_DISTORTION = "selection_weighted_output_nmse"


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--repo-root", type=Path, default=Path(__file__).resolve().parents[1]
    )
    parser.add_argument("--weight-dir", type=Path, required=True)
    parser.add_argument("--signal-dir", type=Path, required=True)
    parser.add_argument(
        "--lossless-results",
        type=Path,
        default=Path("results/lossless_entropy_boundaries_v3/lossless_codec_results.csv"),
    )
    parser.add_argument(
        "--output-dir",
        type=Path,
        default=Path("results/entropy_constrained_task_pq_v2"),
    )
    parser.add_argument("--layer-index", type=int, default=0)
    parser.add_argument(
        "--projections", nargs="+", default=["q_proj", "k_proj", "v_proj"]
    )
    parser.add_argument(
        "--max-rows",
        type=int,
        default=64,
        help="Maximum leading artifact rows to evaluate; <= 0 uses every artifact row.",
    )
    parser.add_argument("--vector-dim", type=int, default=16)
    parser.add_argument("--subvector-dim", type=int, default=4)
    parser.add_argument("--codebook-sizes", nargs="+", type=int, default=[8, 16, 32])
    parser.add_argument(
        "--lambda-ratios", nargs="+", type=float, default=[0.0, 0.03, 0.1, 0.3, 1.0]
    )
    parser.add_argument(
        "--correction-counts",
        nargs="+",
        type=int,
        default=[0, 16, 32, 64, 128, 256, 512, 1024, 2048],
    )
    parser.add_argument(
        "--rate-targets", nargs="+", type=float, default=[0.5, 0.6, 0.75, 1.0, 1.2, 1.4]
    )
    parser.add_argument(
        "--nmse-targets", nargs="+", type=float, default=[1e-2, 1e-3, 1e-4]
    )
    parser.add_argument("--calibration-samples", type=int, default=256)
    parser.add_argument("--selection-samples", type=int, default=128)
    parser.add_argument("--final-test-samples", type=int, default=128)
    parser.add_argument("--restarts", type=int, default=2)
    parser.add_argument("--max-iterations", type=int, default=50)
    parser.add_argument("--max-train-blocks", type=int, default=50_000)
    parser.add_argument("--chunk-size", type=int, default=4096)
    parser.add_argument("--prior-alpha", type=float, default=0.5)
    parser.add_argument("--seed", type=int, default=2026073001)
    return parser


def _resolve(path: Path, repo_root: Path) -> Path:
    return path if path.is_absolute() else repo_root / path


def _effective_max_rows(max_rows: int | None) -> int | None:
    return max_rows if max_rows is not None and max_rows > 0 else None


def _row_scope(
    weights: np.ndarray,
    row_indices: np.ndarray,
    metadata: Mapping[str, object],
) -> str:
    source_shape = tuple(int(value) for value in metadata.get("source_shape", ()))
    is_full_projection = (
        metadata.get("row_selection") == "full_tensor"
        and source_shape == tuple(weights.shape)
        and np.array_equal(
            row_indices, np.arange(weights.shape[0], dtype=row_indices.dtype)
        )
    )
    return "full_projection" if is_full_projection else "row_crop"


def _write_csv(path: Path, rows: Sequence[Mapping[str, object]]) -> None:
    if not rows:
        raise ValueError(f"refusing to write empty table {path}")
    vq_experiment.write_csv(path, rows)


def _read_csv(path: Path) -> list[dict[str, str]]:
    with path.open(newline="", encoding="utf-8") as handle:
        return list(csv.DictReader(handle))


def _fit_score(fit: vq_core.ProductVQFit, entropy_lambda: float) -> float:
    index_rate = sum(
        vq_core.entropy_bits(fit.indices[:, component])
        for component in range(fit.product_count)
    )
    return float(np.mean(fit.block_error)) + float(entropy_lambda) * index_rate


def _fit_best_product(
    factory,
    *,
    entropy_lambda: float,
    restarts: int,
    seed: int,
) -> vq_core.ProductVQFit:
    fits = [factory(seed + restart * 10_000_019) for restart in range(restarts)]
    converged = [
        fit
        for fit in fits
        if all(component.converged for component in fit.component_fits)
    ]
    if not converged:
        iterations = [
            [component.iterations for component in fit.component_fits]
            for fit in fits
        ]
        raise RuntimeError(
            "no restart converged in every PQ component; "
            f"component iterations={iterations}"
        )
    return min(converged, key=lambda fit: _fit_score(fit, entropy_lambda))


def _exact_lossless_rows(
    path: Path, projections: Sequence[str]
) -> dict[str, list[dict[str, str]]]:
    rows = _read_csv(path)
    result: dict[str, list[dict[str, str]]] = {}
    for projection in projections:
        candidates = [
            row
            for row in rows
            if row.get("projection") == projection
            and row.get("source_kind") == "real"
            and row.get("status") == "PASS"
            and row.get("exact_roundtrip") == "True"
        ]
        if not candidates:
            raise ValueError(f"no complete lossless baseline for {projection}")
        codecs = [row.get("codec", "") for row in candidates]
        if any(not codec for codec in codecs):
            raise ValueError(f"lossless baseline has an empty codec for {projection}")
        if len(set(codecs)) != len(codecs):
            raise ValueError(f"duplicate lossless codecs for {projection}")
        result[projection] = sorted(
            candidates,
            key=lambda row: (float(row["total_bpw"]), row["codec"]),
        )
    return result


def _validate_lossless_source(
    rows: Sequence[Mapping[str, str]],
    weights: np.ndarray,
    projection: str,
) -> None:
    expected_rows, expected_cols = weights.shape
    expected_count = weights.size
    expected_sha = vq_attribution.matrix_sha256_16(weights)
    expected_full_sha = vq_attribution.matrix_digest(weights).hex()
    required = {
        "rows",
        "cols",
        "weight_count",
        "source_sha256_16",
        "source_sha256",
        "total_bits",
        "total_bytes",
        "total_bpw",
    }
    for row in rows:
        missing = sorted(key for key in required if not row.get(key))
        if missing:
            raise ValueError(
                f"lossless baseline {projection}/{row.get('codec')} is missing "
                f"same-source/accounting fields: {missing}"
            )
        if (int(row["rows"]), int(row["cols"])) != (
            expected_rows,
            expected_cols,
        ):
            raise ValueError(
                f"lossless baseline shape mismatch for {projection}/{row['codec']}"
            )
        if int(row["weight_count"]) != expected_count:
            raise ValueError(
                f"lossless baseline weight-count mismatch for "
                f"{projection}/{row['codec']}"
            )
        if row["source_sha256_16"] != expected_sha:
            raise ValueError(
                f"lossless baseline source digest mismatch for "
                f"{projection}/{row['codec']}"
            )
        if row["source_sha256"] != expected_full_sha:
            raise ValueError(
                f"lossless baseline full source digest mismatch for "
                f"{projection}/{row['codec']}"
            )
        total_bits = int(row["total_bits"])
        total_bytes = int(row["total_bytes"])
        total_bpw = float(row["total_bpw"])
        if total_bits != 8 * total_bytes:
            raise ValueError(
                f"lossless physical-byte accounting mismatch for "
                f"{projection}/{row['codec']}"
            )
        if not math.isclose(
            total_bpw,
            total_bits / expected_count,
            rel_tol=0.0,
            abs_tol=1e-12,
        ):
            raise ValueError(
                f"lossless bpw accounting mismatch for {projection}/{row['codec']}"
            )


def _lossless_codec_class(codec: str) -> str:
    if codec == "base3_raw":
        return "raw_ternary_pack"
    if codec.startswith("base3_"):
        return "generic_byte_codec"
    if codec.startswith("global_"):
        return "global_order0"
    if codec.startswith("row_cluster_"):
        return "shared_row_model"
    if codec == "per_row_enumerative":
        return "row_type_class"
    if codec.startswith("per_row_"):
        return "exact_row_model"
    if codec.startswith("zero_sign_"):
        return "zero_sign_context"
    return "other"


def _lossless_comparison_rows(
    rows_by_projection: Mapping[str, Sequence[Mapping[str, str]]]
) -> list[dict[str, object]]:
    output: list[dict[str, object]] = []
    for projection in sorted(rows_by_projection):
        rows = sorted(
            rows_by_projection[projection],
            key=lambda row: (float(row["total_bpw"]), row["codec"]),
        )
        best_bpw = float(rows[0]["total_bpw"])
        for rank, row in enumerate(rows, start=1):
            weight_count = int(row["weight_count"])

            def bits(name: str) -> int:
                value = row.get(name, "")
                return int(value) if value else 0

            overhead_bits = sum(
                bits(name)
                for name in (
                    "header_bits",
                    "checksum_bits",
                    "probability_model_bits",
                    "framing_bits",
                    "padding_bits",
                )
            )
            output.append(
                {
                    "projection": projection,
                    "rank_by_complete_rate": rank,
                    "codec_class": _lossless_codec_class(row["codec"]),
                    "codec": row["codec"],
                    "probability_model": row.get("probability_model", ""),
                    "entropy_engine": row.get("entropy_engine", ""),
                    "deployment_note": row.get("deployment_note", ""),
                    "exact_roundtrip": True,
                    "same_source_verified": True,
                    "source_sha256_16": row["source_sha256_16"],
                    "source_sha256": row["source_sha256"],
                    "rows": int(row["rows"]),
                    "cols": int(row["cols"]),
                    "weight_count": weight_count,
                    "header_bpw": bits("header_bits") / weight_count,
                    "checksum_bpw": bits("checksum_bits") / weight_count,
                    "probability_model_bpw": bits("probability_model_bits")
                    / weight_count,
                    "framing_bpw": bits("framing_bits") / weight_count,
                    "payload_bpw": bits("payload_bits") / weight_count,
                    "padding_bpw": bits("padding_bits") / weight_count,
                    "overhead_bpw": overhead_bits / weight_count,
                    "total_bits": int(row["total_bits"]),
                    "total_bytes": int(row["total_bytes"]),
                    "total_bpw": float(row["total_bpw"]),
                    "gap_to_best_bpw": float(row["total_bpw"]) - best_bpw,
                    "stream_path": row.get("stream_path", ""),
                    "stream_path_scope": "lossless_results_parent",
                }
            )
    return output


def _unified_rate_distortion_rows(
    candidate_rows: Sequence[Mapping[str, object]],
    lossless_rows: Sequence[Mapping[str, object]],
) -> list[dict[str, object]]:
    output: list[dict[str, object]] = []
    for row in lossless_rows:
        output.append(
            {
                "projection": row["projection"],
                "point_kind": "exact_lossless",
                "method": row["codec"],
                "codec_class": row["codec_class"],
                "candidate_id": "",
                "exact_reconstruction": True,
                "complete_stream": True,
                "total_bpw": row["total_bpw"],
                "weight_hamming_distortion": 0.0,
                PRIMARY_DISTORTION: 0.0,
                "stream_path": row["stream_path"],
                "stream_path_scope": row["stream_path_scope"],
            }
        )
    for row in candidate_rows:
        weight_distortion = float(row["selection_weight_hamming_distortion"])
        output.append(
            {
                "projection": row["projection"],
                "point_kind": "lossy_entropy_task_pq",
                "method": "entropy_task_pq_rans_sparse",
                "codec_class": "task_rate_distortion",
                "candidate_id": row["candidate_id"],
                "exact_reconstruction": weight_distortion == 0.0,
                "complete_stream": True,
                "total_bpw": row["total_bpw"],
                "weight_hamming_distortion": weight_distortion,
                PRIMARY_DISTORTION: row[PRIMARY_DISTORTION],
                "stream_path": row["stream_path"],
                "stream_path_scope": "result_dir",
            }
        )
    return output


def _uniform_rate_reference(distortion: float) -> float:
    clipped = min(max(float(distortion), 0.0), 2.0 / 3.0)
    return vq_attribution.uniform_ternary_hamming_rate(clipped)


def _sparse_support_reference_bits(total: int, selected: int) -> float:
    if selected <= 0:
        return 0.0
    return entropy_task_pq._log2_binomial(total, selected) + 2.0 * selected


def _candidate_id(k: int, ratio: float, correction_count: int) -> str:
    ratio_text = f"{ratio:.8g}".replace("-", "m").replace(".", "p")
    return f"taskpq_k{k}_lr{ratio_text}_c{correction_count}"


def _select_operating_points(
    rows: Sequence[Mapping[str, object]],
    *,
    projection: str,
    rate_targets: Sequence[float],
    nmse_targets: Sequence[float],
) -> list[dict[str, object]]:
    selected: list[dict[str, object]] = []
    for target in rate_targets:
        eligible = [row for row in rows if float(row["total_bpw"]) <= target]
        if not eligible:
            selected.append(
                {
                    "projection": projection,
                    "selection_kind": "rate_target",
                    "selection_target": target,
                    "selection_status": "NO_ELIGIBLE_CANDIDATE",
                }
            )
            continue
        winner = min(
            eligible,
            key=lambda row: (
                float(row[PRIMARY_DISTORTION]),
                float(row["total_bpw"]),
                str(row["candidate_id"]),
            ),
        )
        selected.append(
            {
                **winner,
                "selection_kind": "rate_target",
                "selection_target": target,
                "selection_status": "SELECTED_ON_SELECTION_SPLIT",
            }
        )
    for target in nmse_targets:
        eligible = [
            row for row in rows if float(row[PRIMARY_DISTORTION]) <= target
        ]
        if not eligible:
            selected.append(
                {
                    "projection": projection,
                    "selection_kind": "nmse_target",
                    "selection_target": target,
                    "selection_status": "NO_ELIGIBLE_CANDIDATE",
                }
            )
            continue
        winner = min(
            eligible,
            key=lambda row: (
                float(row["total_bpw"]),
                float(row[PRIMARY_DISTORTION]),
                str(row["candidate_id"]),
            ),
        )
        selected.append(
            {
                **winner,
                "selection_kind": "nmse_target",
                "selection_target": target,
                "selection_status": "SELECTED_ON_SELECTION_SPLIT",
            }
        )
    return selected


def _run_projection(
    *,
    projection: str,
    projection_index: int,
    weight_dir: Path,
    signal_dir: Path,
    output_dir: Path,
    lossless_rows: Sequence[Mapping[str, str]],
    args: argparse.Namespace,
) -> tuple[
    list[dict[str, object]],
    list[dict[str, object]],
    list[dict[str, object]],
    dict[str, object],
]:
    artifact = attribution_run.find_single_artifact(
        weight_dir, f"layer{args.layer_index}_{projection}_rows*.npz"
    )
    weights, row_indices, weight_metadata = vq_experiment.load_weight_artifact(
        artifact
    )
    effective_max_rows = _effective_max_rows(args.max_rows)
    if effective_max_rows is not None:
        weights = weights[:effective_max_rows].copy()
        row_indices = row_indices[:effective_max_rows].copy()
    row_scope = _row_scope(weights, row_indices, weight_metadata)
    _validate_lossless_source(lossless_rows, weights, projection)
    best_lossless = min(
        lossless_rows,
        key=lambda row: (float(row["total_bpw"]), row["codec"]),
    )
    signal_path = signal_dir / f"layer{args.layer_index}_{projection}_task_signals.npz"
    calibration, selection, final_test, row_importance, signal_metadata = (
        attribution_run.load_signal(
            signal_path,
            expected_projection=projection,
            expected_layer_index=args.layer_index,
            expected_cols=weights.shape[1],
            row_indices=row_indices,
            calibration_samples=args.calibration_samples,
            selection_samples=args.selection_samples,
            final_test_samples=args.final_test_samples,
        )
    )
    blocks, layout = vq_core.blockify_rows(weights, args.vector_dim)
    flat, groups = vq_core.flatten_blocks(blocks)
    covariance = vq_core.covariance_from_activations(
        calibration,
        args.vector_dim,
        diagonal_only=False,
    )
    sample_weights = np.repeat(row_importance, layout.group_count)
    product_count = args.vector_dim // args.subvector_dim
    if product_count * args.subvector_dim != args.vector_dim:
        raise ValueError("subvector-dim must evenly divide vector-dim")

    projection_dir = output_dir / "streams" / projection
    projection_dir.mkdir(parents=True, exist_ok=True)
    candidate_rows: list[dict[str, object]] = []

    for requested_k in args.codebook_sizes:
        fit_seed = int(
            args.seed
            + projection_index * 100_000_007
            + requested_k * 1009
        ) % (2**32 - 1)

        def fit_factory(seed: int, entropy_lambda: float) -> vq_core.ProductVQFit:
            return vq_core.fit_product_ternary_vq(
                flat,
                groups,
                args.subvector_dim,
                requested_k,
                distortion_type="activation_full",
                covariance=covariance,
                sample_weights=sample_weights,
                entropy_lambda=entropy_lambda,
                prior_alpha=args.prior_alpha,
                seed=seed,
                max_iterations=args.max_iterations,
                max_train_blocks=args.max_train_blocks,
                chunk_size=args.chunk_size,
            )

        baseline_fit = _fit_best_product(
            lambda seed: fit_factory(seed, 0.0),
            entropy_lambda=0.0,
            restarts=args.restarts,
            seed=fit_seed,
        )
        baseline_distortion = float(np.mean(baseline_fit.block_error))
        lambda_scale = max(baseline_distortion / product_count, 1e-12)
        for lambda_ratio in args.lambda_ratios:
            if lambda_ratio < 0.0 or not math.isfinite(lambda_ratio):
                raise ValueError("lambda ratios must be finite and non-negative")
            entropy_lambda = float(lambda_ratio) * lambda_scale
            fit = (
                baseline_fit
                if lambda_ratio == 0.0
                else _fit_best_product(
                    lambda seed: fit_factory(seed, entropy_lambda),
                    entropy_lambda=entropy_lambda,
                    restarts=args.restarts,
                    seed=fit_seed,
                )
            )
            representation = vq_attribution.representation_from_product_fit(
                fit, layout, method="task_pq"
            )
            base_stream, base_matrix, base_accounting, canonical = (
                entropy_task_pq.encode_entropy_pq_stream(representation, weights)
            )
            ranking = entropy_task_pq.rank_task_corrections(
                weights,
                base_matrix,
                calibration,
                row_importance=row_importance,
            )
            prefix_counts = sorted(
                {
                    min(max(0, int(count)), ranking.flat_positions.size)
                    for count in args.correction_counts
                }
                | {0}
            )
            calibration_metrics = entropy_task_pq.correction_prefix_metrics(
                weights,
                base_matrix,
                ranking.flat_positions,
                prefix_counts,
                calibration,
                row_importance=row_importance,
            )
            selection_metrics = entropy_task_pq.correction_prefix_metrics(
                weights,
                base_matrix,
                ranking.flat_positions,
                prefix_counts,
                selection,
                row_importance=row_importance,
            )
            base_calibration_energy = calibration_metrics[0][
                "weighted_output_error_energy"
            ]
            base_selection_energy = selection_metrics[0][
                "weighted_output_error_energy"
            ]
            for correction_count in prefix_counts:
                candidate_id = _candidate_id(
                    requested_k, lambda_ratio, correction_count
                )
                positions = ranking.flat_positions[:correction_count]
                stream, reconstructed, accounting, _ = (
                    entropy_task_pq.encode_entropy_pq_stream(
                        canonical,
                        weights,
                        correction_positions=positions,
                    )
                )
                expected = base_matrix.copy()
                expected.reshape(-1)[positions] = weights.reshape(-1)[positions]
                if not np.array_equal(reconstructed, expected):
                    raise AssertionError("sparse correction prefix reconstruction mismatch")
                stream_path = projection_dir / f"{candidate_id}.etpq"
                stream_path.write_bytes(stream)
                current_calibration = calibration_metrics[correction_count]
                current_selection = selection_metrics[correction_count]
                incremental_bits = int(accounting["total_bits"]) - int(
                    base_accounting["total_bits"]
                )
                support_reference = _sparse_support_reference_bits(
                    weights.size, correction_count
                )
                calibration_benefit = (
                    base_calibration_energy
                    - current_calibration["weighted_output_error_energy"]
                )
                selection_benefit = (
                    base_selection_energy
                    - current_selection["weighted_output_error_energy"]
                )
                row: dict[str, object] = {
                    "projection": projection,
                    "candidate_id": candidate_id,
                    "requested_k": requested_k,
                    "active_ks": accounting["active_ks"],
                    "lambda_ratio": lambda_ratio,
                    "entropy_lambda": entropy_lambda,
                    "lambda_scale": lambda_scale,
                    "fit_seed": fit.seed,
                    "fit_restarts": args.restarts,
                    "fit_component_iterations": "|".join(
                        str(component.iterations) for component in fit.component_fits
                    ),
                    "fit_component_converged": "|".join(
                        str(component.converged) for component in fit.component_fits
                    ),
                    "fit_all_components_converged": all(
                        component.converged for component in fit.component_fits
                    ),
                    "fit_max_component_iterations": max(
                        component.iterations for component in fit.component_fits
                    ),
                    "centroid_solver": (
                        "exhaustive_ternary_argmin"
                        if args.subvector_dim
                        <= vq_core.EXACT_TERNARY_CENTROID_MAX_DIM
                        else "coordinatewise_stationary"
                    ),
                    "fit_distortion": float(np.mean(fit.block_error)),
                    "fit_index_entropy_bits_per_block": sum(
                        vq_core.entropy_bits(fit.indices[:, component])
                        for component in range(fit.product_count)
                    ),
                    "fit_lagrangian": _fit_score(fit, entropy_lambda),
                    "correction_count": correction_count,
                    "positive_calibration_correction_count": ranking.flat_positions.size,
                    "estimated_sparse_bits_per_entry": ranking.estimated_bits_per_entry,
                    "predicted_additive_calibration_benefit": float(
                        np.sum(ranking.calibration_benefits[:correction_count])
                    ),
                    "actual_incremental_bits": incremental_bits,
                    "actual_incremental_bpw": incremental_bits / weights.size,
                    "sparse_support_reference_bits": support_reference,
                    "sparse_bits_minus_reference": incremental_bits - support_reference,
                    "calibration_benefit": calibration_benefit,
                    "selection_benefit": selection_benefit,
                    "calibration_benefit_per_kbit": (
                        1000.0 * calibration_benefit / incremental_bits
                        if incremental_bits > 0
                        else math.nan
                    ),
                    "selection_benefit_per_kbit": (
                        1000.0 * selection_benefit / incremental_bits
                        if incremental_bits > 0
                        else math.nan
                    ),
                    **accounting,
                    **{
                        f"calibration_{key}": value
                        for key, value in current_calibration.items()
                    },
                    **{
                        f"selection_{key}": value
                        for key, value in current_selection.items()
                    },
                    "uniform_iid_ternary_hamming_rate_reference_bpw": _uniform_rate_reference(
                        current_selection["weight_hamming_distortion"]
                    ),
                    "complete_rate_minus_uniform_reference_bpw": float(
                        accounting["total_bpw"]
                    )
                    - _uniform_rate_reference(
                        current_selection["weight_hamming_distortion"]
                    ),
                    "best_lossless_codec": best_lossless["codec"],
                    "best_lossless_bpw": float(best_lossless["total_bpw"]),
                    "below_best_lossless_rate": float(accounting["total_bpw"])
                    < float(best_lossless["total_bpw"]),
                    "stream_path": stream_path.relative_to(output_dir).as_posix(),
                }
                candidate_rows.append(row)
            print(
                f"ETPQ_FIT={projection}:K{requested_k}:lambda_ratio={lambda_ratio:g}",
                flush=True,
            )

    frontier = entropy_task_pq.pareto_frontier(candidate_rows)
    selected = _select_operating_points(
        candidate_rows,
        projection=projection,
        rate_targets=args.rate_targets,
        nmse_targets=args.nmse_targets,
    )
    selected_ids = {
        str(row["candidate_id"])
        for row in selected
        if row["selection_status"] == "SELECTED_ON_SELECTION_SPLIT"
    }
    final_cache: dict[str, dict[str, float]] = {}
    for candidate_id in selected_ids:
        candidate = next(
            row for row in candidate_rows if row["candidate_id"] == candidate_id
        )
        stream_path = output_dir / str(candidate["stream_path"])
        reconstructed, _ = entropy_task_pq.decode_entropy_pq_stream(
            stream_path.read_bytes()
        )
        final_cache[candidate_id] = vq_attribution.task_metrics(
            weights,
            reconstructed,
            final_test,
            row_importance=row_importance,
        )
    selected_with_final: list[dict[str, object]] = []
    for row in selected:
        if row["selection_status"] != "SELECTED_ON_SELECTION_SPLIT":
            selected_with_final.append(row)
            continue
        candidate_id = str(row["candidate_id"])
        selected_with_final.append(
            {
                **row,
                **{
                    f"final_test_{key}": value
                    for key, value in final_cache[candidate_id].items()
                },
                "final_test_evaluated_after_selection": True,
            }
        )

    provenance = {
        "projection": projection,
        "weight_artifact": vq_experiment.repo_relative(artifact, args.repo_root),
        "weight_sha256_16": vq_experiment.matrix_sha256_16(weights),
        "row_indices_sha256_16": vq_experiment.matrix_sha256_16(row_indices),
        "shape": list(weights.shape),
        "row_scope": row_scope,
        "task_signal_artifact": vq_experiment.repo_relative(
            signal_path, args.repo_root
        ),
        "activation_sha256_16": signal_metadata["activation_sha256_16"],
        "row_importance_sha256_16": signal_metadata[
            "row_importance_sha256_16"
        ],
        "activation_split": signal_metadata["activation_split"],
        "sequence_split": signal_metadata["sequence_split"],
        "best_lossless_codec": best_lossless["codec"],
        "best_lossless_bpw": float(best_lossless["total_bpw"]),
        "lossless_codec_count": len(lossless_rows),
        "lossless_source_sha256_16": best_lossless["source_sha256_16"],
        "weight_metadata_projection": weight_metadata.get("projection"),
    }
    return candidate_rows, frontier, selected_with_final, provenance


def _write_report(
    output_dir: Path,
    candidate_rows: Sequence[Mapping[str, object]],
    selected_rows: Sequence[Mapping[str, object]],
    lossless_rows: Mapping[str, Sequence[Mapping[str, str]]],
    *,
    row_scope: str,
) -> None:
    scope_summary = (
        "All supplied weight artifacts are complete projection tensors; this report "
        "therefore measures single-layer full-projection task-output rate-distortion."
        if row_scope == "full_projection"
        else "The supplied weights are row crops; this report is limited to layer-crop "
        "task-output rate-distortion."
    )
    lines = [
        "# Entropy-Constrained Task-PQ V2 Report",
        "",
        "## 1. Executive Summary",
        "",
        "- PQ indices are encoded by executable static rANS streams. Complete rate includes codebooks, transmitted index histograms, component lengths/states, sparse corrections, padding, headers, and three SHA-256 integrity/provenance fields.",
        "- Task-PQ fitting uses calibration-only block covariance and Fisher row weights with an ECVQ assignment penalty. It is a block-diagonal task surrogate, not a full Hessian optimizer.",
        "- The four-trit component centroid is an exhaustive `3^4` ternary argmin. Every published candidate comes from a fit whose assignment and codebook converged in every component; capped fits are rejected.",
        "- Sparse corrections are ranked by calibration task-energy reduction per estimated support/value bit. Prefix operating points are selected using measured complete stream bits and selection-split task error.",
        f"- {scope_summary}",
        "- Final-test metrics are evaluated only for candidates selected on the selection split. No full-model PPL, downstream quality, GPU throughput, or PPA claim is made.",
        "- This targeted grid uses real Q/K/V weights only. Earlier null-source results motivate it, but this stage does not independently repeat real-versus-null attribution.",
        "",
        "## 2. Best Measured Operating Points",
        "",
        "| Projection | Selection rule | Target | Candidate | Complete bpw | Selection weighted NMSE | Final-test weighted NMSE |",
        "|---|---|---:|---|---:|---:|---:|",
    ]
    for row in selected_rows:
        if row["selection_status"] != "SELECTED_ON_SELECTION_SPLIT":
            lines.append(
                f"| {row['projection']} | {row['selection_kind']} | {float(row['selection_target']):.6g} | none | n/a | n/a | n/a |"
            )
            continue
        lines.append(
            f"| {row['projection']} | {row['selection_kind']} | {float(row['selection_target']):.6g} | "
            f"`{row['candidate_id']}` | {float(row['total_bpw']):.6f} | "
            f"{float(row[PRIMARY_DISTORTION]):.6e} | "
            f"{float(row['final_test_weighted_output_nmse']):.6e} |"
        )

    lines.extend(
        [
            "",
            "## 3. Projection Pareto Summary",
            "",
            "| Projection | Candidate count | Pareto points | Minimum complete bpw | Best selection NMSE | Best lossless bpw |",
            "|---|---:|---:|---:|---:|---:|",
        ]
    )
    for projection in sorted(lossless_rows):
        rows = [row for row in candidate_rows if row["projection"] == projection]
        frontier = entropy_task_pq.pareto_frontier(rows)
        best_lossless = min(
            lossless_rows[projection],
            key=lambda row: (float(row["total_bpw"]), row["codec"]),
        )
        lines.append(
            f"| {projection} | {len(rows)} | {len(frontier)} | "
            f"{min(float(row['total_bpw']) for row in rows):.6f} | "
            f"{min(float(row[PRIMARY_DISTORTION]) for row in rows):.6e} | "
            f"{float(best_lossless['total_bpw']):.6f} |"
        )

    lines.extend(
        [
            "",
            "## 4. Exact Lossless Entropy Baselines",
            "",
            "All rows below are executable, bit-exact `D=0` streams for the same weight crop as the task-PQ candidates. Probability models, framing, integrity fields, and byte padding are included. A lower storage rate does not by itself imply a faster decoder.",
            "",
            "| Class | Codec | Engine | q_proj bpw | k_proj bpw | v_proj bpw |",
            "|---|---|---|---:|---:|---:|",
        ]
    )
    codecs = sorted(
        {
            row["codec"]
            for rows in lossless_rows.values()
            for row in rows
        }
    )
    for codec in codecs:
        by_projection = {
            projection: next(
                (row for row in rows if row["codec"] == codec),
                None,
            )
            for projection, rows in lossless_rows.items()
        }
        exemplar = next(row for row in by_projection.values() if row is not None)
        rates = [
            (
                f"{float(by_projection[projection]['total_bpw']):.6f}"
                if projection in by_projection
                and by_projection[projection] is not None
                else "n/a"
            )
            for projection in ("q_proj", "k_proj", "v_proj")
        ]
        lines.append(
            f"| {_lossless_codec_class(codec)} | `{codec}` | "
            f"{exemplar.get('entropy_engine', '')} | {' | '.join(rates)} |"
        )

    lines.extend(
        [
            "",
            "The lowest complete `D=0` rate is the exact-storage anchor used by the lossy comparison. Other rows remain relevant for decode parallelism, random access, and table complexity. Those deployment properties require separate measurements.",
            "",
            "## 5. Theoretical Interpretation",
            "",
            "For a fixed entropy multiplier, ECVQ alternates the necessary local-optimum conditions:",
            "",
            "```text",
            "assignment: i* = argmin_i D_task(x, c_i) + lambda[-log2 p(i)]",
            "centroid:   c_i = exact argmin over all 3^4 assigned ternary vectors",
            "model:      p(i) = smoothed empirical index occupancy",
            "```",
            "",
            "For the published four-trit subspaces, exhaustive centroids and joint assignment/codebook stopping satisfy the implemented alternating fixed-point conditions. This is still only a restart-dependent local ECVQ fixed point, not the global rate-distortion function. Product factorization omits cross-subspace covariance, finite codebooks restrict reconstruction geometry, and complete rANS rate adds model/state/framing overhead above index entropy.",
            "",
            "For sparse correction, sorting benefit per bit is exact only when correction benefits and item costs are additive. Full activation covariance creates interactions between corrections in the same output row, while Rice support coding makes set cost nonseparable. The reported prefix frontier is therefore a measured feasible upper bound on cost, not a proof of globally minimal sparse correction.",
            "",
            "## 6. Applicability Boundary",
            "",
            "The method is most suitable when index occupancy is nonuniform, codebooks amortize over many blocks, task distortion is anisotropic, and a small correction set captures a large fraction of task error. It loses leverage when indices are nearly uniform, the layer is too small to amortize codebooks/models, task covariance is close to isotropic, or useful corrections are dense.",
            "",
            "Exact reconstruction remains governed by the direct row-enumerative/rANS baseline. Entropy-coded approximate PQ is promising only when held-out task quality at a complete rate is preferable to that exact-storage point.",
            "",
            "## 7. Files",
            "",
            "- `candidate_results.csv`: all calibration/selection candidates and complete stream accounting.",
            "- `pareto_results.csv`: nondominated selection-split rate-distortion points.",
            "- `selected_results.csv`: preregistered rate/NMSE selections with final-test metrics.",
            "- `lossless_baselines.csv`: all same-source exact entropy codecs with complete-rate overhead decomposition.",
            "- `unified_rate_distortion.csv`: exact `D=0` endpoints and lossy task-PQ candidates in one schema.",
            "- `protocol.json`: frozen parameters, split policy, and provenance.",
            "- `streams/`: executable candidate streams used to obtain actual rates.",
        ]
    )
    (output_dir / "ENTROPY_TASK_PQ_REPORT.md").write_text(
        "\n".join(lines) + "\n", encoding="utf-8"
    )


def run(args: argparse.Namespace) -> Path:
    repo_root = args.repo_root.resolve()
    args.repo_root = repo_root
    weight_dir = _resolve(args.weight_dir, repo_root).resolve()
    signal_dir = _resolve(args.signal_dir, repo_root).resolve()
    lossless_path = _resolve(args.lossless_results, repo_root).resolve()
    output_dir = _resolve(args.output_dir, repo_root).resolve()
    if output_dir.exists() and any(output_dir.iterdir()):
        raise FileExistsError(
            f"output directory is not empty; preserve it before rerun: {output_dir}"
        )
    output_dir.mkdir(parents=True, exist_ok=True)
    lossless_rows = _exact_lossless_rows(lossless_path, args.projections)

    all_candidates: list[dict[str, object]] = []
    all_frontier: list[dict[str, object]] = []
    all_selected: list[dict[str, object]] = []
    provenance: list[dict[str, object]] = []
    for projection_index, projection in enumerate(args.projections):
        candidates, frontier, selected, case_provenance = _run_projection(
            projection=projection,
            projection_index=projection_index,
            weight_dir=weight_dir,
            signal_dir=signal_dir,
            output_dir=output_dir,
            lossless_rows=lossless_rows[projection],
            args=args,
        )
        all_candidates.extend(candidates)
        all_frontier.extend(frontier)
        all_selected.extend(selected)
        provenance.append(case_provenance)

    row_scope = (
        "full_projection"
        if provenance
        and all(row["row_scope"] == "full_projection" for row in provenance)
        else "row_crop"
    )

    _write_csv(output_dir / "candidate_results.csv", all_candidates)
    _write_csv(output_dir / "pareto_results.csv", all_frontier)
    _write_csv(output_dir / "selected_results.csv", all_selected)
    lossless_comparison = _lossless_comparison_rows(lossless_rows)
    _write_csv(output_dir / "lossless_baselines.csv", lossless_comparison)
    _write_csv(
        output_dir / "unified_rate_distortion.csv",
        _unified_rate_distortion_rows(all_candidates, lossless_comparison),
    )
    protocol = {
        "experiment": EXPERIMENT,
        "generated_at": time.strftime("%Y-%m-%d %H:%M:%S"),
        "python": platform.python_version(),
        "numpy": np.__version__,
        "layer_index": args.layer_index,
        "projections": list(args.projections),
        "max_rows": _effective_max_rows(args.max_rows),
        "row_scope": row_scope,
        "vector_dim": args.vector_dim,
        "subvector_dim": args.subvector_dim,
        "codebook_sizes": list(args.codebook_sizes),
        "lambda_ratios": list(args.lambda_ratios),
        "lambda_definition": "ratio * mean(lambda0 task block distortion) / product_count",
        "prior_alpha": args.prior_alpha,
        "correction_counts": list(args.correction_counts),
        "rate_targets": list(args.rate_targets),
        "nmse_targets": list(args.nmse_targets),
        "calibration_samples": args.calibration_samples,
        "selection_samples": args.selection_samples,
        "final_test_samples": args.final_test_samples,
        "restarts": args.restarts,
        "max_iterations": args.max_iterations,
        "convergence_policy": "all PQ components must stabilize both assignments and codebooks; nonconverged restarts are rejected",
        "centroid_solver": (
            "exhaustive ternary argmin"
            if args.subvector_dim <= vq_core.EXACT_TERNARY_CENTROID_MAX_DIM
            else "coordinatewise stationary fallback"
        ),
        "max_train_blocks": args.max_train_blocks,
        "chunk_size": args.chunk_size,
        "seed": args.seed,
        "stream_format": "ETPQV001",
        "index_coder": "12-bit normalized static byte-rANS per PQ component",
        "index_model": "exact component occupancy transmitted by weak-composition rank",
        "sparse_coder": "global sorted positions with Rice gaps and 2-bit correction values",
        "lossless_baseline_results": vq_experiment.repo_relative(
            lossless_path, repo_root
        ),
        "lossless_baseline_policy": "all PASS bit-exact real-source codecs; same shape/count/source digest required",
        "lossless_codec_count_per_projection": {
            projection: len(rows) for projection, rows in lossless_rows.items()
        },
        "split_policy": "calibration fits/ranks; selection chooses; final test evaluates selected candidates only",
        "claim_limit": (
            "single-layer full-projection task-output rate-distortion only; no "
            "full-model PPL/downstream/GPU/PPA claim"
            if row_scope == "full_projection"
            else "layer-crop task-output rate-distortion only; no full-model "
            "PPL/downstream/GPU/PPA claim"
        ),
        "provenance": provenance,
    }
    vq_experiment.write_json(output_dir / "protocol.json", protocol)
    _write_report(
        output_dir,
        all_candidates,
        all_selected,
        lossless_rows,
        row_scope=row_scope,
    )
    print(f"ENTROPY_TASK_PQ_OUTPUT={output_dir}", flush=True)
    return output_dir


def main(argv: Sequence[str] | None = None) -> int:
    args = build_parser().parse_args(argv)
    run(args)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
