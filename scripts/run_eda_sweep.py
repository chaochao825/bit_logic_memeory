#!/usr/bin/env python3
"""Run resumable Design Compiler sweeps for generated fixed-ternary RTL."""

from __future__ import annotations

import argparse
import csv
import json
import os
import re
import subprocess
import time
from pathlib import Path
from typing import Dict, Iterable, List, Mapping, MutableMapping, Sequence


METHOD_ORDER = {"direct": 0, "copyneg": 1, "signed_cse": 2}
EXPECTED_WARNING_IDS = {"UID-348"}


def read_csv(path: Path) -> List[Dict[str, str]]:
    if not path.exists():
        return []
    with path.open(newline="", encoding="utf-8") as handle:
        return list(csv.DictReader(handle))


def write_csv(path: Path, rows: Sequence[Mapping[str, object]]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    fieldnames: List[str] = []
    seen = set()
    for row in rows:
        for key in row:
            if key not in seen:
                seen.add(key)
                fieldnames.append(key)
    temp_path = path.with_suffix(path.suffix + ".tmp")
    with temp_path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(rows)
    temp_path.replace(path)


def parse_number(text: str, pattern: str, default: object = "") -> object:
    match = re.search(pattern, text, flags=re.MULTILINE)
    if not match:
        return default
    value = match.group(1)
    return float(value) if any(char in value for char in ".eE") else int(value)


def parse_qor(text: str) -> Dict[str, object]:
    return {
        "logic_levels": parse_number(text, r"Levels of Logic:\s+([0-9.eE+-]+)"),
        "critical_path_ns": parse_number(
            text, r"Critical Path Length:\s+([0-9.eE+-]+)"
        ),
        "critical_path_slack_ns": parse_number(
            text, r"Critical Path Slack:\s+([0-9.eE+-]+)"
        ),
        "leaf_cell_count": parse_number(
            text, r"^\s*Leaf Cell Count:\s+([0-9.eE+-]+)"
        ),
        "buf_inv_cell_count": parse_number(
            text, r"^\s*Buf/Inv Cell Count:\s+([0-9.eE+-]+)"
        ),
        "buffer_cell_count": parse_number(
            text, r"^\s*Buf Cell Count:\s+([0-9.eE+-]+)"
        ),
        "inverter_cell_count": parse_number(
            text, r"^\s*Inv Cell Count:\s+([0-9.eE+-]+)"
        ),
        "total_cell_area": parse_number(text, r"Cell Area:\s+([0-9.eE+-]+)"),
        "net_count": parse_number(text, r"Total Number of Nets:\s+([0-9.eE+-]+)"),
        "nets_with_violations": parse_number(
            text, r"Nets With Violations:\s+([0-9.eE+-]+)"
        ),
        "compile_wall_seconds": parse_number(
            text, r"Overall Compile Wall Clock Time:\s+([0-9.eE+-]+)"
        ),
    }


def parse_area(text: str) -> Dict[str, object]:
    return {
        "port_count": parse_number(text, r"Number of ports:\s+([0-9]+)"),
        "area_net_count": parse_number(text, r"Number of nets:\s+([0-9]+)"),
        "area_cell_count": parse_number(text, r"Number of cells:\s+([0-9]+)"),
        "combinational_cell_count": parse_number(
            text, r"Number of combinational cells:\s+([0-9]+)"
        ),
        "sequential_cell_count": parse_number(
            text, r"Number of sequential cells:\s+([0-9]+)"
        ),
        "black_box_count": parse_number(
            text, r"Number of macros/black boxes:\s+([0-9]+)"
        ),
        "area_buf_inv_count": parse_number(
            text, r"Number of buf/inv:\s+([0-9]+)"
        ),
        "buf_inv_area": parse_number(text, r"Buf/Inv area:\s+([0-9.eE+-]+)"),
    }


def parse_power(text: str, top_module: str) -> Dict[str, object]:
    pattern = (
        rf"^{re.escape(top_module)}\s+"
        r"([0-9.eE+-]+)\s+([0-9.eE+-]+)\s+"
        r"([0-9.eE+-]+)\s+([0-9.eE+-]+)\s+100\.0\s*$"
    )
    match = re.search(pattern, text, flags=re.MULTILINE)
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


def parse_setup(text: str) -> Dict[str, object]:
    arrivals = [
        float(value)
        for value in re.findall(
            r"^\s*data arrival time\s+([0-9.eE+-]+)\s*$",
            text,
            flags=re.MULTILINE,
        )
    ]
    slacks = [
        float(value)
        for value in re.findall(
            r"^\s*slack \((?:MET|VIOLATED(?::[^)]*)?)\)\s+([0-9.eE+-]+)\s*$",
            text,
            flags=re.MULTILINE,
        )
    ]
    return {
        "max_data_arrival_ns": max(arrivals) if arrivals else "",
        "min_setup_slack_ns": min(slacks) if slacks else "",
    }


def parse_log_health(
    text: str,
    expected_warning_ids: set[str] | None = None,
) -> Dict[str, object]:
    expected = EXPECTED_WARNING_IDS if expected_warning_ids is None else expected_warning_ids
    warning_ids = sorted(
        set(re.findall(r"^Warning:.*\(([A-Z]+-[0-9]+)\)", text, re.MULTILINE))
    )
    error_lines = re.findall(r"^Error:.*$", text, re.MULTILINE)
    unexpected = [warning for warning in warning_ids if warning not in expected]
    return {
        "warning_ids": ",".join(warning_ids),
        "unexpected_warning_ids": ",".join(unexpected),
        "error_line_count": len(error_lines),
    }


def classify_intentional_pruned_inputs(
    log_text: str,
    manifest_row: Mapping[str, str],
    repo_root: Path,
) -> Dict[str, object]:
    """Accept LINT-28 only for complete activation lanes unused by the RTL.

    A fixed ternary crop may have an all-zero input column. The direct hardware
    correctly emits no term for that column, while the stable flat interface
    still exposes its XW input lane. Design Compiler then reports each bit of
    that lane as an unconnected input port. This helper distinguishes that
    expected zero-column pruning from partial-lane or unrelated unconnected
    port warnings.
    """

    lint28_lines = re.findall(
        r"^Warning:.*\(LINT-28\)\s*$",
        log_text,
        flags=re.MULTILINE,
    )
    bit_matches = re.findall(
        r"^Warning: In design '.*?', port 'i_x_flat\[(\d+)\]' "
        r"is not connected to any nets\. \(LINT-28\)\s*$",
        log_text,
        flags=re.MULTILINE,
    )
    unique_bits = sorted({int(value) for value in bit_matches})
    result: Dict[str, object] = {
        "intentional_pruned_input_bit_count": 0,
        "intentional_pruned_input_lane_count": 0,
        "intentional_pruned_input_lanes": "",
        "lint28_classification": "not_present",
        "lint28_expected": False,
    }
    if not lint28_lines:
        return result
    if not unique_bits or len(lint28_lines) != len(bit_matches):
        result["lint28_classification"] = "non_input_or_unparsed_lint28"
        return result

    try:
        x_width = int(manifest_row["x_width"])
        n = int(manifest_row["shape_n"])
    except (KeyError, TypeError, ValueError):
        result["lint28_classification"] = "missing_manifest_width"
        return result
    by_lane: Dict[int, set[int]] = {}
    for bit in unique_bits:
        lane = bit // x_width
        if lane < 0 or lane >= n:
            result["lint28_classification"] = "input_bit_out_of_range"
            return result
        by_lane.setdefault(lane, set()).add(bit % x_width)
    complete_offsets = set(range(x_width))
    if any(offsets != complete_offsets for offsets in by_lane.values()):
        result["lint28_classification"] = "partial_input_lane"
        return result

    rtl_path = repo_root / manifest_row["rtl_file"]
    if not rtl_path.exists():
        result["lint28_classification"] = "rtl_source_missing"
        return result
    rtl_text = rtl_path.read_text(encoding="utf-8", errors="ignore")
    lanes = sorted(by_lane)
    for lane in lanes:
        # The generated declaration is the sole reference when the activation
        # lane was removed because every source weight in that column is zero.
        if len(re.findall(rf"\bx_{lane}\b", rtl_text)) != 1:
            result["lint28_classification"] = "lane_referenced_by_datapath"
            return result

    result.update(
        {
            "intentional_pruned_input_bit_count": len(unique_bits),
            "intentional_pruned_input_lane_count": len(lanes),
            "intentional_pruned_input_lanes": ",".join(str(lane) for lane in lanes),
            "lint28_classification": "complete_unused_activation_lanes",
            "lint28_expected": True,
        }
    )
    return result


def classify_intentional_constant_outputs(
    log_text: str,
    manifest_row: Mapping[str, str],
    repo_root: Path,
) -> Dict[str, object]:
    """Accept constant-output warnings only for complete all-zero result lanes."""

    lint52_bits = {
        int(value)
        for value in re.findall(
            r"^Warning: In design '.*?', output port 'o_y_flat\[(\d+)\]' "
            r"is connected directly to 'logic 0'\. \(LINT-52\)\s*$",
            log_text,
            flags=re.MULTILINE,
        )
    }
    lint31_pairs = [
        (int(left), int(right))
        for left, right in re.findall(
            r"^Warning: In design '.*?', output port 'o_y_flat\[(\d+)\]' "
            r"is connected directly to output port 'o_y_flat\[(\d+)\]'\. "
            r"\(LINT-31\)\s*$",
            log_text,
            flags=re.MULTILINE,
        )
    ]
    result: Dict[str, object] = {
        "intentional_constant_output_bit_count": 0,
        "intentional_constant_output_lane_count": 0,
        "intentional_constant_output_lanes": "",
        "constant_output_classification": "not_present",
        "constant_output_expected": False,
    }
    has_lint31 = bool(re.search(r"\(LINT-31\)", log_text))
    has_lint52 = bool(re.search(r"\(LINT-52\)", log_text))
    if not has_lint31 and not has_lint52:
        return result
    if not lint52_bits:
        result["constant_output_classification"] = "unparsed_or_nonzero_constant_output"
        return result

    try:
        acc_width = int(manifest_row["acc_width"])
        m = int(manifest_row["shape_m"])
    except (KeyError, TypeError, ValueError):
        result["constant_output_classification"] = "missing_manifest_width"
        return result

    by_lane: Dict[int, set[int]] = {}
    for bit in lint52_bits:
        lane = bit // acc_width
        if lane < 0 or lane >= m:
            result["constant_output_classification"] = "output_bit_out_of_range"
            return result
        by_lane.setdefault(lane, set()).add(bit % acc_width)
    complete_offsets = set(range(acc_width))
    if any(offsets != complete_offsets for offsets in by_lane.values()):
        result["constant_output_classification"] = "partial_output_lane"
        return result

    lanes = sorted(by_lane)
    lane_set = set(lanes)
    for left, right in lint31_pairs:
        if left not in lint52_bits or right not in lint52_bits:
            result["constant_output_classification"] = "shorted_nonconstant_output"
            return result
        if left // acc_width != right // acc_width:
            result["constant_output_classification"] = "cross_lane_output_short"
            return result
    if has_lint31 and not lint31_pairs:
        result["constant_output_classification"] = "unparsed_lint31"
        return result

    rtl_path = repo_root / manifest_row["rtl_file"]
    if not rtl_path.exists():
        result["constant_output_classification"] = "rtl_source_missing"
        return result
    rtl_text = rtl_path.read_text(encoding="utf-8", errors="ignore")
    for lane in lanes:
        zero_wire = re.search(
            rf"\bwire\s+signed\s+\[ACCW-1:0\]\s+"
            rf"(?P<name>[A-Za-z_][A-Za-z0-9_]*_sum_r{lane}_zero)\s*=\s*'0\s*;",
            rtl_text,
        )
        if zero_wire is None:
            result["constant_output_classification"] = "zero_source_not_explicit"
            return result
        zero_name = zero_wire.group("name")
        assignment = re.search(
            rf"assign\s+o_y_flat\[{lane}\*ACCW\s+\+:\s+ACCW\]\s*=\s*"
            rf"\$unsigned\({re.escape(zero_name)}\)\s*;",
            rtl_text,
        )
        if assignment is None:
            result["constant_output_classification"] = "zero_lane_assignment_missing"
            return result
    if any(bit // acc_width not in lane_set for bit in lint52_bits):
        result["constant_output_classification"] = "unexpected_output_lane"
        return result

    result.update(
        {
            "intentional_constant_output_bit_count": len(lint52_bits),
            "intentional_constant_output_lane_count": len(lanes),
            "intentional_constant_output_lanes": ",".join(str(lane) for lane in lanes),
            "constant_output_classification": "complete_explicit_zero_output_lanes",
            "constant_output_expected": True,
        }
    )
    return result


def classify_netlist_feedthrough_assigns(
    log_text: str,
    netlist_path: Path,
) -> Dict[str, object]:
    """Accept VO-4 only for pure wire-to-wire continuous assignments."""

    result: Dict[str, object] = {
        "netlist_assign_count": 0,
        "netlist_tran_count": 0,
        "vo4_classification": "not_present",
        "vo4_expected": False,
    }
    if "(VO-4)" not in log_text:
        return result
    if not netlist_path.exists():
        result["vo4_classification"] = "netlist_missing"
        return result

    netlist = netlist_path.read_text(encoding="utf-8", errors="ignore")
    tran_count = len(re.findall(r"^\s*tran(?:if[01])?\b", netlist, re.MULTILINE))
    assignments = re.findall(
        r"^\s*assign\s+(.+?)\s*=\s*(.+?)\s*;\s*$",
        netlist,
        flags=re.MULTILINE,
    )
    result["netlist_assign_count"] = len(assignments)
    result["netlist_tran_count"] = tran_count
    if tran_count:
        result["vo4_classification"] = "tran_primitive_present"
        return result
    if not assignments:
        result["vo4_classification"] = "vo4_without_assign"
        return result

    identifier = re.compile(
        r"^(?:\\[^\s]+|[A-Za-z_][A-Za-z0-9_$]*)(?:\[[0-9]+\])?$"
    )
    for left, right in assignments:
        if not identifier.fullmatch(left.strip()) or not identifier.fullmatch(
            right.strip()
        ):
            result["vo4_classification"] = "non_feedthrough_assignment"
            return result

    result["vo4_classification"] = "pure_wire_feedthrough_assignments"
    result["vo4_expected"] = True
    return result


def relative_delta(reference: object, value: object, reduction: bool) -> object:
    try:
        reference_float = float(reference)
        value_float = float(value)
    except (TypeError, ValueError):
        return ""
    if reference_float == 0.0:
        return ""
    if reduction:
        return 100.0 * (1.0 - value_float / reference_float)
    return 100.0 * (value_float / reference_float - 1.0)


def add_direct_deltas(rows: List[MutableMapping[str, object]]) -> None:
    groups: Dict[tuple, List[MutableMapping[str, object]]] = {}
    for row in rows:
        key = (
            str(row.get("case_index", "")),
            str(row.get("tile_m", "")),
            str(row.get("clock_period_ns", "")),
            str(row.get("compile_mode", "")),
        )
        groups.setdefault(key, []).append(row)
    for group in groups.values():
        direct = next((row for row in group if row.get("method") == "direct"), None)
        if direct is None:
            continue
        for row in group:
            row["area_reduction_pct_vs_direct"] = relative_delta(
                direct.get("total_cell_area"), row.get("total_cell_area"), True
            )
            row["cell_reduction_pct_vs_direct"] = relative_delta(
                direct.get("leaf_cell_count"), row.get("leaf_cell_count"), True
            )
            row["delay_reduction_pct_vs_direct"] = relative_delta(
                direct.get("critical_path_ns"), row.get("critical_path_ns"), True
            )
            row["power_reduction_pct_vs_direct"] = relative_delta(
                direct.get("total_power_mw"), row.get("total_power_mw"), True
            )


def run_process(command: Sequence[str], cwd: Path, log_path: Path) -> subprocess.CompletedProcess:
    completed = subprocess.run(
        list(command),
        cwd=cwd,
        text=True,
        encoding="utf-8",
        errors="replace",
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        check=False,
    )
    log_path.parent.mkdir(parents=True, exist_ok=True)
    log_path.write_text(completed.stdout, encoding="utf-8")
    return completed


def extract_run_dir(output: str) -> Path | None:
    match = re.search(r"^Saved To:\s+(.+?)\s*$", output, flags=re.MULTILINE)
    return Path(match.group(1).strip()) if match else None


def collect_run(
    manifest_row: Mapping[str, str],
    run_dir: Path | None,
    command_returncode: int,
    constraints: Mapping[str, object],
    repo_root: Path,
) -> Dict[str, object]:
    row: Dict[str, object] = {**manifest_row, **constraints}
    row["wrapper_returncode"] = command_returncode
    if run_dir is None:
        row.update({"synth_status": "FAIL", "failure_reason": "run directory not found"})
        return row

    payload_path = run_dir / "payload.json"
    row["eda_run_id"] = run_dir.name
    row["eda_run_dir"] = f"external://eda-archive/{run_dir.name}"
    if not payload_path.exists():
        row.update({"synth_status": "FAIL", "failure_reason": "payload.json missing"})
        return row

    payload = json.loads(payload_path.read_text(encoding="utf-8-sig"))
    result = payload["results"][0]
    execution = result.get("execution", {})
    analysis = result.get("analysis", {})
    row.update(
        {
            "dc_returncode": execution.get("returncode", ""),
            "dc_error_markers": execution.get("error_markers", ""),
            "dc_warning_markers": execution.get("warning_markers", ""),
            "dc_duration_seconds": execution.get("duration_seconds", ""),
            "constraint_violations": analysis.get("constraint_violations", ""),
            "timing_violations": analysis.get("timing_violations", ""),
            "check_design_warnings": analysis.get("check_design_warnings", ""),
            "setup_wns_ns": analysis.get("setup_wns", ""),
            "hold_wns_ns": analysis.get("hold_wns", ""),
        }
    )

    artifact_root = run_dir / "remote_bundle" / "stages" / "syn" / "artifacts"
    report_dir = artifact_root / "report"
    log_dir = artifact_root / "log"
    qor_path = report_dir / "report_qor.rpt"
    area_path = report_dir / "report_area.rpt"
    power_path = report_dir / "report_power.rpt"
    setup_path = report_dir / "report_setup.rpt"
    log_paths = list(log_dir.glob("codex_*.log"))
    if qor_path.exists():
        row.update(parse_qor(qor_path.read_text(encoding="utf-8", errors="ignore")))
    if area_path.exists():
        row.update(parse_area(area_path.read_text(encoding="utf-8", errors="ignore")))
    if power_path.exists():
        row.update(
            parse_power(
                power_path.read_text(encoding="utf-8", errors="ignore"),
                manifest_row["top_module"],
            )
        )
    if setup_path.exists():
        row.update(parse_setup(setup_path.read_text(encoding="utf-8", errors="ignore")))
    pruning: Dict[str, object] = {
        "intentional_pruned_input_bit_count": 0,
        "intentional_pruned_input_lane_count": 0,
        "intentional_pruned_input_lanes": "",
        "lint28_classification": "log_missing",
        "lint28_expected": False,
    }
    constant_outputs: Dict[str, object] = {
        "intentional_constant_output_bit_count": 0,
        "intentional_constant_output_lane_count": 0,
        "intentional_constant_output_lanes": "",
        "constant_output_classification": "log_missing",
        "constant_output_expected": False,
    }
    feedthrough_assigns: Dict[str, object] = {
        "netlist_assign_count": 0,
        "netlist_tran_count": 0,
        "vo4_classification": "log_missing",
        "vo4_expected": False,
    }
    if log_paths:
        log_text = log_paths[0].read_text(encoding="utf-8", errors="ignore")
        pruning = classify_intentional_pruned_inputs(
            log_text,
            manifest_row,
            repo_root,
        )
        constant_outputs = classify_intentional_constant_outputs(
            log_text,
            manifest_row,
            repo_root,
        )
        feedthrough_assigns = classify_netlist_feedthrough_assigns(
            log_text,
            artifact_root / "netlist" / f"{manifest_row['top_module']}.v",
        )
        expected_warning_ids = set(EXPECTED_WARNING_IDS)
        if pruning["lint28_expected"]:
            expected_warning_ids.add("LINT-28")
        if constant_outputs["constant_output_expected"]:
            expected_warning_ids.update({"LINT-31", "LINT-52"})
        if feedthrough_assigns["vo4_expected"]:
            expected_warning_ids.add("VO-4")
        row.update(parse_log_health(log_text, expected_warning_ids))
    row.update(pruning)
    row.update(constant_outputs)
    row.update(feedthrough_assigns)

    raw_check_design_warnings = int(analysis.get("check_design_warnings", 1))
    expected_lint28_warnings = (
        int(pruning["intentional_pruned_input_bit_count"])
        if pruning["lint28_expected"]
        else 0
    )
    expected_constant_output_warnings = (
        int(constant_outputs["intentional_constant_output_bit_count"])
        if constant_outputs["constant_output_expected"]
        else 0
    )
    effective_check_design_warnings = max(
        0,
        raw_check_design_warnings
        - expected_lint28_warnings
        - expected_constant_output_warnings,
    )
    row["effective_check_design_warnings"] = effective_check_design_warnings

    healthy = (
        execution.get("returncode") == 0
        and int(execution.get("error_markers", 1)) == 0
        and int(analysis.get("constraint_violations", 1)) == 0
        and int(analysis.get("timing_violations", 1)) == 0
        and effective_check_design_warnings == 0
        and int(row.get("black_box_count", 1)) == 0
        and int(row.get("error_line_count", 1)) == 0
    )
    if not healthy:
        row["synth_status"] = "FAIL"
        row["failure_reason"] = "DC/report health gate failed"
    elif row.get("unexpected_warning_ids"):
        row["synth_status"] = "WARN"
        row["failure_reason"] = "unexpected warning IDs"
    else:
        row["synth_status"] = "PASS"
        row["failure_reason"] = ""
    return row


def select_rows(
    rows: Iterable[Dict[str, str]],
    case_indices: Sequence[int],
    tile_m_list: Sequence[int],
    methods: Sequence[str],
) -> List[Dict[str, str]]:
    case_set = {str(value) for value in case_indices}
    tile_set = {str(value) for value in tile_m_list}
    method_set = set(methods)
    selected = [
        row
        for row in rows
        if row["case_index"] in case_set
        and row["tile_m"] in tile_set
        and row["method"] in method_set
    ]
    selected.sort(
        key=lambda row: (
            int(row["case_index"]),
            int(row["tile_m"]),
            METHOD_ORDER[row["method"]],
        )
    )
    return selected


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--repo-root", type=Path, default=Path(__file__).resolve().parents[1]
    )
    parser.add_argument(
        "--manifest",
        type=Path,
        default=Path("results/rtl_design_manifest.csv"),
    )
    parser.add_argument(
        "--eda-root",
        type=Path,
        default=Path(os.environ.get("BIT_LOGIC_EDA_ROOT", "eda_flow")),
        help=(
            "local EDA wrapper root; alternatively set BIT_LOGIC_EDA_ROOT"
        ),
    )
    parser.add_argument("--profile", default="169")
    parser.add_argument(
        "--remote-rtl-upload-dir",
        default=os.environ.get("BIT_LOGIC_EDA_REMOTE_RTL_DIR", ""),
        help=(
            "absolute remote RTL directory used for upload; alternatively set "
            "BIT_LOGIC_EDA_REMOTE_RTL_DIR"
        ),
    )
    parser.add_argument("--case-indices", nargs="+", type=int, default=list(range(12)))
    parser.add_argument("--tile-m-list", nargs="+", type=int, default=[16])
    parser.add_argument(
        "--methods",
        nargs="+",
        choices=list(METHOD_ORDER),
        default=list(METHOD_ORDER),
    )
    parser.add_argument("--clock-period-ns", type=float, default=5.0)
    parser.add_argument("--max-runs", type=int, default=0)
    parser.add_argument("--skip-upload", action="store_true")
    parser.add_argument("--dry-run", action="store_true")
    parser.add_argument(
        "--reparse-existing",
        action="store_true",
        help="refresh existing CSV rows from their archived EDA reports",
    )
    parser.add_argument(
        "--reparse-only",
        action="store_true",
        help="reparse selected existing rows and do not launch new synthesis",
    )
    parser.add_argument(
        "--output", type=Path, default=Path("results/synthesis_comparison.csv")
    )
    args = parser.parse_args()

    repo_root = args.repo_root.resolve()
    eda_root = args.eda_root.resolve()
    output_path = args.output
    if not output_path.is_absolute():
        output_path = repo_root / output_path
    manifest_path = args.manifest
    if not manifest_path.is_absolute():
        manifest_path = repo_root / manifest_path
    manifest_rows = read_csv(manifest_path)
    selected = select_rows(
        manifest_rows, args.case_indices, args.tile_m_list, args.methods
    )
    if not selected:
        raise RuntimeError("no manifest rows matched the requested sweep")

    constraints: Dict[str, object] = {
        "eda_profile": args.profile,
        "clock_period_ns": args.clock_period_ns,
        "clock_uncertainty_ns": 0.0,
        "input_delay_ratio": 0.0,
        "output_delay_ratio": 0.0,
        "area_constraint_mode": "none",
        "compile_mode": "compile_ultra",
        "compile_effort": "default",
        "clock_model": "virtual",
    }
    existing: List[MutableMapping[str, object]] = [
        dict(row) for row in read_csv(output_path)
    ]
    selected_by_top = {row["top_module"]: row for row in selected}
    if args.reparse_existing or args.reparse_only:
        reparsed: List[MutableMapping[str, object]] = []
        reparse_count = 0
        for row in existing:
            manifest_row = selected_by_top.get(str(row.get("top_module", "")))
            run_id = str(row.get("eda_run_id", ""))
            run_dir_text = str(row.get("eda_run_dir", ""))
            if run_id:
                run_dir = eda_root / "results" / run_id
            elif run_dir_text and not run_dir_text.startswith("external://"):
                run_dir = Path(run_dir_text)
            else:
                run_dir = None
            same_constraint = (
                str(row.get("clock_period_ns", "")) == str(args.clock_period_ns)
                and str(row.get("compile_mode", "")) == "compile_ultra"
            )
            if manifest_row is None or run_dir is None or not same_constraint:
                reparsed.append(row)
                continue
            reparsed.append(
                collect_run(
                    manifest_row,
                    run_dir,
                    int(row.get("wrapper_returncode", 0)),
                    constraints,
                    repo_root,
                )
            )
            reparse_count += 1
        existing = reparsed
        existing.sort(
            key=lambda row: (
                int(row.get("case_index", 0)),
                int(row.get("tile_m", 0)),
                METHOD_ORDER.get(str(row.get("method", "")), 99),
            )
        )
        add_direct_deltas(existing)
        write_csv(output_path, existing)
        print(f"REPARSED_EXISTING={reparse_count}", flush=True)
        if args.reparse_only:
            return 0

    completed = {
        (
            str(row.get("top_module", "")),
            str(row.get("clock_period_ns", "")),
            str(row.get("compile_mode", "")),
        )
        for row in existing
        if row.get("synth_status") in {"PASS", "WARN"}
    }
    stamp = time.strftime("%Y%m%d-%H%M%S")
    log_root = repo_root / "work" / "eda_sweep" / stamp
    upload_script = eda_root / "scripts" / "ssh-upload.ps1"
    run_script = eda_root / "scripts" / "eda-run.ps1"

    if not args.skip_upload and not args.dry_run:
        if not args.remote_rtl_upload_dir:
            parser.error(
                "--remote-rtl-upload-dir or BIT_LOGIC_EDA_REMOTE_RTL_DIR "
                "is required when upload is enabled"
            )
        for row in selected:
            local_rtl = repo_root / row["rtl_file"]
            remote_rtl = args.remote_rtl_upload_dir.rstrip("/") + "/" + local_rtl.name
            command = [
                "powershell.exe",
                "-NoProfile",
                "-ExecutionPolicy",
                "Bypass",
                "-File",
                str(upload_script),
                "-Profile",
                args.profile,
                "-LocalPath",
                str(local_rtl),
                "-RemotePath",
                remote_rtl,
            ]
            completed_upload = run_process(
                command,
                eda_root,
                log_root / "upload" / f"{row['top_module']}.log",
            )
            if completed_upload.returncode != 0:
                raise RuntimeError(f"upload failed for {local_rtl}")

    run_count = 0
    for index, manifest_row in enumerate(selected, start=1):
        key = (
            manifest_row["top_module"],
            str(args.clock_period_ns),
            "compile_ultra",
        )
        if key in completed:
            print(f"[{index}/{len(selected)}] SKIP {manifest_row['top_module']}")
            continue
        if args.max_runs and run_count >= args.max_runs:
            break
        remote_rtl = "bit_logic_memory/" + Path(manifest_row["rtl_file"]).name
        command = [
            "powershell.exe",
            "-NoProfile",
            "-ExecutionPolicy",
            "Bypass",
            "-File",
            str(run_script),
            "-Stage",
            "syn",
            "-Profile",
            args.profile,
            "-TopModule",
            manifest_row["top_module"],
            "-ClockPort",
            "vclk_i",
            "-ResetPort",
            "no_reset_i",
            "-ClockPeriodNs",
            str(args.clock_period_ns),
            "-ClockUncertaintyNs",
            "0.0",
            "-InputDelayRatio",
            "0.0",
            "-OutputDelayRatio",
            "0.0",
            "-AreaConstraintMode",
            "none",
            "-CompileMode",
            "compile_ultra",
            "-CompileEffort",
            "default",
            "-RtlSourceFiles",
            remote_rtl,
        ]
        print(f"[{index}/{len(selected)}] RUN {manifest_row['top_module']}", flush=True)
        if args.dry_run:
            print(" ".join(command))
            run_count += 1
            continue
        completed_run = run_process(
            command,
            eda_root,
            log_root / "syn" / f"{manifest_row['top_module']}.log",
        )
        run_dir = extract_run_dir(completed_run.stdout)
        result_row = collect_run(
            manifest_row,
            run_dir,
            completed_run.returncode,
            constraints,
            repo_root,
        )
        existing = [
            row
            for row in existing
            if not (
                str(row.get("top_module", "")) == manifest_row["top_module"]
                and str(row.get("clock_period_ns", "")) == str(args.clock_period_ns)
                and str(row.get("compile_mode", "")) == "compile_ultra"
            )
        ]
        existing.append(result_row)
        existing.sort(
            key=lambda row: (
                int(row.get("case_index", 0)),
                int(row.get("tile_m", 0)),
                METHOD_ORDER.get(str(row.get("method", "")), 99),
            )
        )
        add_direct_deltas(existing)
        write_csv(output_path, existing)
        print(
            f"  status={result_row['synth_status']} "
            f"area={result_row.get('total_cell_area', '')} "
            f"delay={result_row.get('critical_path_ns', '')}",
            flush=True,
        )
        run_count += 1

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
