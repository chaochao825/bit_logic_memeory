#!/usr/bin/env python3
"""Scan non-overlapping hardware windows without claiming synthesis PPA."""

from __future__ import annotations

import argparse
import csv
import json
from pathlib import Path
from typing import Mapping, Sequence

import numpy as np

if __package__:
    from . import generate_hierarchical_vq_rtl as rtlgen
    from . import hierarchical_vq
    from . import hierarchical_vq_experiment
    from . import vq_core
    from . import vq_experiment
else:
    import generate_hierarchical_vq_rtl as rtlgen
    import hierarchical_vq
    import hierarchical_vq_experiment
    import vq_core
    import vq_experiment


def parse_case(value: str) -> tuple[str, Path, Path]:
    parts = value.split("=", 2)
    if len(parts) != 3 or not all(parts):
        raise argparse.ArgumentTypeError(
            "case must be PROJECTION=HYBRID_ARTIFACT=WEIGHT_ARTIFACT"
        )
    return parts[0], Path(parts[1]), Path(parts[2])


def head_routing_features(
    plan: hierarchical_vq.HardwiredHybridPlan,
) -> tuple[int, int, int, float]:
    routes: dict[tuple[int, int, int], list[int]] = {}
    rows, groups = plan.route_kind.shape
    for row in range(rows):
        for group in range(groups):
            kind = int(plan.route_kind[row, group])
            if kind == hierarchical_vq.ROUTE_FALLBACK:
                continue
            cluster = (
                -1
                if kind == hierarchical_vq.ROUTE_GLOBAL
                else int(plan.group_clusters[group])
            )
            key = (kind, cluster, int(plan.route_index[row, group]))
            routes.setdefault(key, []).append(row)
    fanouts = [len(values) for values in routes.values()]
    routing_distance = 0.0
    for row_ids in routes.values():
        median = float(np.median(np.asarray(row_ids, dtype=np.float64)))
        routing_distance += sum(abs(float(row) - median) for row in row_ids)
    return (
        len(fanouts),
        max(fanouts, default=0),
        sum(value * value for value in fanouts),
        routing_distance,
    )


def scan_window(
    blocks: np.ndarray,
    plan: hierarchical_vq.HardwiredHybridPlan,
    *,
    row_start: int,
    group_start: int,
    rows: int,
    groups: int,
) -> dict[str, object]:
    row_end = row_start + rows
    group_end = group_start + groups
    original = blocks[row_start:row_end, group_start:group_end].copy()
    compact = rtlgen.compact_plan_for_crop(
        plan,
        blocks,
        rows=rows,
        groups=groups,
        row_start=row_start,
        group_start=group_start,
    )
    reconstructed = hierarchical_vq.reconstruct_hybrid_blocks(
        original, compact
    )
    residual = original.astype(np.int16) - reconstructed.astype(np.int16)
    proxy = hierarchical_vq.hybrid_gate_proxy(original, compact)
    head_count, max_fanout, fanout_square_sum, routing_distance = (
        head_routing_features(compact)
    )
    direct_terms = int(proxy["direct_nonzero_terms"])
    approximate_terms = int(proxy["hybrid_proxy_terms"])
    residual_terms = int(np.count_nonzero(residual))
    exact_proxy_terms = approximate_terms + residual_terms
    mismatch_count = int(np.count_nonzero(original != reconstructed))
    weight_count = int(original.size)
    return {
        "row_start": row_start,
        "group_start": group_start,
        "rows": rows,
        "groups": groups,
        "vector_dim": original.shape[2],
        "weight_count": weight_count,
        "direct_nonzero_terms": direct_terms,
        "approximate_proxy_terms": approximate_terms,
        "residual_nonzero_coefficients": residual_terms,
        "exact_proxy_terms": exact_proxy_terms,
        "approximate_term_reduction": (
            1.0 - approximate_terms / direct_terms if direct_terms else 0.0
        ),
        "exact_proxy_term_reduction": (
            1.0 - exact_proxy_terms / direct_terms if direct_terms else 0.0
        ),
        "hardwired_blocks": int(
            np.count_nonzero(
                compact.route_kind != hierarchical_vq.ROUTE_FALLBACK
            )
        ),
        "hardwired_fraction": float(
            np.mean(compact.route_kind != hierarchical_vq.ROUTE_FALLBACK)
        ),
        "head_count": head_count,
        "max_head_fanout": max_fanout,
        "head_fanout_square_sum": fanout_square_sum,
        "routing_row_distance": routing_distance,
        "zero_output_rows": int(np.count_nonzero(np.all(original == 0, axis=(1, 2)))),
        "approximate_mismatch_count": mismatch_count,
        "approximate_ternary_accuracy": 1.0 - mismatch_count / weight_count,
        "exact_reconstruction_pass": bool(
            np.array_equal(
                reconstructed.astype(np.int16) + residual,
                original,
            )
        ),
        "cost_scope": "structural_proxy_not_synthesis_ppa",
    }


def aggregate(rows: Sequence[Mapping[str, object]]) -> dict[str, object]:
    hardwired = np.asarray([row["hardwired_fraction"] for row in rows], dtype=float)
    exact_reduction = np.asarray(
        [row["exact_proxy_term_reduction"] for row in rows], dtype=float
    )
    zero_rows = np.asarray([row["zero_output_rows"] for row in rows], dtype=int)
    return {
        "window_count": len(rows),
        "mean_hardwired_fraction": float(hardwired.mean()),
        "median_hardwired_fraction": float(np.median(hardwired)),
        "max_hardwired_fraction": float(hardwired.max()),
        "windows_with_any_reuse_fraction": float(np.mean(hardwired > 0.0)),
        "windows_exact_proxy_positive_fraction": float(
            np.mean(exact_reduction > 0.0)
        ),
        "mean_exact_proxy_term_reduction": float(exact_reduction.mean()),
        "median_exact_proxy_term_reduction": float(np.median(exact_reduction)),
        "max_exact_proxy_term_reduction": float(exact_reduction.max()),
        "windows_with_zero_output_rows_fraction": float(np.mean(zero_rows > 0)),
        "max_zero_output_rows": int(zero_rows.max()),
        "scope": "structural_proxy_not_synthesis_ppa",
    }


def write_csv(path: Path, rows: Sequence[Mapping[str, object]]) -> None:
    fields: list[str] = []
    seen = set()
    for row in rows:
        for field in row:
            if field not in seen:
                seen.add(field)
                fields.append(field)
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=fields)
        writer.writeheader()
        writer.writerows(rows)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--case", action="append", type=parse_case, required=True)
    parser.add_argument("--rows", type=int, default=16)
    parser.add_argument("--groups", type=int, default=8)
    parser.add_argument("--row-stride", type=int)
    parser.add_argument("--group-stride", type=int)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    row_stride = args.row_stride or args.rows
    group_stride = args.group_stride or args.groups
    if min(args.rows, args.groups, row_stride, group_stride) <= 0:
        parser.error("window and stride dimensions must be positive")

    all_rows: list[dict[str, object]] = []
    summary_rows: list[dict[str, object]] = []
    provenance = []
    for projection, artifact_path, weight_path in args.case:
        plan, metadata = hierarchical_vq_experiment.load_hybrid_artifact(
            artifact_path
        )
        weights, _, weight_metadata = vq_experiment.load_weight_artifact(weight_path)
        blocks, layout = vq_core.blockify_rows(
            weights, int(metadata["vector_dim"])
        )
        case_rows = []
        for row_start in range(0, layout.rows - args.rows + 1, row_stride):
            for group_start in range(
                0, layout.group_count - args.groups + 1, group_stride
            ):
                row = scan_window(
                    blocks,
                    plan,
                    row_start=row_start,
                    group_start=group_start,
                    rows=args.rows,
                    groups=args.groups,
                )
                row["projection"] = projection
                case_rows.append(row)
                all_rows.append(row)
        summary_rows.append({"projection": projection, **aggregate(case_rows)})
        provenance.append(
            {
                "projection": projection,
                "artifact": str(artifact_path),
                "weight_artifact": str(weight_path),
                "weight_region_sha256_16": weight_metadata["region_sha256_16"],
                "route_sha256_16": metadata["route_sha256_16"],
            }
        )
    args.output.mkdir(parents=True, exist_ok=True)
    write_csv(args.output / "window_scan.csv", all_rows)
    write_csv(args.output / "window_scan_summary.csv", summary_rows)
    (args.output / "window_scan_protocol.json").write_text(
        json.dumps(
            {
                "rows": args.rows,
                "groups": args.groups,
                "row_stride": row_stride,
                "group_stride": group_stride,
                "provenance": provenance,
                "claim_boundary": "structural proxy only; no PPA claim",
            },
            indent=2,
            sort_keys=True,
        )
        + "\n",
        encoding="utf-8",
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
