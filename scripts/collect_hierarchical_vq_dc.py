#!/usr/bin/env python3
"""Collect controlled DC runs for hierarchical ternary VQ RTL."""

from __future__ import annotations

import argparse
import csv
import json
import re
from pathlib import Path
from typing import Mapping, Sequence


def _int_or(value: object, default: int) -> int:
    return default if value in ("", None) else int(value)


def _float_or(value: object, default: float) -> float:
    return default if value in ("", None) else float(value)


def _number(text: str, pattern: str, default: object = "") -> object:
    match = re.search(pattern, text, flags=re.MULTILINE)
    if not match:
        return default
    value = match.group(1)
    return float(value) if any(char in value for char in ".eE") else int(value)


def parse_qor(text: str) -> dict[str, object]:
    return {
        "logic_levels": _number(
            text, r"Levels of Logic:\s+([0-9.eE+-]+)"
        ),
        "critical_path_ns": _number(
            text, r"Critical Path Length:\s+([0-9.eE+-]+)"
        ),
        "critical_path_slack_ns": _number(
            text, r"Critical Path Slack:\s+([0-9.eE+-]+)"
        ),
        "reported_clock_period_ns": _number(
            text, r"Critical Path Clk Period:\s+([0-9.eE+-]+)"
        ),
        "leaf_cell_count": _number(
            text, r"^\s*Leaf Cell Count:\s+([0-9.eE+-]+)"
        ),
        "buf_inv_cell_count": _number(
            text, r"^\s*Buf/Inv Cell Count:\s+([0-9.eE+-]+)"
        ),
        "buffer_cell_count": _number(
            text, r"^\s*Buf Cell Count:\s+([0-9.eE+-]+)"
        ),
        "inverter_cell_count": _number(
            text, r"^\s*Inv Cell Count:\s+([0-9.eE+-]+)"
        ),
        "combinational_area": _number(
            text, r"Combinational Area:\s+([0-9.eE+-]+)"
        ),
        "noncombinational_area": _number(
            text, r"Noncombinational Area:\s+([0-9.eE+-]+)"
        ),
        "total_cell_area": _number(
            text, r"Cell Area:\s+([0-9.eE+-]+)"
        ),
        "compile_wall_seconds": _number(
            text,
            r"Overall Compile Wall Clock Time:\s+([0-9.eE+-]+)",
        ),
    }


def parse_area(text: str) -> dict[str, object]:
    return {
        "port_count": _number(text, r"Number of ports:\s+([0-9]+)"),
        "net_count": _number(text, r"Number of nets:\s+([0-9]+)"),
        "cell_count": _number(text, r"Number of cells:\s+([0-9]+)"),
        "combinational_cell_count": _number(
            text, r"Number of combinational cells:\s+([0-9]+)"
        ),
        "sequential_cell_count": _number(
            text, r"Number of sequential cells:\s+([0-9]+)"
        ),
        "black_box_count": _number(
            text, r"Number of macros/black boxes:\s+([0-9]+)"
        ),
        "reference_count": _number(
            text, r"Number of references:\s+([0-9]+)"
        ),
        "buf_inv_area": _number(
            text, r"Buf/Inv area:\s+([0-9.eE+-]+)"
        ),
    }


def parse_power(text: str, top_module: str) -> dict[str, object]:
    match = re.search(
        rf"^\s*{re.escape(top_module)}\s+"
        r"([0-9.eE+-]+)\s+([0-9.eE+-]+)\s+"
        r"([0-9.eE+-]+)\s+([0-9.eE+-]+)\s+100\.0\s*$",
        text,
        flags=re.MULTILINE,
    )
    if not match:
        return {
            "switch_power_mw": "",
            "internal_power_mw": "",
            "leakage_power_uw": "",
            "total_power_mw": "",
        }
    return {
        "switch_power_mw": float(match.group(1)),
        "internal_power_mw": float(match.group(2)),
        "leakage_power_uw": float(match.group(3)),
        "total_power_mw": float(match.group(4)),
    }


def parse_warning_ids(text: str) -> list[str]:
    return sorted(
        set(
            re.findall(
                r"^(?:Warning|Information):.*\(([A-Z]+-[0-9]+)\)",
                text,
                flags=re.MULTILINE,
            )
        )
    )


def count_warning_id(text: str, warning_id: str) -> int:
    return len(
        re.findall(
            rf"^(?:Warning|Information):.*\({re.escape(warning_id)}\)",
            text,
            flags=re.MULTILINE,
        )
    )


def is_known_min_capacitance_waiver(text: str) -> bool:
    """Recognize only dont_touch zero-load min-capacitance artifacts."""
    violation_count = len(re.findall(r"\(VIOLATED\)", text))
    if violation_count == 0:
        return False
    if "min_capacitance" not in text:
        return False
    known = re.findall(
        r"^\s*\S+\s+\(dont_touch\)\s+"
        r"0\.000100\s+0\.000000\s+-0\.000100\s+\(VIOLATED\)\s*$",
        text,
        flags=re.MULTILINE,
    )
    return len(known) == violation_count


def drc_constraints_clean_or_waived(
    drc_count: int,
    violation_lines: int,
    constraint_text: str,
) -> bool:
    if drc_count == 0 and violation_lines == 0:
        return True
    return (
        drc_count > 0
        and drc_count == violation_lines
        and is_known_min_capacitance_waiver(constraint_text)
    )


def _read(path: Path) -> str:
    return (
        path.read_text(encoding="utf-8", errors="ignore")
        if path.is_file()
        else ""
    )


def _write_csv(
    path: Path,
    rows: Sequence[Mapping[str, object]],
) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    fields: list[str] = []
    seen = set()
    for row in rows:
        for field in row:
            if field not in seen:
                seen.add(field)
                fields.append(field)
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=fields)
        writer.writeheader()
        writer.writerows(rows)


def synthesis_artifact_root(run_dir: Path) -> Path:
    wrapped = run_dir / "remote_bundle" / "stages" / "syn" / "artifacts"
    if wrapped.is_dir():
        return wrapped
    return run_dir / "stages" / "syn" / "artifacts"


def collect_run(
    archive_root: Path,
    spec: Mapping[str, object],
) -> dict[str, object]:
    run_id = str(spec["run_id"])
    run_dir = archive_root / run_id
    row: dict[str, object] = dict(spec)
    row["archive"] = f"external://eda-archive/{run_id}"
    payload_path = run_dir / "payload.json"
    if not payload_path.is_file():
        row.update(
            {
                "status": "FAIL",
                "failure_reason": "payload.json missing",
            }
        )
        return row
    payload = json.loads(payload_path.read_text(encoding="utf-8-sig"))
    result = payload["results"][0]
    execution = result.get("execution", {})
    analysis = result.get("analysis", {})
    row.update(
        {
            "top_module": result.get("top_module", ""),
            "compile_mode": result.get("compile_mode", ""),
            "compile_effort": result.get("compile_effort", ""),
            "clock_uncertainty_ns": result.get(
                "clock_uncertainty_ns", ""
            ),
            "input_delay_ratio": result.get("input_delay_ratio", ""),
            "output_delay_ratio": result.get("output_delay_ratio", ""),
            "area_constraint_mode": result.get(
                "area_constraint_mode", ""
            ),
            "dc_returncode": execution.get("returncode", ""),
            "dc_error_markers": execution.get("error_markers", ""),
            "dc_warning_markers": execution.get("warning_markers", ""),
            "dc_duration_seconds": execution.get("duration_seconds", ""),
            "constraint_violations": analysis.get(
                "constraint_violations", ""
            ),
            "drc_constraint_violations": analysis.get(
                "drc_constraint_violations", ""
            ),
            "timing_violations": analysis.get("timing_violations", ""),
            "check_design_warnings": analysis.get(
                "check_design_warnings", ""
            ),
            "setup_wns_ns": analysis.get("setup_wns", ""),
            "hold_wns_ns": analysis.get("hold_wns", ""),
            "total_registers": analysis.get("total_registers", ""),
        }
    )
    artifact_root = synthesis_artifact_root(run_dir)
    report_dir = artifact_root / "report"
    row.update(parse_qor(_read(report_dir / "report_qor.rpt")))
    row.update(parse_area(_read(report_dir / "report_area.rpt")))
    row.update(
        parse_power(
            _read(report_dir / "report_power.rpt"),
            str(row["top_module"]),
        )
    )
    check_design = _read(report_dir / "check_design.rpt")
    constraint = _read(report_dir / "report_constraint.rpt")
    check_timing = _read(report_dir / "check_timing.rpt")
    logs = list((artifact_root / "log").glob("*.log"))
    log_text = _read(logs[0]) if logs else ""
    warning_ids = parse_warning_ids(log_text)
    check_design_lint1_count = count_warning_id(check_design, "LINT-1")
    check_design_lint52_count = count_warning_id(check_design, "LINT-52")
    row.update(
        {
            "warning_ids": ",".join(warning_ids),
            "error_line_count": len(
                re.findall(r"^(?:Error|Fatal):", log_text, re.MULTILINE)
            ),
            "ver318_count": len(re.findall(r"\(VER-318\)", log_text)),
            "opt1206_count": len(re.findall(r"\(OPT-1206\)", log_text)),
            "lint1_count": len(re.findall(r"\(LINT-1\)", log_text)),
            "lint52_count": len(re.findall(r"\(LINT-52\)", log_text)),
            "pwr764_count": len(re.findall(r"\(PWR-764\)", log_text)),
            "constraint_violation_lines": len(
                re.findall(r"\(VIOLATED\)", constraint)
            ),
            "check_design_warning_ids": ",".join(
                parse_warning_ids(check_design)
            ),
            "check_design_lint1_count": check_design_lint1_count,
            "check_design_lint52_count": check_design_lint52_count,
            "unconstrained_endpoint_warning": bool(
                re.search(
                    r"unconstrained.*(?:warning|violat)",
                    check_timing,
                    flags=re.IGNORECASE,
                )
            ),
        }
    )
    expected_period = float(spec["clock_period_ns"])
    reported_period = row.get("reported_clock_period_ns", "")
    setup_wns = _float_or(row.get("setup_wns_ns"), -1.0)
    period_match = (
        reported_period != ""
        and abs(float(reported_period) - expected_period) < 1e-9
    )
    row["clock_period_match"] = period_match
    row["clock_period_minus_setup_wns_ns"] = (
        expected_period - setup_wns if setup_wns >= 0.0 else ""
    )
    known_min_capacitance_waiver = is_known_min_capacitance_waiver(constraint)
    drc_clean_or_waived = drc_constraints_clean_or_waived(
        _int_or(row.get("drc_constraint_violations"), 0),
        int(row["constraint_violation_lines"]),
        constraint,
    )
    row["known_min_capacitance_waiver"] = known_min_capacitance_waiver
    row["drc_flow_artifact_waived"] = drc_clean_or_waived
    fatal = (
        _int_or(row.get("dc_returncode"), 1) != 0
        or _int_or(row.get("dc_error_markers"), 0) != 0
        or int(row["error_line_count"]) != 0
        or _int_or(row.get("black_box_count"), 0) != 0
        or _int_or(row.get("timing_violations"), 0) != 0
        or setup_wns < 0.0
        or not period_match
        or bool(row["unconstrained_endpoint_warning"])
        or not drc_clean_or_waived
    )
    explicit_warning_contract = any(
        key in spec
        for key in (
            "expected_constant_output_warnings",
            "expected_final_lint1_warnings",
        )
    )
    expected_lint52 = _int_or(
        spec.get("expected_constant_output_warnings"), 0
    )
    expected_lint1 = _int_or(
        spec.get("expected_final_lint1_warnings"), 0
    )
    if explicit_warning_contract:
        expected_check_design_warnings = expected_lint52 + expected_lint1
        expected_warning_ids = {
            warning_id
            for warning_id, count in (
                ("LINT-52", expected_lint52),
                ("LINT-1", expected_lint1),
            )
            if count > 0
        }
        actual_warning_ids = set(parse_warning_ids(check_design))
        expected_check_design = (
            _int_or(row.get("check_design_warnings"), 0)
            == expected_check_design_warnings
            and check_design_lint52_count == expected_lint52
            and check_design_lint1_count == expected_lint1
            and actual_warning_ids == expected_warning_ids
        )
        expected_constant_output = (
            expected_lint52 > 0
            and check_design_lint52_count == expected_lint52
        )
    else:
        expected_check_design_warnings = _int_or(
            spec.get("expected_check_design_warnings"), 0
        )
        expected_check_design = (
            expected_check_design_warnings > 0
            and _int_or(row.get("check_design_warnings"), 0)
            == expected_check_design_warnings
            and "LINT-52" in str(row["check_design_warning_ids"])
        )
        expected_constant_output = expected_check_design
    row["constant_zero_row_expected"] = expected_constant_output
    row["final_unused_cells_expected"] = (
        expected_lint1 > 0 and check_design_lint1_count == expected_lint1
    )
    row["check_design_warning_contract_match"] = expected_check_design
    row["front_end_unused_cells_optimized"] = (
        int(row["lint1_count"]) > 0
        and "LINT-1" not in str(row["check_design_warning_ids"])
    )
    if fatal:
        row["status"] = "FAIL"
        row["failure_reason"] = "DC or report health gate failed"
    elif (
        _int_or(row.get("check_design_warnings"), 0) > 0
        and not expected_check_design
    ):
        row["status"] = "WARN"
        row["failure_reason"] = "unexpected final check_design warnings"
    else:
        row["status"] = "PASS_WITH_WAIVER"
        row["failure_reason"] = ""
    return row


def build_comparisons(
    rows: Sequence[Mapping[str, object]],
) -> list[dict[str, object]]:
    by_run = {str(row["run_id"]): row for row in rows}
    comparisons = []
    for hybrid in rows:
        baseline_id = str(hybrid.get("baseline_run_id", ""))
        if not baseline_id:
            continue
        if baseline_id not in by_run:
            raise ValueError(
                f"missing baseline run {baseline_id!r} for "
                f"{hybrid['run_id']!r}"
            )
        direct = by_run[baseline_id]

        def delta(field: str) -> tuple[float, float]:
            if direct.get(field, "") in ("", None):
                raise ValueError(
                    f"baseline {baseline_id!r} has no {field!r}"
                )
            if hybrid.get(field, "") in ("", None):
                raise ValueError(
                    f"candidate {hybrid['run_id']!r} has no {field!r}"
                )
            baseline = float(direct[field])
            candidate = float(hybrid[field])
            absolute = candidate - baseline
            relative = 100.0 * absolute / baseline
            return absolute, relative

        area_abs, area_pct = delta("total_cell_area")
        delay_abs, delay_pct = delta("critical_path_ns")
        comb_abs, comb_pct = delta("combinational_area")
        noncomb_abs, noncomb_pct = delta("noncombinational_area")
        power_abs, power_pct = delta("total_power_mw")
        cell_abs, cell_pct = delta("cell_count")
        comparisons.append(
            {
                "comparison_id": hybrid["comparison_id"],
                "generator": hybrid["generator"],
                "reset_style": hybrid["reset_style"],
                "representation": hybrid["representation"],
                "clock_period_ns": hybrid["clock_period_ns"],
                "baseline_run_id": baseline_id,
                "candidate_run_id": hybrid["run_id"],
                "baseline_area": direct["total_cell_area"],
                "candidate_area": hybrid["total_cell_area"],
                "area_delta": area_abs,
                "area_delta_pct": area_pct,
                "baseline_critical_path_ns": direct["critical_path_ns"],
                "candidate_critical_path_ns": hybrid["critical_path_ns"],
                "critical_path_delta_ns": delay_abs,
                "critical_path_delta_pct": delay_pct,
                "baseline_period_minus_wns_ns": direct[
                    "clock_period_minus_setup_wns_ns"
                ],
                "candidate_period_minus_wns_ns": hybrid[
                    "clock_period_minus_setup_wns_ns"
                ],
                "combinational_area_delta": comb_abs,
                "combinational_area_delta_pct": comb_pct,
                "noncombinational_area_delta": noncomb_abs,
                "noncombinational_area_delta_pct": noncomb_pct,
                "cell_count_delta": cell_abs,
                "cell_count_delta_pct": cell_pct,
                "vectorless_power_delta_mw": power_abs,
                "vectorless_power_delta_pct": power_pct,
                "baseline_logic_levels": direct["logic_levels"],
                "candidate_logic_levels": hybrid["logic_levels"],
                "baseline_status": direct["status"],
                "candidate_status": hybrid["status"],
            }
        )
    return comparisons


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser()
    parser.add_argument("--manifest", type=Path, required=True)
    parser.add_argument("--archive-root", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--comparisons", type=Path, required=True)
    return parser


def main() -> int:
    args = build_parser().parse_args()
    specs = json.loads(args.manifest.read_text(encoding="utf-8"))
    rows = [collect_run(args.archive_root, spec) for spec in specs]
    comparisons = build_comparisons(rows)
    _write_csv(args.output, rows)
    _write_csv(args.comparisons, comparisons)
    metadata = {
        "manifest": args.manifest.as_posix(),
        "archive_root": "external://eda-archive",
        "run_count": len(rows),
        "comparison_count": len(comparisons),
        "failed_runs": [
            row["run_id"] for row in rows if row["status"] == "FAIL"
        ],
        "claim_boundary": (
            "DC modes "
            + ",".join(sorted({str(row["compile_mode"]) for row in rows}))
            + " at SCC28 TT 0.8V 25C. Area and delay are synthesis "
            "estimates; power is vectorless low-effort and is not "
            "activity-based PPA."
        ),
    }
    args.output.with_suffix(".metadata.json").write_text(
        json.dumps(metadata, indent=2), encoding="utf-8"
    )
    print(json.dumps(metadata, indent=2))
    return 0 if not metadata["failed_runs"] else 2


if __name__ == "__main__":
    raise SystemExit(main())
