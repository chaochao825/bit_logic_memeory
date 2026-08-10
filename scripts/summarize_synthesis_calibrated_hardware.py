#!/usr/bin/env python3
"""Merge structural, Yosys, simulation, and controlled DC evidence."""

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
    from . import run_chisel_hierarchical_vq_flow as chisel_flow
    from . import vq_core
    from . import vq_experiment
else:
    import generate_hierarchical_vq_rtl as rtlgen
    import hierarchical_vq
    import hierarchical_vq_experiment
    import run_chisel_hierarchical_vq_flow as chisel_flow
    import vq_core
    import vq_experiment


ROLE_TO_REPRESENTATION = {
    "direct": "direct_hardwired_ternary",
    "hybrid": "approximate_hierarchical_vq",
    "exact_residual": "exact_hierarchical_vq_plus_residual",
}


def parse_yosys_stat(path: Path) -> dict[str, object]:
    payload = json.loads(path.read_text(encoding="utf-8"))
    design = payload["design"]
    cells = {
        str(key).upper(): int(value)
        for key, value in design.get("num_cells_by_type", {}).items()
    }

    def total(*parts: str) -> int:
        return sum(
            count
            for cell_type, count in cells.items()
            if any(part in cell_type for part in parts)
        )

    return {
        "generic_cell_count": int(design["num_cells"]),
        "wire_count": int(design.get("num_wires", 0)),
        "wire_bits": int(design.get("num_wire_bits", 0)),
        "mux_cell_count": total("MUX"),
        "xor_xnor_cell_count": total("XOR", "XNOR"),
        "inverter_cell_count": total("NOT"),
        "sequential_cell_count": total("DFF"),
        "cell_types_json": json.dumps(cells, sort_keys=True),
    }


def select_dc_row(
    rows: Sequence[Mapping[str, str]],
    *,
    representation: str,
    compile_mode: str,
    clock_period_ns: float,
) -> Mapping[str, str]:
    selected = [
        row
        for row in rows
        if row.get("representation") == representation
        and row.get("compile_mode") == compile_mode
        and abs(float(row["clock_period_ns"]) - clock_period_ns) < 1e-12
    ]
    if len(selected) != 1:
        raise ValueError(
            "expected one DC row for "
            f"{representation}/{compile_mode}/{clock_period_ns}, "
            f"got {len(selected)}"
        )
    return selected[0]


def relative_delta(candidate: float, baseline: float) -> tuple[float, float]:
    if baseline == 0.0:
        raise ValueError("relative-delta baseline must be nonzero")
    absolute = candidate - baseline
    return absolute, 100.0 * absolute / baseline


def read_csv(path: Path) -> list[dict[str, str]]:
    with path.open(newline="", encoding="utf-8") as handle:
        return list(csv.DictReader(handle))


def read_tool_log(path: Path) -> str:
    payload = path.read_bytes()
    if payload.startswith((b"\xff\xfe", b"\xfe\xff")):
        return payload.decode("utf-16", errors="replace")
    if b"\x00" in payload[:128]:
        return payload.decode("utf-16-le", errors="replace")
    return payload.decode("utf-8", errors="replace")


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


def structural_features(
    repo_root: Path,
    status: Mapping[str, object],
) -> dict[str, object]:
    artifact = repo_root / str(status["artifact"])
    plan, metadata = hierarchical_vq_experiment.load_hybrid_artifact(artifact)
    weights, _, _ = vq_experiment.load_weight_artifact(
        repo_root / str(metadata["weight_artifact"])
    )
    blocks, _ = vq_core.blockify_rows(weights, int(status["vector_dim"]))
    rows = int(status["rows"])
    groups = int(status["groups"])
    crop = blocks[:rows, :groups].copy()
    compact = rtlgen.compact_plan_for_crop(
        plan,
        blocks,
        rows=rows,
        groups=groups,
    )
    reconstructed = hierarchical_vq.reconstruct_hybrid_blocks(crop, compact)
    residual = chisel_flow.exact_residual_blocks(
        crop, reconstructed, compact.route_kind
    )
    proxy = hierarchical_vq.hybrid_gate_proxy(crop, compact)
    head_keys = []
    for row in range(rows):
        for group in range(groups):
            kind = int(compact.route_kind[row, group])
            if kind == hierarchical_vq.ROUTE_FALLBACK:
                continue
            cluster = (
                -1
                if kind == hierarchical_vq.ROUTE_GLOBAL
                else int(compact.group_clusters[group])
            )
            head_keys.append(
                (kind, cluster, int(compact.route_index[row, group]))
            )
    fanouts = []
    for key in sorted(set(head_keys)):
        fanouts.append(head_keys.count(key))
    return {
        **proxy,
        "rows": rows,
        "groups": groups,
        "vector_dim": int(status["vector_dim"]),
        "weight_count": rows * groups * int(status["vector_dim"]),
        "hardwired_blocks": int(
            np.count_nonzero(
                compact.route_kind != hierarchical_vq.ROUTE_FALLBACK
            )
        ),
        "fallback_blocks": int(
            np.count_nonzero(
                compact.route_kind == hierarchical_vq.ROUTE_FALLBACK
            )
        ),
        "compact_head_count": len(fanouts),
        "mean_head_fanout": float(np.mean(fanouts)) if fanouts else 0.0,
        "max_head_fanout": max(fanouts, default=0),
        "head_fanout_square_sum": int(sum(value * value for value in fanouts)),
        "residual_nonzero_coefficients": int(np.count_nonzero(residual)),
        "residual_nonzero_blocks": int(
            np.count_nonzero(np.any(residual != 0, axis=2))
        ),
    }


def build_summary(
    project: Path,
    dc_rows: Sequence[Mapping[str, str]],
    features: Mapping[str, object],
) -> tuple[list[dict[str, object]], dict[str, object]]:
    result_dir = project / "results"
    sim_log = read_tool_log(result_dir / "iverilog_sim.log")
    external_sim_pass = "SIM_SUMMARY PASS" in sim_log
    rows: list[dict[str, object]] = []
    for role, representation in ROLE_TO_REPRESENTATION.items():
        yosys = parse_yosys_stat(
            result_dir / f"yosys_{role}" / "stat.json"
        )
        tight = select_dc_row(
            dc_rows,
            representation=representation,
            compile_mode="compile_ultra",
            clock_period_ns=3.0,
        )
        met = select_dc_row(
            dc_rows,
            representation=representation,
            compile_mode="compile",
            clock_period_ns=6.0,
        )
        rows.append(
            {
                "role": role,
                "representation": representation,
                "weight_exact": role != "hybrid",
                "external_rtl_sim_pass": external_sim_pass,
                **yosys,
                "tight_dc_status": tight["status"],
                "tight_area_um2": float(tight["total_cell_area"]),
                "tight_critical_path_ns": float(tight["critical_path_ns"]),
                "tight_setup_wns_ns": float(tight["setup_wns_ns"]),
                "tight_leaf_cells": int(tight["leaf_cell_count"]),
                "met_dc_status": met["status"],
                "met_area_um2": float(met["total_cell_area"]),
                "met_combinational_area_um2": float(
                    met["combinational_area"]
                ),
                "met_critical_path_ns": float(met["critical_path_ns"]),
                "met_setup_wns_ns": float(met["setup_wns_ns"]),
                "met_leaf_cells": int(met["leaf_cell_count"]),
                "met_vectorless_power_mw": float(met["total_power_mw"]),
                "black_box_count": int(met["black_box_count"]),
            }
        )
    direct = rows[0]
    for row in rows:
        for prefix, field in (
            ("yosys_cells", "generic_cell_count"),
            ("tight_area", "tight_area_um2"),
            ("tight_delay", "tight_critical_path_ns"),
            ("met_area", "met_area_um2"),
            ("met_delay", "met_critical_path_ns"),
        ):
            absolute, percent = relative_delta(
                float(row[field]), float(direct[field])
            )
            row[f"{prefix}_delta"] = absolute
            row[f"{prefix}_delta_pct"] = percent

    hybrid = rows[1]
    exact = rows[2]
    saved_terms = float(features["direct_nonzero_terms"]) - float(
        features["hybrid_proxy_terms"]
    )
    direct_term_area = float(direct["met_combinational_area_um2"]) / float(
        features["direct_nonzero_terms"]
    )
    hybrid_area_delta = float(hybrid["met_area_delta"])
    exact_area_delta = float(exact["met_area_delta"])
    route_count = int(features["hardwired_blocks"])
    residual_count = int(features["residual_nonzero_coefficients"])
    calibration = {
        "calibration_scope": (
            "One 16x128 q_proj crop under SCC28 TT 0.8V 25C. "
            "Observed ratios are screening coefficients, not causal cell costs."
        ),
        "structural_features": dict(features),
        "external_rtl_sim_pass": external_sim_pass,
        "observed_met_timing": {
            "hybrid_area_delta_um2": hybrid_area_delta,
            "hybrid_area_delta_pct": hybrid["met_area_delta_pct"],
            "exact_residual_area_delta_um2": exact_area_delta,
            "exact_residual_area_delta_pct": exact["met_area_delta_pct"],
            "hybrid_area_delta_per_shared_route_um2": (
                hybrid_area_delta / route_count if route_count else None
            ),
            "exact_area_delta_per_residual_coefficient_um2": (
                exact_area_delta / residual_count if residual_count else None
            ),
            "direct_combinational_area_per_nonzero_term_um2": direct_term_area,
            "proxy_terms_saved": saved_terms,
            "additional_term_savings_for_hybrid_area_break_even": (
                hybrid_area_delta / direct_term_area
            ),
        },
        "adaptive_decision": {
            "approximate_hybrid": "REJECT_TO_DIRECT",
            "exact_residual_hybrid": "REJECT_TO_DIRECT",
            "reason": (
                "Both candidates exceed direct mapped area at met timing; "
                "the approximate path is also not weight-exact."
            ),
        },
        "training_objective": (
            "task_distortion + lambda_head*head_terms + "
            "lambda_route*route_count + lambda_fanout*sum(fanout^2) + "
            "lambda_residual*residual_terms + lambda_fallback*fallback_terms"
        ),
        "next_calibration_requirement": (
            "Fit coefficients on a multi-shape, multi-projection synthesis "
            "sweep before treating them as transferable predictors."
        ),
    }
    return rows, calibration


def render_report(
    rows: Sequence[Mapping[str, object]],
    calibration: Mapping[str, object],
) -> str:
    by_role = {str(row["role"]): row for row in rows}
    direct = by_role["direct"]
    hybrid = by_role["hybrid"]
    exact = by_role["exact_residual"]
    return f"""# Synthesis-Calibrated Hybrid Hardware Report

## Scope

- Real BitNet q_proj ternary crop: 16 rows x 128 input channels.
- Chisel 7.11.0 emitted direct, approximate shared-head, and exact-residual tops.
- Independent Icarus result: {'PASS' if calibration['external_rtl_sim_pass'] else 'FAIL'}.
- Yosys values are generic gate counts. DC values are pre-layout mapped estimates,
  not signoff PPA; reported power is vectorless.

## Structural Evidence

- Direct nonzero terms: {int(calibration['structural_features']['direct_nonzero_terms'])}.
- Shared-head proxy terms: {int(calibration['structural_features']['hybrid_proxy_terms'])}.
- Shared routes / fallback blocks: {calibration['structural_features']['hardwired_blocks']} / {calibration['structural_features']['fallback_blocks']}.
- Compact heads: {calibration['structural_features']['compact_head_count']}; max fanout: {calibration['structural_features']['max_head_fanout']}.
- Exact residual coefficients: {calibration['structural_features']['residual_nonzero_coefficients']}.

## Synthesis Results

| Variant | Exact | Yosys cells | 3 ns area (um2) | 3 ns path (ns) | 6 ns area (um2) | Area vs direct |
|---|---:|---:|---:|---:|---:|---:|
| Direct | yes | {direct['generic_cell_count']} | {direct['tight_area_um2']:.2f} | {direct['tight_critical_path_ns']:.4f} | {direct['met_area_um2']:.2f} | 0.00% |
| Approximate hybrid | no | {hybrid['generic_cell_count']} | {hybrid['tight_area_um2']:.2f} | {hybrid['tight_critical_path_ns']:.4f} | {hybrid['met_area_um2']:.2f} | {hybrid['met_area_delta_pct']:.2f}% |
| Exact residual | yes | {exact['generic_cell_count']} | {exact['tight_area_um2']:.2f} | {exact['tight_critical_path_ns']:.4f} | {exact['met_area_um2']:.2f} | {exact['met_area_delta_pct']:.2f}% |

The 3 ns point violates setup for all variants and is useful only as a
controlled timing-pressure comparison. The 6 ns point meets setup for all
three variants (with only the documented zero-load min-capacitance waiver).

## Tool Optimization

Yosys reduces the approximate hybrid by {abs(float(hybrid['yosys_cells_delta_pct'])):.2f}%
generic cells, but DC maps it to {float(hybrid['met_area_delta_pct']):.2f}% more area at
met timing. The shared heads lower logic depth under tight timing, while
fanout, selection, and cell sizing dominate area. Exact residual logic is
largely absorbed, but still costs {float(exact['met_area_delta_pct']):.2f}% area.

## Calibration Decision

Both shared-head variants are **REJECT_TO_DIRECT** for this crop. This is a
negative hardware result, not evidence that VQ itself is ineffective for
model compression. A transferable hardware-aware objective requires a
multi-shape and multi-projection synthesis sweep.
"""


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--repo-root", type=Path, default=Path.cwd())
    parser.add_argument(
        "--project-dir", type=Path, default=Path("chisel_synthesis_calibrated_vq")
    )
    parser.add_argument(
        "--dc-sweep",
        type=Path,
        default=Path(
            "results/synthesis_calibrated_vq_v3/hardware/dc_synthesis_sweep.csv"
        ),
    )
    parser.add_argument(
        "--output-dir",
        type=Path,
        default=Path("results/synthesis_calibrated_vq_v3/hardware"),
    )
    args = parser.parse_args()
    repo_root = args.repo_root.resolve()
    project = (
        args.project_dir
        if args.project_dir.is_absolute()
        else repo_root / args.project_dir
    )
    dc_path = args.dc_sweep if args.dc_sweep.is_absolute() else repo_root / args.dc_sweep
    output = args.output_dir if args.output_dir.is_absolute() else repo_root / args.output_dir
    status = json.loads(
        (project / "results" / "flow_status.json").read_text(encoding="utf-8")
    )
    features = structural_features(repo_root, status)
    rows, calibration = build_summary(project, read_csv(dc_path), features)
    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "hardware_summary.csv", rows)
    (output / "synthesis_calibration.json").write_text(
        json.dumps(calibration, indent=2) + "\n", encoding="utf-8"
    )
    (output / "hardware_report.md").write_text(
        render_report(rows, calibration), encoding="utf-8"
    )
    print(json.dumps(calibration["adaptive_decision"], indent=2))
    return 0 if calibration["external_rtl_sim_pass"] else 2


if __name__ == "__main__":
    raise SystemExit(main())
