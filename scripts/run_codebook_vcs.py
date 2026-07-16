#!/usr/bin/env python3
"""Run bit-exact VCS validation for generated VQ codebook RTL."""

from __future__ import annotations

import argparse
import hashlib
import json
import os
import re
import subprocess
import time
from dataclasses import dataclass
from pathlib import Path
from typing import Mapping, Sequence

if __package__:
    from . import run_eda_sweep as eda
    from . import vq_experiment
else:
    import run_eda_sweep as eda
    import vq_experiment


@dataclass(frozen=True)
class ValidationCase:
    suite_id: str
    implementation: str
    testbench: Path
    testbench_top: str
    top_module: str
    sources: tuple[Path, ...]
    expected_tests: int
    expected_comparisons: int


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


def parse_module_name(text: str) -> str:
    match = re.search(
        r"(?m)^\s*module\s+([A-Za-z_][A-Za-z0-9_$]*)\b",
        text,
    )
    if match is None:
        raise ValueError("no module declaration found")
    return match.group(1)


def parse_instances(text: str) -> dict[str, str]:
    return {
        instance: module
        for module, instance in re.findall(
            r"(?m)^\s*([A-Za-z_][A-Za-z0-9_$]*)\s+"
            r"(u_direct|u_cse|u_width|u_selector|"
            r"u_system_direct|u_system_cse|u_system_width)\s*\(",
            text,
        )
    }


def parse_localparam(text: str, name: str) -> int:
    match = re.search(
        rf"\blocalparam\s+(?:integer|int)\s+{re.escape(name)}\s*=\s*(\d+)\s*;",
        text,
    )
    if match is None:
        raise ValueError(f"missing localparam {name}")
    return int(match.group(1))


def parse_expected_tests(text: str) -> int:
    literal = re.search(r"SIM_SUMMARY PASS tests=(\d+)", text)
    if literal is not None:
        return int(literal.group(1))
    formatted = re.search(
        r'SIM_SUMMARY PASS tests=%0d[^"]*"\s*,\s*(\d+)',
        text,
    )
    if formatted is not None:
        return int(formatted.group(1))
    raise ValueError("testbench does not report a deterministic test count")


def index_sources(paths: Sequence[Path]) -> dict[str, Path]:
    indexed: dict[str, Path] = {}
    for directory in paths:
        if not directory.is_dir():
            continue
        for source in sorted(directory.glob("*.sv")):
            module = parse_module_name(
                source.read_text(encoding="utf-8", errors="ignore")
            )
            previous = indexed.get(module)
            if previous is not None and previous.read_bytes() != source.read_bytes():
                raise ValueError(f"duplicate module {module}: {previous}, {source}")
            indexed[module] = source.resolve()
    return indexed


def discover_python_cases(repo_root: Path) -> list[ValidationCase]:
    source_index = index_sources(
        [
            repo_root / "rtl" / "codebook_direct",
            repo_root / "rtl" / "codebook_signed_cse",
            repo_root / "rtl" / "vq_gemv",
        ]
    )
    cases = []
    for testbench in sorted((repo_root / "sim" / "vq_codebook").glob("tb_*.sv")):
        text = testbench.read_text(encoding="utf-8", errors="ignore")
        instances = parse_instances(text)
        required = ("u_direct", "u_cse", "u_width")
        if any(name not in instances for name in required):
            raise ValueError(f"incomplete Python RTL testbench: {testbench}")
        source_modules = [instances[name] for name in required]
        system_names = (
            "u_system_direct",
            "u_system_cse",
            "u_system_width",
        )
        has_system = all(name in instances for name in system_names)
        if any(name in instances for name in system_names) and not has_system:
            raise ValueError(f"incomplete Python system testbench: {testbench}")
        if has_system:
            wrapper_modules = [instances[name] for name in system_names]
            for module in wrapper_modules:
                wrapper_text = source_index[module].read_text(
                    encoding="utf-8", errors="ignore"
                )
                dependencies = re.findall(
                    r"(?m)^\s*([A-Za-z_][A-Za-z0-9_$]*)\s+"
                    r"#\([^;\n]*\)\s+(?:u_engine|u_selector)\s*\(",
                    wrapper_text,
                )
                source_modules.extend(dependencies)
            source_modules.extend(wrapper_modules)
        ordered_modules = list(dict.fromkeys(source_modules))
        sources = tuple(source_index[module] for module in ordered_modules)
        tests = parse_expected_tests(text)
        codebook_size = parse_localparam(text, "K")
        reuse_rows = parse_localparam(text, "R") if has_system else 0
        testbench_top = parse_module_name(text)
        cases.append(
            ValidationCase(
                suite_id=f"python_{testbench.stem.removeprefix('tb_')}",
                implementation="python_generated",
                testbench=testbench.resolve(),
                testbench_top=testbench_top,
                top_module=instances["u_direct"],
                sources=sources,
                expected_tests=tests,
                expected_comparisons=tests
                * (
                    codebook_size * len(required)
                    + reuse_rows * len(system_names)
                ),
            )
        )
    return cases


def discover_chisel_cases(repo_root: Path) -> list[ValidationCase]:
    project = repo_root / "chisel_vq_codebook"
    source_index = index_sources([project / "generated" / "rtl"])
    cases = []
    for testbench in sorted((project / "generated" / "tb").glob("tb_*.sv")):
        text = testbench.read_text(encoding="utf-8", errors="ignore")
        instances = parse_instances(text)
        required = ("u_direct", "u_cse", "u_selector")
        if any(name not in instances for name in required):
            raise ValueError(f"incomplete Chisel RTL testbench: {testbench}")
        sources = tuple(source_index[instances[name]] for name in required)
        tests = parse_expected_tests(text)
        codebook_size = parse_localparam(text, "K")
        reuse_rows = parse_localparam(text, "R")
        testbench_top = parse_module_name(text)
        cases.append(
            ValidationCase(
                suite_id=f"chisel_{testbench.stem.removeprefix('tb_chisel_vq_')}",
                implementation="chisel",
                testbench=testbench.resolve(),
                testbench_top=testbench_top,
                top_module=instances["u_direct"],
                sources=sources,
                expected_tests=tests,
                expected_comparisons=tests
                * (2 * codebook_size + reuse_rows),
            )
        )
    return cases


def discover_cases(repo_root: Path, suites: set[str]) -> list[ValidationCase]:
    cases = []
    if "python" in suites:
        cases.extend(discover_python_cases(repo_root))
    if "chisel" in suites:
        cases.extend(discover_chisel_cases(repo_root))
    if not cases:
        raise RuntimeError("no VQ RTL validation cases were discovered")
    return cases


def parse_sim_summary(text: str) -> tuple[int | None, int | None]:
    matches = list(
        re.finditer(
            r"SIM_SUMMARY\s+PASS"
            r"(?:\s+tests=(\d+))?"
            r"(?:\s+comparisons=(\d+))?",
            text,
            flags=re.IGNORECASE,
        )
    )
    if not matches:
        return None, None
    match = matches[-1]
    tests = int(match.group(1)) if match.group(1) else None
    comparisons = int(match.group(2)) if match.group(2) else None
    return tests, comparisons


def prepare_sim_log(
    run_dir: Path | None,
    repo_root: Path,
    eda_root: Path,
    profile: str,
    remote_result_root: str,
) -> str:
    if run_dir is None:
        return ""
    local_log = (
        run_dir
        / "remote_bundle"
        / "stages"
        / "sim"
        / "artifacts"
        / "log"
        / "codex_sim.log"
    )
    if local_log.is_file():
        return local_log.read_text(encoding="utf-8", errors="ignore")
    cache_key = hashlib.sha256(run_dir.name.encode("utf-8")).hexdigest()[:12]
    cached_log = repo_root / "work" / "vcsrec" / cache_key / "codex_sim.log"
    if not cached_log.is_file():
        download_script = eda_root / "scripts" / "ssh-download.ps1"
        if not download_script.is_file():
            return ""
        cached_log.parent.mkdir(parents=True, exist_ok=True)
        remote_log = (
            remote_result_root.rstrip("/")
            + "/"
            + run_dir.name
            + "/stages/sim/artifacts/log/codex_sim.log"
        )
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
                remote_log,
                "-LocalPath",
                str(cached_log),
            ],
            eda_root,
            cached_log.parent / "download.log",
        )
    if not cached_log.is_file():
        return ""
    return cached_log.read_text(encoding="utf-8", errors="ignore")


def collect_run(
    case: ValidationCase,
    run_dir: Path | None,
    wrapper_returncode: int,
    profile: str,
    rtl_source_closure: str,
    testbench_file: str,
    sim_log_text: str = "",
    repo_root: Path | None = None,
) -> dict[str, object]:
    def public_path(path: Path) -> str:
        if repo_root is None:
            return path.as_posix()
        return vq_experiment.repo_relative(path, repo_root)

    row: dict[str, object] = {
        "suite_id": case.suite_id,
        "implementation": case.implementation,
        "testbench": public_path(case.testbench),
        "testbench_top": case.testbench_top,
        "top_module": case.top_module,
        "rtl_sources": ",".join(public_path(path) for path in case.sources),
        "expected_tests": case.expected_tests,
        "expected_comparisons": case.expected_comparisons,
        "eda_profile": profile,
        "rtl_source_closure": rtl_source_closure,
        "remote_testbench_file": testbench_file,
        "wrapper_returncode": wrapper_returncode,
    }
    if run_dir is None:
        row.update(
            {
                "functional_status": "FAIL",
                "validation_status": "FAIL",
                "failure_reason": "run directory not found",
            }
        )
        return row
    row["eda_run_id"] = run_dir.name
    row["eda_run_dir"] = f"external://eda-archive/{run_dir.name}"
    payload_path = run_dir / "payload.json"
    if not payload_path.is_file():
        row.update(
            {
                "functional_status": "FAIL",
                "validation_status": "FAIL",
                "failure_reason": "payload.json missing",
            }
        )
        return row

    payload = json.loads(payload_path.read_text(encoding="utf-8-sig"))
    result = payload["results"][0]
    execution = result.get("execution", {})
    analysis = result.get("analysis", {})
    searchable = json.dumps(
        {
            "execution": execution,
            "analysis": analysis,
        },
        ensure_ascii=False,
    ) + "\n" + sim_log_text
    reported_tests, reported_comparisons = parse_sim_summary(searchable)
    has_pass = bool(analysis.get("has_pass_marker"))
    has_fail = bool(
        re.search(
            r"(?:SIM_SUMMARY\s+FAIL|DATA_MISMATCH|VALID_MISMATCH)",
            searchable,
            flags=re.IGNORECASE,
        )
    )
    execution_rc = int(execution.get("returncode", 1))
    error_markers = int(execution.get("error_markers", 0))
    warning_markers = int(execution.get("warning_markers", 0))
    count_missing = reported_tests is None or reported_comparisons is None
    count_mismatch = (
        not count_missing
        and (
            reported_tests != case.expected_tests
            or reported_comparisons != case.expected_comparisons
        )
    )
    functional_pass = (
        wrapper_returncode == 0
        and execution_rc == 0
        and error_markers == 0
        and has_pass
        and not has_fail
        and not count_missing
        and not count_mismatch
    )
    if not functional_pass:
        status = "FAIL"
        if count_mismatch:
            reason = "reported test/comparison count mismatch"
        elif count_missing:
            reason = "test/comparison count missing from VCS log"
        elif not has_pass:
            reason = "SIM_SUMMARY PASS marker missing"
        elif has_fail:
            reason = "simulation mismatch/fail marker present"
        else:
            reason = "VCS or wrapper returned an error"
    elif warning_markers:
        status = "WARN"
        reason = "functional PASS with VCS warnings"
    else:
        status = "PASS"
        reason = ""
    row.update(
        {
            "vcs_returncode": execution_rc,
            "vcs_error_markers": error_markers,
            "vcs_warning_markers": warning_markers,
            "has_pass_marker": has_pass,
            "has_fail_marker": has_fail,
            "reported_tests": reported_tests if reported_tests is not None else "",
            "reported_comparisons": (
                reported_comparisons
                if reported_comparisons is not None
                else ""
            ),
            "duration_seconds": execution.get("duration_seconds", ""),
            "sim_log_sha256_16": (
                hashlib.sha256(sim_log_text.encode("utf-8")).hexdigest()[:16]
                if sim_log_text
                else ""
            ),
            "functional_status": "PASS" if functional_pass else "FAIL",
            "validation_status": status,
            "failure_reason": reason,
        }
    )
    return row


def update_chisel_status(
    repo_root: Path,
    rows: Sequence[Mapping[str, object]],
) -> None:
    path = repo_root / "chisel_vq_codebook" / "results" / "flow_status.json"
    if not path.is_file():
        return
    chisel_rows = [
        row for row in rows if row.get("implementation") == "chisel"
    ]
    if not chisel_rows:
        return
    status = json.loads(path.read_text(encoding="utf-8"))
    status["vcs_test_status"] = (
        "PASS"
        if all(row.get("functional_status") == "PASS" for row in chisel_rows)
        else "FAIL"
    )
    status["vcs_run_ids"] = [
        row.get("eda_run_id", "") for row in chisel_rows
    ]
    status["vcs_expected_comparisons"] = sum(
        int(row.get("expected_comparisons", 0)) for row in chisel_rows
    )
    status["overall_rtl_validation_status"] = (
        "PASS"
        if status.get("emit_status") == "PASS"
        and status["vcs_test_status"] == "PASS"
        else "FAIL"
    )
    status["updated_at"] = time.strftime("%Y-%m-%d %H:%M:%S")
    vq_experiment.write_json(path, status)


def update_python_generation_status(
    repo_root: Path,
    rows: Sequence[Mapping[str, object]],
) -> None:
    path = repo_root / "results" / "codebook_rtl_generation.csv"
    if not path.is_file():
        return
    validation_by_suite = {
        str(row.get("suite_id", "")): row
        for row in rows
        if row.get("implementation") == "python_generated"
    }
    generation_rows = vq_experiment.read_csv(path)
    for row in generation_rows:
        stem = Path(row.get("testbench", "")).stem.removeprefix("tb_")
        validation = validation_by_suite.get(f"python_{stem}")
        if validation is None:
            continue
        row.setdefault("generation_status", row.get("status", ""))
        row["status"] = (
            "VCS_PASS"
            if validation.get("functional_status") == "PASS"
            else "VCS_FAIL"
        )
        row["vcs_validation_status"] = validation.get(
            "validation_status", ""
        )
        row["vcs_run_id"] = validation.get("eda_run_id", "")
        row["vcs_expected_comparisons"] = validation.get(
            "expected_comparisons", ""
        )
    vq_experiment.write_csv(path, generation_rows)


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--repo-root",
        type=Path,
        default=Path(__file__).resolve().parents[1],
    )
    parser.add_argument("--eda-root", type=Path)
    parser.add_argument("--profile", default="169")
    parser.add_argument(
        "--suites",
        nargs="+",
        choices=["python", "chisel"],
        default=["python", "chisel"],
    )
    parser.add_argument(
        "--remote-rtl-dir",
        default="/home/asic5/EDA_flow/rtl/src/vq_codebook_validation",
    )
    parser.add_argument(
        "--remote-tb-dir",
        default="/home/asic5/EDA_flow/rtl/tb/vq_codebook_validation",
    )
    parser.add_argument(
        "--remote-result-root",
        default="/home/asic5/EDA_flow/results/codex",
    )
    parser.add_argument(
        "--output",
        type=Path,
        default=Path("results/vq_rtl_validation.csv"),
    )
    parser.add_argument("--skip-upload", action="store_true")
    parser.add_argument("--dry-run", action="store_true")
    parser.add_argument("--reparse-only", action="store_true")
    args = parser.parse_args()

    repo_root = args.repo_root.resolve()
    eda_root = (
        args.eda_root.resolve()
        if args.eda_root
        else (repo_root.parent / "eda_flow").resolve()
    )
    output_path = (
        args.output
        if args.output.is_absolute()
        else repo_root / args.output
    )
    cases = discover_cases(repo_root, set(args.suites))
    cases_by_id = {case.suite_id: case for case in cases}
    existing = (
        vq_experiment.read_csv(output_path) if output_path.is_file() else []
    )

    if args.reparse_only:
        refreshed = []
        for old_row in existing:
            case = cases_by_id.get(old_row.get("suite_id", ""))
            run_id = old_row.get("eda_run_id", "")
            if case is None or not run_id:
                refreshed.append(old_row)
                continue
            refreshed.append(
                collect_run(
                    case,
                    eda_root / "results" / run_id,
                    int(old_row.get("wrapper_returncode", 0)),
                    args.profile,
                    old_row.get("rtl_source_closure", ""),
                    old_row.get("remote_testbench_file", ""),
                    prepare_sim_log(
                        eda_root / "results" / run_id,
                        repo_root,
                        eda_root,
                        args.profile,
                        args.remote_result_root,
                    ),
                    repo_root=repo_root,
                )
            )
        vq_experiment.write_csv(output_path, refreshed)
        update_chisel_status(repo_root, refreshed)
        update_python_generation_status(repo_root, refreshed)
        print(f"REPARSED_VCS_RUNS={len(refreshed)}")
        return 0

    scripts = eda_root / "scripts"
    upload_script = scripts / "ssh-upload.ps1"
    ssh_script = scripts / "ssh-run.ps1"
    run_script = scripts / "eda-run.ps1"
    if not all(path.is_file() for path in (upload_script, ssh_script, run_script)):
        raise FileNotFoundError("EDA wrapper scripts are incomplete")

    stamp = time.strftime("%Y%m%d-%H%M%S")
    log_root = repo_root / "work" / "codebook_vcs" / stamp
    all_files = {
        path.resolve()
        for case in cases
        for path in (*case.sources, case.testbench)
    }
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
                f"mkdir -p '{args.remote_rtl_dir}' '{args.remote_tb_dir}'",
            ],
            eda_root,
            log_root / "upload" / "mkdir.log",
        )
        if mkdir.returncode != 0:
            raise RuntimeError("failed to create remote VQ validation directories")
        testbench_paths = {case.testbench for case in cases}
        for source in sorted(all_files):
            remote_dir = (
                args.remote_tb_dir
                if source in testbench_paths
                else args.remote_rtl_dir
            )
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
                    remote_dir.rstrip("/") + "/" + source.name,
                ],
                eda_root,
                log_root / "upload" / f"{source.name}.log",
            )
            if upload.returncode != 0:
                raise RuntimeError(f"failed to upload {source}")

    rtl_prefix = Path(args.remote_rtl_dir).name
    tb_prefix = Path(args.remote_tb_dir).name
    rows = [
        row
        for row in existing
        if row.get("suite_id") not in cases_by_id
    ]
    for position, case in enumerate(cases, start=1):
        closure = ",".join(
            f"{rtl_prefix}/{source.name}" for source in case.sources
        )
        remote_tb = f"{tb_prefix}/{case.testbench.name}"
        command = [
            "powershell.exe",
            "-NoProfile",
            "-ExecutionPolicy",
            "Bypass",
            "-File",
            str(run_script),
            "-Stage",
            "sim",
            "-Profile",
            args.profile,
            "-TopModule",
            case.top_module,
            "-TestbenchFile",
            remote_tb,
            "-TestbenchTop",
            case.testbench_top,
            "-RtlSourceFiles",
            closure,
        ]
        print(
            f"[{position}/{len(cases)}] VCS {case.suite_id}",
            flush=True,
        )
        if args.dry_run:
            print(subprocess.list2cmdline(command))
            continue
        completed = run_process(
            command,
            eda_root,
            log_root / "sim" / f"{case.suite_id}.log",
        )
        run_dir = eda.extract_run_dir(completed.stdout)
        row = collect_run(
            case,
            run_dir,
            completed.returncode,
            args.profile,
            closure,
            remote_tb,
            prepare_sim_log(
                run_dir,
                repo_root,
                eda_root,
                args.profile,
                args.remote_result_root,
            ),
            repo_root=repo_root,
        )
        rows.append(row)
        vq_experiment.write_csv(output_path, rows)
        print(
            f"  status={row.get('validation_status')} "
            f"functional={row.get('functional_status')}",
            flush=True,
        )

    if not args.dry_run:
        vq_experiment.write_csv(output_path, rows)
        update_chisel_status(repo_root, rows)
        update_python_generation_status(repo_root, rows)
        failed = sum(row.get("functional_status") != "PASS" for row in rows)
        print(f"VCS_RUNS={len(cases)} FAILED={failed}")
        return 1 if failed else 0
    print(f"DRY_RUNS={len(cases)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
