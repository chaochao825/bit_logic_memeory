#!/usr/bin/env python3
"""Run reproducible DC sweeps for hardwired VQ codebook arithmetic."""

from __future__ import annotations

import argparse
import csv
import hashlib
import json
import os
import re
import shutil
import subprocess
import time
from pathlib import Path
from typing import Dict, Iterable, Mapping, MutableMapping, Sequence

if __package__:
    from . import run_eda_sweep as eda
    from . import vq_experiment
else:
    import run_eda_sweep as eda
    import vq_experiment


def read_csv(path: Path) -> list[Dict[str, str]]:
    if not path.exists():
        return []
    with path.open(newline="", encoding="utf-8") as handle:
        return list(csv.DictReader(handle))


def run_process(
    command: Sequence[str],
    cwd: Path,
    log_path: Path,
) -> subprocess.CompletedProcess[str]:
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


def synthesis_artifact_root(run_dir: Path) -> Path:
    return (
        run_dir
        / "remote_bundle"
        / "stages"
        / "syn"
        / "artifacts"
    )


def has_required_local_artifacts(
    run_dir: Path,
    top_module: str,
) -> bool:
    artifact_root = synthesis_artifact_root(run_dir)
    return (
        any((artifact_root / "log").glob("codex_*.log"))
        and (artifact_root / "netlist" / f"{top_module}.v").is_file()
    )


def has_valid_payload(run_dir: Path) -> bool:
    payload_path = run_dir / "payload.json"
    if not payload_path.is_file():
        return False
    try:
        payload = json.loads(
            payload_path.read_text(encoding="utf-8-sig")
        )
    except (json.JSONDecodeError, OSError, UnicodeError):
        return False
    return (
        isinstance(payload, dict)
        and isinstance(payload.get("results"), list)
        and bool(payload["results"])
    )


def prepare_parse_run_dir(
    run_dir: Path | None,
    manifest_row: Mapping[str, str],
    repo_root: Path,
    eda_root: Path,
    profile: str,
    remote_result_root: str,
) -> Path | None:
    """Recover long-path DC artifacts into a short local parse cache."""
    if run_dir is None:
        return run_dir
    if (
        has_valid_payload(run_dir)
        and has_required_local_artifacts(
            run_dir, manifest_row["top_module"]
        )
    ):
        return run_dir

    cache_key = hashlib.sha256(run_dir.name.encode("utf-8")).hexdigest()[:12]
    cache = repo_root / "work" / "cbrec" / cache_key
    original_artifacts = synthesis_artifact_root(run_dir)
    cached_artifacts = synthesis_artifact_root(cache)
    cache.mkdir(parents=True, exist_ok=True)
    payload = run_dir / "payload.json"
    if has_valid_payload(run_dir):
        shutil.copy2(payload, cache / "payload.json")
    for category in ("report", "flist", "sdc"):
        source = original_artifacts / category
        if source.is_dir():
            shutil.copytree(
                source,
                cached_artifacts / category,
                dirs_exist_ok=True,
            )

    download_script = eda_root / "scripts" / "ssh-download.ps1"
    if not download_script.is_file():
        return cache
    top = manifest_row["top_module"]
    remote_run = remote_result_root.rstrip("/") + "/" + run_dir.name
    remote_base = (
        remote_run + "/stages/syn/artifacts"
    )
    recovery_log_dir = cache / "recovery"
    targets = (
        (
            f"{remote_run}/payload.json",
            cache / "payload.json",
        ),
        (
            f"{remote_base}/log/codex_{top}.log",
            cached_artifacts / "log" / f"codex_{top}.log",
        ),
        (
            f"{remote_base}/netlist/{top}.v",
            cached_artifacts / "netlist" / f"{top}.v",
        ),
    )
    for remote_path, local_path in targets:
        if (
            local_path.name == "payload.json"
            and has_valid_payload(cache)
        ) or (
            local_path.name != "payload.json"
            and local_path.is_file()
        ):
            continue
        local_path.parent.mkdir(parents=True, exist_ok=True)
        run_process(
            [
                "powershell.exe",
                "-NoProfile",
                "-ExecutionPolicy",
                "Bypass",
                "-File",
                str(download_script),
                "-Profile",
                profile,
                "-RemotePath",
                remote_path,
                "-LocalPath",
                str(local_path),
            ],
            eda_root,
            recovery_log_dir / f"{local_path.name}.download.log",
        )
    return cache


def split_sources(row: Mapping[str, str], repo_root: Path) -> list[Path]:
    sources = []
    for value in row["rtl_file"].split(","):
        source = (repo_root / value.strip()).resolve()
        if not source.is_file():
            raise FileNotFoundError(source)
        if repo_root not in source.parents:
            raise ValueError(f"RTL source escapes repository: {source}")
        sources.append(source)
    return sources


def select_rows(
    rows: Iterable[Dict[str, str]],
    design_kinds: set[str],
    methods: set[str],
    codebook_hashes: set[str],
    vector_dims: set[int],
    reuse_rows: set[int],
) -> list[Dict[str, str]]:
    selected = []
    seen_tops = set()
    for row in rows:
        if design_kinds and row.get("design_kind", "") not in design_kinds:
            continue
        if methods and row.get("method", "") not in methods:
            continue
        if (
            codebook_hashes
            and row.get("codebook_sha256_16", "") not in codebook_hashes
            and row.get("design_kind", "") != "scalar_partial_tile"
        ):
            continue
        if vector_dims and int(row["vector_dim"]) not in vector_dims:
            continue
        row_reuse = row.get("reuse_rows", "")
        if reuse_rows and row_reuse and int(row_reuse) not in reuse_rows:
            continue
        top = row["top_module"]
        if top in seen_tops:
            continue
        seen_tops.add(top)
        selected.append(row)
    selected.sort(
        key=lambda row: (
            int(row.get("vector_dim", 0)),
            int(row.get("reuse_rows") or 0),
            row.get("codebook_sha256_16", ""),
            row.get("method", ""),
        )
    )
    return selected


def finite_float(value: object) -> float | None:
    try:
        result = float(value)
    except (TypeError, ValueError):
        return None
    return result


def _int_value(value: object, default: int = 1) -> int:
    try:
        return int(value)
    except (TypeError, ValueError):
        return default


def classify_generated_output_warnings(
    log_text: str,
    manifest_row: Mapping[str, str],
    repo_root: Path,
) -> dict[str, object]:
    design_kind = manifest_row.get("design_kind", "")
    if design_kind not in {
        "codebook_engine",
        "vq_partial_tile",
        "scalar_partial_tile",
    }:
        return {
            "generated_output_warning_expected": False,
            "generated_output_warning_classification": "not_applicable",
            "generated_constant_output_bit_count": 0,
            "generated_alias_pair_count": 0,
            "generated_input_feedthrough_count": 0,
            "generated_ver318_expected": False,
        }
    output_port = (
        "o_partial_flat"
        if design_kind in {"codebook_engine", "vq_partial_tile"}
        else "o_partial_flat"
    )
    lane_width = int(manifest_row["partial_width"])
    lane_count = (
        int(manifest_row["codebook_size"])
        if design_kind in {"codebook_engine", "vq_partial_tile"}
        else int(manifest_row["reuse_rows"])
    )
    escaped_port = re.escape(output_port)
    lint52_bits = {
        int(bit)
        for bit in re.findall(
            rf"output port '{escaped_port}\[(\d+)\]' is connected directly "
            rf"to 'logic 0'\. \(LINT-52\)",
            log_text,
        )
    }
    lint31_pairs = [
        (design, int(left), int(right))
        for design, left, right in re.findall(
            rf"Warning: In design '([^']+)', output port "
            rf"'{escaped_port}\[(\d+)\]' is connected directly "
            rf"to output port '{escaped_port}\[(\d+)\]'\. \(LINT-31\)",
            log_text,
        )
    ]
    lint29_feedthroughs = [
        (design, int(input_bit), int(output_bit))
        for design, input_bit, output_bit in re.findall(
            rf"Warning: In design '([^']+)', input port "
            rf"'i_x_flat\[(\d+)\]' is connected directly to output port "
            rf"'{escaped_port}\[(\d+)\]'\. \(LINT-29\)",
            log_text,
        )
    ]
    has_lint31 = "(LINT-31)" in log_text
    has_lint52 = "(LINT-52)" in log_text
    has_lint29 = "(LINT-29)" in log_text
    top_name = re.escape(str(manifest_row.get("top_module", "")))
    top_output_warning = (
        design_kind == "vq_partial_tile"
        and re.search(
            rf"Warning: In design '{top_name}', (?:output port|port) "
            r"'o_selected_flat\[\d+\]'.*"
            r"\((?:LINT-28|LINT-31|LINT-52)\)",
            log_text,
        )
        is not None
    )
    all_bits = lint52_bits | {
        bit for _, left, right in lint31_pairs for bit in (left, right)
    } | {
        output_bit for _, _, output_bit in lint29_feedthroughs
    }
    try:
        source_files = split_sources(manifest_row, repo_root)
    except FileNotFoundError:
        source_files = []
    engine_source = source_files[0] if source_files else None
    engine_name = engine_source.stem if engine_source is not None else ""
    engine_text = (
        engine_source.read_text(encoding="utf-8", errors="ignore")
        if engine_source is not None and engine_source.is_file()
        else ""
    )
    codebook_hash = str(manifest_row.get("codebook_sha256_16", ""))
    generated_assignments = re.findall(
        rf"assign\s+{escaped_port}\[(\d+)\*PW\s+\+:\s+PW\]\s*=\s*"
        r"(?P<rhs>.*?);",
        engine_text,
    )
    generated_assignment_lanes = {
        int(lane) for lane, _ in generated_assignments
    }
    codebook_source_provenance = (
        design_kind in {"codebook_engine", "vq_partial_tile"}
        and bool(codebook_hash)
        and f"// codebook_sha256_16={codebook_hash}" in engine_text
        and re.search(rf"\bmodule\s+{re.escape(engine_name)}\b", engine_text)
        is not None
        and generated_assignment_lanes == set(range(lane_count))
        and all(output_port not in rhs for _, rhs in generated_assignments)
    )
    cross_lane_pairs = [
        (design, left, right)
        for design, left, right in lint31_pairs
        if left // lane_width != right // lane_width
    ]
    input_width = (
        int(manifest_row.get("vector_dim", 0))
        * int(manifest_row.get("x_width", 0))
    )
    codebook_bit_sharing_expected = (
        codebook_source_provenance
        and all(
            design.startswith(engine_name)
            and design != str(manifest_row.get("top_module", ""))
            for design, _, _ in cross_lane_pairs
        )
        and all(
            design.startswith(engine_name)
            and design != str(manifest_row.get("top_module", ""))
            and 0 <= input_bit < input_width
            and 0 <= output_bit < lane_width * lane_count
            for design, input_bit, output_bit in lint29_feedthroughs
        )
    )
    if top_output_warning:
        classification = "top_selected_output_warning"
        expected = False
    elif not has_lint31 and not has_lint52 and not has_lint29:
        classification = "not_present"
        expected = False
    elif any(bit < 0 or bit >= lane_width * lane_count for bit in all_bits):
        classification = "output_bit_out_of_range"
        expected = False
    elif cross_lane_pairs and not codebook_bit_sharing_expected:
        classification = "cross_lane_output_alias"
        expected = False
    elif lint29_feedthroughs and not codebook_bit_sharing_expected:
        classification = "unverified_input_output_feedthrough"
        expected = False
    elif has_lint31 and not lint31_pairs:
        classification = "unparsed_lint31"
        expected = False
    elif has_lint29 and not lint29_feedthroughs:
        classification = "unparsed_lint29"
        expected = False
    else:
        zero_lanes = {}
        for bit in lint52_bits:
            zero_lanes.setdefault(bit // lane_width, set()).add(bit % lane_width)
        complete = set(range(lane_width))
        if any(bits != complete for bits in zero_lanes.values()):
            classification = "partial_zero_output_lane"
            expected = False
        else:
            expected = True
            classification = "same_lane_aliases_and_complete_zero_lanes"
            if cross_lane_pairs or lint29_feedthroughs:
                classification = (
                    "audited_codebook_bit_sharing_and_complete_zero_lanes"
                )
            if zero_lanes:
                rtl_text = "\n".join(
                    path.read_text(encoding="utf-8", errors="ignore")
                    for path in source_files
                )
                for lane in zero_lanes:
                    width_pattern = (
                        rf"(?:PW-1:0|{lane_width - 1}:0)"
                    )
                    zero_wire = re.search(
                        rf"\bwire\s+signed\s+\[{width_pattern}\]\s+"
                        rf"(?P<name>[A-Za-z_][A-Za-z0-9_]*_r{lane}_zero)"
                        rf"\s*=\s*'0\s*;",
                        rtl_text,
                    )
                    if zero_wire is None:
                        expected = False
                        classification = "zero_lane_source_not_explicit"
                        break
                    zero_name = zero_wire.group("name")
                    assignment = re.search(
                        rf"assign\s+{escaped_port}\[{lane}\*PW\s+\+:\s+PW\]"
                        rf"\s*=\s*(?:"
                        rf"\$unsigned\({re.escape(zero_name)}\)"
                        rf"|\$unsigned\(\$signed\({re.escape(zero_name)}\)\)"
                        rf")\s*;",
                        rtl_text,
                    )
                    if assignment is None:
                        expected = False
                        classification = "zero_lane_assignment_missing"
                        break

    ver318_lines = re.findall(
        r"^Warning:\s+(.+?):\d+: signed to unsigned part selection occurs\. "
        r"\(VER-318\)\s*$",
        log_text,
        flags=re.MULTILINE,
    )
    if ver318_lines:
        source_names = {
            path.name for path in source_files
        }
        ver318_expected = all(
            Path(path).name in source_names for path in ver318_lines
        )
    else:
        ver318_expected = False
    return {
        "generated_output_warning_expected": expected,
        "generated_output_warning_classification": classification,
        "generated_constant_output_bit_count": len(lint52_bits),
        "generated_alias_pair_count": len(lint31_pairs),
        "generated_input_feedthrough_count": len(lint29_feedthroughs),
        "generated_ver318_expected": ver318_expected,
    }


def classify_selector_output_warnings(
    log_text: str,
    manifest_row: Mapping[str, str],
    repo_root: Path,
) -> dict[str, object]:
    if manifest_row.get("design_kind") != "vq_partial_tile":
        return {
            "selector_output_warning_expected": True,
            "selector_output_warning_classification": "not_applicable",
            "selector_sign_extension_alias_count": 0,
        }
    sources = split_sources(manifest_row, repo_root)
    selector_name = sources[1].stem
    top_name = manifest_row["top_module"]
    partial_width = int(manifest_row["partial_width"])
    reuse_rows = int(manifest_row["reuse_rows"])
    pairs = [
        (design, int(left), int(right))
        for design, left, right in re.findall(
            r"Warning: In design '([^']+)', output port "
            r"'o_selected_flat\[(\d+)\]' is connected directly to "
            r"output port 'o_selected_flat\[(\d+)\]'\. \(LINT-31\)",
            log_text,
        )
    ]
    constant_outputs = re.findall(
        r"Warning: In design '([^']+)', output port "
        r"'o_selected_flat\[(\d+)\]' is connected directly to "
        r"'logic [01]'\. \(LINT-52\)",
        log_text,
    )
    any_selected_warning = re.search(
        r"Warning: In design '[^']+', (?:output port|port) "
        r"'o_selected_flat\[\d+\]'.*\((?:LINT-28|LINT-31|LINT-52)\)",
        log_text,
    )
    if any_selected_warning is None:
        return {
            "selector_output_warning_expected": True,
            "selector_output_warning_classification": "not_present",
            "selector_sign_extension_alias_count": 0,
        }
    expected_lanes = set(range(reuse_rows))
    alias_lanes = {
        left // partial_width for _, left, _ in pairs
    }
    expected = (
        not constant_outputs
        and bool(pairs)
        and alias_lanes == expected_lanes
        and len(pairs) == reuse_rows
        and all(
            design.startswith(selector_name)
            and design != top_name
            and 0 <= left < reuse_rows * partial_width
            and 0 <= right < reuse_rows * partial_width
            and left // partial_width == right // partial_width
            and left % partial_width == partial_width - 1
            and right % partial_width == partial_width - 2
            for design, left, right in pairs
        )
    )
    return {
        "selector_output_warning_expected": expected,
        "selector_output_warning_classification": (
            "audited_lane_sign_extension"
            if expected
            else "unexpected_selected_output_warning"
        ),
        "selector_sign_extension_alias_count": len(pairs),
    }


def classify_vq_hierarchy_warnings(
    log_text: str,
    manifest_row: Mapping[str, str],
    repo_root: Path,
) -> dict[str, object]:
    if manifest_row.get("design_kind") != "vq_partial_tile":
        return {
            "vq_hierarchy_warning_expected": False,
            "vq_hierarchy_warning_classification": "not_applicable",
            "vq_pruned_child_output_bit_count": 0,
            "vq_unreachable_default_count": 0,
            "vq_unconnected_placeholder_count": 0,
        }

    sources = split_sources(manifest_row, repo_root)
    if len(sources) < 3:
        return {
            "vq_hierarchy_warning_expected": False,
            "vq_hierarchy_warning_classification": "incomplete_source_closure",
            "vq_pruned_child_output_bit_count": 0,
            "vq_unreachable_default_count": 0,
            "vq_unconnected_placeholder_count": 0,
        }
    engine_name = sources[0].stem
    selector_name = sources[1].stem
    top_name = manifest_row["top_module"]
    codebook_size = int(manifest_row["codebook_size"])
    partial_width = int(manifest_row["partial_width"])
    reuse_rows = int(manifest_row["reuse_rows"])
    index_width = max(1, (codebook_size - 1).bit_length())

    lint28 = [
        (design, int(bit))
        for design, bit in re.findall(
            r"Warning: In design '([^']+)', port "
            r"'o_partial_flat\[(\d+)\]' is not connected to any nets\. "
            r"\(LINT-28\)",
            log_text,
        )
    ]
    has_lint28 = "(LINT-28)" in log_text
    lint28_expected = (
        (not has_lint28 or bool(lint28))
        and all(design.startswith(engine_name) for design, _ in lint28)
        and all(
            0 <= bit < codebook_size * partial_width for _, bit in lint28
        )
    )

    lint33_lines = re.findall(
        r"Warning: In design '([^']+)', the same net is connected to more "
        r"than one pin on submodule '([^']+)'\. \(LINT-33\)",
        log_text,
    )
    has_lint33 = "(LINT-33)" in log_text
    lint33_expected = (
        (not has_lint33 or bool(lint33_lines))
        and all(
            design == top_name and instance == "u_selector"
            for design, instance in lint33_lines
        )
    )

    elab_paths = re.findall(
        r"Warning:\s+(.+?):\d+: DEFAULT branch of CASE statement cannot "
        r"be reached\. \(ELAB-311\)",
        log_text,
    )
    exhaustive_selector = codebook_size == (1 << index_width)
    has_elab311 = "(ELAB-311)" in log_text
    elab_expected = (
        (
            not has_elab311
            or (
                exhaustive_selector
                and len(elab_paths) == reuse_rows
                and all(Path(path).name == selector_name + ".sv" for path in elab_paths)
            )
        )
    )

    vo11 = re.findall(
        r"Warning: Verilog writer has added (\d+) nets to module "
        r"([A-Za-z_][A-Za-z0-9_]*) using SYNOPSYS_UNCONNECTED_ as prefix\."
        r".*?\(VO-11\)",
        log_text,
    )
    has_vo11 = "(VO-11)" in log_text
    unique_pruned_bits = {bit for _, bit in lint28}
    vo11_expected = (
        (not has_vo11 or bool(vo11))
        and all(
            module == top_name
            and int(count) == len(unique_pruned_bits)
            for count, module in vo11
        )
    )

    expected = all(
        (
            lint28_expected,
            lint33_expected,
            elab_expected,
            vo11_expected,
        )
    )
    if expected:
        classification = "audited_child_output_pruning"
    elif not lint28_expected:
        classification = "unexpected_lint28"
    elif not lint33_expected:
        classification = "unexpected_lint33"
    elif not elab_expected:
        classification = "unexpected_elab311"
    else:
        classification = "unexpected_vo11"
    return {
        "vq_hierarchy_warning_expected": expected,
        "vq_hierarchy_warning_classification": classification,
        "vq_pruned_child_output_bit_count": len(unique_pruned_bits),
        "vq_unreachable_default_count": len(elab_paths),
        "vq_unconnected_placeholder_count": sum(
            int(count) for count, _ in vo11
        ),
    }


def parse_dc_optimization_evidence(log_text: str) -> dict[str, object]:
    def elapsed(label: str) -> float | str:
        match = re.search(
            rf"(?m)^\s*{re.escape(label)}:\s+([0-9]+(?:\.[0-9]+)?)\s*$",
            log_text,
        )
        return float(match.group(1)) if match else ""

    return {
        "dc_simplifying_design_stage": "Simplifying Design '" in log_text,
        "dc_mapping_optimization_stage": (
            "Beginning Mapping Optimizations" in log_text
        ),
        "dc_global_optimization_stage": (
            "Beginning Global Optimizations" in log_text
        ),
        "dc_delay_optimization_stage": (
            "Beginning Delay Optimization" in log_text
        ),
        "dc_leakage_optimization_stage": (
            "Beginning Leakage Power Optimization" in log_text
        ),
        "dc_resource_sharing_seconds": elapsed("Resource Sharing"),
        "dc_mapping_optimization_seconds": elapsed(
            "Mapping Optimization"
        ),
        "flow_flatten_requested": "ungroup -flatten -all" in log_text,
    }


def normalize_generated_run(
    row: MutableMapping[str, object],
    manifest_row: Mapping[str, str],
    run_dir: Path | None,
    repo_root: Path,
) -> None:
    if run_dir is None:
        return
    log_dir = (
        run_dir
        / "remote_bundle"
        / "stages"
        / "syn"
        / "artifacts"
        / "log"
    )
    logs = list(log_dir.glob("codex_*.log"))
    if not logs:
        return
    log_text = logs[0].read_text(encoding="utf-8", errors="ignore")
    row.update(parse_dc_optimization_evidence(log_text))
    classification = classify_generated_output_warnings(
        log_text, manifest_row, repo_root
    )
    row.update(classification)
    hierarchy = classify_vq_hierarchy_warnings(
        log_text, manifest_row, repo_root
    )
    row.update(hierarchy)
    selector_outputs = classify_selector_output_warnings(
        log_text, manifest_row, repo_root
    )
    row.update(selector_outputs)
    expected_ids = {"UID-348"}
    if classification["generated_output_warning_expected"]:
        if classification["generated_input_feedthrough_count"]:
            expected_ids.add("LINT-29")
        if "(LINT-31)" in log_text:
            expected_ids.add("LINT-31")
        if "(LINT-52)" in log_text:
            expected_ids.add("LINT-52")
    if classification["generated_ver318_expected"]:
        expected_ids.add("VER-318")
    if hierarchy["vq_hierarchy_warning_expected"]:
        for warning_id in ("ELAB-311", "LINT-28", "LINT-33", "VO-11"):
            if f"({warning_id})" in log_text:
                expected_ids.add(warning_id)
    if selector_outputs["selector_output_warning_expected"]:
        if selector_outputs["selector_sign_extension_alias_count"]:
            expected_ids.add("LINT-31")
    if row.get("vo4_expected") in {True, "True"}:
        expected_ids.add("VO-4")
    warning_ids = {
        value
        for value in str(row.get("warning_ids", "")).split(",")
        if value
    }
    unexpected = sorted(warning_ids - expected_ids)
    row["unexpected_warning_ids"] = ",".join(unexpected)
    raw_check = _int_value(row.get("check_design_warnings"))
    expected_check = (
        int(classification["generated_constant_output_bit_count"])
        if classification["generated_output_warning_expected"]
        else 0
    )
    if (
        manifest_row.get("design_kind") == "vq_partial_tile"
        and classification["generated_output_warning_expected"]
        and hierarchy["vq_hierarchy_warning_expected"]
        and selector_outputs["selector_output_warning_expected"]
    ):
        row["effective_check_design_warnings"] = 0
    else:
        row["effective_check_design_warnings"] = max(
            0, raw_check - expected_check
        )
    healthy = (
        _int_value(row.get("dc_returncode")) == 0
        and _int_value(row.get("dc_error_markers")) == 0
        and _int_value(row.get("constraint_violations")) == 0
        and _int_value(row.get("timing_violations")) == 0
        and _int_value(row.get("effective_check_design_warnings")) == 0
        and _int_value(row.get("black_box_count")) == 0
        and _int_value(row.get("error_line_count")) == 0
    )
    if not healthy:
        row["synth_status"] = "FAIL"
        row["failure_reason"] = "DC/report health gate failed"
    elif unexpected:
        row["synth_status"] = "WARN"
        row["failure_reason"] = "unexpected warning IDs"
    else:
        row["synth_status"] = "PASS"
        row["failure_reason"] = ""


def add_comparisons(rows: list[MutableMapping[str, object]]) -> None:
    direct_engines = {}
    scalar_tiles = {}
    for row in rows:
        if row.get("synth_status") not in {"PASS", "WARN"}:
            continue
        key_clock = str(row.get("clock_period_ns", ""))
        if row.get("design_kind") == "codebook_engine" and row.get("method") == "direct":
            direct_engines[
                (row.get("codebook_sha256_16", ""), key_clock)
            ] = row
        if row.get("design_kind") == "scalar_partial_tile":
            scalar_tiles[
                (
                    str(row.get("vector_dim", "")),
                    str(row.get("reuse_rows", "")),
                    key_clock,
                )
            ] = row

    for row in rows:
        area = finite_float(row.get("total_cell_area"))
        delay = finite_float(row.get("critical_path_ns"))
        clock = str(row.get("clock_period_ns", ""))
        if row.get("design_kind") == "codebook_engine":
            baseline = direct_engines.get(
                (row.get("codebook_sha256_16", ""), clock)
            )
            baseline_area = (
                finite_float(baseline.get("total_cell_area")) if baseline else None
            )
            baseline_delay = (
                finite_float(baseline.get("critical_path_ns")) if baseline else None
            )
            row["direct_engine_area"] = (
                "" if baseline_area is None else baseline_area
            )
            row["area_change_vs_direct_pct"] = (
                ""
                if area is None or baseline_area in {None, 0.0}
                else 100.0 * (area / baseline_area - 1.0)
            )
            row["delay_change_vs_direct_pct"] = (
                ""
                if delay is None or baseline_delay in {None, 0.0}
                else 100.0 * (delay / baseline_delay - 1.0)
            )
        elif row.get("design_kind") == "vq_partial_tile":
            baseline = scalar_tiles.get(
                (
                    str(row.get("vector_dim", "")),
                    str(row.get("reuse_rows", "")),
                    clock,
                )
            )
            baseline_area = (
                finite_float(baseline.get("total_cell_area")) if baseline else None
            )
            baseline_delay = (
                finite_float(baseline.get("critical_path_ns")) if baseline else None
            )
            row["scalar_tile_area"] = (
                "" if baseline_area is None else baseline_area
            )
            row["area_reduction_vs_scalar_pct"] = (
                ""
                if area is None or baseline_area in {None, 0.0}
                else 100.0 * (1.0 - area / baseline_area)
            )
            row["delay_change_vs_scalar_pct"] = (
                ""
                if delay is None or baseline_delay in {None, 0.0}
                else 100.0 * (delay / baseline_delay - 1.0)
            )
            row["area_break_even_pass"] = bool(
                area is not None
                and baseline_area is not None
                and area < baseline_area
            )


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--repo-root",
        type=Path,
        default=Path(__file__).resolve().parents[1],
    )
    parser.add_argument(
        "--manifest",
        type=Path,
        default=Path("results/codebook_rtl_manifest.csv"),
    )
    default_eda = Path(__file__).resolve().parents[2] / "eda_flow"
    parser.add_argument(
        "--eda-root",
        type=Path,
        default=Path(os.environ.get("BIT_LOGIC_EDA_ROOT", default_eda)),
    )
    parser.add_argument("--profile", default="169")
    parser.add_argument(
        "--remote-rtl-dir",
        default="/home/asic5/EDA_flow/rtl/src/vq_codebook",
    )
    parser.add_argument(
        "--remote-result-root",
        default="/home/asic5/EDA_flow/results/codex",
    )
    parser.add_argument(
        "--clock-period-ns",
        nargs="+",
        type=float,
        default=[2.0],
    )
    parser.add_argument(
        "--design-kinds",
        nargs="*",
        default=["codebook_engine", "vq_partial_tile", "scalar_partial_tile"],
    )
    parser.add_argument("--methods", nargs="*", default=[])
    parser.add_argument("--codebook-hashes", nargs="*", default=[])
    parser.add_argument("--vector-dims", nargs="*", type=int, default=[])
    parser.add_argument("--reuse-rows", nargs="*", type=int, default=[])
    parser.add_argument("--max-runs", type=int, default=0)
    parser.add_argument("--skip-upload", action="store_true")
    parser.add_argument("--dry-run", action="store_true")
    parser.add_argument("--reparse-only", action="store_true")
    parser.add_argument(
        "--codebook-output",
        type=Path,
        default=Path("results/codebook_synthesis.csv"),
    )
    parser.add_argument(
        "--gemv-output",
        type=Path,
        default=Path("results/vq_gemv_synthesis.csv"),
    )
    return parser


def main() -> int:
    args = build_parser().parse_args()
    repo_root = args.repo_root.resolve()
    eda_root = args.eda_root.resolve()
    manifest_path = (
        args.manifest
        if args.manifest.is_absolute()
        else repo_root / args.manifest
    )
    rows = select_rows(
        read_csv(manifest_path),
        set(args.design_kinds),
        set(args.methods),
        set(args.codebook_hashes),
        set(args.vector_dims),
        set(args.reuse_rows),
    )
    if not rows:
        raise SystemExit("no manifest rows matched the synthesis selection")

    output_paths = {
        "codebook_engine": (
            args.codebook_output
            if args.codebook_output.is_absolute()
            else repo_root / args.codebook_output
        ),
        "gemv": (
            args.gemv_output
            if args.gemv_output.is_absolute()
            else repo_root / args.gemv_output
        ),
    }
    existing = {
        "codebook_engine": [
            dict(row) for row in read_csv(output_paths["codebook_engine"])
        ],
        "gemv": [dict(row) for row in read_csv(output_paths["gemv"])],
    }
    manifest_by_top = {row["top_module"]: row for row in rows}
    if args.reparse_only:
        reparsed_count = 0
        for bucket_name, bucket in existing.items():
            refreshed = []
            for old_row in bucket:
                manifest_row = manifest_by_top.get(
                    str(old_row.get("top_module", ""))
                )
                run_id = str(old_row.get("eda_run_id", ""))
                if manifest_row is None or not run_id:
                    refreshed.append(old_row)
                    continue
                run_dir = eda_root / "results" / run_id
                constraints = {
                    key: old_row.get(key, "")
                    for key in (
                        "eda_profile",
                        "clock_period_ns",
                        "clock_uncertainty_ns",
                        "input_delay_ratio",
                        "output_delay_ratio",
                        "area_constraint_mode",
                        "compile_mode",
                        "compile_effort",
                        "clock_model",
                        "rtl_source_closure",
                    )
                }
                parse_run_dir = prepare_parse_run_dir(
                    run_dir,
                    manifest_row,
                    repo_root,
                    eda_root,
                    args.profile,
                    args.remote_result_root,
                )
                result = eda.collect_run(
                    manifest_row,
                    parse_run_dir,
                    _int_value(old_row.get("wrapper_returncode"), 0),
                    constraints,
                    repo_root,
                )
                result["eda_run_id"] = run_dir.name
                result["eda_run_dir"] = (
                    f"external://eda-archive/{run_dir.name}"
                )
                normalize_generated_run(
                    result, manifest_row, parse_run_dir, repo_root
                )
                refreshed.append(result)
                reparsed_count += 1
            existing[bucket_name] = refreshed
            add_comparisons(refreshed)
            vq_experiment.write_csv(output_paths[bucket_name], refreshed)
        print(f"REPARSED_RUNS={reparsed_count}")
        return 0
    stamp = time.strftime("%Y%m%d-%H%M%S")
    log_root = repo_root / "work" / "codebook_synthesis" / stamp
    upload_script = eda_root / "scripts" / "ssh-upload.ps1"
    ssh_script = eda_root / "scripts" / "ssh-run.ps1"
    run_script = eda_root / "scripts" / "eda-run.ps1"
    if not all(path.is_file() for path in (upload_script, ssh_script, run_script)):
        raise FileNotFoundError("EDA wrapper scripts are incomplete")

    source_paths = {}
    for row in rows:
        for source in split_sources(row, repo_root):
            previous = source_paths.get(source.name)
            if previous is not None and previous.read_bytes() != source.read_bytes():
                raise ValueError(f"remote basename collision: {source.name}")
            source_paths[source.name] = source

    if not args.skip_upload and not args.dry_run:
        mkdir = run_process(
            [
                "powershell.exe",
                "-NoProfile",
                "-ExecutionPolicy",
                "Bypass",
                "-File",
                str(ssh_script),
                "-Profile",
                args.profile,
                "-Command",
                f"mkdir -p '{args.remote_rtl_dir}'",
            ],
            eda_root,
            log_root / "upload" / "mkdir.log",
        )
        if mkdir.returncode != 0:
            raise RuntimeError("failed to create remote RTL directory")
        for name, source in sorted(source_paths.items()):
            upload = run_process(
                [
                    "powershell.exe",
                    "-NoProfile",
                    "-ExecutionPolicy",
                    "Bypass",
                    "-File",
                    str(upload_script),
                    "-Profile",
                    args.profile,
                    "-LocalPath",
                    str(source),
                    "-RemotePath",
                    args.remote_rtl_dir.rstrip("/") + "/" + name,
                ],
                eda_root,
                log_root / "upload" / f"{name}.log",
            )
            if upload.returncode != 0:
                raise RuntimeError(f"failed to upload {source}")

    completed = set()
    for bucket in existing.values():
        completed.update(
            (
                str(row.get("top_module", "")),
                str(row.get("clock_period_ns", "")),
                str(row.get("compile_mode", "")),
            )
            for row in bucket
            if row.get("synth_status") in {"PASS", "WARN"}
        )

    run_count = 0
    remote_prefix = Path(args.remote_rtl_dir).name
    total = len(rows) * len(args.clock_period_ns)
    position = 0
    for period in args.clock_period_ns:
        for manifest_row in rows:
            position += 1
            key = (manifest_row["top_module"], str(period), "compile_ultra")
            if key in completed:
                print(f"[{position}/{total}] SKIP {manifest_row['top_module']}")
                continue
            if args.max_runs and run_count >= args.max_runs:
                break
            sources = split_sources(manifest_row, repo_root)
            closure = ",".join(f"{remote_prefix}/{path.name}" for path in sources)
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
                str(period),
                "-ClockUncertaintyNs",
                "0",
                "-InputDelayRatio",
                "0",
                "-OutputDelayRatio",
                "0",
                "-AreaConstraintMode",
                "none",
                "-CompileMode",
                "compile_ultra",
                "-CompileEffort",
                "default",
                "-RtlSourceFiles",
                closure,
            ]
            print(
                f"[{position}/{total}] RUN {manifest_row['top_module']} "
                f"T={period}ns",
                flush=True,
            )
            if args.dry_run:
                print(subprocess.list2cmdline(command))
                run_count += 1
                continue
            completed_run = run_process(
                command,
                eda_root,
                log_root
                / "syn"
                / f"{manifest_row['top_module']}_t{period:g}.log",
            )
            constraints = {
                "eda_profile": args.profile,
                "clock_period_ns": period,
                "clock_uncertainty_ns": 0.0,
                "input_delay_ratio": 0.0,
                "output_delay_ratio": 0.0,
                "area_constraint_mode": "none",
                "compile_mode": "compile_ultra",
                "compile_effort": "default",
                "clock_model": "virtual",
                "rtl_source_closure": closure,
            }
            run_dir = eda.extract_run_dir(completed_run.stdout)
            parse_run_dir = prepare_parse_run_dir(
                run_dir,
                manifest_row,
                repo_root,
                eda_root,
                args.profile,
                args.remote_result_root,
            )
            result = eda.collect_run(
                manifest_row,
                parse_run_dir,
                completed_run.returncode,
                constraints,
                repo_root,
            )
            if run_dir is not None:
                result["eda_run_id"] = run_dir.name
                result["eda_run_dir"] = (
                    f"external://eda-archive/{run_dir.name}"
                )
            normalize_generated_run(
                result,
                manifest_row,
                parse_run_dir,
                repo_root,
            )
            bucket_name = (
                "codebook_engine"
                if manifest_row.get("design_kind") == "codebook_engine"
                else "gemv"
            )
            bucket = existing[bucket_name]
            bucket[:] = [
                row
                for row in bucket
                if not (
                    str(row.get("top_module", ""))
                    == manifest_row["top_module"]
                    and str(row.get("clock_period_ns", "")) == str(period)
                    and str(row.get("compile_mode", "")) == "compile_ultra"
                )
            ]
            bucket.append(result)
            for values in existing.values():
                add_comparisons(values)
            vq_experiment.write_csv(output_paths[bucket_name], bucket)
            print(
                f"  status={result.get('synth_status')} "
                f"area={result.get('total_cell_area', '')} "
                f"delay={result.get('critical_path_ns', '')}",
                flush=True,
            )
            run_count += 1
        if args.max_runs and run_count >= args.max_runs:
            break

    if args.dry_run:
        print(f"DRY_RUNS={run_count}")
    else:
        for name, values in existing.items():
            add_comparisons(values)
            vq_experiment.write_csv(output_paths[name], values)
        print(f"SYNTHESIS_RUNS={run_count}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
