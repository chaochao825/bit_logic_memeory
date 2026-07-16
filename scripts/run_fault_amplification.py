#!/usr/bin/env python3
"""Analyze single-node additive fault amplification in fixed ternary DAGs."""

from __future__ import annotations

import argparse
import csv
import json
import math
import time
from pathlib import Path
from typing import Dict, Iterable, List, Mapping, Sequence, Tuple

import numpy as np

if __package__:
    from . import generate_signed_cse_rtl as rtlgen
    from . import run_entropy_reuse_analysis as entropy
    from . import run_signed_cse as cse
else:
    import generate_signed_cse_rtl as rtlgen
    import run_entropy_reuse_analysis as entropy
    import run_signed_cse as cse


def write_csv(path: Path, rows: Sequence[Mapping[str, object]]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    fieldnames: List[str] = []
    seen: set[str] = set()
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


def percentile(values: Sequence[float], quantile: float) -> float:
    if not values:
        return 0.0
    return float(np.quantile(np.asarray(values, dtype=np.float64), quantile))


def summarize_nodes(
    *,
    identity: Mapping[str, object],
    method: str,
    node_type: str,
    fanouts: Sequence[int],
    signal_energy: float,
    fault_magnitude: int,
) -> Dict[str, object]:
    amplification = [float(fanout * fault_magnitude * fault_magnitude) for fanout in fanouts]
    normalized = [
        value / signal_energy if signal_energy > 0.0 else math.inf
        for value in amplification
    ]
    return {
        **identity,
        "method": method,
        "node_type": node_type,
        "fault_model": "single_node_additive_error",
        "fault_magnitude_lsb": fault_magnitude,
        "node_count": len(fanouts),
        "signal_energy_mean_l2_sq": signal_energy,
        "mean_fanout": float(np.mean(fanouts)) if fanouts else 0.0,
        "median_fanout": float(np.median(fanouts)) if fanouts else 0.0,
        "max_fanout": max(fanouts, default=0),
        "mean_affected_outputs": float(np.mean(fanouts)) if fanouts else 0.0,
        "max_affected_outputs": max(fanouts, default=0),
        "mean_A_g": float(np.mean(amplification)) if amplification else 0.0,
        "median_A_g": float(np.median(amplification)) if amplification else 0.0,
        "p95_A_g": percentile(amplification, 0.95),
        "max_A_g": max(amplification, default=0.0),
        "mean_R_out": float(np.mean(normalized)) if normalized else 0.0,
        "p95_R_out": percentile(normalized, 0.95),
        "max_R_out": max(normalized, default=0.0),
        "amplification_vs_single_output": (
            float(np.mean(amplification)) / float(fault_magnitude * fault_magnitude)
            if amplification
            else 0.0
        ),
        "analysis_note": (
            "A_g is exact for an additive error at the named arithmetic node; "
            "R_out uses real-weight outputs over deterministic int8 activations"
        ),
    }


def row_term_counts(
    w: np.ndarray,
    consumed: np.ndarray | None,
) -> np.ndarray:
    if consumed is None:
        return np.count_nonzero(w, axis=1)
    direct = np.count_nonzero((w != 0) & (~consumed), axis=1)
    fused = np.count_nonzero(consumed, axis=1) // 2
    return direct + fused


def tree_node_fanouts(term_counts: Iterable[int]) -> List[int]:
    return [
        1
        for term_count in term_counts
        for _ in range(max(0, int(term_count) - 1))
    ]


def direct_term_fanouts(w: np.ndarray) -> List[int]:
    return [1] * int(np.count_nonzero(w))


def fallback_term_fanouts(w: np.ndarray, consumed: np.ndarray) -> List[int]:
    return [1] * int(np.count_nonzero((w != 0) & (~consumed)))


def pair_expression_fanouts(
    w: np.ndarray,
    mapping: Mapping[str, object],
) -> List[int]:
    fanouts = []
    for tile in mapping["tiles"]:
        row_start = int(tile["row_start"])
        row_end = int(tile["row_end"])
        for pair in tile["pairs"]:
            base_col = int(pair["base_col"])
            fanouts.append(
                int(np.count_nonzero(w[row_start:row_end, base_col]))
            )
    return fanouts


def cse_expression_fanouts(mapping: Mapping[str, object]) -> List[int]:
    return [len(expression["consumers"]) for expression in mapping["expressions"]]


def signal_energy(
    w: np.ndarray,
    vectors: Sequence[Tuple[str, np.ndarray]],
) -> float:
    energies = []
    for _, vector in vectors:
        y = w.astype(np.int64) @ vector.astype(np.int64)
        energies.append(float(np.dot(y.astype(np.float64), y.astype(np.float64))))
    return float(np.mean(energies)) if energies else 0.0


def inject_pair_expression_fault(
    w: np.ndarray,
    mapping: Mapping[str, object],
    x: np.ndarray,
    expression_index: int,
    error: int,
) -> np.ndarray:
    x64 = x.astype(np.int64)
    y = np.zeros(w.shape[0], dtype=np.int64)
    current = 0
    for tile in mapping["tiles"]:
        row_start = int(tile["row_start"])
        row_end = int(tile["row_end"])
        used_cols: set[int] = set()
        for pair in tile["pairs"]:
            base_col = int(pair["base_col"])
            target_col = int(pair["target_col"])
            used_cols.update((base_col, target_col))
            z = (
                int(x64[base_col] + x64[target_col])
                if pair["op"] == "COPY"
                else int(x64[base_col] - x64[target_col])
            )
            if current == expression_index:
                z += error
            y[row_start:row_end] += (
                w[row_start:row_end, base_col].astype(np.int64) * z
            )
            current += 1
        unmatched = [col for col in range(w.shape[1]) if col not in used_cols]
        if unmatched:
            y[row_start:row_end] += (
                w[row_start:row_end, unmatched].astype(np.int64) @ x64[unmatched]
            )
    return y


def inject_cse_expression_fault(
    w: np.ndarray,
    mapping: Mapping[str, object],
    x: np.ndarray,
    expression_index: int,
    error: int,
) -> np.ndarray:
    x64 = x.astype(np.int64)
    consumed = cse.cse_consumed_mask(w, mapping)
    y = np.zeros(w.shape[0], dtype=np.int64)
    for row in range(w.shape[0]):
        direct_cols = np.flatnonzero((w[row, :] != 0) & (~consumed[row, :]))
        if direct_cols.size:
            y[row] = int(w[row, direct_cols].astype(np.int64) @ x64[direct_cols])
    for expression in mapping["expressions"]:
        col_i = int(expression["col_i"])
        col_j = int(expression["col_j"])
        z = (
            int(x64[col_i] + x64[col_j])
            if expression["op"] == "ADD"
            else int(x64[col_i] - x64[col_j])
        )
        if int(expression["id"]) == expression_index:
            z += error
        for consumer in expression["consumers"]:
            y[int(consumer["row"])] += int(consumer["sign"]) * z
    return y


def sampled_indices(length: int, limit: int) -> List[int]:
    if length <= 0 or limit <= 0:
        return []
    if length <= limit:
        return list(range(length))
    return sorted(
        {
            int(round(value))
            for value in np.linspace(0, length - 1, num=limit)
        }
    )


def validate_expression_faults(
    *,
    identity: Mapping[str, object],
    w: np.ndarray,
    mapping: Mapping[str, object],
    method: str,
    vectors: Sequence[Tuple[str, np.ndarray]],
    fault_values: Sequence[int],
    sample_limit: int,
) -> List[Dict[str, object]]:
    if method == "copyneg":
        fanouts = pair_expression_fanouts(w, mapping)
        injector = inject_pair_expression_fault
        evaluator = cse.eval_pair
    elif method == "signed_cse":
        fanouts = cse_expression_fanouts(mapping)
        injector = inject_cse_expression_fault
        evaluator = cse.eval_cse
    else:
        raise ValueError(f"unsupported expression fault method {method}")
    rows: List[Dict[str, object]] = []
    vector_subset = list(vectors[: min(4, len(vectors))])
    for expression_index in sampled_indices(len(fanouts), sample_limit):
        for vector_name, vector in vector_subset:
            expected = evaluator(w, mapping, vector)
            for error in fault_values:
                faulty = injector(
                    w,
                    mapping,
                    vector,
                    expression_index,
                    error,
                )
                delta = faulty.astype(np.int64) - expected.astype(np.int64)
                measured = int(np.dot(delta, delta))
                analytic = int(fanouts[expression_index] * error * error)
                rows.append(
                    {
                        **identity,
                        "method": method,
                        "node_type": (
                            "activation_pre_adder"
                            if method == "copyneg"
                            else "shared_cse_node"
                        ),
                        "expression_index": expression_index,
                        "vector": vector_name,
                        "fault_magnitude_lsb": error,
                        "fanout": fanouts[expression_index],
                        "analytic_delta_l2_sq": analytic,
                        "measured_delta_l2_sq": measured,
                        "pass": measured == analytic,
                    }
                )
    return rows


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--repo-root",
        type=Path,
        default=Path(__file__).resolve().parents[1],
    )
    parser.add_argument("--model-roots", nargs="+", required=True)
    parser.add_argument(
        "--crop-manifest",
        type=Path,
        default=Path("results/representative_crops.csv"),
    )
    parser.add_argument("--layer-crop", nargs="+", default=["0:crop00", "20:crop01"])
    parser.add_argument(
        "--projections",
        nargs="+",
        choices=entropy.PROJECTIONS,
        default=list(entropy.PROJECTIONS),
    )
    parser.add_argument("--tile-m-list", nargs="+", type=int, default=[8, 16, 32])
    parser.add_argument("--hardware-rows", type=int, default=16)
    parser.add_argument("--hardware-cols", type=int, default=64)
    parser.add_argument("--x-width", type=int, default=8)
    parser.add_argument("--acc-width", type=int, default=32)
    parser.add_argument("--max-fanout", type=int, default=16)
    parser.add_argument("--max-column-distance", type=int, default=64)
    parser.add_argument("--min-cse-usage", type=int, default=2)
    parser.add_argument("--seed", type=int, default=20260716)
    parser.add_argument("--fault-magnitude", type=int, default=1)
    parser.add_argument("--validation-sample-limit", type=int, default=8)
    args = parser.parse_args()

    repo_root = args.repo_root.resolve()
    manifest_path = args.crop_manifest
    if not manifest_path.is_absolute():
        manifest_path = repo_root / manifest_path
    layer_crop_specs = rtlgen.parse_layer_crop_specs(args.layer_crop)
    crops = rtlgen.select_crops(
        manifest_path,
        layer_crop_specs,
        args.projections,
        args.hardware_rows,
        args.hardware_cols,
    )
    refs = entropy.discover_tensors(
        args.model_roots,
        list(layer_crop_specs),
        args.projections,
    )
    refs_by_key = {ref.key: ref for ref in refs}
    cost = cse.CostConfig(
        x_width=args.x_width,
        acc_width=args.acc_width,
        max_fanout=args.max_fanout,
        max_column_distance=args.max_column_distance,
        min_cse_usage=args.min_cse_usage,
    )
    analysis_rows: List[Dict[str, object]] = []
    validation_rows: List[Dict[str, object]] = []

    for case_index, crop in enumerate(crops):
        ref = refs_by_key[crop.tensor_key]
        full_weight, _, _ = entropy.load_tensor(ref)
        w = np.ascontiguousarray(
            full_weight[crop.row_start : crop.row_end, crop.col_start : crop.col_end],
            dtype=np.int8,
        )
        weight_hash = entropy.matrix_sha256_16(w)
        for tile_m in args.tile_m_list:
            identity = {
                "selection_rule": ",".join(args.layer_crop),
                "case_index": case_index,
                "model_id": crop.model_id,
                "layer_index": crop.layer_index,
                "projection": crop.projection,
                "crop_id": crop.crop_id,
                "case_id": crop.case_id,
                "tile_m": tile_m,
                "shape_m": w.shape[0],
                "shape_n": w.shape[1],
                "weight_sha256_16": weight_hash,
                "representative_crop": True,
                "special_pair_selection": False,
            }
            pair_mapping = cse.cost_aware_copyneg_mapping(w, tile_m, cost)
            cse_mapping = cse.signed_cse_mapping(w, tile_m, cost)
            vectors = rtlgen.rtl_vectors(
                w.shape[1],
                entropy.stable_seed(args.seed, crop.case_id, tile_m, "fault"),
            )
            energy = signal_energy(w, vectors)

            direct_counts = row_term_counts(w, None)
            analysis_rows.extend(
                [
                    summarize_nodes(
                        identity=identity,
                        method="direct",
                        node_type="ordinary_nonshared_term",
                        fanouts=direct_term_fanouts(w),
                        signal_energy=energy,
                        fault_magnitude=args.fault_magnitude,
                    ),
                    summarize_nodes(
                        identity=identity,
                        method="direct",
                        node_type="adder_tree_node",
                        fanouts=tree_node_fanouts(direct_counts),
                        signal_energy=energy,
                        fault_magnitude=args.fault_magnitude,
                    ),
                ]
            )

            pair_consumed = cse.pair_consumed_mask(w, pair_mapping)
            pair_counts = row_term_counts(w, pair_consumed)
            analysis_rows.extend(
                [
                    summarize_nodes(
                        identity=identity,
                        method="copyneg",
                        node_type="activation_pre_adder",
                        fanouts=pair_expression_fanouts(w, pair_mapping),
                        signal_energy=energy,
                        fault_magnitude=args.fault_magnitude,
                    ),
                    summarize_nodes(
                        identity=identity,
                        method="copyneg",
                        node_type="ordinary_nonshared_term",
                        fanouts=fallback_term_fanouts(w, pair_consumed),
                        signal_energy=energy,
                        fault_magnitude=args.fault_magnitude,
                    ),
                    summarize_nodes(
                        identity=identity,
                        method="copyneg",
                        node_type="adder_tree_node",
                        fanouts=tree_node_fanouts(pair_counts),
                        signal_energy=energy,
                        fault_magnitude=args.fault_magnitude,
                    ),
                ]
            )

            cse_consumed = cse.cse_consumed_mask(w, cse_mapping)
            cse_counts = row_term_counts(w, cse_consumed)
            analysis_rows.extend(
                [
                    summarize_nodes(
                        identity=identity,
                        method="signed_cse",
                        node_type="shared_cse_node",
                        fanouts=cse_expression_fanouts(cse_mapping),
                        signal_energy=energy,
                        fault_magnitude=args.fault_magnitude,
                    ),
                    summarize_nodes(
                        identity=identity,
                        method="signed_cse",
                        node_type="ordinary_nonshared_term",
                        fanouts=fallback_term_fanouts(w, cse_consumed),
                        signal_energy=energy,
                        fault_magnitude=args.fault_magnitude,
                    ),
                    summarize_nodes(
                        identity=identity,
                        method="signed_cse",
                        node_type="adder_tree_node",
                        fanouts=tree_node_fanouts(cse_counts),
                        signal_energy=energy,
                        fault_magnitude=args.fault_magnitude,
                    ),
                ]
            )
            validation_rows.extend(
                validate_expression_faults(
                    identity=identity,
                    w=w,
                    mapping=pair_mapping,
                    method="copyneg",
                    vectors=vectors,
                    fault_values=[-1, 1, 3],
                    sample_limit=args.validation_sample_limit,
                )
            )
            validation_rows.extend(
                validate_expression_faults(
                    identity=identity,
                    w=w,
                    mapping=cse_mapping,
                    method="signed_cse",
                    vectors=vectors,
                    fault_values=[-1, 1, 3],
                    sample_limit=args.validation_sample_limit,
                )
            )

    write_csv(repo_root / "results" / "fault_amplification.csv", analysis_rows)
    write_csv(
        repo_root / "results" / "fault_injection_validation.csv",
        validation_rows,
    )
    validation_pass = all(bool(row["pass"]) for row in validation_rows)
    shared_rows = [
        row
        for row in analysis_rows
        if row["node_type"] in {"activation_pre_adder", "shared_cse_node"}
        and int(row["node_count"]) > 0
    ]
    cse_shared = [
        row for row in shared_rows if row["node_type"] == "shared_cse_node"
    ]
    max_shared = max(
        (float(row["max_A_g"]) for row in shared_rows),
        default=0.0,
    )
    mean_cse = (
        float(np.mean([float(row["mean_A_g"]) for row in cse_shared]))
        if cse_shared
        else 0.0
    )
    max_rout = max(
        (float(row["max_R_out"]) for row in shared_rows),
        default=0.0,
    )
    write_json(
        repo_root / "results" / "fault_analysis_metadata.json",
        {
            "generated_at": time.strftime("%Y-%m-%d %H:%M:%S"),
            "selection_rule": args.layer_crop,
            "case_count": len(crops),
            "tile_m_list": args.tile_m_list,
            "fault_model": "single_node_additive_error",
            "fault_magnitude_lsb": args.fault_magnitude,
            "analysis_row_count": len(analysis_rows),
            "validation_row_count": len(validation_rows),
            "validation_pass": validation_pass,
            "max_shared_A_g": max_shared,
            "mean_signed_cse_A_g_across_case_tile_rows": mean_cse,
            "max_shared_R_out": max_rout,
        },
    )
    (repo_root / "docs" / "FAULT_ANALYSIS.md").write_text(
        f"""# Shared-Node Fault Amplification

## Fault Model

The experiment injects one additive arithmetic error `e_g` at exactly one
node output while leaving every other node unchanged. The default error is one
least-significant arithmetic unit. For a node whose value is consumed by `F`
output rows with coefficient `+1` or `-1`,

```text
A_g = ||dy / de_g||_2^2 = F
R_out = E[||y_fault - y||_2^2] / E[||y||_2^2]
      = F * e_g^2 / E[||y||_2^2]
```

This is an arithmetic-node fault model, not a transistor reliability or FIT
model. It isolates common-mode propagation from signal-bit significance.

## Coverage

- Representative real BitNet crops: {len(crops)}
- Tile sizes: {", ".join(str(value) for value in args.tile_m_list)}
- Node classes:
  - COPYNEG activation pre-adder
  - Signed CSE shared expression
  - row adder-tree node
  - ordinary non-shared term
- Numerical injection rows: {len(validation_rows)}
- Numerical injection validation: {"PASS" if validation_pass else "FAIL"}

## Results

- Maximum shared-node amplification `A_g`: {max_shared:.6g}
- Mean Signed CSE shared-node `A_g` across case/tile summaries: {mean_cse:.6g}
- Maximum normalized shared-node `R_out`: {max_rout:.6e}
- The configured mapping bounds expression fanout at
  `{args.max_fanout}`, so common-mode amplification is explicitly bounded but
  is greater than the single-output value of `1` whenever a node is shared.

## Interpretation

Signed CSE converts independent arithmetic terms into common-mode fault
domains. A unit fault in an ordinary term or row-tree node affects one output;
a unit fault in a shared node affects every consumer row. The normalized output
error remains small for the tested activation energy, but the relative
amplification is exactly the fanout. Therefore any area/timing benefit must be
judged together with fanout, physical duplication, and fault-containment
requirements.

Detailed results are in `results/fault_amplification.csv`; sampled numerical
injections are in `results/fault_injection_validation.csv`.
""",
        encoding="utf-8",
    )
    print(f"FAULT_ANALYSIS_ROWS={len(analysis_rows)}")
    print(f"FAULT_VALIDATION_ROWS={len(validation_rows)}")
    print(f"FAULT_VALIDATION={'PASS' if validation_pass else 'FAIL'}")
    print(f"MAX_SHARED_A_G={max_shared}")
    return 0 if validation_pass else 1


if __name__ == "__main__":
    raise SystemExit(main())
