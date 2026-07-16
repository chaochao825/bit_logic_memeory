#!/usr/bin/env python3
"""Compare Python- and Chisel-emitted VQ RTL with generic Yosys synthesis."""

from __future__ import annotations

import argparse
import json
import os
import shutil
import subprocess
import time
from collections import Counter
from dataclasses import dataclass
from pathlib import Path
from typing import Mapping, Sequence

if __package__:
    from . import vq_experiment
else:
    import vq_experiment


@dataclass(frozen=True)
class Design:
    design_id: str
    implementation: str
    role: str
    top_module: str
    source: Path


def discover_designs(repo_root: Path, stem: str) -> list[Design]:
    chisel_rtl = repo_root / "chisel_vq_codebook" / "generated" / "rtl"
    designs = [
        Design(
            "python_direct",
            "python",
            "codebook_engine",
            f"cb_direct_{stem}",
            repo_root / "rtl" / "codebook_direct" / f"cb_direct_{stem}.sv",
        ),
        Design(
            "python_signed_cse",
            "python",
            "codebook_engine",
            f"cb_cse_{stem}",
            repo_root / "rtl" / "codebook_signed_cse" / f"cb_cse_{stem}.sv",
        ),
        Design(
            "python_width_aware_cse",
            "python",
            "codebook_engine",
            f"cb_width_cse_{stem}",
            repo_root
            / "rtl"
            / "codebook_signed_cse"
            / f"cb_width_cse_{stem}.sv",
        ),
        Design(
            "chisel_direct",
            "chisel",
            "codebook_engine",
            f"ChiselCbDirect_{stem}",
            chisel_rtl / f"ChiselCbDirect_{stem}.sv",
        ),
        Design(
            "chisel_signed_cse",
            "chisel",
            "codebook_engine",
            f"ChiselCbCSE_{stem}",
            chisel_rtl / f"ChiselCbCSE_{stem}.sv",
        ),
        Design(
            "python_selector_r32",
            "python",
            "selector",
            "cb_selector_k64_r32_pw13",
            repo_root / "rtl" / "vq_gemv" / "cb_selector_k64_r32_pw13.sv",
        ),
        Design(
            "chisel_selector_r32",
            "chisel",
            "selector",
            f"ChiselCbSelector_{stem}",
            chisel_rtl / f"ChiselCbSelector_{stem}.sv",
        ),
    ]
    missing = [design.source for design in designs if not design.source.is_file()]
    if missing:
        raise FileNotFoundError(f"missing generated RTL: {missing}")
    return designs


def yosys_quote(path: Path) -> str:
    return '"' + path.resolve().as_posix().replace('"', '\\"') + '"'


def summarize_module(module: Mapping[str, object]) -> dict[str, object]:
    cells = module.get("cells", {})
    cell_types = Counter(
        str(cell.get("type", "")) for cell in cells.values()
    )
    netnames = module.get("netnames", {})
    wire_bits = sum(
        len(net.get("bits", [])) for net in netnames.values()
    )
    ports = module.get("ports", {})
    port_bits = sum(len(port.get("bits", [])) for port in ports.values())

    normalized = {
        cell_type.upper().lstrip("\\"): count
        for cell_type, count in cell_types.items()
    }

    def count_types(*names: str) -> int:
        return sum(normalized.get(name, 0) for name in names)

    return {
        "wire_count": len(netnames),
        "wire_bits": wire_bits,
        "port_count": len(ports),
        "port_bits": port_bits,
        "generic_cell_count": len(cells),
        "not_cell_count": count_types("$_NOT_"),
        "mux_cell_count": count_types("$_MUX_", "$_NMUX_"),
        "xor_xnor_cell_count": count_types("$_XOR_", "$_XNOR_"),
        "and_family_cell_count": count_types(
            "$_AND_",
            "$_ANDNOT_",
            "$_NAND_",
        ),
        "or_family_cell_count": count_types(
            "$_OR_",
            "$_ORNOT_",
            "$_NOR_",
        ),
        "generic_cell_types_json": json.dumps(
            dict(sorted(cell_types.items())),
            separators=(",", ":"),
        ),
    }


def run_design(
    yosys: Path,
    env: Mapping[str, str],
    repo_root: Path,
    work_root: Path,
    design: Design,
    version: str,
    timeout: int,
) -> dict[str, object]:
    run_dir = work_root / design.design_id
    run_dir.mkdir(parents=True, exist_ok=True)
    netlist_json = run_dir / "netlist.json"
    script = "; ".join(
        [
            f"read_verilog -sv {yosys_quote(design.source)}",
            f"hierarchy -check -top {design.top_module}",
            f"synth -top {design.top_module}",
            "check",
            f"write_json {yosys_quote(netlist_json)}",
            "stat",
        ]
    )
    started = time.time()
    completed = subprocess.run(
        [str(yosys), "-p", script],
        cwd=repo_root,
        text=True,
        encoding="utf-8",
        errors="replace",
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        env=dict(env),
        timeout=timeout,
        check=False,
    )
    elapsed = time.time() - started
    log_path = run_dir / "yosys.log"
    log_path.write_text(completed.stdout, encoding="utf-8")
    row: dict[str, object] = {
        "design_id": design.design_id,
        "implementation": design.implementation,
        "role": design.role,
        "top_module": design.top_module,
        "rtl_file": vq_experiment.repo_relative(design.source, repo_root),
        "yosys_version": version,
        "flow": "read_verilog; hierarchy; synth+ABC; check; write_json",
        "returncode": completed.returncode,
        "duration_seconds": round(elapsed, 3),
        "error_markers": completed.stdout.count("ERROR:"),
        "warning_markers": completed.stdout.count("Warning:"),
    }
    if completed.returncode != 0 or not netlist_json.is_file():
        row.update(
            {
                "status": "FAIL",
                "failure_reason": "Yosys synthesis failed",
            }
        )
        return row
    netlist = json.loads(netlist_json.read_text(encoding="utf-8"))
    modules = netlist.get("modules", {})
    module = modules.get(design.top_module) or modules.get(
        "\\" + design.top_module
    )
    if module is None:
        row.update(
            {
                "status": "FAIL",
                "failure_reason": "top module missing from Yosys JSON",
            }
        )
        return row
    row.update(summarize_module(module))
    row["status"] = "PASS"
    row["failure_reason"] = ""
    return row


def add_comparisons(rows: list[dict[str, object]]) -> None:
    by_id = {str(row["design_id"]): row for row in rows}
    pairs = {
        "chisel_direct": "python_direct",
        "chisel_signed_cse": "python_signed_cse",
        "chisel_selector_r32": "python_selector_r32",
    }
    for row in rows:
        baseline = by_id.get(pairs.get(str(row["design_id"]), ""))
        if baseline is None:
            row["matched_python_generic_cells"] = ""
            row["generic_cell_change_vs_python_pct"] = ""
            continue
        current = int(row.get("generic_cell_count", 0))
        base = int(baseline.get("generic_cell_count", 0))
        row["matched_python_generic_cells"] = base
        row["generic_cell_change_vs_python_pct"] = (
            "" if base == 0 else 100.0 * (current / base - 1.0)
        )


def find_yosys(requested: Path | None) -> Path:
    if requested is not None and requested.is_file():
        return requested.resolve()
    candidates = [
        shutil.which("yosys"),
        r"D:\Tools\oss-cad-suite\bin\yosys.exe",
    ]
    for candidate in candidates:
        if candidate and Path(candidate).is_file():
            return Path(candidate).resolve()
    raise FileNotFoundError("Yosys was not found")


def yosys_environment(yosys: Path) -> dict[str, str]:
    env = os.environ.copy()
    suite_root = yosys.parent.parent
    runtime_paths = [yosys.parent, suite_root / "lib"]
    env["PATH"] = os.pathsep.join(
        [str(path) for path in runtime_paths]
        + [env.get("PATH", "")]
    )
    return env


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--repo-root",
        type=Path,
        default=Path(__file__).resolve().parents[1],
    )
    parser.add_argument("--yosys", type=Path)
    parser.add_argument(
        "--stem",
        default="l0_q_proj_d16_k64_h815b557416b2707d",
    )
    parser.add_argument("--timeout", type=int, default=300)
    parser.add_argument(
        "--output",
        type=Path,
        default=Path("results/vq_yosys_synthesis.csv"),
    )
    args = parser.parse_args()

    repo_root = args.repo_root.resolve()
    yosys = find_yosys(args.yosys)
    env = yosys_environment(yosys)
    version_run = subprocess.run(
        [str(yosys), "-V"],
        text=True,
        encoding="utf-8",
        errors="replace",
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        env=env,
        check=False,
    )
    version = version_run.stdout.strip()
    work_root = repo_root / "work" / "vq_yosys"
    rows = [
        run_design(
            yosys,
            env,
            repo_root,
            work_root,
            design,
            version,
            args.timeout,
        )
        for design in discover_designs(repo_root, args.stem)
    ]
    add_comparisons(rows)
    output = args.output if args.output.is_absolute() else repo_root / args.output
    vq_experiment.write_csv(output, rows)
    failed = sum(row["status"] != "PASS" for row in rows)
    print(f"YOSYS_DESIGNS={len(rows)} FAILED={failed}")
    return 1 if failed else 0


if __name__ == "__main__":
    raise SystemExit(main())
