#!/usr/bin/env python3
"""Run an isolated, recoverable Design Compiler sweep for Chisel HVQ tops."""

from __future__ import annotations

import argparse
import json
import re
import subprocess
import time
from pathlib import Path
from typing import Sequence


ROLE_FIELDS = {
    "direct": "direct_top",
    "hybrid": "hybrid_top",
    "exact_residual": "exact_residual_top",
}
REPRESENTATIONS = {
    "direct": "direct_hardwired_ternary",
    "hybrid": "approximate_hierarchical_vq",
    "exact_residual": "exact_hierarchical_vq_plus_residual",
}
COMPILE_COMMAND_RE = re.compile(
    r"^\s*(compile(?:_ultra)?(?:\s+[-A-Za-z0-9_]+)*)\s*$"
)


def parse_case(value: str) -> tuple[str, Path, str]:
    parts = value.split("=", 2)
    if len(parts) != 3 or not all(parts):
        raise argparse.ArgumentTypeError(
            "case must be PROJECTION=LOCAL_PROJECT=REMOTE_SOURCE_DIR"
        )
    return parts[0], Path(parts[1]), parts[2].strip("/")


def select_new_archive(
    result_root: Path,
    *,
    top: str,
    previous: set[str],
) -> Path | None:
    candidates = [
        path
        for path in result_root.glob(f"*-syn-{top}-*")
        if path.is_dir()
        and path.name not in previous
        and (path / "payload.json").is_file()
        and (path / "summary.txt").is_file()
        and (path / "remote_bundle").is_dir()
    ]
    return max(candidates, key=lambda path: path.stat().st_mtime, default=None)


def archived_compile_command(archive: Path | None) -> str:
    if archive is None:
        return ""
    tcl_files = list(
        archive.glob(
            "remote_bundle/stages/syn/artifacts/temp_tcl/*.tcl"
        )
    )
    if len(tcl_files) != 1:
        return ""
    commands = []
    for line in tcl_files[0].read_text(
        encoding="utf-8", errors="replace"
    ).splitlines():
        match = COMPILE_COMMAND_RE.fullmatch(line)
        if match:
            commands.append(match.group(1))
    return commands[0] if len(commands) == 1 else ""


def compile_mode_from_command(command: str) -> str:
    if command.startswith("compile_ultra"):
        return "compile_ultra"
    if command == "compile" or command.startswith("compile "):
        return "compile"
    return "unknown"


def run_case(
    *,
    projection: str,
    project: Path,
    remote_source_dir: str,
    role: str,
    eda_runner: Path,
    result_root: Path,
    profile: str,
    output_dir: Path,
    timeout: int,
    print_only: bool,
) -> dict[str, object]:
    status = json.loads(
        (project / "results" / "flow_status.json").read_text(encoding="utf-8")
    )
    top = str(status[ROLE_FIELDS[role]])
    source_name = f"{top}.sv"
    remote_source = f"{remote_source_dir}/{source_name}"
    before = {path.name for path in result_root.iterdir() if path.is_dir()}
    command = [
        "powershell.exe",
        "-NoProfile",
        "-ExecutionPolicy",
        "Bypass",
        "-File",
        str(eda_runner),
        "-Stage",
        "syn",
        "-Profile",
        profile,
        "-TopModule",
        top,
        "-ClockPort",
        "gg_clk",
        "-ResetPort",
        "gg_rst_n",
        "-ClockPeriodNs",
        "6.0",
        "-CompileMode",
        "compile_ultra",
        "-CompileEffort",
        "default",
        "-AreaConstraintMode",
        "none",
        "-RtlSourceFiles",
        remote_source,
    ]
    if print_only:
        command.append("-PrintOnly")
    started = time.time()
    try:
        completed = subprocess.run(
            command,
            stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT,
            text=True,
            encoding="utf-8",
            errors="replace",
            timeout=timeout,
            check=False,
        )
        returncode = completed.returncode
        output = completed.stdout or ""
        timed_out = False
    except subprocess.TimeoutExpired as exc:
        returncode = 124
        output = (exc.stdout or "") if isinstance(exc.stdout, str) else ""
        output += "\nLOCAL_WRAPPER_TIMEOUT\n"
        timed_out = True
    elapsed = time.time() - started
    output_dir.mkdir(parents=True, exist_ok=True)
    (output_dir / f"{projection}_{role}.log").write_text(
        output, encoding="utf-8"
    )
    archive = select_new_archive(result_root, top=top, previous=before)
    compile_command = archived_compile_command(archive)
    executed_mode = compile_mode_from_command(compile_command)
    compile_mode_verified = executed_mode == "compile_ultra"
    if archive is not None and not compile_mode_verified:
        output += (
            "\nARCHIVED_COMPILE_MODE_MISMATCH "
            f"requested=compile_ultra executed={executed_mode} "
            f"command={compile_command!r}\n"
        )
        (output_dir / f"{projection}_{role}.log").write_text(
            output, encoding="utf-8"
        )
    return {
        "projection": projection,
        "role": role,
        "representation": REPRESENTATIONS[role],
        "top_module": top,
        "source_closure": remote_source,
        "clock_period_ns": 6.0,
        "compile_mode": "compile_ultra",
        "compile_mode_requested": "compile_ultra",
        "compile_mode_executed": executed_mode,
        "compile_command_executed": compile_command,
        "compile_mode_verified": compile_mode_verified,
        "compile_effort": "default",
        "area_constraint_mode": "none",
        "profile": profile,
        "generator": "chisel-7.11.0",
        "reset_style": status["reset_style"],
        "rows": status["rows"],
        "groups": status["groups"],
        "vector_dim": status["vector_dim"],
        "hardwired_blocks": status["hardwired_blocks"],
        "fallback_blocks": status["fallback_blocks"],
        "residual_coefficients": status["exact_residual_nonzero_coefficients"],
        "wrapper_returncode": returncode,
        "wrapper_timed_out": timed_out,
        "duration_seconds": round(elapsed, 3),
        "run_id": archive.name if archive is not None else "",
        "archive": str(archive) if archive is not None else "",
        "status": (
            "ARCHIVED"
            if archive is not None and compile_mode_verified
            else "ARCHIVED_MODE_MISMATCH"
            if archive is not None
            else "PRINT_ONLY"
            if print_only and returncode == 0
            else "FAILED_NO_ARCHIVE"
        ),
    }


def main(argv: Sequence[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--case", action="append", type=parse_case, required=True)
    parser.add_argument(
        "--role",
        action="append",
        choices=tuple(ROLE_FIELDS),
        help="Defaults to direct, hybrid, and exact_residual.",
    )
    parser.add_argument(
        "--eda-root",
        type=Path,
        default=Path(__file__).resolve().parents[2] / "eda_flow",
    )
    parser.add_argument("--result-root", type=Path)
    parser.add_argument("--profile", default="169")
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--timeout", type=int, default=2400)
    parser.add_argument("--print-only", action="store_true")
    args = parser.parse_args(argv)
    roles = args.role or list(ROLE_FIELDS)
    eda_root = args.eda_root.resolve()
    result_root = (args.result_root or eda_root / "results").resolve()
    eda_runner = eda_root / "scripts" / "eda-run.ps1"
    rows: list[dict[str, object]] = []
    baselines: dict[str, str] = {}
    for projection, project, remote_source_dir in args.case:
        for role in roles:
            row = run_case(
                projection=projection,
                project=project.resolve(),
                remote_source_dir=remote_source_dir,
                role=role,
                eda_runner=eda_runner,
                result_root=result_root,
                profile=args.profile,
                output_dir=args.output.resolve().parent / "dc_run_logs",
                timeout=args.timeout,
                print_only=args.print_only,
            )
            if role == "direct":
                baselines[projection] = str(row["run_id"])
            else:
                row["baseline_run_id"] = baselines.get(projection, "")
            rows.append(row)
            args.output.parent.mkdir(parents=True, exist_ok=True)
            args.output.write_text(
                json.dumps(rows, indent=2, sort_keys=True) + "\n",
                encoding="utf-8",
            )
    return 1 if any(row["status"] != "ARCHIVED" for row in rows) else 0


if __name__ == "__main__":
    raise SystemExit(main())
