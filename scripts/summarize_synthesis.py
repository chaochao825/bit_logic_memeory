#!/usr/bin/env python3
"""Summarize fixed-ternary standard-cell synthesis and full-layer scale."""

from __future__ import annotations

import argparse
import csv
import json
import statistics
from pathlib import Path
from typing import Dict, List, Mapping, Sequence


METRICS = [
    "area_reduction_pct_vs_direct",
    "cell_reduction_pct_vs_direct",
    "delay_reduction_pct_vs_direct",
    "power_reduction_pct_vs_direct",
]


def read_csv(path: Path) -> List[Dict[str, str]]:
    if not path.exists():
        return []
    with path.open(newline="", encoding="utf-8") as handle:
        return list(csv.DictReader(handle))


def write_csv(path: Path, rows: Sequence[Mapping[str, object]]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    fields: List[str] = []
    seen: set[str] = set()
    for row in rows:
        for key in row:
            if key not in seen:
                seen.add(key)
                fields.append(key)
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=fields)
        writer.writeheader()
        writer.writerows(rows)


def numeric(rows: Sequence[Mapping[str, str]], key: str) -> List[float]:
    values: List[float] = []
    for row in rows:
        try:
            values.append(float(row[key]))
        except (KeyError, TypeError, ValueError):
            continue
    return values


def describe(values: Sequence[float]) -> Dict[str, float]:
    if not values:
        return {
            "mean": 0.0,
            "median": 0.0,
            "stdev": 0.0,
            "min": 0.0,
            "max": 0.0,
            "positive_rate": 0.0,
        }
    return {
        "mean": statistics.fmean(values),
        "median": statistics.median(values),
        "stdev": statistics.pstdev(values),
        "min": min(values),
        "max": max(values),
        "positive_rate": sum(value > 0.0 for value in values) / len(values),
    }


def aggregate_rows(rows: Sequence[Mapping[str, str]]) -> List[Dict[str, object]]:
    groups: Dict[tuple[int, str], List[Mapping[str, str]]] = {}
    for row in rows:
        if row.get("synth_status") != "PASS":
            continue
        groups.setdefault((int(row["tile_m"]), row["method"]), []).append(row)
    output: List[Dict[str, object]] = []
    for (tile_m, method), group in sorted(groups.items()):
        result: Dict[str, object] = {
            "tile_m": tile_m,
            "method": method,
            "case_count": len(group),
            "mean_total_cell_area": statistics.fmean(
                numeric(group, "total_cell_area")
            ),
            "mean_leaf_cell_count": statistics.fmean(
                numeric(group, "leaf_cell_count")
            ),
            "mean_critical_path_ns": statistics.fmean(
                numeric(group, "critical_path_ns")
            ),
            "mean_total_power_mw": statistics.fmean(
                numeric(group, "total_power_mw")
            ),
            "mean_logic_levels": statistics.fmean(
                numeric(group, "logic_levels")
            ),
            "mean_buffer_cell_count": statistics.fmean(
                numeric(group, "buffer_cell_count")
            ),
            "mean_inverter_cell_count": statistics.fmean(
                numeric(group, "inverter_cell_count")
            ),
        }
        for metric in METRICS:
            summary = describe(numeric(group, metric))
            for stat, value in summary.items():
                result[f"{stat}_{metric}"] = value
        output.append(result)
    return output


def exact_copyneg_collapse_count(rows: Sequence[Mapping[str, str]]) -> int:
    by_case: Dict[tuple[str, str], Dict[str, Mapping[str, str]]] = {}
    for row in rows:
        if row.get("synth_status") != "PASS":
            continue
        key = (row["case_index"], row["tile_m"])
        by_case.setdefault(key, {})[row["method"]] = row
    count = 0
    for methods in by_case.values():
        direct = methods.get("direct")
        copyneg = methods.get("copyneg")
        if not direct or not copyneg:
            continue
        keys = ("total_cell_area", "leaf_cell_count", "critical_path_ns")
        if all(direct[key] == copyneg[key] for key in keys):
            count += 1
    return count


def build_full_layer_estimate(
    probe_rows: Sequence[Mapping[str, str]],
    metadata: Mapping[str, object],
    aggregate: Sequence[Mapping[str, object]],
) -> List[Dict[str, object]]:
    probe = next(
        (
            row
            for row in probe_rows
            if row.get("synth_status") == "PASS" and row.get("method") == "direct"
        ),
        None,
    )
    if probe is None:
        return []
    tensor_m, tensor_n = [int(value) for value in metadata["tensor_shape"]]
    probe_m, probe_n = [int(value) for value in metadata["shape"]]
    scale = tensor_m / probe_m
    direct_area = float(probe["total_cell_area"]) * scale
    direct_cells = float(probe["leaf_cell_count"]) * scale
    direct_power = float(probe["total_power_mw"]) * scale
    rows: List[Dict[str, object]] = [
        {
            "model_id": metadata["model_id"],
            "tensor_key": metadata["tensor_key"],
            "method": "direct",
            "tensor_shape_m": tensor_m,
            "tensor_shape_n": tensor_n,
            "probe_shape_m": probe_m,
            "probe_shape_n": probe_n,
            "probe_total_cell_area": float(probe["total_cell_area"]),
            "probe_leaf_cell_count": int(float(probe["leaf_cell_count"])),
            "probe_critical_path_ns": float(probe["critical_path_ns"]),
            "probe_total_power_mw": float(probe["total_power_mw"]),
            "row_parallel_scale_factor": scale,
            "estimated_full_layer_cell_area": direct_area,
            "estimated_full_layer_cell_count": direct_cells,
            "estimated_full_layer_vectorless_power_mw": direct_power,
            "logic_only_delay_lower_bound_ns": float(probe["critical_path_ns"]),
            "estimate_kind": (
                "linear row replication for area/cells/power; full-width "
                "single-row synthesis for logic delay"
            ),
            "claim_boundary": (
                "not a full-layer synthesis; excludes full-layer routing, "
                "congestion, buffering, clocking, placement, and physical effects"
            ),
        }
    ]
    tile16_cse = next(
        (
            row
            for row in aggregate
            if int(row["tile_m"]) == 16 and row["method"] == "signed_cse"
        ),
        None,
    )
    if tile16_cse is not None:
        area_reduction = float(
            tile16_cse["mean_area_reduction_pct_vs_direct"]
        )
        cell_reduction = float(
            tile16_cse["mean_cell_reduction_pct_vs_direct"]
        )
        delay_reduction = float(
            tile16_cse["mean_delay_reduction_pct_vs_direct"]
        )
        power_reduction = float(
            tile16_cse["mean_power_reduction_pct_vs_direct"]
        )
        rows.append(
            {
                "model_id": metadata["model_id"],
                "tensor_key": metadata["tensor_key"],
                "method": "signed_cse_crop_delta_projection",
                "tensor_shape_m": tensor_m,
                "tensor_shape_n": tensor_n,
                "probe_shape_m": probe_m,
                "probe_shape_n": probe_n,
                "probe_total_cell_area": float(probe["total_cell_area"]),
                "probe_leaf_cell_count": int(float(probe["leaf_cell_count"])),
                "probe_critical_path_ns": float(probe["critical_path_ns"]),
                "probe_total_power_mw": float(probe["total_power_mw"]),
                "row_parallel_scale_factor": scale,
                "estimated_full_layer_cell_area": (
                    direct_area * (1.0 - area_reduction / 100.0)
                ),
                "estimated_full_layer_cell_count": (
                    direct_cells * (1.0 - cell_reduction / 100.0)
                ),
                "estimated_full_layer_vectorless_power_mw": (
                    direct_power * (1.0 - power_reduction / 100.0)
                ),
                "logic_only_delay_lower_bound_ns": (
                    float(probe["critical_path_ns"])
                    * (1.0 - delay_reduction / 100.0)
                ),
                "crop_mean_area_reduction_pct": area_reduction,
                "crop_mean_cell_reduction_pct": cell_reduction,
                "crop_mean_delay_reduction_pct": delay_reduction,
                "crop_mean_power_reduction_pct": power_reduction,
                "estimate_kind": (
                    "direct row replication with mean tile16 crop delta applied"
                ),
                "claim_boundary": (
                    "heuristic only; Signed CSE sharing and synthesis duplication "
                    "do not scale linearly from 16x64 crops"
                ),
            }
        )
    return rows


def markdown_table(aggregate: Sequence[Mapping[str, object]]) -> str:
    lines = [
        "| tile | method | cases | area delta | cell delta | delay delta | power delta |",
        "|---:|---|---:|---:|---:|---:|---:|",
    ]
    for row in aggregate:
        lines.append(
            "| {tile} | {method} | {cases} | {area:+.2f}% | {cells:+.2f}% | "
            "{delay:+.2f}% | {power:+.2f}% |".format(
                tile=int(row["tile_m"]),
                method=row["method"],
                cases=int(row["case_count"]),
                area=float(row["mean_area_reduction_pct_vs_direct"]),
                cells=float(row["mean_cell_reduction_pct_vs_direct"]),
                delay=float(row["mean_delay_reduction_pct_vs_direct"]),
                power=float(row["mean_power_reduction_pct_vs_direct"]),
            )
        )
    return "\n".join(lines)


def optimization_table(aggregate: Sequence[Mapping[str, object]]) -> str:
    lines = [
        "| tile | method | logic levels | buffers | inverters |",
        "|---:|---|---:|---:|---:|",
    ]
    for row in aggregate:
        lines.append(
            "| {tile} | {method} | {levels:.2f} | {buffers:.2f} | "
            "{inverters:.2f} |".format(
                tile=int(row["tile_m"]),
                method=row["method"],
                levels=float(row["mean_logic_levels"]),
                buffers=float(row["mean_buffer_cell_count"]),
                inverters=float(row["mean_inverter_cell_count"]),
            )
        )
    return "\n".join(lines)


def full_layer_table(rows: Sequence[Mapping[str, object]]) -> str:
    lines = [
        "| method | estimated area | estimated cells | vectorless power | "
        "logic delay basis |",
        "|---|---:|---:|---:|---:|",
    ]
    for row in rows:
        lines.append(
            "| {method} | {area:.3f} | {cells:.0f} | {power:.3f} mW | "
            "{delay:.3f} ns |".format(
                method=row["method"],
                area=float(row["estimated_full_layer_cell_area"]),
                cells=float(row["estimated_full_layer_cell_count"]),
                power=float(row["estimated_full_layer_vectorless_power_mw"]),
                delay=float(row["logic_only_delay_lower_bound_ns"]),
            )
        )
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--repo-root",
        type=Path,
        default=Path(__file__).resolve().parents[1],
    )
    parser.add_argument(
        "--synthesis",
        type=Path,
        default=Path("results/synthesis_comparison.csv"),
    )
    parser.add_argument(
        "--probe-synthesis",
        type=Path,
        default=Path("results/full_width_synthesis.csv"),
    )
    parser.add_argument(
        "--probe-metadata",
        type=Path,
        default=Path("results/full_width_probe_metadata.json"),
    )
    args = parser.parse_args()
    root = args.repo_root.resolve()

    def resolve(path: Path) -> Path:
        return path if path.is_absolute() else root / path

    rows = read_csv(resolve(args.synthesis))
    aggregate = aggregate_rows(rows)
    write_csv(root / "results" / "synthesis_summary.csv", aggregate)

    probe_rows = read_csv(resolve(args.probe_synthesis))
    metadata_path = resolve(args.probe_metadata)
    metadata = (
        json.loads(metadata_path.read_text(encoding="utf-8"))
        if metadata_path.exists()
        else {}
    )
    full_layer = (
        build_full_layer_estimate(probe_rows, metadata, aggregate)
        if metadata
        else []
    )
    write_csv(root / "results" / "full_layer_estimate.csv", full_layer)

    pass_rows = [row for row in rows if row.get("synth_status") == "PASS"]
    pruning_lanes = sum(
        int(float(row.get("intentional_pruned_input_lane_count", 0) or 0))
        for row in pass_rows
    )
    constant_output_lanes = sum(
        int(float(row.get("intentional_constant_output_lane_count", 0) or 0))
        for row in pass_rows
    )
    copyneg_collapses = exact_copyneg_collapse_count(rows)
    signed_cse_rows = [
        row
        for row in pass_rows
        if row.get("method") == "signed_cse"
    ]
    area_wins = sum(
        float(row["area_reduction_pct_vs_direct"]) > 0.0
        for row in signed_cse_rows
    )
    delay_wins = sum(
        float(row["delay_reduction_pct_vs_direct"]) > 0.0
        for row in signed_cse_rows
    )
    full_layer_text = "Full-width probe synthesis is pending."
    if full_layer:
        direct = full_layer[0]
        full_layer_text = (
            f"The real `1x{int(direct['tensor_shape_n'])}` q-projection row probe "
            f"mapped to area `{float(direct['probe_total_cell_area']):.3f}`, "
            f"`{int(direct['probe_leaf_cell_count'])}` cells, and a "
            f"`{float(direct['probe_critical_path_ns']):.3f} ns` critical path. "
            f"Linear replication across `{int(direct['tensor_shape_m'])}` output "
            f"rows gives `{float(direct['estimated_full_layer_cell_area']):.3f}` "
            "library area units as a first-order logic estimate. This is not a "
            "placed-and-routed full-layer result.\n\n"
            f"{full_layer_table(full_layer)}\n\n"
            "The Direct row uses measured full-input-width logic followed by "
            "linear row replication. The Signed CSE row additionally applies "
            "the mean tile-16 crop delta and is therefore a more speculative "
            "heuristic. Vectorless power does not include routed activity or "
            "physical effects."
        )
    report = f"""# Standard-Cell Synthesis Analysis

## Scope

- Real BitNet ternary weights, fixed representative crops.
- Direct, cost-aware exact COPYNEG, and binary Signed CSE use identical
  `XW=8`, `ACCW=32`, flat ports, and combinational latency.
- Synopsys Design Compiler, SCC28 library, TT 0.8 V / 25 C.
- `compile_ultra`, 5 ns virtual clock, zero I/O delay, no area cap.
- Power is DC vectorless low-effort estimation, not signoff power.

## Aggregate Results

{markdown_table(aggregate)}

Positive delta means an improvement relative to Direct.

Signed CSE has area wins in `{area_wins}/{len(signed_cse_rows)}` valid
case/tile points and delay wins in `{delay_wins}/{len(signed_cse_rows)}`.
Exact COPYNEG synthesized identically to Direct in `{copyneg_collapses}`
case/tile points. The health gate passed `{len(pass_rows)}/{len(rows)}` rows.
The runs exposed `{pruning_lanes}` intentionally unused activation lanes and
`{constant_output_lanes}` explicitly all-zero output lanes across method rows.
The former came from all-zero weight columns; the latter came from all-zero
weight rows. Both warning classes were accepted only after complete-lane and
generated-source checks.

## Full-Layer Scale

{full_layer_text}

## What The Synthesizer Optimized

{optimization_table(aggregate)}

1. Constant ternary coefficients were propagated into add/sub wiring; no
   runtime weight memory remained.
2. Zero terms and complete all-zero input columns were pruned. The latter
   produce `LINT-28` only when a stable flat interface keeps the unused lane;
   automation accepts this warning only for complete, source-unreferenced
   lanes.
3. Direct and COPYNEG become bit-for-bit equivalent synthesis points when the
   positive-gain matcher selects no pair.
4. The tool re-associated and mapped balanced arithmetic trees. Signed CSE can
   reduce logic depth while adding buffers, inverters, or duplicated logic, so
   the structural FA proxy does not imply area reduction.
5. No black boxes, sequential cells, runtime ROMs, or constraint violations
   are accepted as a passing result.

## Claim Boundary

These are pre-layout standard-cell synthesis results. They support statements
about mapped combinational cell area, cell count, and logic delay under one
library/constraint point. They do not establish routed area, timing closure,
IR drop, clock-tree cost, or measured silicon power.
"""
    (root / "docs" / "SYNTHESIS_ANALYSIS.md").write_text(
        report,
        encoding="utf-8",
    )
    print(f"SYNTHESIS_PASS_ROWS={len(pass_rows)}")
    print(f"SYNTHESIS_AGGREGATE_ROWS={len(aggregate)}")
    print(f"FULL_LAYER_ESTIMATE_ROWS={len(full_layer)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
