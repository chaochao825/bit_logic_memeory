#!/usr/bin/env python3
"""Analyze ternary collision entropy and exact COPY/NEG reuse null models."""

from __future__ import annotations

import argparse
import csv
import hashlib
import json
import math
import re
import sys
import time
from dataclasses import dataclass
from pathlib import Path
from typing import Callable, Dict, Iterable, List, Mapping, Sequence, Tuple

import numpy as np

if __package__:
    from . import run_minimal_pair_fusion as legacy
else:
    import run_minimal_pair_fusion as legacy


PROJECTIONS = ("q_proj", "k_proj", "v_proj", "o_proj", "up_proj", "down_proj")
DEFAULT_LAYER_INDICES = (0, 10, 20, 29)
DEFAULT_TILE_M = (8, 16, 32, 64, 128)
LAYER_KEY_RE = re.compile(
    r"(?:^|\.)layers\.(?P<layer>\d+)\..*\.(?P<projection>"
    + "|".join(PROJECTIONS)
    + r")\.weight$"
)


@dataclass(frozen=True)
class TensorRef:
    layer_index: int
    projection: str
    key: str
    file_path: Path
    model_id: str
    shape: Tuple[int, int]
    dtype: str
    source_kind: str = "real_bitnet_bf16"

    @property
    def name(self) -> str:
        return f"layer{self.layer_index}_{self.projection}"


@dataclass(frozen=True)
class CropSpec:
    crop_id: str
    row_start: int
    row_end: int
    col_start: int
    col_end: int
    seed: int


def write_csv(path: Path, rows: Sequence[Mapping[str, object]]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    fieldnames: List[str] = []
    seen = set()
    for row in rows:
        for key in row:
            if key not in seen:
                seen.add(key)
                fieldnames.append(key)
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(rows)


def stable_seed(base_seed: int, *parts: object) -> int:
    payload = "|".join(str(part) for part in (base_seed, *parts)).encode("utf-8")
    return int.from_bytes(hashlib.sha256(payload).digest()[:8], "little") & 0x7FFF_FFFF


def matrix_sha256_16(w: np.ndarray) -> str:
    return hashlib.sha256(np.ascontiguousarray(w, dtype=np.int8).tobytes()).hexdigest()[:16]


def public_model_uri(path: str | Path) -> str:
    name = Path(path).name or "model"
    return f"external://models/{name}"


def public_argv(
    argv: Sequence[str],
    model_roots: Sequence[str],
) -> List[str]:
    replacements = {
        str(root): public_model_uri(root)
        for root in model_roots
    }
    return [replacements.get(str(value), str(value)) for value in argv]


def public_path(path: str | Path, repo_root: str | Path) -> str:
    resolved = Path(path).resolve()
    try:
        return resolved.relative_to(Path(repo_root).resolve()).as_posix()
    except ValueError:
        return f"external://artifacts/{resolved.name}"


def entropy_metrics(w: np.ndarray) -> Dict[str, float | int]:
    counts = legacy.counts_of_ternary(w)
    total = int(w.size)
    probs = {
        value: (counts[value] / total if total else 0.0)
        for value in (-1, 0, 1)
    }
    h1 = -sum(p * math.log2(p) for p in probs.values() if p > 0.0)
    collision_mass = sum(p * p for p in probs.values())
    h2 = -math.log2(collision_mass) if collision_mass > 0.0 else 0.0
    return {
        "count_neg": int(counts[-1]),
        "count_zero": int(counts[0]),
        "count_pos": int(counts[1]),
        "p_neg": float(probs[-1]),
        "p_zero": float(probs[0]),
        "p_pos": float(probs[1]),
        "h1_bits": float(h1),
        "h2_bits": float(h2),
        "collision_mass": float(collision_mass),
    }


def theoretical_probabilities(
    p_neg: float,
    p_zero: float,
    p_pos: float,
    segment_length: int,
) -> Dict[str, float]:
    p_copy = (p_neg * p_neg + p_zero * p_zero + p_pos * p_pos) ** segment_length
    p_negate = (2.0 * p_neg * p_pos + p_zero * p_zero) ** segment_length
    p_overlap = p_zero ** (2 * segment_length)
    return {
        "p_copy": float(p_copy),
        "p_negate": float(p_negate),
        "p_all_zero_overlap": float(p_overlap),
        "p_copy_or_negate": float(p_copy + p_negate - p_overlap),
    }


def _pair_distance_sum(indices: Sequence[int]) -> Tuple[int, int, int]:
    pair_count = len(indices) // 2
    if pair_count == 0:
        return 0, 0, 0
    distances = [
        abs(int(indices[index + 1]) - int(indices[index]))
        for index in range(0, pair_count * 2, 2)
    ]
    return pair_count, int(sum(distances)), int(max(distances))


def analyze_tile(tile: np.ndarray) -> Dict[str, int]:
    """Return exact signed-equivalence collision and maximum matching metrics."""
    if tile.ndim != 2:
        raise ValueError("tile must be a rank-2 matrix")
    _, n_cols = tile.shape
    buckets: Dict[bytes, List[int]] = {}
    for col in range(n_cols):
        key = np.ascontiguousarray(tile[:, col], dtype=np.int8).tobytes()
        buckets.setdefault(key, []).append(col)

    seen: set[bytes] = set()
    result = {
        "candidate_copy_pairs": 0,
        "candidate_neg_pairs": 0,
        "candidate_all_zero_overlap_pairs": 0,
        "candidate_union_pairs": 0,
        "matched_copy_pairs": 0,
        "matched_neg_pairs": 0,
        "matched_pairs": 0,
        "matched_nonzero_pairs": 0,
        "matched_zero_pairs": 0,
        "eliminated_nonzero_terms": 0,
        "direct_nonzero_terms": int(np.count_nonzero(tile)),
        "nonzero_segments": int(np.count_nonzero(np.any(tile != 0, axis=0))),
        "all_zero_segments": int(np.count_nonzero(np.all(tile == 0, axis=0))),
        "pair_distance_sum": 0,
        "pair_distance_count": 0,
        "pair_distance_max": 0,
    }

    for key in sorted(buckets):
        if key in seen:
            continue
        segment = np.frombuffer(key, dtype=np.int8)
        neg_key = np.ascontiguousarray(-segment, dtype=np.int8).tobytes()
        indices_a = buckets[key]
        indices_b = buckets.get(neg_key, [])
        seen.add(key)
        seen.add(neg_key)

        if neg_key == key:
            count = len(indices_a)
            candidate = count * (count - 1) // 2
            matched = count // 2
            _, distance_sum, distance_max = _pair_distance_sum(indices_a)
            result["candidate_copy_pairs"] += candidate
            result["candidate_neg_pairs"] += candidate
            result["candidate_all_zero_overlap_pairs"] += candidate
            result["candidate_union_pairs"] += candidate
            result["matched_copy_pairs"] += matched
            result["matched_pairs"] += matched
            result["matched_zero_pairs"] += matched
            result["pair_distance_sum"] += distance_sum
            result["pair_distance_count"] += matched
            result["pair_distance_max"] = max(result["pair_distance_max"], distance_max)
            continue

        count_a = len(indices_a)
        count_b = len(indices_b)
        copy_candidates = count_a * (count_a - 1) // 2 + count_b * (count_b - 1) // 2
        neg_candidates = count_a * count_b
        copy_a, distance_a, max_a = _pair_distance_sum(indices_a)
        copy_b, distance_b, max_b = _pair_distance_sum(indices_b)
        neg_match = 1 if count_a % 2 == 1 and count_b % 2 == 1 else 0
        neg_distance = (
            abs(int(indices_a[-1]) - int(indices_b[-1]))
            if neg_match
            else 0
        )
        matched = copy_a + copy_b + neg_match
        segment_nnz = int(np.count_nonzero(segment))

        result["candidate_copy_pairs"] += copy_candidates
        result["candidate_neg_pairs"] += neg_candidates
        result["candidate_union_pairs"] += copy_candidates + neg_candidates
        result["matched_copy_pairs"] += copy_a + copy_b
        result["matched_neg_pairs"] += neg_match
        result["matched_pairs"] += matched
        result["matched_nonzero_pairs"] += matched
        result["eliminated_nonzero_terms"] += matched * segment_nnz
        result["pair_distance_sum"] += distance_a + distance_b + neg_distance
        result["pair_distance_count"] += matched
        result["pair_distance_max"] = max(
            result["pair_distance_max"],
            max_a,
            max_b,
            neg_distance,
        )

    return result


def analyze_matrix(
    w: np.ndarray,
    tile_m: int,
    distribution: Mapping[str, float | int] | None = None,
) -> Dict[str, float | int]:
    if w.ndim != 2:
        raise ValueError("weight matrix must be rank 2")
    if tile_m <= 0:
        raise ValueError("tile_m must be positive")
    m, n = w.shape
    aggregate: Dict[str, int] = {}
    theory = {
        "theory_expected_copy_candidates": 0.0,
        "theory_expected_neg_candidates": 0.0,
        "theory_expected_overlap_candidates": 0.0,
        "theory_expected_union_candidates": 0.0,
    }
    dist = distribution or entropy_metrics(w)
    pair_slots = n * (n - 1) // 2

    for row_start in range(0, m, tile_m):
        row_end = min(row_start + tile_m, m)
        tile_result = analyze_tile(w[row_start:row_end, :])
        for key, value in tile_result.items():
            aggregate[key] = aggregate.get(key, 0) + int(value)
        probs = theoretical_probabilities(
            float(dist["p_neg"]),
            float(dist["p_zero"]),
            float(dist["p_pos"]),
            row_end - row_start,
        )
        theory["theory_expected_copy_candidates"] += pair_slots * probs["p_copy"]
        theory["theory_expected_neg_candidates"] += pair_slots * probs["p_negate"]
        theory["theory_expected_overlap_candidates"] += pair_slots * probs["p_all_zero_overlap"]
        theory["theory_expected_union_candidates"] += pair_slots * probs["p_copy_or_negate"]

    total_segments = math.ceil(m / tile_m) * n
    matched_segments = 2 * aggregate.get("matched_pairs", 0)
    matched_nonzero_segments = 2 * aggregate.get("matched_nonzero_pairs", 0)
    direct_nonzero_terms = aggregate.get("direct_nonzero_terms", 0)
    nonzero_segments = aggregate.get("nonzero_segments", 0)
    distance_count = aggregate.get("pair_distance_count", 0)
    observed_candidates = aggregate.get("candidate_union_pairs", 0)
    expected_candidates = theory["theory_expected_union_candidates"]

    return {
        **aggregate,
        **theory,
        "tile_m": int(tile_m),
        "tile_count": int(math.ceil(m / tile_m)),
        "total_column_segments": int(total_segments),
        "matched_column_segments": int(matched_segments),
        "reuse_ratio": float(matched_segments / total_segments) if total_segments else 0.0,
        "nonzero_segment_reuse_ratio": (
            float(matched_nonzero_segments / nonzero_segments)
            if nonzero_segments
            else 0.0
        ),
        "nonzero_weighted_reuse": (
            float(aggregate.get("eliminated_nonzero_terms", 0) / direct_nonzero_terms)
            if direct_nonzero_terms
            else 0.0
        ),
        "avg_pair_column_distance": (
            float(aggregate.get("pair_distance_sum", 0) / distance_count)
            if distance_count
            else 0.0
        ),
        "max_pair_column_distance": int(aggregate.get("pair_distance_max", 0)),
        "observed_to_theory_candidate_ratio": (
            float(observed_candidates / expected_candidates)
            if expected_candidates > 0.0
            else (math.inf if observed_candidates > 0 else 1.0)
        ),
    }


def global_entry_shuffle(w: np.ndarray, rng: np.random.Generator) -> np.ndarray:
    return rng.permutation(w.reshape(-1)).reshape(w.shape)


def row_order_shuffle(w: np.ndarray, rng: np.random.Generator) -> np.ndarray:
    """Permute complete rows, preserving each row vector and breaking tile locality."""
    return w[rng.permutation(w.shape[0]), :].copy()


def zero_mask_sign_shuffle(w: np.ndarray, rng: np.random.Generator) -> np.ndarray:
    out = np.zeros_like(w)
    mask = w != 0
    signs = w[mask].copy()
    out[mask] = rng.permutation(signs)
    return out


def per_row_trit_shuffle(w: np.ndarray, rng: np.random.Generator) -> np.ndarray:
    """Independently permute each row, preserving per-row {-1,0,+1} counts."""
    out = np.empty_like(w)
    for row in range(w.shape[0]):
        out[row, :] = w[row, rng.permutation(w.shape[1])]
    return out


NULL_MODELS: Dict[str, Callable[[np.ndarray, np.random.Generator], np.ndarray]] = {
    "global_entry_shuffle": global_entry_shuffle,
    "row_order_shuffle": row_order_shuffle,
    "zero_mask_sign_shuffle": zero_mask_sign_shuffle,
    "per_row_trit_shuffle": per_row_trit_shuffle,
}


def discover_tensors(
    model_roots: Sequence[str],
    layer_indices: Sequence[int],
    projections: Sequence[str],
) -> List[TensorRef]:
    model_dir = legacy.discover_bf16_model(model_roots)
    if model_dir is None:
        return []
    selected_layers = set(int(layer) for layer in layer_indices)
    selected_projections = set(projections)
    refs: List[TensorRef] = []
    for key, shape, dtype_name, file_path in legacy.iter_safetensor_keys(model_dir):
        match = LAYER_KEY_RE.search(key)
        if match is None or len(shape) != 2:
            continue
        layer_index = int(match.group("layer"))
        projection = match.group("projection")
        if layer_index not in selected_layers or projection not in selected_projections:
            continue
        refs.append(
            TensorRef(
                layer_index=layer_index,
                projection=projection,
                key=key,
                file_path=file_path,
                model_id=model_dir.name,
                shape=(int(shape[0]), int(shape[1])),
                dtype=dtype_name,
                source_kind=(
                    "real_bitnet_bf16"
                    if "bf16" in str(model_dir).lower()
                    else "real_model"
                ),
            )
        )
    projection_order = {name: index for index, name in enumerate(PROJECTIONS)}
    refs.sort(key=lambda ref: (ref.layer_index, projection_order[ref.projection]))
    return refs


def load_tensor(ref: TensorRef) -> Tuple[np.ndarray, float, str]:
    if legacy.safe_open is None:
        raise RuntimeError(f"safetensors import failed: {legacy.SAFETENSORS_IMPORT_ERROR}")
    with legacy.safe_open(ref.file_path, framework="pt", device="cpu") as handle:
        tensor = handle.get_tensor(ref.key)
        arr = tensor.float().cpu().numpy()
    return legacy.ternarize(arr, ref.dtype)


def representative_crops(
    shape: Tuple[int, int],
    count: int,
    crop_rows: int,
    crop_cols: int,
    base_seed: int,
    tensor_name: str,
) -> List[CropSpec]:
    m, n = shape
    rows = min(m, crop_rows)
    cols = min(n, crop_cols)
    rng_seed = stable_seed(base_seed, tensor_name, m, n, rows, cols)
    rng = np.random.default_rng(rng_seed)
    starts: List[Tuple[int, int]] = []
    max_attempts = max(32, count * 16)
    for _ in range(max_attempts):
        row_start = int(rng.integers(0, m - rows + 1)) if m > rows else 0
        col_start = int(rng.integers(0, n - cols + 1)) if n > cols else 0
        candidate = (row_start, col_start)
        if candidate not in starts:
            starts.append(candidate)
        if len(starts) >= count:
            break
    if not starts:
        starts.append((0, 0))
    return [
        CropSpec(
            crop_id=f"crop{index:02d}_r{row_start}_c{col_start}",
            row_start=row_start,
            row_end=row_start + rows,
            col_start=col_start,
            col_end=col_start + cols,
            seed=stable_seed(rng_seed, index, row_start, col_start),
        )
        for index, (row_start, col_start) in enumerate(starts)
    ]


def synthetic_fallback() -> Tuple[TensorRef, np.ndarray, float, str]:
    rng = np.random.default_rng(20260716)
    w = rng.choice(
        np.array([-1, 0, 1], dtype=np.int8),
        size=(256, 512),
        p=(0.25, 0.5, 0.25),
    )
    w[:, 64] = w[:, 3]
    w[:, 129] = -w[:, 11]
    ref = TensorRef(
        layer_index=-1,
        projection="synthetic",
        key="synthetic",
        file_path=Path("synthetic"),
        model_id="deterministic_synthetic_fallback",
        shape=w.shape,
        dtype="int8",
        source_kind="deterministic_synthetic_fallback",
    )
    return ref, w, 1.0, "synthetic"


def finite_or_inf_z(real: float, mean: float, std: float) -> float:
    if std > 0.0:
        return (real - mean) / std
    if real == mean:
        return 0.0
    return math.copysign(math.inf, real - mean)


def excess_reuse(real: float, mean: float) -> float:
    if mean != 0.0:
        return (real - mean) / mean
    return 0.0 if real == 0.0 else math.copysign(math.inf, real)


def summarize_null(
    real: Mapping[str, float | int],
    samples: Sequence[Mapping[str, float | int]],
) -> Dict[str, float | int]:
    metrics = (
        "candidate_union_pairs",
        "matched_pairs",
        "reuse_ratio",
        "nonzero_segment_reuse_ratio",
        "nonzero_weighted_reuse",
    )
    row: Dict[str, float | int] = {"shuffle_repeats": len(samples)}
    for metric in metrics:
        values = np.array([float(sample[metric]) for sample in samples], dtype=np.float64)
        mean = float(np.mean(values))
        std = float(np.std(values, ddof=1)) if len(values) > 1 else 0.0
        real_value = float(real[metric])
        prefix = metric.removesuffix("_pairs")
        row[f"real_{prefix}"] = real_value
        row[f"shuffle_mean_{prefix}"] = mean
        row[f"shuffle_std_{prefix}"] = std
        row[f"shuffle_min_{prefix}"] = float(np.min(values))
        row[f"shuffle_max_{prefix}"] = float(np.max(values))
        row[f"excess_{prefix}"] = excess_reuse(real_value, mean)
        row[f"z_{prefix}"] = finite_or_inf_z(real_value, mean, std)
    return row


def identity_fields(
    ref: TensorRef,
    crop: CropSpec,
    crop_matrix: np.ndarray,
) -> Dict[str, object]:
    return {
        "model_id": ref.model_id,
        "source_kind": ref.source_kind,
        "layer_index": ref.layer_index,
        "projection": ref.projection,
        "tensor_key": ref.key,
        "tensor_shape_m": ref.shape[0],
        "tensor_shape_n": ref.shape[1],
        "crop_id": crop.crop_id,
        "crop_row_start": crop.row_start,
        "crop_row_end": crop.row_end,
        "crop_col_start": crop.col_start,
        "crop_col_end": crop.col_end,
        "crop_shape_m": crop_matrix.shape[0],
        "crop_shape_n": crop_matrix.shape[1],
        "crop_seed": crop.seed,
        "crop_sha256_16": matrix_sha256_16(crop_matrix),
        "representative_crop": True,
        "special_pair_selection": False,
    }


def run_analysis(
    args: argparse.Namespace,
) -> Tuple[
    List[Dict[str, object]],
    List[Dict[str, object]],
    List[Dict[str, object]],
    Dict[str, object],
]:
    refs = discover_tensors(args.model_roots, args.layer_indices, args.projections)
    fallback_used = False
    synthetic_payload: Tuple[TensorRef, np.ndarray, float, str] | None = None
    if not refs:
        if not args.allow_synthetic_fallback:
            raise RuntimeError("No requested BitNet tensors found; synthetic fallback is disabled")
        fallback_used = True
        synthetic_payload = synthetic_fallback()
        refs = [synthetic_payload[0]]
    if args.max_tensors is not None:
        refs = refs[: args.max_tensors]

    entropy_rows: List[Dict[str, object]] = []
    shuffle_rows: List[Dict[str, object]] = []
    crop_rows: List[Dict[str, object]] = []
    failures: List[Dict[str, object]] = []

    for ref_index, ref in enumerate(refs):
        started = time.time()
        try:
            if synthetic_payload is not None and ref.source_kind == "deterministic_synthetic_fallback":
                _, w, scale, ternary_rule = synthetic_payload
            else:
                w, scale, ternary_rule = load_tensor(ref)
        except Exception as exc:
            failures.append({"tensor": ref.name, "stage": "load_tensor", "error": repr(exc)})
            if not args.continue_on_error:
                raise
            continue

        unique_values = set(int(value) for value in np.unique(w))
        if not unique_values.issubset({-1, 0, 1}):
            raise ValueError(f"{ref.name} contains non-ternary values: {sorted(unique_values)}")
        full_distribution = entropy_metrics(w)
        full_weight_sha = matrix_sha256_16(w)
        specs = representative_crops(
            w.shape,
            args.crop_count,
            args.crop_rows,
            args.crop_cols,
            args.seed,
            ref.name,
        )
        for crop in specs:
            crop_matrix = np.ascontiguousarray(
                w[crop.row_start : crop.row_end, crop.col_start : crop.col_end],
                dtype=np.int8,
            )
            crop_distribution = entropy_metrics(crop_matrix)
            identity = identity_fields(ref, crop, crop_matrix)
            crop_rows.append(
                {
                    **identity,
                    "full_weight_sha256_16": full_weight_sha,
                    "ternary_rule": ternary_rule,
                    "ternary_scale": scale,
                    **{f"full_{key}": value for key, value in full_distribution.items()},
                    **{f"crop_{key}": value for key, value in crop_distribution.items()},
                }
            )
            real_by_tile: Dict[int, Dict[str, float | int]] = {}
            for tile_m in args.tile_m_list:
                real = analyze_matrix(crop_matrix, tile_m, crop_distribution)
                real_by_tile[int(tile_m)] = real
                entropy_rows.append(
                    {
                        **identity,
                        "tile_m": int(tile_m),
                        "ternary_rule": ternary_rule,
                        "ternary_scale": scale,
                        **{f"full_{key}": value for key, value in full_distribution.items()},
                        **{f"crop_{key}": value for key, value in crop_distribution.items()},
                        **real,
                    }
                )

            for null_name, null_fn in NULL_MODELS.items():
                expected_counts = legacy.counts_of_ternary(crop_matrix)
                samples_by_tile: Dict[int, List[Dict[str, float | int]]] = {
                    int(tile_m): [] for tile_m in args.tile_m_list
                }
                for repeat in range(args.shuffle_repeats):
                    rng = np.random.default_rng(
                        stable_seed(crop.seed, null_name, repeat)
                    )
                    shuffled = null_fn(crop_matrix, rng)
                    if legacy.counts_of_ternary(shuffled) != expected_counts:
                        raise AssertionError(f"{null_name} failed global trit-count preservation")
                    shuffled_distribution = entropy_metrics(shuffled)
                    for tile_m in args.tile_m_list:
                        samples_by_tile[int(tile_m)].append(
                            analyze_matrix(shuffled, tile_m, shuffled_distribution)
                        )
                for tile_m in args.tile_m_list:
                    real = real_by_tile[int(tile_m)]
                    shuffle_rows.append(
                        {
                            **identity,
                            "tile_m": int(tile_m),
                            "null_model": null_name,
                            **summarize_null(real, samples_by_tile[int(tile_m)]),
                        }
                    )
        elapsed = time.time() - started
        print(
            f"[{ref_index + 1}/{len(refs)}] {ref.name} "
            f"shape={w.shape} crops={len(specs)} elapsed_s={elapsed:.2f}",
            flush=True,
        )

    metadata = {
        "generated_at": time.strftime("%Y-%m-%d %H:%M:%S"),
        "argv": public_argv(sys.argv, args.model_roots),
        "model_roots_count": len(args.model_roots),
        "requested_layer_indices": list(args.layer_indices),
        "requested_projections": list(args.projections),
        "tile_m_list": list(args.tile_m_list),
        "crop_count": args.crop_count,
        "crop_rows": args.crop_rows,
        "crop_cols": args.crop_cols,
        "shuffle_repeats": args.shuffle_repeats,
        "null_models": list(NULL_MODELS),
        "seed": args.seed,
        "tensor_count": len(refs),
        "entropy_row_count": len(entropy_rows),
        "shuffle_row_count": len(shuffle_rows),
        "fallback_used": fallback_used,
        "failures": failures,
    }
    return entropy_rows, shuffle_rows, crop_rows, metadata


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser()
    parser.add_argument("--repo-root", type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument("--model-roots", nargs="+", required=True)
    parser.add_argument("--layer-indices", nargs="+", type=int, default=list(DEFAULT_LAYER_INDICES))
    parser.add_argument("--projections", nargs="+", choices=PROJECTIONS, default=list(PROJECTIONS))
    parser.add_argument("--tile-m-list", nargs="+", type=int, default=list(DEFAULT_TILE_M))
    parser.add_argument("--crop-count", type=int, default=2)
    parser.add_argument("--crop-rows", type=int, default=256)
    parser.add_argument("--crop-cols", type=int, default=512)
    parser.add_argument("--shuffle-repeats", type=int, default=8)
    parser.add_argument("--seed", type=int, default=20260716)
    parser.add_argument("--max-tensors", type=int)
    parser.add_argument("--allow-synthetic-fallback", action="store_true")
    parser.add_argument(
        "--continue-on-error",
        action=argparse.BooleanOptionalAction,
        default=True,
    )
    return parser


def main() -> int:
    parser = build_parser()
    args = parser.parse_args()
    if args.crop_count <= 0 or args.crop_rows <= 0 or args.crop_cols <= 0:
        parser.error("crop count and dimensions must be positive")
    if args.shuffle_repeats <= 0:
        parser.error("shuffle-repeats must be positive")
    if any(tile_m <= 0 for tile_m in args.tile_m_list):
        parser.error("tile sizes must be positive")

    entropy_rows, shuffle_rows, crop_rows, metadata = run_analysis(args)
    repo_root = args.repo_root.resolve()
    results_dir = repo_root / "results"
    write_csv(results_dir / "entropy_reuse_analysis.csv", entropy_rows)
    write_csv(results_dir / "shuffle_null_analysis.csv", shuffle_rows)
    write_csv(results_dir / "representative_crops.csv", crop_rows)
    (results_dir / "entropy_reuse_run_metadata.json").write_text(
        json.dumps(metadata, indent=2, ensure_ascii=False),
        encoding="utf-8",
    )
    print(f"ENTROPY_ROWS={len(entropy_rows)}")
    print(f"SHUFFLE_ROWS={len(shuffle_rows)}")
    print(f"FALLBACK_USED={metadata['fallback_used']}")
    return 0 if entropy_rows and shuffle_rows and not metadata["failures"] else 2


if __name__ == "__main__":
    raise SystemExit(main())
