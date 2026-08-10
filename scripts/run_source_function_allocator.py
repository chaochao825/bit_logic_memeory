#!/usr/bin/env python3
"""Evaluate Source-Function bit allocation on held-out layers and models."""

from __future__ import annotations

import argparse
import csv
import hashlib
import json
import math
import time
from dataclasses import dataclass
from pathlib import Path
from typing import Mapping, Sequence

import numpy as np

if __package__:
    from . import entropy_task_pq
    from . import lossless_entropy_codecs
    from . import run_vq_information_attribution as attribution_run
    from . import source_function_allocator as allocator
    from . import vq_attribution
    from . import vq_experiment
else:
    import entropy_task_pq
    import lossless_entropy_codecs
    import run_vq_information_attribution as attribution_run
    import source_function_allocator as allocator
    import vq_attribution
    import vq_experiment


METHODS = (
    "uniform_pq",
    "global_entropy_pq",
    "row_source_only",
    "projection_sensitivity_only",
    "combined_source_function",
    "selection_oracle",
)


@dataclass
class EndpointContext:
    endpoint: str
    model_id: str
    layer: int
    projection: str
    weights: np.ndarray
    row_indices: np.ndarray
    calibration: np.ndarray
    selection: np.ndarray
    heldout: np.ndarray | None
    signal_path: Path
    row_importance: np.ndarray
    raw_fisher_scale: float
    sensitivity_scale: float
    source_sha256: str
    option_rows: dict[str, dict[str, object]]


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--repo-root", type=Path, default=Path(__file__).resolve().parents[1]
    )
    parser.add_argument(
        "--config", type=Path, default=Path("configs/source_function_transfer_v1.json")
    )
    parser.add_argument(
        "--results-root",
        type=Path,
        default=Path("results/source_function_transfer_v1"),
    )
    parser.add_argument(
        "--output-dir",
        type=Path,
        default=Path("results/source_function_transfer_v1/allocation"),
    )
    return parser


def resolve(path: Path, repo_root: Path) -> Path:
    return path if path.is_absolute() else repo_root / path


def sha256_file(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as handle:
        for chunk in iter(lambda: handle.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def read_csv(path: Path) -> list[dict[str, str]]:
    with path.open(newline="", encoding="utf-8") as handle:
        rows = list(csv.DictReader(handle))
    if not rows:
        raise ValueError(f"refusing empty input table {path}")
    return rows


def single_path(paths: Sequence[Path], description: str) -> Path:
    if len(paths) != 1:
        raise ValueError(f"expected one {description}, found {len(paths)}")
    return paths[0]


def option_key(requested_k: int, lambda_ratio: float) -> str:
    return f"k{requested_k}:lr{lambda_ratio:.12g}"


def fixed_uniform_bits(row: Mapping[str, str]) -> int:
    fields = (
        "header_bits",
        "active_k_bits",
        "codebook_bits",
        "index_framing_bits",
        "fixed_index_bits",
    )
    values = [float(row[field]) for field in fields]
    if any(not value.is_integer() or value < 0.0 for value in values):
        raise ValueError("uniform fixed-index accounting is not integral")
    total = int(sum(values))
    if total <= 0:
        raise ValueError("uniform fixed-index accounting is empty")
    return total


def require_converged_candidate(row: Mapping[str, str], endpoint: str) -> None:
    if row["fit_all_components_converged"] != "True":
        raise ValueError(f"candidate fit did not converge for {endpoint}")


def load_raw_fisher(path: Path, row_indices: np.ndarray) -> np.ndarray:
    with np.load(path, allow_pickle=False) as data:
        raw = np.asarray(data["row_gradient_mean_square"], dtype=np.float64)
    if raw.ndim != 1 or np.any(row_indices < 0) or np.any(row_indices >= raw.size):
        raise ValueError("raw Fisher signal does not match selected rows")
    if np.any(raw < 0.0) or not np.isfinite(raw).all():
        raise ValueError("raw Fisher signal is invalid")
    full_mean = float(raw.mean())
    if full_mean <= 0.0:
        raise ValueError("raw Fisher signal has zero mean")
    normalized = np.maximum(raw / full_mean, 1e-8)
    return (normalized * full_mean)[row_indices].copy()


def best_lossless_row(
    rows: Sequence[Mapping[str, str]],
    *,
    projection: str,
    weights: np.ndarray,
) -> dict[str, str]:
    source_sha = vq_attribution.matrix_digest(weights).hex()
    candidates = [
        dict(row)
        for row in rows
        if row["projection"] == projection
        and row["source_kind"] == "real"
        and row["status"] == "PASS"
        and row["exact_roundtrip"] == "True"
        and row["source_sha256"] == source_sha
        and int(row["rows"]) == weights.shape[0]
        and int(row["cols"]) == weights.shape[1]
        and int(row["weight_count"]) == weights.size
    ]
    if not candidates:
        raise ValueError(f"no same-source exact lossless row for {projection}")
    return min(candidates, key=lambda row: (float(row["total_bpw"]), row["codec"]))


def verify_lossless_stream(
    row: Mapping[str, str],
    *,
    lossless_path: Path,
    weights: np.ndarray,
) -> Path:
    stream_text = row["stream_path"]
    if not stream_text:
        raise ValueError("selected exact fallback has no physical stream")
    stream_path = lossless_path.parent / stream_text
    stream = stream_path.read_bytes()
    if len(stream) != int(row["total_bytes"]):
        raise ValueError("exact fallback stream size mismatch")
    if sha256_file(stream_path) != row["stream_sha256"]:
        raise ValueError("exact fallback stream SHA mismatch")
    decoded = lossless_entropy_codecs.decode(stream)
    if decoded.shape != weights.shape or not np.array_equal(decoded, weights):
        raise ValueError("exact fallback stream does not reconstruct source weights")
    return stream_path


def load_endpoint(
    *,
    repo_root: Path,
    results_root: Path,
    model_id: str,
    layer: int,
    projection: str,
    row_crop: int,
    signal_counts: Mapping[str, int],
) -> tuple[EndpointContext, list[dict[str, object]], list[Path]]:
    weight_dir = results_root / "weights" / model_id
    signal_dir = results_root / "task_signals" / model_id
    pq_dir = results_root / "pq" / model_id / f"layer{layer}"
    lossless_dir = results_root / "lossless" / model_id / f"layer{layer}"
    weight_path = single_path(
        sorted(weight_dir.glob(f"layer{layer}_{projection}_rows*.npz")),
        f"weight artifact for {model_id}/layer{layer}/{projection}",
    )
    signal_path = signal_dir / f"layer{layer}_{projection}_task_signals.npz"
    candidate_path = pq_dir / "candidate_results.csv"
    lossless_path = lossless_dir / "lossless_codec_results.csv"
    for path in (signal_path, candidate_path, lossless_path):
        if not path.is_file():
            raise FileNotFoundError(path)

    weights, row_indices, metadata = vq_experiment.load_weight_artifact(weight_path)
    if metadata["projection"] != projection or int(metadata["layer_index"]) != layer:
        raise ValueError("weight metadata identity mismatch")
    if row_crop <= 0 or row_crop > weights.shape[0]:
        raise ValueError("configured row crop exceeds artifact rows")
    weights = weights[:row_crop].copy()
    row_indices = row_indices[:row_crop].copy()
    calibration, selection, preselection_heldout, row_importance, _ = (
        attribution_run.load_signal(
            signal_path,
            expected_projection=projection,
            expected_layer_index=layer,
            expected_cols=weights.shape[1],
            row_indices=row_indices,
            calibration_samples=int(signal_counts["calibration_activation_samples"]),
            selection_samples=int(signal_counts["selection_activation_samples"]),
            final_test_samples=0,
        )
    )
    if preselection_heldout.size != 0:
        raise ValueError("heldout values became visible before allocation selection")
    raw_fisher = load_raw_fisher(signal_path, row_indices)
    raw_fisher_scale = float(raw_fisher.mean())
    expected_importance = raw_fisher / raw_fisher_scale
    if not np.allclose(row_importance, expected_importance, rtol=1e-10, atol=1e-12):
        raise ValueError("normalized and raw Fisher signals disagree")
    activation_energy = float(np.mean(np.sum(calibration * calibration, axis=1)))
    sensitivity_scale = raw_fisher_scale * weights.shape[0] * activation_energy
    if not math.isfinite(sensitivity_scale) or sensitivity_scale <= 0.0:
        raise ValueError("endpoint sensitivity scale is invalid")

    source_sha = vq_attribution.matrix_digest(weights).hex()
    candidate_rows = read_csv(candidate_path)
    lossless_rows = read_csv(lossless_path)
    best_lossless = best_lossless_row(
        lossless_rows, projection=projection, weights=weights
    )
    exact_stream_path = verify_lossless_stream(
        best_lossless,
        lossless_path=lossless_path,
        weights=weights,
    )
    endpoint = f"{model_id}:layer{layer}:{projection}"
    features: list[dict[str, object]] = []
    option_rows: dict[str, dict[str, object]] = {}
    for row in candidate_rows:
        if row["projection"] != projection or int(row["correction_count"]) != 0:
            continue
        require_converged_candidate(row, endpoint)
        if row["source_sha256"] != source_sha:
            raise ValueError(f"candidate source identity mismatch for {endpoint}")
        if (
            int(row["rows"]) != weights.shape[0]
            or int(row["cols"]) != weights.shape[1]
            or int(row["weight_count"]) != weights.size
        ):
            raise ValueError(f"candidate shape mismatch for {endpoint}")
        if row["decoder_exact_reconstruction"] != "True":
            raise ValueError(f"candidate decoder roundtrip failed for {endpoint}")
        key = option_key(int(row["requested_k"]), float(row["lambda_ratio"]))
        if key in option_rows:
            raise ValueError(f"duplicate option {key} for {endpoint}")
        stream_file = pq_dir / row["stream_path"]
        if (
            not stream_file.is_file()
            or sha256_file(stream_file) != row["stream_sha256"]
        ):
            raise ValueError(f"candidate stream identity mismatch for {endpoint}/{key}")
        weight_mse = float(row["selection_weight_mse"])
        source_cost = weight_mse * weights.size
        combined_cost = (
            float(row["calibration_weighted_output_error_energy"]) * raw_fisher_scale
        )
        selection_cost = (
            float(row["selection_weighted_output_error_energy"]) * raw_fisher_scale
        )
        calibration_reference = (
            float(row["calibration_weighted_output_reference_energy"])
            * raw_fisher_scale
        )
        selection_reference = (
            float(row["selection_weighted_output_reference_energy"]) * raw_fisher_scale
        )
        item: dict[str, object] = {
            "endpoint": endpoint,
            "model_id": model_id,
            "layer": layer,
            "projection": projection,
            "option": key,
            "candidate_id": row["candidate_id"],
            "requested_k": int(row["requested_k"]),
            "lambda_ratio": float(row["lambda_ratio"]),
            "complete_bits": int(row["total_bits"]),
            "uniform_bits": fixed_uniform_bits(row),
            "weight_count": weights.size,
            "weight_mse": weight_mse,
            "weight_hamming": float(row["selection_weight_hamming_distortion"]),
            "source_cost": source_cost,
            "sensitivity_scale": sensitivity_scale,
            "combined_cost": combined_cost,
            "selection_cost": selection_cost,
            "calibration_reference": calibration_reference,
            "selection_reference": selection_reference,
            "source_sha256": source_sha,
            "reconstruction_sha256": row["reconstruction_sha256"],
            "stream_sha256": row["stream_sha256"],
            "stream_file": stream_file.as_posix(),
            "exact": False,
        }
        features.append(item)
        option_rows[key] = item

    if not option_rows:
        raise ValueError(f"no PQ options found for {endpoint}")
    first_option = next(iter(option_rows.values()))
    exact_bits = int(best_lossless["total_bits"])
    exact_item: dict[str, object] = {
        "endpoint": endpoint,
        "model_id": model_id,
        "layer": layer,
        "projection": projection,
        "option": "exact",
        "candidate_id": best_lossless["codec"],
        "requested_k": 0,
        "lambda_ratio": 0.0,
        "complete_bits": exact_bits,
        "uniform_bits": exact_bits,
        "weight_count": weights.size,
        "weight_mse": 0.0,
        "weight_hamming": 0.0,
        "source_cost": 0.0,
        "sensitivity_scale": sensitivity_scale,
        "combined_cost": 0.0,
        "selection_cost": 0.0,
        "calibration_reference": first_option["calibration_reference"],
        "selection_reference": first_option["selection_reference"],
        "source_sha256": source_sha,
        "reconstruction_sha256": source_sha,
        "stream_sha256": best_lossless["stream_sha256"],
        "stream_file": exact_stream_path.as_posix(),
        "exact": True,
    }
    features.append(exact_item)
    option_rows["exact"] = exact_item
    expected_options = 16
    if len(option_rows) != expected_options:
        raise ValueError(
            f"{endpoint} has {len(option_rows)} options, expected {expected_options}"
        )
    context = EndpointContext(
        endpoint=endpoint,
        model_id=model_id,
        layer=layer,
        projection=projection,
        weights=weights,
        row_indices=row_indices,
        calibration=calibration,
        selection=selection,
        heldout=None,
        signal_path=signal_path,
        row_importance=row_importance,
        raw_fisher_scale=raw_fisher_scale,
        sensitivity_scale=sensitivity_scale,
        source_sha256=source_sha,
        option_rows=option_rows,
    )
    inputs = [weight_path, signal_path, candidate_path, lossless_path]
    inputs.extend(Path(str(row["stream_file"])) for row in features)
    return context, features, inputs


def expose_heldout_after_selection(
    context: EndpointContext,
    signal_counts: Mapping[str, int],
) -> None:
    calibration, selection, heldout, row_importance, _ = attribution_run.load_signal(
        context.signal_path,
        expected_projection=context.projection,
        expected_layer_index=context.layer,
        expected_cols=context.weights.shape[1],
        row_indices=context.row_indices,
        calibration_samples=int(signal_counts["calibration_activation_samples"]),
        selection_samples=int(signal_counts["selection_activation_samples"]),
        final_test_samples=int(signal_counts["heldout_activation_samples"]),
    )
    if not np.array_equal(calibration, context.calibration):
        raise ValueError("calibration signal changed after selection")
    if not np.array_equal(selection, context.selection):
        raise ValueError("selection signal changed after selection")
    if not np.array_equal(row_importance, context.row_importance):
        raise ValueError("row importance changed after selection")
    if heldout.shape[0] != int(signal_counts["heldout_activation_samples"]):
        raise ValueError("heldout signal count does not match the frozen protocol")
    context.heldout = heldout


def training_option_statistics(
    records: Sequence[Mapping[str, object]],
) -> tuple[dict[str, float], dict[str, float], dict[str, float]]:
    options = sorted({str(row["option"]) for row in records})
    source_mse: dict[str, float] = {}
    source_cost: dict[str, float] = {}
    combined_nmse: dict[str, float] = {}
    for option in options:
        rows = [row for row in records if row["option"] == option]
        if not rows:
            raise AssertionError("option grouping failed")
        total_weights = sum(int(row["weight_count"]) for row in rows)
        source_sum = sum(float(row["source_cost"]) for row in rows)
        combined_sum = sum(float(row["combined_cost"]) for row in rows)
        reference_sum = sum(float(row["calibration_reference"]) for row in rows)
        if total_weights <= 0 or reference_sum <= 0.0:
            raise ValueError("training option statistics have invalid denominators")
        source_mse[option] = source_sum / total_weights
        source_cost[option] = source_sum / total_weights
        combined_nmse[option] = combined_sum / reference_sum
    return source_mse, source_cost, combined_nmse


def allocation_candidates(
    test_records: Sequence[Mapping[str, object]],
    *,
    option_source_mse: Mapping[str, float],
) -> list[allocator.AllocationCandidate]:
    result = []
    for row in test_records:
        option = str(row["option"])
        if option not in option_source_mse:
            raise ValueError(f"training source curve is missing {option}")
        result.append(
            allocator.AllocationCandidate(
                endpoint=str(row["endpoint"]),
                option=option,
                complete_bits=int(row["complete_bits"]),
                uniform_bits=int(row["uniform_bits"]),
                source_cost=float(row["source_cost"]),
                sensitivity_cost=float(row["sensitivity_scale"])
                * float(option_source_mse[option]),
                combined_cost=float(row["combined_cost"]),
                selection_cost=float(row["selection_cost"]),
            )
        )
    return result


def minimum_rate(
    candidates: Sequence[allocator.AllocationCandidate], rate_field: str
) -> int:
    grouped = allocator.group_candidates(candidates)
    field = (
        (lambda item: item.complete_bits)
        if rate_field == "complete_bits"
        else (lambda item: item.uniform_bits)
    )
    return sum(min(field(item) for item in items) for items in grouped.values())


def minimum_common_rate(
    candidates: Sequence[allocator.AllocationCandidate],
    *,
    rate_field: str,
    option_filter,
) -> int:
    grouped = allocator.group_candidates(candidates)
    common = set.intersection(
        *(set(item.option for item in items) for items in grouped.values())
    )
    common = {option for option in common if option_filter(option)}
    if not common:
        raise ValueError("no common options survive the method filter")
    lookup = {
        endpoint: {item.option: item for item in items}
        for endpoint, items in grouped.items()
    }
    return min(
        sum(
            (
                lookup[endpoint][option].complete_bits
                if rate_field == "complete_bits"
                else lookup[endpoint][option].uniform_bits
            )
            for endpoint in lookup
        )
        for option in common
    )


def select_allocations(
    *,
    scope: str,
    fold: str,
    train_records: Sequence[Mapping[str, object]],
    test_records: Sequence[Mapping[str, object]],
    targets: Sequence[float],
) -> tuple[list[dict[str, object]], list[dict[str, object]]]:
    option_mse, uniform_option_cost, global_option_cost = training_option_statistics(
        train_records
    )
    candidates = allocation_candidates(test_records, option_source_mse=option_mse)
    record_lookup = {
        (str(row["endpoint"]), str(row["option"])): row for row in test_records
    }
    test_weight_count = sum(
        int(row["weight_count"])
        for row in test_records
        if str(row["option"]) == "exact"
    )
    if test_weight_count <= 0:
        raise ValueError("test fold has no exact endpoint records")
    selections: list[dict[str, object]] = []
    infeasible: list[dict[str, object]] = []

    def uniform_filter(option: str) -> bool:
        return option == "exact" or option.endswith(":lr0")

    def all_filter(option: str) -> bool:
        return True

    for target in targets:
        budget_bits = int(math.floor(float(target) * test_weight_count))
        for method in METHODS:
            rate_field = "uniform_bits" if method == "uniform_pq" else "complete_bits"
            if method == "uniform_pq":
                required = minimum_common_rate(
                    candidates,
                    rate_field=rate_field,
                    option_filter=uniform_filter,
                )
            elif method == "global_entropy_pq":
                required = minimum_common_rate(
                    candidates,
                    rate_field=rate_field,
                    option_filter=all_filter,
                )
            else:
                required = minimum_rate(candidates, rate_field)
            if required > budget_bits:
                infeasible.append(
                    {
                        "scope": scope,
                        "fold": fold,
                        "target_bpw": target,
                        "method": method,
                        "status": "INFEASIBLE_MINIMUM_RATE",
                        "budget_bits": budget_bits,
                        "minimum_bits": required,
                    }
                )
                continue
            if method == "uniform_pq":
                allocation = allocator.allocate_common_option(
                    candidates,
                    budget_bits=budget_bits,
                    rate_field=rate_field,
                    option_cost=uniform_option_cost,
                    option_filter=uniform_filter,
                )
            elif method == "global_entropy_pq":
                allocation = allocator.allocate_common_option(
                    candidates,
                    budget_bits=budget_bits,
                    rate_field=rate_field,
                    option_cost=global_option_cost,
                    option_filter=all_filter,
                )
            else:
                cost_field = {
                    "row_source_only": "source_cost",
                    "projection_sensitivity_only": "sensitivity_cost",
                    "combined_source_function": "combined_cost",
                    "selection_oracle": "selection_cost",
                }[method]
                allocation = allocator.allocate_greedy(
                    candidates,
                    budget_bits=budget_bits,
                    cost_field=cost_field,
                    rate_field=rate_field,
                )
            for endpoint, selected in allocation.items():
                record = record_lookup[(endpoint, selected.option)]
                selected_bits = (
                    selected.uniform_bits
                    if rate_field == "uniform_bits"
                    else selected.complete_bits
                )
                selections.append(
                    {
                        "scope": scope,
                        "fold": fold,
                        "target_bpw": target,
                        "method": method,
                        "status": "SELECTED_WITHOUT_HELDOUT",
                        "budget_bits": budget_bits,
                        "endpoint": endpoint,
                        "model_id": record["model_id"],
                        "layer": record["layer"],
                        "projection": record["projection"],
                        "option": selected.option,
                        "candidate_id": record["candidate_id"],
                        "selected_rate_bits": selected_bits,
                        "complete_stream_bits": selected.complete_bits,
                        "weight_count": record["weight_count"],
                        "source_sha256": record["source_sha256"],
                        "reconstruction_sha256": record["reconstruction_sha256"],
                        "stream_sha256": record["stream_sha256"],
                        "exact": record["exact"],
                    }
                )
    return selections, infeasible


def evaluate_option(
    context: EndpointContext,
    option: str,
    cache: dict[tuple[str, str], dict[str, float]],
) -> dict[str, float]:
    identity = (context.endpoint, option)
    if identity in cache:
        return cache[identity]
    if context.heldout is None:
        raise ValueError("heldout values are unavailable before frozen selection")
    row = context.option_rows[option]
    if bool(row["exact"]):
        reconstructed = context.weights
    else:
        stream = Path(str(row["stream_file"])).read_bytes()
        reconstructed, _ = entropy_task_pq.decode_entropy_pq_stream(stream)
        if (
            vq_attribution.matrix_digest(reconstructed).hex()
            != row["reconstruction_sha256"]
        ):
            raise ValueError(f"decoded reconstruction identity failed for {identity}")
    metrics = vq_attribution.task_metrics(
        context.weights,
        reconstructed,
        context.heldout,
        row_importance=context.row_importance,
    )
    result = {
        **metrics,
        "raw_fisher_error": metrics["weighted_output_error_energy"]
        * context.raw_fisher_scale,
        "raw_fisher_reference": metrics["weighted_output_reference_energy"]
        * context.raw_fisher_scale,
    }
    cache[identity] = result
    return result


def summarize_allocations(
    rows: Sequence[Mapping[str, object]],
) -> list[dict[str, object]]:
    groups: dict[tuple[str, str, float, str], list[Mapping[str, object]]] = {}
    for row in rows:
        key = (
            str(row["scope"]),
            str(row["fold"]),
            float(row["target_bpw"]),
            str(row["method"]),
        )
        groups.setdefault(key, []).append(row)
    summaries: list[dict[str, object]] = []
    for (scope, fold, target, method), items in sorted(groups.items()):
        total_weights = sum(int(row["weight_count"]) for row in items)
        total_bits = sum(int(row["selected_rate_bits"]) for row in items)
        complete_bits = sum(int(row["complete_stream_bits"]) for row in items)
        error = sum(float(row["heldout_raw_fisher_error"]) for row in items)
        reference = sum(float(row["heldout_raw_fisher_reference"]) for row in items)
        if total_weights <= 0 or reference <= 0.0:
            raise ValueError("allocation summary denominator is invalid")
        summaries.append(
            {
                "scope": scope,
                "fold": fold,
                "target_bpw": target,
                "method": method,
                "endpoint_count": len(items),
                "weight_count": total_weights,
                "selected_rate_bits": total_bits,
                "actual_bpw": total_bits / total_weights,
                "complete_stream_bpw": complete_bits / total_weights,
                "heldout_raw_fisher_error": error,
                "heldout_raw_fisher_reference": reference,
                "heldout_raw_fisher_nmse": error / reference,
                "exact_endpoint_count": sum(bool(row["exact"]) for row in items),
                "mean_weight_hamming": sum(
                    float(row["weight_hamming"]) * int(row["weight_count"])
                    for row in items
                )
                / total_weights,
            }
        )
    return summaries


def average_ranks(values: Sequence[float]) -> np.ndarray:
    """Return one-based average ranks with deterministic tie handling."""

    array = np.asarray(values, dtype=np.float64)
    if array.ndim != 1 or array.size < 2 or not np.isfinite(array).all():
        raise ValueError("rank input must contain at least two finite values")
    order = np.argsort(array, kind="mergesort")
    ranks = np.empty(array.size, dtype=np.float64)
    start = 0
    while start < array.size:
        stop = start + 1
        while stop < array.size and array[order[stop]] == array[order[start]]:
            stop += 1
        ranks[order[start:stop]] = (start + 1 + stop) / 2.0
        start = stop
    return ranks


def spearman_rank_correlation(
    predicted: Sequence[float], observed: Sequence[float]
) -> float:
    predicted_ranks = average_ranks(predicted)
    observed_ranks = average_ranks(observed)
    predicted_centered = predicted_ranks - float(predicted_ranks.mean())
    observed_centered = observed_ranks - float(observed_ranks.mean())
    denominator = float(
        np.sqrt(
            np.sum(predicted_centered * predicted_centered)
            * np.sum(observed_centered * observed_centered)
        )
    )
    if denominator <= 0.0:
        raise ValueError("Spearman correlation is undefined for a constant rank")
    return float(np.sum(predicted_centered * observed_centered) / denominator)


def finite_spearman_or_nan(
    predicted: Sequence[float], observed: Sequence[float]
) -> float:
    predicted_ranks = average_ranks(predicted)
    observed_ranks = average_ranks(observed)
    if np.all(predicted_ranks == predicted_ranks[0]) or np.all(
        observed_ranks == observed_ranks[0]
    ):
        return math.nan
    return spearman_rank_correlation(predicted, observed)


def prediction_diagnostics(
    rows: Sequence[Mapping[str, object]],
) -> list[dict[str, object]]:
    """Compare predicted and heldout rankings of frozen allocation portfolios."""

    groups: dict[tuple[str, str, float], list[Mapping[str, object]]] = {}
    for row in rows:
        key = (
            str(row["scope"]),
            str(row["fold"]),
            float(row["target_bpw"]),
        )
        groups.setdefault(key, []).append(row)
    diagnostics: list[dict[str, object]] = []
    for (scope, fold, target), items in sorted(groups.items()):
        method_groups: dict[str, list[Mapping[str, object]]] = {}
        for item in items:
            method_groups.setdefault(str(item["method"]), []).append(item)
        methods = sorted(method_groups)
        if len(methods) < 3:
            diagnostics.append(
                {
                    "scope": scope,
                    "fold": fold,
                    "target_bpw": target,
                    "method_count": len(methods),
                    "methods": ";".join(methods),
                    "status": "INSUFFICIENT_METHODS",
                    "undefined_correlations": (
                        "source_cost_spearman;"
                        "calibration_source_function_spearman;"
                        "selection_split_spearman"
                    ),
                    "source_cost_spearman": math.nan,
                    "calibration_source_function_spearman": math.nan,
                    "selection_split_spearman": math.nan,
                }
            )
            continue
        source_scores = []
        combined_scores = []
        selection_scores = []
        heldout_scores = []
        for method in methods:
            selected = method_groups[method]
            source_scores.append(
                sum(float(row["calibration_source_cost"]) for row in selected)
            )
            combined_scores.append(
                sum(float(row["calibration_combined_cost"]) for row in selected)
            )
            selection_scores.append(
                sum(float(row["selection_oracle_cost"]) for row in selected)
            )
            heldout_scores.append(
                sum(float(row["heldout_raw_fisher_error"]) for row in selected)
            )
        correlations = {
            "source_cost_spearman": finite_spearman_or_nan(
                source_scores, heldout_scores
            ),
            "calibration_source_function_spearman": finite_spearman_or_nan(
                combined_scores, heldout_scores
            ),
            "selection_split_spearman": finite_spearman_or_nan(
                selection_scores, heldout_scores
            ),
        }
        undefined = sorted(
            name for name, value in correlations.items() if not math.isfinite(value)
        )
        diagnostics.append(
            {
                "scope": scope,
                "fold": fold,
                "target_bpw": target,
                "method_count": len(methods),
                "methods": ";".join(methods),
                "status": "PASS" if not undefined else "UNDEFINED_CONSTANT_RANK",
                "undefined_correlations": ";".join(undefined),
                **correlations,
            }
        )
    return diagnostics


def summarize_prediction_diagnostics(
    rows: Sequence[Mapping[str, object]],
) -> list[dict[str, object]]:
    grouped: dict[str, list[Mapping[str, object]]] = {"all": list(rows)}
    for row in rows:
        grouped.setdefault(str(row["scope"]), []).append(row)
    summaries = []
    for scope, items in sorted(grouped.items()):
        if not items:
            raise ValueError("prediction diagnostic summary must not be empty")
        source_values = [
            float(row["source_cost_spearman"])
            for row in items
            if math.isfinite(float(row["source_cost_spearman"]))
        ]
        combined_values = [
            float(row["calibration_source_function_spearman"])
            for row in items
            if math.isfinite(float(row["calibration_source_function_spearman"]))
        ]
        selection_values = [
            float(row["selection_split_spearman"])
            for row in items
            if math.isfinite(float(row["selection_split_spearman"]))
        ]
        summaries.append(
            {
                "scope": scope,
                "fold_target_count": len(items),
                "defined_source_cost_count": len(source_values),
                "defined_calibration_source_function_count": len(combined_values),
                "defined_selection_split_count": len(selection_values),
                "mean_source_cost_spearman": (
                    float(np.mean(source_values)) if source_values else math.nan
                ),
                "mean_calibration_source_function_spearman": (
                    float(np.mean(combined_values)) if combined_values else math.nan
                ),
                "mean_selection_split_spearman": (
                    float(np.mean(selection_values)) if selection_values else math.nan
                ),
            }
        )
    return summaries


def attach_selection_oracle_regret(
    summaries: Sequence[Mapping[str, object]],
) -> list[dict[str, object]]:
    oracle: dict[tuple[str, str, float], float] = {}
    for row in summaries:
        if row["method"] != "selection_oracle":
            continue
        key = (
            str(row["scope"]),
            str(row["fold"]),
            float(row["target_bpw"]),
        )
        if key in oracle:
            raise ValueError(f"duplicate selection oracle summary for {key}")
        oracle[key] = float(row["heldout_raw_fisher_nmse"])
    enriched = []
    for row in summaries:
        key = (
            str(row["scope"]),
            str(row["fold"]),
            float(row["target_bpw"]),
        )
        if key not in oracle or oracle[key] <= 0.0:
            raise ValueError(f"missing positive selection oracle summary for {key}")
        nmse = float(row["heldout_raw_fisher_nmse"])
        enriched.append(
            {
                **row,
                "selection_oracle_nmse": oracle[key],
                "selection_oracle_regret_ratio": nmse / oracle[key] - 1.0,
            }
        )
    return enriched


def aggregate_loo(
    rows: Sequence[Mapping[str, object]],
) -> list[dict[str, object]]:
    selected = [row for row in rows if row["scope"] == "within_model_loo"]
    result = []
    for row in selected:
        result.append(
            {
                **row,
                "scope": "within_model_loo_aggregate",
                "fold": "all_heldout_layers",
            }
        )
    return result


def decision_rows(
    summaries: Sequence[Mapping[str, object]],
    support_rule: Mapping[str, object],
) -> tuple[list[dict[str, object]], str]:
    relevant = [
        row
        for row in summaries
        if row["scope"] in {"cross_model", "within_model_loo_aggregate"}
        and row["method"] != "selection_oracle"
    ]
    baselines = {
        "uniform_pq",
        "global_entropy_pq",
        "row_source_only",
        "projection_sensitivity_only",
    }
    rows: list[dict[str, object]] = []
    wins = {"cross_model": 0, "within_model_loo_aggregate": 0}
    for scope in sorted(wins):
        targets = sorted(
            {float(row["target_bpw"]) for row in relevant if row["scope"] == scope}
        )
        for target in targets:
            combined_rows = [
                row
                for row in relevant
                if row["scope"] == scope
                and float(row["target_bpw"]) == target
                and row["method"] == "combined_source_function"
            ]
            baseline_rows = [
                row
                for row in relevant
                if row["scope"] == scope
                and float(row["target_bpw"]) == target
                and row["method"] in baselines
            ]
            baseline_methods = {str(row["method"]) for row in baseline_rows}
            if len(combined_rows) != 1 or baseline_methods != baselines:
                continue
            combined = float(combined_rows[0]["heldout_raw_fisher_nmse"])
            best = min(
                baseline_rows, key=lambda row: float(row["heldout_raw_fisher_nmse"])
            )
            baseline = float(best["heldout_raw_fisher_nmse"])
            gain = (baseline - combined) / baseline if baseline > 0.0 else 0.0
            threshold = float(support_rule["cross_model_min_relative_gain"])
            win = gain >= threshold
            wins[scope] += int(win)
            rows.append(
                {
                    "scope": scope,
                    "target_bpw": target,
                    "combined_nmse": combined,
                    "best_baseline": best["method"],
                    "best_baseline_nmse": baseline,
                    "relative_gain": gain,
                    "material_win": win,
                }
            )
    cross_required = int(support_rule["cross_model_min_winning_targets"])
    within_required = int(support_rule["within_model_min_winning_targets"])
    if (
        wins["cross_model"] >= cross_required
        and wins["within_model_loo_aggregate"] >= within_required
    ):
        outcome = "SUPPORT_FOR_CONFIRMATORY_FULL_MODEL_GATE"
    elif wins["within_model_loo_aggregate"] >= within_required:
        outcome = "BOUNDARY_WITHIN_MODEL_ONLY"
    else:
        outcome = "NEGATIVE_TRANSFER"
    return rows, outcome


def render_report(
    path: Path,
    summaries: Sequence[Mapping[str, object]],
    decisions: Sequence[Mapping[str, object]],
    diagnostic_summaries: Sequence[Mapping[str, object]],
    outcome: str,
) -> None:
    lines = [
        "# Source-Function Allocation Transfer V1",
        "",
        "## Outcome",
        "",
        f"- Frozen decision outcome: **{outcome}**.",
        "- The primary metric is heldout raw-Fisher-weighted layer-output NMSE.",
        "- This is a crop-level allocation result, not full-model PPL or chip PPA.",
        "",
        "## Aggregate Results",
        "",
        "| Scope | Target bpw | Method | Actual bpw | Heldout Fisher NMSE | Selection-oracle regret | Exact endpoints |",
        "|---|---:|---|---:|---:|---:|---:|",
    ]
    for row in summaries:
        if row["scope"] not in {"cross_model", "within_model_loo_aggregate"}:
            continue
        lines.append(
            f"| {row['scope']} | {float(row['target_bpw']):.2f} | "
            f"{row['method']} | {float(row['actual_bpw']):.6f} | "
            f"{float(row['heldout_raw_fisher_nmse']):.6e} | "
            f"{float(row['selection_oracle_regret_ratio']):.2%} | "
            f"{int(row['exact_endpoint_count'])} |"
        )
    lines.extend(
        [
            "",
            "## Combined Versus Best Baseline",
            "",
            "| Scope | Target bpw | Best baseline | Relative gain | Material win |",
            "|---|---:|---|---:|---|",
        ]
    )
    for row in decisions:
        lines.append(
            f"| {row['scope']} | {float(row['target_bpw']):.2f} | "
            f"{row['best_baseline']} | {float(row['relative_gain']):.2%} | "
            f"{row['material_win']} |"
        )
    lines.extend(
        [
            "",
            "## Prediction Rank Transfer",
            "",
            "Correlations rank the frozen allocator portfolios at a common "
            "fold and rate target; they are measured only after the selection "
            "manifest is hashed.",
            "",
            "| Scope | Fold-targets | Source-only Spearman | Source-Function Spearman | Selection-split Spearman |",
            "|---|---:|---:|---:|---:|",
        ]
    )
    for row in diagnostic_summaries:
        lines.append(
            f"| {row['scope']} | {int(row['fold_target_count'])} | "
            f"{float(row['mean_source_cost_spearman']):.4f} | "
            f"{float(row['mean_calibration_source_function_spearman']):.4f} | "
            f"{float(row['mean_selection_split_spearman']):.4f} |"
        )
    lines.extend(
        [
            "",
            "## Claim Limits",
            "",
            "The heldout metric tests allocator transfer under a block-diagonal "
            "Fisher/output surrogate. A winning row must still pass a frozen "
            "full-model PPL gate. Bits per weight do not establish hardwired, ROM, "
            "or total-chip area savings.",
        ]
    )
    path.write_text("\n".join(lines) + "\n", encoding="utf-8")


def run(args: argparse.Namespace) -> Path:
    started = time.time()
    repo_root = args.repo_root.resolve()
    config_path = resolve(args.config, repo_root).resolve()
    results_root = resolve(args.results_root, repo_root).resolve()
    output_dir = resolve(args.output_dir, repo_root).resolve()
    output_dir.mkdir(parents=True, exist_ok=True)
    config = json.loads(config_path.read_text(encoding="utf-8"))
    if config["status"] != "frozen_exploratory_decision_support":
        raise ValueError("source-function protocol is not frozen")

    contexts: dict[str, EndpointContext] = {}
    feature_rows: list[dict[str, object]] = []
    input_paths: list[Path] = [config_path]
    projections = tuple(str(value) for value in config["projections"])
    row_crop = int(config["row_crop"]["rows"])
    for model_id, model in config["models"].items():
        for layer in model["layers"]:
            for projection in projections:
                context, rows, inputs = load_endpoint(
                    repo_root=repo_root,
                    results_root=results_root,
                    model_id=model_id,
                    layer=int(layer),
                    projection=projection,
                    row_crop=row_crop,
                    signal_counts=config["task_signals"],
                )
                contexts[context.endpoint] = context
                feature_rows.extend(rows)
                input_paths.extend(inputs)
    expected_endpoints = sum(
        len(model["layers"]) * len(projections) for model in config["models"].values()
    )
    if len(contexts) != expected_endpoints:
        raise ValueError("endpoint discovery is incomplete")

    targets = tuple(float(value) for value in config["aggregate_rate_targets_bpw"])
    selection_rows: list[dict[str, object]] = []
    infeasible_rows: list[dict[str, object]] = []
    source_records = [row for row in feature_rows if row["model_id"] == "bitnet_3b"]
    for heldout_layer in config["models"]["bitnet_3b"]["layers"]:
        train = [row for row in source_records if int(row["layer"]) != heldout_layer]
        test = [row for row in source_records if int(row["layer"]) == heldout_layer]
        selected, infeasible = select_allocations(
            scope="within_model_loo",
            fold=f"heldout_layer{heldout_layer}",
            train_records=train,
            test_records=test,
            targets=targets,
        )
        selection_rows.extend(selected)
        infeasible_rows.extend(infeasible)
    cross_test = [row for row in feature_rows if row["model_id"] == "bitnet_large"]
    selected, infeasible = select_allocations(
        scope="cross_model",
        fold="train_3b_test_large",
        train_records=source_records,
        test_records=cross_test,
        targets=targets,
    )
    selection_rows.extend(selected)
    infeasible_rows.extend(infeasible)
    if not selection_rows:
        raise ValueError("no allocation fits any frozen target")

    vq_experiment.write_csv(output_dir / "candidate_features.csv", feature_rows)
    vq_experiment.write_csv(output_dir / "selection_manifest.csv", selection_rows)
    if infeasible_rows:
        vq_experiment.write_csv(
            output_dir / "infeasible_allocations.csv", infeasible_rows
        )
    selection_sha = sha256_file(output_dir / "selection_manifest.csv")

    for context in contexts.values():
        expose_heldout_after_selection(context, config["task_signals"])

    cache: dict[tuple[str, str], dict[str, float]] = {}
    allocation_rows: list[dict[str, object]] = []
    for row in selection_rows:
        context = contexts[str(row["endpoint"])]
        metrics = evaluate_option(context, str(row["option"]), cache)
        option_row = context.option_rows[str(row["option"])]
        allocation_rows.append(
            {
                **row,
                "selection_manifest_sha256": selection_sha,
                "weight_hamming": metrics["weight_hamming_distortion"],
                "weight_mse": metrics["weight_mse"],
                "heldout_output_nmse": metrics["output_nmse"],
                "heldout_weighted_output_nmse": metrics["weighted_output_nmse"],
                "heldout_raw_fisher_error": metrics["raw_fisher_error"],
                "heldout_raw_fisher_reference": metrics["raw_fisher_reference"],
                "calibration_source_cost": option_row["source_cost"],
                "calibration_combined_cost": option_row["combined_cost"],
                "selection_oracle_cost": option_row["selection_cost"],
            }
        )
    aggregate_rows = aggregate_loo(allocation_rows)
    all_allocation_rows = allocation_rows + aggregate_rows
    summaries = attach_selection_oracle_regret(
        summarize_allocations(all_allocation_rows)
    )
    diagnostics = prediction_diagnostics(allocation_rows)
    diagnostic_summaries = summarize_prediction_diagnostics(diagnostics)
    decisions, outcome = decision_rows(summaries, config["support_rule"])
    vq_experiment.write_csv(output_dir / "allocations.csv", allocation_rows)
    vq_experiment.write_csv(output_dir / "allocation_summary.csv", summaries)
    vq_experiment.write_csv(output_dir / "prediction_diagnostics.csv", diagnostics)
    vq_experiment.write_csv(
        output_dir / "prediction_diagnostic_summary.csv", diagnostic_summaries
    )
    vq_experiment.write_csv(output_dir / "decision_table.csv", decisions)
    render_report(
        output_dir / "SOURCE_FUNCTION_TRANSFER_REPORT.md",
        summaries,
        decisions,
        diagnostic_summaries,
        outcome,
    )

    unique_inputs = sorted({path.resolve() for path in input_paths})
    protocol = {
        "generated_at": time.strftime("%Y-%m-%d %H:%M:%S"),
        "elapsed_seconds": time.time() - started,
        "config": config_path.relative_to(repo_root).as_posix(),
        "config_sha256": sha256_file(config_path),
        "script_sha256": sha256_file(Path(__file__).resolve()),
        "selection_manifest_sha256": selection_sha,
        "endpoint_count": len(contexts),
        "candidate_feature_count": len(feature_rows),
        "evaluated_unique_reconstruction_count": len(cache),
        "prediction_diagnostic_summary": diagnostic_summaries,
        "outcome": outcome,
        "heldout_access_policy": (
            "heldout activation slices were unavailable to allocators; the "
            "selection manifest was materialized and hashed before heldout "
            "values were exposed for reconstruction evaluation"
        ),
        "inputs": [
            {
                "path": path.relative_to(repo_root).as_posix(),
                "sha256": sha256_file(path),
            }
            for path in unique_inputs
        ],
    }
    vq_experiment.write_json(output_dir / "protocol.json", protocol)
    print(f"SOURCE_FUNCTION_OUTCOME={outcome}")
    print(f"SOURCE_FUNCTION_OUTPUT={output_dir}")
    return output_dir


def main(argv: Sequence[str] | None = None) -> int:
    args = build_parser().parse_args(argv)
    run(args)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
