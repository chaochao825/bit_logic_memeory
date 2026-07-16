#!/usr/bin/env python3
"""Cost-aware exact COPY/NEG and binary signed-CSE analysis for ternary weights."""

from __future__ import annotations

import argparse
import csv
import hashlib
import json
import math
import re
import sys
import time
from dataclasses import asdict, dataclass
from itertools import combinations
from pathlib import Path
from typing import Dict, Iterable, List, Mapping, Sequence, Tuple

import numpy as np

try:
    import networkx as nx
except Exception as exc:  # pragma: no cover
    nx = None
    NETWORKX_IMPORT_ERROR = repr(exc)
else:
    NETWORKX_IMPORT_ERROR = ""

if __package__:
    from . import run_entropy_reuse_analysis as entropy
    from . import run_minimal_pair_fusion as legacy
else:
    import run_entropy_reuse_analysis as entropy
    import run_minimal_pair_fusion as legacy


@dataclass(frozen=True)
class CostConfig:
    x_width: int = 8
    acc_width: int = 32
    lambda_depth: float = 0.25
    lambda_distance: float = 0.10
    lambda_fanout: float = 0.25
    max_fanout: int = 16
    max_column_distance: int = 64
    min_cse_usage: int = 2


@dataclass(frozen=True)
class HardwareCrop:
    model_id: str
    layer_index: int
    projection: str
    tensor_key: str
    crop_id: str
    parent_row_start: int
    parent_col_start: int
    row_start: int
    row_end: int
    col_start: int
    col_end: int
    parent_crop_sha256_16: str

    @property
    def case_id(self) -> str:
        return (
            f"layer{self.layer_index}_{self.projection}_{self.crop_id}"
            f"_r{self.row_start}_{self.row_end}"
            f"_c{self.col_start}_{self.col_end}"
        )


def sanitize_id(text: str) -> str:
    return re.sub(r"[^0-9A-Za-z_]+", "_", text)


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


def write_json(path: Path, obj: object) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(obj, indent=2, ensure_ascii=False), encoding="utf-8")


def mapping_hash(mapping: Mapping[str, object]) -> str:
    canonical = dict(mapping)
    canonical.pop("mapping_sha256_16", None)
    payload = json.dumps(canonical, sort_keys=True, separators=(",", ":")).encode("utf-8")
    return hashlib.sha256(payload).hexdigest()[:16]


def score_expression(
    usage_count: int,
    column_distance: int,
    cost: CostConfig,
) -> Dict[str, float]:
    gross_fa = float(usage_count * cost.acc_width)
    create_fa = float(cost.x_width + 1)
    depth_penalty = float(cost.lambda_depth * cost.acc_width)
    routing_penalty = float(cost.lambda_distance * column_distance)
    fanout_penalty = float(cost.lambda_fanout * max(0, usage_count - 1))
    gain = gross_fa - create_fa - depth_penalty - routing_penalty - fanout_penalty
    return {
        "gross_removed_fa_eq": gross_fa,
        "create_fa_eq": create_fa,
        "depth_penalty_fa_eq": depth_penalty,
        "routing_penalty_fa_eq": routing_penalty,
        "fanout_penalty_fa_eq": fanout_penalty,
        "estimated_gain_fa_eq": gain,
    }


def _segment_key(segment: np.ndarray) -> bytes:
    return np.ascontiguousarray(segment, dtype=np.int8).tobytes()


def cost_aware_copyneg_mapping(
    w: np.ndarray,
    tile_m: int,
    cost: CostConfig,
) -> Dict[str, object]:
    """Use general maximum-weight matching over each tile's exact signed graph."""
    if nx is None:
        raise RuntimeError(
            "networkx is required for exact maximum-weight matching: "
            f"{NETWORKX_IMPORT_ERROR}"
        )
    m, n = w.shape
    tiles: List[Dict[str, object]] = []
    candidate_edges = 0
    selected_gain = 0.0
    for row_start in range(0, m, tile_m):
        row_end = min(row_start + tile_m, m)
        tile = w[row_start:row_end, :]
        buckets: Dict[bytes, List[int]] = {}
        for col in range(n):
            buckets.setdefault(_segment_key(tile[:, col]), []).append(col)

        seen: set[bytes] = set()
        graph = nx.Graph()
        edge_meta: Dict[Tuple[int, int], Dict[str, object]] = {}
        for key in sorted(buckets):
            if key in seen:
                continue
            segment = np.frombuffer(key, dtype=np.int8)
            neg_key = _segment_key(-segment)
            class_cols = sorted(buckets[key] + ([] if neg_key == key else buckets.get(neg_key, [])))
            seen.add(key)
            seen.add(neg_key)
            usage_count = int(np.count_nonzero(segment))
            if usage_count == 0:
                continue
            for col_i, col_j in combinations(class_cols, 2):
                distance = abs(col_j - col_i)
                if cost.max_column_distance > 0 and distance > cost.max_column_distance:
                    continue
                relation = (
                    "COPY"
                    if np.array_equal(tile[:, col_i], tile[:, col_j])
                    else "NEG"
                )
                if relation == "NEG" and not np.array_equal(tile[:, col_i], -tile[:, col_j]):
                    raise AssertionError("signed class contained a non COPY/NEG edge")
                score = score_expression(usage_count, distance, cost)
                if score["estimated_gain_fa_eq"] <= 0.0:
                    continue
                candidate_edges += 1
                graph.add_edge(col_i, col_j, weight=score["estimated_gain_fa_eq"])
                edge_meta[(min(col_i, col_j), max(col_i, col_j))] = {
                    "base_col": int(col_i),
                    "target_col": int(col_j),
                    "op": relation,
                    "usage_count": usage_count,
                    "column_distance": distance,
                    **score,
                }

        matching = nx.algorithms.matching.max_weight_matching(
            graph,
            maxcardinality=False,
            weight="weight",
        )
        pairs: List[Dict[str, object]] = []
        used_cols: set[int] = set()
        for raw_i, raw_j in matching:
            col_i, col_j = sorted((int(raw_i), int(raw_j)))
            meta = dict(edge_meta[(col_i, col_j)])
            pairs.append(meta)
            used_cols.update((col_i, col_j))
            selected_gain += float(meta["estimated_gain_fa_eq"])
        pairs.sort(key=lambda pair: (int(pair["base_col"]), int(pair["target_col"])))
        tiles.append(
            {
                "row_start": int(row_start),
                "row_end": int(row_end),
                "pairs": pairs,
                "unmatched_cols": [col for col in range(n) if col not in used_cols],
            }
        )
    mapping: Dict[str, object] = {
        "method": "cost_aware_exact_copyneg",
        "shape": [int(m), int(n)],
        "tile_m": int(tile_m),
        "cost_config": asdict(cost),
        "candidate_edge_count": int(candidate_edges),
        "selected_estimated_gain_fa_eq": float(selected_gain),
        "tiles": tiles,
    }
    mapping["mapping_sha256_16"] = mapping_hash(mapping)
    return mapping


def _compact_rows(rows: np.ndarray, limit: int) -> np.ndarray:
    rows = np.sort(rows.astype(np.int64, copy=False))
    if limit <= 0 or rows.size <= limit:
        return rows
    best_start = 0
    best_span = int(rows[limit - 1] - rows[0])
    for start in range(1, rows.size - limit + 1):
        span = int(rows[start + limit - 1] - rows[start])
        if span < best_span:
            best_span = span
            best_start = start
    return rows[best_start : best_start + limit]


def signed_cse_mapping(
    w: np.ndarray,
    tile_m: int,
    cost: CostConfig,
) -> Dict[str, object]:
    """Greedy exact binary signed CSE with row/column conflict constraints."""
    m, n = w.shape
    consumed = np.zeros((m, n), dtype=bool)
    expressions: List[Dict[str, object]] = []
    candidate_count = 0
    rejected_conflict = 0
    rejected_nonpositive = 0

    for row_start in range(0, m, tile_m):
        row_end = min(row_start + tile_m, m)
        tile = w[row_start:row_end, :]
        candidates: List[Dict[str, object]] = []
        for col_i in range(n - 1):
            wi = tile[:, col_i]
            for col_j in range(col_i + 1, n):
                distance = col_j - col_i
                if cost.max_column_distance > 0 and distance > cost.max_column_distance:
                    break
                wj = tile[:, col_j]
                plus_rows = np.flatnonzero((wi != 0) & (wi == wj))
                minus_rows = np.flatnonzero((wi != 0) & (wi == -wj))
                for op, local_rows in (("ADD", plus_rows), ("SUB", minus_rows)):
                    if local_rows.size < cost.min_cse_usage:
                        continue
                    local_rows = _compact_rows(local_rows, cost.max_fanout)
                    score = score_expression(int(local_rows.size), distance, cost)
                    if score["estimated_gain_fa_eq"] <= 0.0:
                        continue
                    candidate_count += 1
                    candidates.append(
                        {
                            "col_i": int(col_i),
                            "col_j": int(col_j),
                            "op": op,
                            "local_rows": local_rows,
                            "initial_gain": float(score["estimated_gain_fa_eq"]),
                            "column_distance": int(distance),
                        }
                    )

        candidates.sort(
            key=lambda candidate: (
                -float(candidate["initial_gain"]),
                -len(candidate["local_rows"]),
                int(candidate["column_distance"]),
                int(candidate["col_i"]),
                int(candidate["col_j"]),
                str(candidate["op"]),
            )
        )
        for candidate in candidates:
            col_i = int(candidate["col_i"])
            col_j = int(candidate["col_j"])
            local_rows = np.asarray(candidate["local_rows"], dtype=np.int64)
            global_rows = local_rows + row_start
            available = global_rows[
                (~consumed[global_rows, col_i]) & (~consumed[global_rows, col_j])
            ]
            if available.size < cost.min_cse_usage:
                rejected_conflict += 1
                continue
            available = _compact_rows(available, cost.max_fanout)
            score = score_expression(
                int(available.size),
                int(candidate["column_distance"]),
                cost,
            )
            if score["estimated_gain_fa_eq"] <= 0.0:
                rejected_nonpositive += 1
                continue
            consumer_rows = []
            for row in available.tolist():
                sign = int(w[row, col_i])
                if sign not in (-1, 1):
                    raise AssertionError("CSE consumer sign must be nonzero ternary")
                expected_j = sign if candidate["op"] == "ADD" else -sign
                if int(w[row, col_j]) != expected_j:
                    raise AssertionError("CSE candidate does not match source weights")
                consumed[row, col_i] = True
                consumed[row, col_j] = True
                consumer_rows.append({"row": int(row), "sign": sign})
            expressions.append(
                {
                    "id": len(expressions),
                    "row_tile_start": int(row_start),
                    "row_tile_end": int(row_end),
                    "col_i": col_i,
                    "col_j": col_j,
                    "op": candidate["op"],
                    "column_distance": int(candidate["column_distance"]),
                    "consumers": consumer_rows,
                    "fanout": len(consumer_rows),
                    **score,
                }
            )

    mapping: Dict[str, object] = {
        "method": "binary_signed_cse_exact",
        "shape": [int(m), int(n)],
        "tile_m": int(tile_m),
        "cost_config": asdict(cost),
        "candidate_count": int(candidate_count),
        "selected_expression_count": len(expressions),
        "rejected_conflict_count": int(rejected_conflict),
        "rejected_nonpositive_count": int(rejected_nonpositive),
        "direct_fallback": "all nonzero weights not consumed by an expression",
        "expressions": expressions,
    }
    mapping["mapping_sha256_16"] = mapping_hash(mapping)
    return mapping


def pair_consumed_mask(w: np.ndarray, mapping: Mapping[str, object]) -> np.ndarray:
    consumed = np.zeros_like(w, dtype=bool)
    for tile in mapping["tiles"]:
        row_start = int(tile["row_start"])
        row_end = int(tile["row_end"])
        for pair in tile["pairs"]:
            base_col = int(pair["base_col"])
            target_col = int(pair["target_col"])
            active = w[row_start:row_end, base_col] != 0
            rows = np.flatnonzero(active) + row_start
            consumed[rows, base_col] = True
            consumed[rows, target_col] = True
    return consumed


def cse_consumed_mask(w: np.ndarray, mapping: Mapping[str, object]) -> np.ndarray:
    consumed = np.zeros_like(w, dtype=bool)
    for expression in mapping["expressions"]:
        col_i = int(expression["col_i"])
        col_j = int(expression["col_j"])
        for consumer in expression["consumers"]:
            row = int(consumer["row"])
            if consumed[row, col_i] or consumed[row, col_j]:
                raise AssertionError("a row/input term is consumed by multiple CSE nodes")
            consumed[row, col_i] = True
            consumed[row, col_j] = True
    return consumed


def reconstruct_pair(w: np.ndarray, mapping: Mapping[str, object]) -> np.ndarray:
    recon = w.copy()
    for tile in mapping["tiles"]:
        row_start = int(tile["row_start"])
        row_end = int(tile["row_end"])
        for pair in tile["pairs"]:
            base_col = int(pair["base_col"])
            target_col = int(pair["target_col"])
            expected = w[row_start:row_end, base_col]
            if pair["op"] == "NEG":
                expected = -expected
            recon[row_start:row_end, target_col] = expected
    return recon


def reconstruct_cse(w: np.ndarray, mapping: Mapping[str, object]) -> np.ndarray:
    consumed = cse_consumed_mask(w, mapping)
    recon = np.where(consumed, 0, w).astype(np.int8)
    for expression in mapping["expressions"]:
        col_i = int(expression["col_i"])
        col_j = int(expression["col_j"])
        for consumer in expression["consumers"]:
            row = int(consumer["row"])
            sign = int(consumer["sign"])
            recon[row, col_i] += sign
            recon[row, col_j] += sign if expression["op"] == "ADD" else -sign
    return recon


def eval_pair(
    w: np.ndarray,
    mapping: Mapping[str, object],
    x: np.ndarray,
) -> np.ndarray:
    x64 = x.astype(np.int64)
    y = np.zeros(w.shape[0], dtype=np.int64)
    for tile in mapping["tiles"]:
        row_start = int(tile["row_start"])
        row_end = int(tile["row_end"])
        used_cols: set[int] = set()
        for pair in tile["pairs"]:
            base_col = int(pair["base_col"])
            target_col = int(pair["target_col"])
            used_cols.update((base_col, target_col))
            z = (
                x64[base_col] + x64[target_col]
                if pair["op"] == "COPY"
                else x64[base_col] - x64[target_col]
            )
            y[row_start:row_end] += w[row_start:row_end, base_col].astype(np.int64) * z
        unmatched = [col for col in range(w.shape[1]) if col not in used_cols]
        if unmatched:
            y[row_start:row_end] += (
                w[row_start:row_end, unmatched].astype(np.int64) @ x64[unmatched]
            )
    return y


def eval_cse(
    w: np.ndarray,
    mapping: Mapping[str, object],
    x: np.ndarray,
) -> np.ndarray:
    x64 = x.astype(np.int64)
    consumed = cse_consumed_mask(w, mapping)
    y = np.zeros(w.shape[0], dtype=np.int64)
    for row in range(w.shape[0]):
        direct_cols = np.flatnonzero((w[row, :] != 0) & (~consumed[row, :]))
        if direct_cols.size:
            y[row] += int(
                w[row, direct_cols].astype(np.int64) @ x64[direct_cols]
            )
    for expression in mapping["expressions"]:
        col_i = int(expression["col_i"])
        col_j = int(expression["col_j"])
        z = (
            x64[col_i] + x64[col_j]
            if expression["op"] == "ADD"
            else x64[col_i] - x64[col_j]
        )
        for consumer in expression["consumers"]:
            y[int(consumer["row"])] += int(consumer["sign"]) * z
    return y


def _tree_depth(term_count: int) -> int:
    return int(math.ceil(math.log2(term_count))) if term_count > 1 else 0


def direct_metrics(w: np.ndarray, cost: CostConfig) -> Dict[str, float | int]:
    row_terms = np.count_nonzero(w, axis=1)
    row_adders = np.maximum(row_terms - 1, 0)
    return {
        "direct_nonzero_terms": int(np.sum(row_terms)),
        "direct_tree_adders": int(np.sum(row_adders)),
        "direct_fa_eq": int(np.sum(row_adders) * cost.acc_width),
        "direct_max_depth": max((_tree_depth(int(value)) for value in row_terms), default=0),
    }


def optimized_metrics(
    w: np.ndarray,
    mapping: Mapping[str, object],
    method: str,
    cost: CostConfig,
) -> Dict[str, float | int]:
    direct = direct_metrics(w, cost)
    if method == "copyneg":
        consumed = pair_consumed_mask(w, mapping)
        expression_fanouts = [
            int(pair["usage_count"])
            for tile in mapping["tiles"]
            for pair in tile["pairs"]
        ]
        distances = [
            int(pair["column_distance"])
            for tile in mapping["tiles"]
            for pair in tile["pairs"]
        ]
        estimated_gain = sum(
            float(pair["estimated_gain_fa_eq"])
            for tile in mapping["tiles"]
            for pair in tile["pairs"]
        )
    elif method == "signed_cse":
        consumed = cse_consumed_mask(w, mapping)
        expression_fanouts = [
            int(expression["fanout"]) for expression in mapping["expressions"]
        ]
        distances = [
            int(expression["column_distance"]) for expression in mapping["expressions"]
        ]
        estimated_gain = sum(
            float(expression["estimated_gain_fa_eq"])
            for expression in mapping["expressions"]
        )
    else:
        raise ValueError(f"unknown optimized method {method}")

    consumers_per_row = np.count_nonzero(consumed, axis=1) // 2
    direct_terms_per_row = np.count_nonzero(w, axis=1)
    optimized_terms_per_row = direct_terms_per_row - consumers_per_row
    row_tree_adders = np.maximum(optimized_terms_per_row - 1, 0)
    expression_count = len(expression_fanouts)
    consumer_count = int(np.sum(consumers_per_row))
    expression_fa = expression_count * (cost.x_width + 1)
    row_tree_fa = int(np.sum(row_tree_adders) * cost.acc_width)
    total_fa = expression_fa + row_tree_fa
    max_depth = 0
    for row, term_count in enumerate(optimized_terms_per_row.tolist()):
        depth = _tree_depth(int(term_count))
        if consumers_per_row[row] > 0:
            depth += 1
        max_depth = max(max_depth, depth)
    routing_proxy = sum(
        distance * fanout for distance, fanout in zip(distances, expression_fanouts)
    )
    return {
        **direct,
        "selected_expression_count": expression_count,
        "expression_consumer_count": consumer_count,
        "gross_eliminated_row_adders": consumer_count,
        "net_eliminated_adders": int(
            direct["direct_tree_adders"]
            - int(np.sum(row_tree_adders))
            - expression_count
        ),
        "optimized_row_tree_adders": int(np.sum(row_tree_adders)),
        "expression_fa_eq": int(expression_fa),
        "optimized_row_tree_fa_eq": int(row_tree_fa),
        "optimized_total_fa_eq": int(total_fa),
        "fa_eq_reduction": (
            1.0 - total_fa / float(direct["direct_fa_eq"])
            if direct["direct_fa_eq"]
            else 0.0
        ),
        "optimized_max_depth": int(max_depth),
        "max_expression_fanout": max(expression_fanouts, default=0),
        "mean_expression_fanout": (
            float(np.mean(expression_fanouts)) if expression_fanouts else 0.0
        ),
        "max_column_distance": max(distances, default=0),
        "mean_column_distance": float(np.mean(distances)) if distances else 0.0,
        "routing_distance_fanout_proxy": int(routing_proxy),
        "selected_estimated_gain_fa_eq": float(estimated_gain),
        "cost_model_note": "FA-equivalent structural proxy, not synthesis PPA",
    }


def validation_vectors(n: int, seed: int) -> List[Tuple[str, np.ndarray]]:
    vectors = legacy.test_vectors(n, seed=seed)
    rng = np.random.default_rng(seed + 1)
    for index in range(16):
        vectors.append(
            (
                f"random_int8_extra_{index}",
                rng.integers(-128, 128, size=n, dtype=np.int64),
            )
        )
    for index in range(4):
        vectors.append(
            (
                f"random_int16_extra_{index}",
                rng.integers(-32768, 32768, size=n, dtype=np.int64),
            )
        )
    return vectors


def load_crop_manifest(
    path: Path,
    hardware_rows: int,
    hardware_cols: int,
    selected_layers: set[int],
    selected_projections: set[str],
) -> List[HardwareCrop]:
    crops: List[HardwareCrop] = []
    seen: set[Tuple[int, str, str]] = set()
    with path.open(newline="", encoding="utf-8") as handle:
        for row in csv.DictReader(handle):
            layer_index = int(row["layer_index"])
            projection = row["projection"]
            crop_id = row["crop_id"]
            key = (layer_index, projection, crop_id)
            if (
                key in seen
                or layer_index not in selected_layers
                or projection not in selected_projections
            ):
                continue
            seen.add(key)
            parent_row_start = int(row["crop_row_start"])
            parent_row_end = int(row["crop_row_end"])
            parent_col_start = int(row["crop_col_start"])
            parent_col_end = int(row["crop_col_end"])
            row_end = min(parent_row_start + hardware_rows, parent_row_end)
            col_end = min(parent_col_start + hardware_cols, parent_col_end)
            crops.append(
                HardwareCrop(
                    model_id=row["model_id"],
                    layer_index=layer_index,
                    projection=projection,
                    tensor_key=row["tensor_key"],
                    crop_id=crop_id,
                    parent_row_start=parent_row_start,
                    parent_col_start=parent_col_start,
                    row_start=parent_row_start,
                    row_end=row_end,
                    col_start=parent_col_start,
                    col_end=col_end,
                    parent_crop_sha256_16=row["crop_sha256_16"],
                )
            )
    return crops


def build_fallback_manifest(
    refs: Sequence[entropy.TensorRef],
    crop_count: int,
    hardware_rows: int,
    hardware_cols: int,
    seed: int,
) -> List[HardwareCrop]:
    crops: List[HardwareCrop] = []
    for ref in refs:
        specs = entropy.representative_crops(
            ref.shape,
            crop_count,
            hardware_rows,
            hardware_cols,
            seed,
            ref.name,
        )
        for spec in specs:
            crops.append(
                HardwareCrop(
                    model_id=ref.model_id,
                    layer_index=ref.layer_index,
                    projection=ref.projection,
                    tensor_key=ref.key,
                    crop_id=spec.crop_id,
                    parent_row_start=spec.row_start,
                    parent_col_start=spec.col_start,
                    row_start=spec.row_start,
                    row_end=spec.row_end,
                    col_start=spec.col_start,
                    col_end=spec.col_end,
                    parent_crop_sha256_16="not_available",
                )
            )
    return crops


def identity_row(
    crop: HardwareCrop,
    w_sub: np.ndarray,
    tile_m: int,
) -> Dict[str, object]:
    return {
        "model_id": crop.model_id,
        "layer_index": crop.layer_index,
        "projection": crop.projection,
        "tensor_key": crop.tensor_key,
        "case_id": crop.case_id,
        "crop_id": crop.crop_id,
        "row_start": crop.row_start,
        "row_end": crop.row_end,
        "col_start": crop.col_start,
        "col_end": crop.col_end,
        "shape_m": w_sub.shape[0],
        "shape_n": w_sub.shape[1],
        "tile_m": tile_m,
        "effective_tile_m": min(tile_m, w_sub.shape[0]),
        "weight_sha256_16": entropy.matrix_sha256_16(w_sub),
        "parent_crop_sha256_16": crop.parent_crop_sha256_16,
        "representative_crop": True,
        "special_pair_selection": False,
    }


def run(args: argparse.Namespace) -> Tuple[List[Dict[str, object]], List[Dict[str, object]], Dict[str, object]]:
    selected_layers = set(args.layer_indices)
    selected_projections = set(args.projections)
    refs = entropy.discover_tensors(
        args.model_roots,
        args.layer_indices,
        args.projections,
    )
    if not refs:
        raise RuntimeError("No requested real BitNet tensors found")
    refs_by_key = {ref.key: ref for ref in refs}
    manifest_path = args.crop_manifest
    if manifest_path.exists():
        crops = load_crop_manifest(
            manifest_path,
            args.hardware_rows,
            args.hardware_cols,
            selected_layers,
            selected_projections,
        )
        manifest_source = entropy.public_path(manifest_path, args.repo_root)
    else:
        crops = build_fallback_manifest(
            refs,
            args.crop_count,
            args.hardware_rows,
            args.hardware_cols,
            args.seed,
        )
        manifest_source = "generated_deterministically"
    if args.max_cases is not None:
        crops = crops[: args.max_cases]

    cost = CostConfig(
        x_width=args.x_width,
        acc_width=args.acc_width,
        lambda_depth=args.lambda_depth,
        lambda_distance=args.lambda_distance,
        lambda_fanout=args.lambda_fanout,
        max_fanout=args.max_fanout,
        max_column_distance=args.max_column_distance,
        min_cse_usage=args.min_cse_usage,
    )
    results_dir = args.repo_root / "results"
    mapping_dir = args.repo_root / "mapping" / "signed_cse"
    analysis_rows: List[Dict[str, object]] = []
    equivalence_rows: List[Dict[str, object]] = []
    failures: List[Dict[str, object]] = []

    crops_by_key: Dict[str, List[HardwareCrop]] = {}
    for crop in crops:
        crops_by_key.setdefault(crop.tensor_key, []).append(crop)

    case_index = 0
    for tensor_key, tensor_crops in crops_by_key.items():
        ref = refs_by_key.get(tensor_key)
        if ref is None:
            failures.append(
                {
                    "tensor_key": tensor_key,
                    "stage": "manifest_lookup",
                    "error": "tensor not discovered in selected checkpoint",
                }
            )
            continue
        w, _, _ = entropy.load_tensor(ref)
        for crop in tensor_crops:
            case_index += 1
            started = time.time()
            w_sub = np.ascontiguousarray(
                w[crop.row_start : crop.row_end, crop.col_start : crop.col_end],
                dtype=np.int8,
            )
            for tile_m in args.tile_m_list:
                identity = identity_row(crop, w_sub, int(tile_m))
                pair_mapping = cost_aware_copyneg_mapping(w_sub, int(tile_m), cost)
                cse_mapping = signed_cse_mapping(w_sub, int(tile_m), cost)
                for method_name, mapping in (
                    ("copyneg", pair_mapping),
                    ("signed_cse", cse_mapping),
                ):
                    mapping.update(
                        {
                            "case": identity,
                            "weight_sha256_16": identity["weight_sha256_16"],
                        }
                    )
                    mapping["mapping_sha256_16"] = mapping_hash(mapping)
                    map_path = (
                        mapping_dir
                        / f"{sanitize_id(crop.case_id)}_tile{tile_m}_{method_name}.json"
                    )
                    write_json(map_path, mapping)
                    metrics = optimized_metrics(w_sub, mapping, method_name, cost)
                    analysis_rows.append(
                        {
                            **identity,
                            "method": method_name,
                            "mapping_file": str(map_path.relative_to(args.repo_root)),
                            "mapping_sha256_16": mapping["mapping_sha256_16"],
                            **metrics,
                        }
                    )

                    recon = (
                        reconstruct_pair(w_sub, mapping)
                        if method_name == "copyneg"
                        else reconstruct_cse(w_sub, mapping)
                    )
                    recon_pass = bool(np.array_equal(recon, w_sub))
                    vectors = validation_vectors(
                        w_sub.shape[1],
                        entropy.stable_seed(args.seed, crop.case_id, tile_m, method_name),
                    )
                    for vector_name, x in vectors:
                        expected = w_sub.astype(np.int64) @ x.astype(np.int64)
                        actual = (
                            eval_pair(w_sub, mapping, x)
                            if method_name == "copyneg"
                            else eval_cse(w_sub, mapping, x)
                        )
                        passed = bool(recon_pass and np.array_equal(expected, actual))
                        mismatch_row = -1
                        expected_value = ""
                        actual_value = ""
                        if not passed and not np.array_equal(expected, actual):
                            mismatch_row = int(np.flatnonzero(expected != actual)[0])
                            expected_value = int(expected[mismatch_row])
                            actual_value = int(actual[mismatch_row])
                        equivalence_rows.append(
                            {
                                **identity,
                                "method": method_name,
                                "vector": vector_name,
                                "pass": passed,
                                "weight_reconstruction_pass": recon_pass,
                                "mismatch_row": mismatch_row,
                                "expected": expected_value,
                                "actual": actual_value,
                                "mapping_sha256_16": mapping["mapping_sha256_16"],
                            }
                        )

                direct = direct_metrics(w_sub, cost)
                analysis_rows.append(
                    {
                        **identity,
                        "method": "direct",
                        "mapping_file": "",
                        "mapping_sha256_16": "",
                        **direct,
                        "selected_expression_count": 0,
                        "expression_consumer_count": 0,
                        "gross_eliminated_row_adders": 0,
                        "net_eliminated_adders": 0,
                        "optimized_row_tree_adders": direct["direct_tree_adders"],
                        "expression_fa_eq": 0,
                        "optimized_row_tree_fa_eq": direct["direct_fa_eq"],
                        "optimized_total_fa_eq": direct["direct_fa_eq"],
                        "fa_eq_reduction": 0.0,
                        "optimized_max_depth": direct["direct_max_depth"],
                        "max_expression_fanout": 0,
                        "mean_expression_fanout": 0.0,
                        "max_column_distance": 0,
                        "mean_column_distance": 0.0,
                        "routing_distance_fanout_proxy": 0,
                        "selected_estimated_gain_fa_eq": 0.0,
                        "cost_model_note": "FA-equivalent structural proxy, not synthesis PPA",
                    }
                )
            print(
                f"[{case_index}/{len(crops)}] {crop.case_id} "
                f"shape={w_sub.shape} elapsed_s={time.time() - started:.2f}",
                flush=True,
            )

    metadata = {
        "generated_at": time.strftime("%Y-%m-%d %H:%M:%S"),
        "argv": entropy.public_argv(sys.argv, args.model_roots),
        "manifest_source": manifest_source,
        "cost_config": asdict(cost),
        "case_count": len(crops),
        "analysis_row_count": len(analysis_rows),
        "equivalence_row_count": len(equivalence_rows),
        "all_equivalence_pass": bool(
            equivalence_rows and all(bool(row["pass"]) for row in equivalence_rows)
        ),
        "fallback_used": False,
        "failures": failures,
    }
    write_csv(results_dir / "signed_cse_analysis.csv", analysis_rows)
    write_csv(results_dir / "signed_cse_equivalence.csv", equivalence_rows)
    write_json(results_dir / "signed_cse_run_metadata.json", metadata)
    return analysis_rows, equivalence_rows, metadata


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser()
    parser.add_argument("--repo-root", type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument("--model-roots", nargs="+", required=True)
    parser.add_argument(
        "--crop-manifest",
        type=Path,
        default=Path("results/representative_crops.csv"),
    )
    parser.add_argument(
        "--layer-indices",
        nargs="+",
        type=int,
        default=list(entropy.DEFAULT_LAYER_INDICES),
    )
    parser.add_argument(
        "--projections",
        nargs="+",
        choices=entropy.PROJECTIONS,
        default=list(entropy.PROJECTIONS),
    )
    parser.add_argument("--tile-m-list", nargs="+", type=int, default=[8, 16, 32])
    parser.add_argument("--crop-count", type=int, default=2)
    parser.add_argument("--hardware-rows", type=int, default=32)
    parser.add_argument("--hardware-cols", type=int, default=128)
    parser.add_argument("--x-width", type=int, default=8)
    parser.add_argument("--acc-width", type=int, default=32)
    parser.add_argument("--lambda-depth", type=float, default=0.25)
    parser.add_argument("--lambda-distance", type=float, default=0.10)
    parser.add_argument("--lambda-fanout", type=float, default=0.25)
    parser.add_argument("--max-fanout", type=int, default=16)
    parser.add_argument("--max-column-distance", type=int, default=64)
    parser.add_argument("--min-cse-usage", type=int, default=2)
    parser.add_argument("--seed", type=int, default=20260716)
    parser.add_argument("--max-cases", type=int)
    return parser


def main() -> int:
    parser = build_parser()
    args = parser.parse_args()
    args.repo_root = args.repo_root.resolve()
    if not args.crop_manifest.is_absolute():
        args.crop_manifest = args.repo_root / args.crop_manifest
    if args.hardware_rows <= 0 or args.hardware_cols <= 0:
        parser.error("hardware crop dimensions must be positive")
    if args.x_width <= 0 or args.acc_width <= args.x_width:
        parser.error("require 0 < x_width < acc_width")
    if args.min_cse_usage < 2:
        parser.error("min-cse-usage must be at least 2")
    if any(tile_m <= 0 for tile_m in args.tile_m_list):
        parser.error("tile sizes must be positive")
    _, _, metadata = run(args)
    print(f"SIGNED_CSE_CASES={metadata['case_count']}")
    print(f"EQUIVALENCE_PASS={metadata['all_equivalence_pass']}")
    return 0 if metadata["all_equivalence_pass"] and not metadata["failures"] else 2


if __name__ == "__main__":
    raise SystemExit(main())
