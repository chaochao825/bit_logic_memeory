#!/usr/bin/env python3
"""Audit and summarize matched V4 direct/exact-residual DC runs."""

from __future__ import annotations

import argparse
import csv
import json
import re
from pathlib import Path
from typing import Mapping, Sequence

try:
    from .collect_hierarchical_vq_dc import collect_run, synthesis_artifact_root
except ImportError:  # Direct script execution.
    from collect_hierarchical_vq_dc import collect_run, synthesis_artifact_root


COMPILE_RE = re.compile(r"^\s*(compile(?:_ultra)?(?:\s+.*)?)\s*$", re.MULTILINE)


def parse_projection_path(value: str) -> tuple[str, Path]:
    if "=" not in value:
        raise argparse.ArgumentTypeError("expected PROJECTION=PROJECT_DIR")
    projection, path = value.split("=", 1)
    return projection, Path(path)


def read_csv(path: Path) -> list[dict[str, str]]:
    with path.open(encoding="utf-8", newline="") as handle:
        return list(csv.DictReader(handle))


def write_csv(path: Path, rows: Sequence[Mapping[str, object]]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    fields: list[str] = []
    for row in rows:
        for key in row:
            if key not in fields:
                fields.append(key)
    with path.open("w", encoding="utf-8", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=fields, lineterminator="\n")
        writer.writeheader()
        writer.writerows(rows)


def load_manifests(paths: Sequence[Path]) -> list[dict[str, object]]:
    rows: list[dict[str, object]] = []
    for path in paths:
        payload = json.loads(path.read_text(encoding="utf-8"))
        if not isinstance(payload, list):
            raise ValueError(f"manifest must contain a list: {path}")
        rows.extend(dict(row) for row in payload)
    return rows


def compile_commands(archive_root: Path, run_id: str) -> list[str]:
    artifact_root = synthesis_artifact_root(archive_root / run_id)
    commands: list[str] = []
    for path in sorted((artifact_root / "temp_tcl").glob("*.tcl")):
        commands.extend(COMPILE_RE.findall(path.read_text(encoding="utf-8")))
    return commands


def flist_sources(archive_root: Path, run_id: str) -> list[str]:
    artifact_root = synthesis_artifact_root(archive_root / run_id)
    path = artifact_root / "flist" / "file_list.f"
    if not path.is_file():
        return []
    return [
        line.strip()
        for line in path.read_text(encoding="utf-8").splitlines()
        if line.strip() and not line.lstrip().startswith("#")
    ]


def source_closure_matches(recorded_source: object, flist_source: str) -> bool:
    recorded = str(recorded_source).replace("\\", "/").lstrip("./")
    actual = flist_source.replace("\\", "/")
    return bool(recorded) and (
        actual == recorded or actual.endswith(f"/{recorded}")
    )


def optimizer_classification(
    *,
    hardwired_blocks: int,
    residual_coefficients: int,
    generic_cell_delta: int,
    dc_cell_delta: int,
    area_delta_pct: float,
) -> str:
    if hardwired_blocks == 0 and residual_coefficients == 0:
        if generic_cell_delta == 0 and dc_cell_delta == 0 and abs(area_delta_pct) < 1e-9:
            return "no_route_collapsed_to_direct"
        return "no_route_mapper_divergence"
    if generic_cell_delta == 0 and dc_cell_delta == 0 and abs(area_delta_pct) < 1e-9:
        return "residual_fully_absorbed"
    if generic_cell_delta == 0:
        return "generic_absorption_only_mapper_diverged"
    if area_delta_pct > 0.0:
        return "exact_residual_mapped_overhead"
    if area_delta_pct < 0.0:
        return "exact_residual_mapped_saving"
    return "mapped_tie"


def _number(row: Mapping[str, object], key: str) -> float:
    return float(row[key])


def _integer(row: Mapping[str, object], key: str) -> int:
    return int(float(row[key]))


def _delta(candidate: float, baseline: float) -> tuple[float, float]:
    absolute = candidate - baseline
    return absolute, 100.0 * absolute / baseline


def build_specs(
    manifest_rows: Sequence[Mapping[str, object]],
    projects: Mapping[str, Path],
) -> list[dict[str, object]]:
    selected = [
        dict(row)
        for row in manifest_rows
        if str(row.get("role")) in {"direct", "exact_residual"}
    ]
    by_projection_role = {
        (str(row["projection"]), str(row["role"])): row for row in selected
    }
    specs: list[dict[str, object]] = []
    for projection in sorted(projects):
        project = projects[projection]
        flow = json.loads(
            (project / "results" / "flow_status.json").read_text(encoding="utf-8")
        )
        direct = by_projection_role.get((projection, "direct"))
        exact = by_projection_role.get((projection, "exact_residual"))
        if direct is None or exact is None:
            raise ValueError(f"missing matched direct/exact runs for {projection}")
        for role, source in (("direct", direct), ("exact_residual", exact)):
            spec = dict(source)
            spec.update(
                {
                    "artifact_id": flow["artifact_id"],
                    "comparison_id": f"{projection}:exact_vs_direct",
                    "clock_period_ns": float(source.get("clock_period_ns", 6.0)),
                    "generator": source.get("generator", "chisel-7.11.0"),
                    "reset_style": flow["reset_style"],
                    "rows": flow["rows"],
                    "groups": flow["groups"],
                    "row_start": flow["row_start"],
                    "group_start": flow["group_start"],
                    "vector_dim": flow["vector_dim"],
                    "hardwired_blocks": flow["hardwired_blocks"],
                    "fallback_blocks": flow["fallback_blocks"],
                    "residual_coefficients": flow[
                        "exact_residual_nonzero_coefficients"
                    ],
                    "weight_region_sha256_16": flow["weight_region_sha256_16"],
                    "route_sha256_16": flow["route_sha256_16"],
                    "representation": (
                        "direct_hardwired_ternary"
                        if role == "direct"
                        else "exact_hierarchical_vq_plus_residual"
                    ),
                    "baseline_run_id": "" if role == "direct" else direct["run_id"],
                }
            )
            specs.append(spec)
    return specs


def summarize(
    *,
    manifests: Sequence[Path],
    projects: Mapping[str, Path],
    archive_root: Path,
    yosys_csv: Path,
) -> tuple[list[dict[str, object]], list[dict[str, object]]]:
    specs = build_specs(load_manifests(manifests), projects)
    yosys_rows = {
        (row["projection"], row["role"]): row
        for row in read_csv(yosys_csv)
        if row["stage"] == "yosys_synthesis"
    }
    rows: list[dict[str, object]] = []
    for spec in specs:
        row = collect_run(archive_root, spec)
        commands = compile_commands(archive_root, str(spec["run_id"]))
        sources = flist_sources(archive_root, str(spec["run_id"]))
        yosys = yosys_rows[(str(spec["projection"]), str(spec["role"]))]
        warning_ids = {
            item for item in str(row.get("check_design_warning_ids", "")).split(",") if item
        }
        explained_optimizer_warnings_only = warning_ids.issubset(
            {"LINT-1", "LINT-52"}
        )
        report_health = (
            row["status"] != "FAIL"
            and commands == ["compile_ultra -no_autoungroup"]
            and len(sources) == 1
            and bool(spec.get("compile_mode_verified"))
            and source_closure_matches(spec.get("source_closure", ""), sources[0])
            and explained_optimizer_warnings_only
        )
        row.update(
            {
                "compile_commands": " | ".join(commands),
                "compile_mode_verified_end_to_end": commands
                == ["compile_ultra -no_autoungroup"],
                "flist_source_count": len(sources),
                "flist_source": sources[0] if len(sources) == 1 else " | ".join(sources),
                "optimizer_warnings_explained": explained_optimizer_warnings_only,
                "report_health_status": (
                    "PASS_WITH_EXPLAINED_OPTIMIZER_WARNING"
                    if report_health and warning_ids
                    else "PASS"
                    if report_health
                    else "FAIL"
                ),
                "generic_cell_count": int(yosys["generic_cell_count"]),
                "generic_sequential_cell_count": int(yosys["sequential_cell_count"]),
                "verilator_all_pass": yosys["verilator_all_pass"],
                "three_way_sim_pass": yosys["three_way_sim_pass"],
            }
        )
        rows.append(row)

    by_projection_role = {
        (str(row["projection"]), str(row["role"])): row for row in rows
    }
    comparisons: list[dict[str, object]] = []
    for projection in sorted(projects):
        direct = by_projection_role[(projection, "direct")]
        exact = by_projection_role[(projection, "exact_residual")]
        area_delta, area_delta_pct = _delta(
            _number(exact, "total_cell_area"), _number(direct, "total_cell_area")
        )
        delay_delta, delay_delta_pct = _delta(
            _number(exact, "critical_path_ns"), _number(direct, "critical_path_ns")
        )
        cell_delta, cell_delta_pct = _delta(
            _number(exact, "cell_count"), _number(direct, "cell_count")
        )
        combinational_area_delta, combinational_area_delta_pct = _delta(
            _number(exact, "combinational_area"),
            _number(direct, "combinational_area"),
        )
        register_delta, register_delta_pct = _delta(
            _number(exact, "total_registers"), _number(direct, "total_registers")
        )
        generic_delta = _integer(exact, "generic_cell_count") - _integer(
            direct, "generic_cell_count"
        )
        generic_delta_pct = (
            100.0 * generic_delta / _integer(direct, "generic_cell_count")
        )
        comparisons.append(
            {
                "projection": projection,
                "artifact_id": exact["artifact_id"],
                "rows": exact["rows"],
                "groups": exact["groups"],
                "weights": int(exact["rows"])
                * int(exact["groups"])
                * int(exact["vector_dim"]),
                "hardwired_blocks": exact["hardwired_blocks"],
                "fallback_blocks": exact["fallback_blocks"],
                "residual_coefficients": exact["residual_coefficients"],
                "direct_generic_cells": direct["generic_cell_count"],
                "exact_generic_cells": exact["generic_cell_count"],
                "generic_cell_delta": generic_delta,
                "generic_cell_delta_pct": generic_delta_pct,
                "direct_dc_cells": direct["cell_count"],
                "exact_dc_cells": exact["cell_count"],
                "dc_cell_delta": cell_delta,
                "dc_cell_delta_pct": cell_delta_pct,
                "direct_area_um2": direct["total_cell_area"],
                "exact_area_um2": exact["total_cell_area"],
                "area_delta_um2": area_delta,
                "area_delta_pct": area_delta_pct,
                "direct_combinational_area_um2": direct["combinational_area"],
                "exact_combinational_area_um2": exact["combinational_area"],
                "combinational_area_delta_um2": combinational_area_delta,
                "combinational_area_delta_pct": combinational_area_delta_pct,
                "direct_critical_path_ns": direct["critical_path_ns"],
                "exact_critical_path_ns": exact["critical_path_ns"],
                "critical_path_delta_ns": delay_delta,
                "critical_path_delta_pct": delay_delta_pct,
                "direct_setup_wns_ns": direct["setup_wns_ns"],
                "exact_setup_wns_ns": exact["setup_wns_ns"],
                "direct_registers": direct["total_registers"],
                "exact_registers": exact["total_registers"],
                "register_delta": register_delta,
                "register_delta_pct": register_delta_pct,
                "direct_constant_output_warnings": direct[
                    "check_design_lint52_count"
                ],
                "exact_constant_output_warnings": exact[
                    "check_design_lint52_count"
                ],
                "direct_final_unused_cell_warnings": direct[
                    "check_design_lint1_count"
                ],
                "exact_final_unused_cell_warnings": exact[
                    "check_design_lint1_count"
                ],
                "optimizer_classification": optimizer_classification(
                    hardwired_blocks=int(exact["hardwired_blocks"]),
                    residual_coefficients=int(exact["residual_coefficients"]),
                    generic_cell_delta=generic_delta,
                    dc_cell_delta=int(cell_delta),
                    area_delta_pct=area_delta_pct,
                ),
                "direct_report_health": direct["report_health_status"],
                "exact_report_health": exact["report_health_status"],
                "direct_raw_status": direct["status"],
                "exact_raw_status": exact["status"],
                "claim_boundary": (
                    "Selected 16x128 RTL crop; SCC28 TT 0.8V 25C pre-layout "
                    "compile_ultra estimate. Vectorless power is diagnostic only."
                ),
            }
        )
    return rows, comparisons


def render_report(comparisons: Sequence[Mapping[str, object]]) -> str:
    lines = [
        "# V4 Matched DC Synthesis and Optimizer Audit",
        "",
        "All rows are selected `16 x 128` fixed-weight RTL crops, not complete layers. "
        "The matched direct and exact-residual designs use one explicit SystemVerilog "
        "source, a 6 ns clock, SCC28 TT 0.8 V 25 C libraries, and verified "
        "`compile_ultra -no_autoungroup`. Values are pre-layout synthesis estimates; "
        "vectorless power is not an activity-based PPA claim.",
        "",
        "| Projection | Exact blocks | Generic cells delta | Mapped cells delta | Area delta | Path delta | Optimizer result |",
        "|---|---:|---:|---:|---:|---:|---|",
    ]
    for row in comparisons:
        lines.append(
            f"| {row['projection']} | {int(row['hardwired_blocks'])} | "
            f"{int(row['generic_cell_delta']):+d} | "
            f"{int(float(row['dc_cell_delta'])):+d} | "
            f"{float(row['area_delta_pct']):+.3f}% | "
            f"{float(row['critical_path_delta_pct']):+.3f}% | "
            f"`{row['optimizer_classification']}` |"
        )
    lines.extend(
        [
            "",
            "## Observed optimization signatures",
            "",
        ]
    )
    for row in comparisons:
        lines.append(
            f"- `{row['projection']}`: combinational area "
            f"{float(row['combinational_area_delta_pct']):+.3f}%, mapped cells "
            f"{int(float(row['dc_cell_delta'])):+d}, registers "
            f"{int(float(row['register_delta'])):+d}, final constant-output warnings "
            f"{int(row['direct_constant_output_warnings'])} -> "
            f"{int(row['exact_constant_output_warnings'])}, final unused-cell warnings "
            f"{int(row['direct_final_unused_cell_warnings'])} -> "
            f"{int(row['exact_final_unused_cell_warnings'])}."
        )
    all_healthy = all(
        row["direct_report_health"] != "FAIL"
        and row["exact_report_health"] != "FAIL"
        for row in comparisons
    )
    raw_statuses = [
        str(row[key])
        for row in comparisons
        for key in ("direct_raw_status", "exact_raw_status")
    ]
    raw_pass_with_waiver = raw_statuses.count("PASS_WITH_WAIVER")
    raw_warn = raw_statuses.count("WARN")
    lines.extend(
        [
            "",
            "## Audit conclusion",
            "",
            f"- Report health: {'PASS' if all_healthy else 'FAIL'}.",
            f"- Raw DC status: {raw_pass_with_waiver} `PASS_WITH_WAIVER` and "
            f"{raw_warn} retained `WARN`; explained optimizer warnings are not "
            "silently promoted to raw PASS.",
            "- Functional equivalence is established separately by the generated "
            "three-way Chisel/Icarus tests; synthesis does not replace that proof.",
            "- Constant-output `LINT-52` messages are retained and counted. They expose "
            "when DC folds zero rows or individual constant bits.",
            "- Final unused-cell `LINT-1` messages are also retained and counted; they "
            "identify mapped optimizer residue rather than being silently waived.",
            "- Generic Yosys cell deltas and mapped DC area can disagree because "
            "constant propagation, register removal, Boolean restructuring, cell "
            "sizing, and technology mapping happen after source-level term counting.",
            "- No full-layer area, timing, power, or compression claim is made.",
            "",
        ]
    )
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--manifest", action="append", type=Path, required=True)
    parser.add_argument("--project", action="append", type=parse_projection_path, required=True)
    parser.add_argument("--archive-root", type=Path, required=True)
    parser.add_argument("--yosys", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    projects = {projection: path.resolve() for projection, path in args.project}
    rows, comparisons = summarize(
        manifests=[path.resolve() for path in args.manifest],
        projects=projects,
        archive_root=args.archive_root.resolve(),
        yosys_csv=args.yosys.resolve(),
    )
    args.output.mkdir(parents=True, exist_ok=True)
    write_csv(args.output / "dc_synthesis.csv", rows)
    write_csv(args.output / "dc_optimizer_audit.csv", comparisons)
    (args.output / "dc_optimizer_audit_report.md").write_text(
        render_report(comparisons), encoding="utf-8"
    )
    failed = [
        row
        for row in rows
        if row["report_health_status"] == "FAIL"
    ]
    print(f"DC_RUNS={len(rows)}")
    print(f"MATCHED_COMPARISONS={len(comparisons)}")
    print(f"FAILED_REPORT_HEALTH={len(failed)}")
    return 1 if failed else 0


if __name__ == "__main__":
    raise SystemExit(main())
