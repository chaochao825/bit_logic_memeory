#!/usr/bin/env python3
"""Validate and generically synthesize Chisel hierarchical-VQ projects."""

from __future__ import annotations

import argparse
import csv
import json
import os
import subprocess
import time
from pathlib import Path
from typing import Mapping, Sequence

if __package__:
    from . import summarize_synthesis_calibrated_hardware as hardware_summary
else:
    import summarize_synthesis_calibrated_hardware as hardware_summary


ROLES = {
    "direct": "direct_top",
    "hybrid": "hybrid_top",
    "exact_residual": "exact_residual_top",
}


def tool_environment(tool_root: Path) -> dict[str, str]:
    env = os.environ.copy()
    bin_dir = tool_root / "bin"
    env["PATH"] = os.pathsep.join(
        [str(bin_dir), str(tool_root / "lib"), env.get("PATH", "")]
    )
    env["YOSYSHQ_ROOT"] = str(tool_root) + os.sep
    env["VERILATOR_ROOT"] = str(tool_root / "share" / "verilator")
    return env


def load_project(project: Path) -> tuple[dict[str, object], dict[str, Path], Path]:
    status_path = project / "results" / "flow_status.json"
    status = json.loads(status_path.read_text(encoding="utf-8"))
    sources = {
        role: project / "generated" / "rtl" / f"{status[field]}.sv"
        for role, field in ROLES.items()
    }
    testbench = (
        project / "generated" / "tb" / f"{status['testbench_top']}.sv"
    )
    missing = [path for path in (*sources.values(), testbench) if not path.is_file()]
    if missing:
        raise FileNotFoundError(f"missing generated source files: {missing}")
    return status, sources, testbench


def run(
    command: Sequence[str],
    *,
    cwd: Path,
    env: Mapping[str, str],
    timeout: int,
) -> tuple[int, str, float]:
    started = time.time()
    completed = subprocess.run(
        list(command),
        cwd=cwd,
        env=dict(env),
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        text=True,
        encoding="utf-8",
        errors="replace",
        timeout=timeout,
        check=False,
    )
    return completed.returncode, completed.stdout or "", time.time() - started


def synthesize_project(
    project: Path,
    *,
    tool_root: Path,
    timeout: int,
) -> list[dict[str, object]]:
    status, sources, testbench = load_project(project)
    env = tool_environment(tool_root)
    result_dir = project / "results" / "external_validation"
    result_dir.mkdir(parents=True, exist_ok=True)
    verilator = tool_root / "bin" / "verilator.exe"
    iverilog = tool_root / "bin" / "iverilog.exe"
    vvp = tool_root / "bin" / "vvp.exe"
    yosys = tool_root / "bin" / "yosys.exe"
    rows: list[dict[str, object]] = []

    lint_pass = True
    for role, source in sources.items():
        top = str(status[ROLES[role]])
        rc, output, elapsed = run(
            [
                str(verilator),
                "--lint-only",
                "-sv",
                "-Wall",
                "-Wno-fatal",
                "--top-module",
                top,
                str(source),
            ],
            cwd=project,
            env=env,
            timeout=timeout,
        )
        (result_dir / f"verilator_lint_{role}.log").write_text(
            output, encoding="utf-8"
        )
        lint_pass &= rc == 0
        rows.append(
            {
                "project": project.name,
                "projection": status["artifact_id"].split("_d16_")[0].split("layer0_")[-1],
                "role": role,
                "top_module": top,
                "stage": "verilator_lint",
                "status": "PASS" if rc == 0 else "FAIL",
                "returncode": rc,
                "duration_seconds": round(elapsed, 3),
                "hardwired_blocks": status["hardwired_blocks"],
                "fallback_blocks": status["fallback_blocks"],
                "residual_coefficients": status["exact_residual_nonzero_coefficients"],
            }
        )

    simulation_path = result_dir / "three_way_tb.vvp"
    simulation_sources = [str(source) for source in sources.values()]
    compile_rc, compile_output, compile_elapsed = run(
        [
            str(iverilog),
            "-g2012",
            "-s",
            str(status["testbench_top"]),
            "-o",
            str(simulation_path),
            *simulation_sources,
            str(testbench),
        ],
        cwd=project,
        env=env,
        timeout=timeout,
    )
    (result_dir / "iverilog_compile.log").write_text(
        compile_output, encoding="utf-8"
    )
    sim_rc = -1
    sim_output = "simulation not run because compilation failed\n"
    sim_elapsed = 0.0
    if compile_rc == 0:
        sim_rc, sim_output, sim_elapsed = run(
            [str(vvp), str(simulation_path)],
            cwd=project,
            env=env,
            timeout=timeout,
        )
    (result_dir / "iverilog_sim.log").write_text(sim_output, encoding="utf-8")
    sim_pass = compile_rc == 0 and sim_rc == 0 and "SIM_SUMMARY PASS" in sim_output
    rows.append(
        {
            "project": project.name,
            "projection": status["artifact_id"].split("_d16_")[0].split("layer0_")[-1],
            "role": "three_way",
            "top_module": status["testbench_top"],
            "stage": "iverilog_simulation",
            "status": "PASS" if sim_pass else "FAIL",
            "returncode": sim_rc if compile_rc == 0 else compile_rc,
            "duration_seconds": round(compile_elapsed + sim_elapsed, 3),
            "hardwired_blocks": status["hardwired_blocks"],
            "fallback_blocks": status["fallback_blocks"],
            "residual_coefficients": status["exact_residual_nonzero_coefficients"],
        }
    )

    for role, source in sources.items():
        top = str(status[ROLES[role]])
        yosys_dir = result_dir / f"yosys_{role}"
        yosys_dir.mkdir(parents=True, exist_ok=True)
        stat_path = yosys_dir / "stat.json"
        netlist_path = yosys_dir / "netlist.json"
        script = "; ".join(
            [
                f'read_verilog -sv "{source.resolve().as_posix()}"',
                f"hierarchy -check -top {top}",
                "proc",
                "opt",
                "flatten",
                "opt",
                f"synth -top {top}",
                "check",
                f'tee -o "{stat_path.resolve().as_posix()}" stat -json',
                f'write_json "{netlist_path.resolve().as_posix()}"',
            ]
        )
        rc, output, elapsed = run(
            [str(yosys), "-p", script],
            cwd=project,
            env=env,
            timeout=timeout,
        )
        (yosys_dir / "yosys.log").write_text(output, encoding="utf-8")
        row: dict[str, object] = {
            "project": project.name,
            "projection": status["artifact_id"].split("_d16_")[0].split("layer0_")[-1],
            "role": role,
            "top_module": top,
            "stage": "yosys_synthesis",
            "status": "PASS" if rc == 0 and stat_path.is_file() else "FAIL",
            "returncode": rc,
            "duration_seconds": round(elapsed, 3),
            "hardwired_blocks": status["hardwired_blocks"],
            "fallback_blocks": status["fallback_blocks"],
            "residual_coefficients": status["exact_residual_nonzero_coefficients"],
            "verilator_all_pass": lint_pass,
            "three_way_sim_pass": sim_pass,
        }
        if row["status"] == "PASS":
            row.update(hardware_summary.parse_yosys_stat(stat_path))
        rows.append(row)
    return rows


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
    parser.add_argument("--project", type=Path, action="append", required=True)
    parser.add_argument(
        "--tool-root", type=Path, default=Path(r"D:\Tools\oss-cad-suite")
    )
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--timeout", type=int, default=600)
    args = parser.parse_args()
    rows: list[dict[str, object]] = []
    for project in args.project:
        rows.extend(
            synthesize_project(
                project.resolve(), tool_root=args.tool_root.resolve(), timeout=args.timeout
            )
        )
    write_csv(args.output, rows)
    failed = [row for row in rows if row["status"] != "PASS"]
    return 1 if failed else 0


if __name__ == "__main__":
    raise SystemExit(main())
