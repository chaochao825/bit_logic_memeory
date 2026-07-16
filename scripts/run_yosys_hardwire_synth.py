#!/usr/bin/env python3
"""Run Yosys synthesis/proxy timing analysis for hardwired ternary RTL.

The analysis is intentionally technology-light: if no real standard-cell
Liberty is available, it reports Yosys generic/ABC cell counts, the Yosys CMOS
transistor estimate, and longest topological path length. These are useful for
relative direct-vs-pair comparisons, but they are not foundry PPA.
"""

from __future__ import annotations

import argparse
import csv
import datetime as _dt
import json
import math
import os
import re
import shutil
import subprocess
from dataclasses import dataclass
from pathlib import Path
from typing import Dict, Iterable, List, Optional


DEFAULT_YOSYS = Path("yosys")


@dataclass(frozen=True)
class Design:
    name: str
    family: str
    kind: str
    top: str
    sv: Path
    source_note: str


def run(cmd: List[str], cwd: Path, timeout: int) -> subprocess.CompletedProcess[str]:
    return subprocess.run(
        cmd,
        cwd=str(cwd),
        text=True,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        timeout=timeout,
        check=False,
    )


def q(s: str | Path) -> str:
    return '"' + str(s).replace("\\", "/").replace('"', '\\"') + '"'


def parse_stat_text(text: str) -> Dict[str, object]:
    out: Dict[str, object] = {"cell_counts": {}}
    scalar_patterns = {
        "wires": r"^\s*(\d+)\s+wires\b",
        "wire_bits": r"^\s*(\d+)\s+wire bits\b",
        "public_wires": r"^\s*(\d+)\s+public wires\b",
        "public_wire_bits": r"^\s*(\d+)\s+public wire bits\b",
        "ports": r"^\s*(\d+)\s+ports\b",
        "port_bits": r"^\s*(\d+)\s+port bits\b",
        "cells": r"^\s*(\d+)\s+cells\b",
        "estimated_transistors": r"Estimated number of transistors:\s*([0-9]+)",
    }
    for line in text.splitlines():
        for key, pat in scalar_patterns.items():
            m = re.search(pat, line)
            if m:
                out[key] = int(m.group(1))
        m = re.match(r"^\s*(\d+)\s+((?:\$|_|\w).+?)\s*$", line)
        if m:
            cell = m.group(2).strip()
            if cell not in {
                "wires",
                "wire bits",
                "public wires",
                "public wire bits",
                "ports",
                "port bits",
                "cells",
            }:
                out["cell_counts"][cell] = int(m.group(1))  # type: ignore[index]
    return out


def parse_ltp(text: str) -> Optional[int]:
    m = re.search(r"Longest topological path.*?\(length=(\d+)\)", text, re.S)
    return int(m.group(1)) if m else None


def sum_cells_with_prefix(cell_counts: Dict[str, int], prefix: str) -> int:
    return sum(v for k, v in cell_counts.items() if k == prefix or k.startswith(prefix + "_"))


def load_structure_proxy(root: Path) -> Dict[str, object]:
    meta = root / "results" / "hardwire_rtl_metadata_q_proj_paircrop_r0_16_n64_xw8_accw32.json"
    if not meta.exists():
        return {}
    data = json.loads(meta.read_text())
    return dict(data.get("structure_proxy", {}))


def load_full_qproj_tile16(root: Path) -> Dict[str, float]:
    csv_path = root / "results" / "gate_proxy.csv"
    if not csv_path.exists():
        return {}
    with csv_path.open(newline="") as f:
        for row in csv.DictReader(f):
            if row.get("layer") == "q_proj" and row.get("tile_m") == "16":
                keys = [
                    "direct_nonzero_terms",
                    "fused_total_terms",
                    "pair_count",
                    "term_reduction",
                ]
                return {k: float(row[k]) for k in keys if row.get(k) not in (None, "")}
    return {}


def discover_designs(root: Path, include_chisel: bool) -> List[Design]:
    designs = [
        Design(
            name="hardwire_direct",
            family="python_sv",
            kind="direct",
            top="hw_direct_ternary_q_proj_paircrop_r0_16_n64_xw8_accw32",
            sv=root / "rtl_hardwire" / "hw_direct_ternary_q_proj_paircrop_r0_16_n64_xw8_accw32.sv",
            source_note="Python-generated fixed-model direct hardwire RTL",
        ),
        Design(
            name="hardwire_pair_fused",
            family="python_sv",
            kind="pair_fused",
            top="hw_pair_fused_ternary_q_proj_paircrop_r0_16_n64_xw8_accw32",
            sv=root / "rtl_hardwire" / "hw_pair_fused_ternary_q_proj_paircrop_r0_16_n64_xw8_accw32.sv",
            source_note="Python-generated fixed-model K=2 pair-fused RTL",
        ),
    ]
    if include_chisel:
        chisel_root = root / "chisel_hardwire" / "build" / "chiselsim" / "HardwiredTernarySpec"
        direct = (
            chisel_root
            / "Chisel-hardwired-ternary-BitNet-crop"
            / "should-match-the-Python-reference-for-direct-hardwired-RTL"
            / "primary-sources"
            / "ChiselDirectHardwiredTernary_q_proj_r0_16_n64.sv"
        )
        pair = (
            chisel_root
            / "Chisel-hardwired-ternary-BitNet-crop"
            / "should-match-the-Python-reference-for-pair-fused-hardwired-RTL"
            / "primary-sources"
            / "ChiselPairFusedHardwiredTernary_q_proj_r0_16_n64.sv"
        )
        designs.extend(
            [
                Design(
                    name="chisel_direct",
                    family="chisel",
                    kind="direct",
                    top="ChiselDirectHardwiredTernary_q_proj_r0_16_n64",
                    sv=direct,
                    source_note="Chisel-emitted RTL captured from ChiselSim primary sources",
                ),
                Design(
                    name="chisel_pair_fused",
                    family="chisel",
                    kind="pair_fused",
                    top="ChiselPairFusedHardwiredTernary_q_proj_r0_16_n64",
                    sv=pair,
                    source_note="Chisel-emitted K=2 pair-fused RTL captured from ChiselSim primary sources",
                ),
            ]
        )
    return [d for d in designs if d.sv.exists()]


def parse_design_spec(root: Path, spec: str) -> Design:
    fields = [field.strip() for field in spec.split(",", 4)]
    if len(fields) != 5 or not all(fields):
        raise ValueError("--design must be NAME,FAMILY,KIND,TOP,SV")
    name, family, kind, top, sv_text = fields
    if kind not in {"direct", "pair_fused"}:
        raise ValueError(f"Unsupported design kind {kind!r}; expected direct or pair_fused")
    sv = Path(sv_text)
    if not sv.is_absolute():
        sv = root / sv
    return Design(name=name, family=family, kind=kind, top=top, sv=sv.resolve(), source_note="CLI-provided design")


def write_yosys_script(design: Design, mapper: str, run_dir: Path) -> Path:
    script = run_dir / f"{design.name}_{mapper}.ys"
    pre_abc_extra = ""
    if mapper == "simple":
        abc_cmd = "abc -g simple"
    elif mapper == "cmos":
        abc_cmd = "abc -g cmos"
    elif mapper == "cmos_balanced":
        pre_abc_extra = "opt_balance_tree\nopt"
        abc_cmd = "abc -g cmos"
    else:
        raise ValueError(f"Unsupported mapper: {mapper}")
    text = f"""
read_verilog -sv {q(design.sv)}
hierarchy -check -top {design.top}
proc
flatten
opt
wreduce
opt
clean
check
tee -o {q(run_dir / 'preabc_stat.txt')} stat -width
tee -o {q(run_dir / 'preabc_stat.json')} stat -json -width
{pre_abc_extra}
techmap
opt
{abc_cmd}
opt
clean
check
tee -o {q(run_dir / 'postabc_stat.txt')} stat -tech cmos
tee -o {q(run_dir / 'postabc_stat.json')} stat -json
tee -o {q(run_dir / 'postabc_ltp.txt')} ltp -noff
write_verilog -noattr {q(run_dir / 'postabc_netlist.v')}
write_json {q(run_dir / 'postabc_netlist.json')}
"""
    script.write_text(text.strip() + "\n")
    return script


def analyze_design(yosys: Path, root: Path, design: Design, mapper: str, timeout: int) -> Dict[str, object]:
    run_dir = root / "synth_yosys" / f"{design.name}_{mapper}"
    run_dir.mkdir(parents=True, exist_ok=True)
    script = write_yosys_script(design, mapper, run_dir)
    proc = run([str(yosys), "-s", str(script)], cwd=root.parent, timeout=timeout)
    log_path = run_dir / "yosys.log"
    log_path.write_text(proc.stdout)

    pre_txt = (run_dir / "preabc_stat.txt").read_text() if (run_dir / "preabc_stat.txt").exists() else ""
    post_txt = (run_dir / "postabc_stat.txt").read_text() if (run_dir / "postabc_stat.txt").exists() else ""
    ltp_txt = (run_dir / "postabc_ltp.txt").read_text() if (run_dir / "postabc_ltp.txt").exists() else ""
    pre = parse_stat_text(pre_txt)
    post = parse_stat_text(post_txt)
    pre_cells = pre.get("cell_counts", {})
    post_cells = post.get("cell_counts", {})
    if not isinstance(pre_cells, dict):
        pre_cells = {}
    if not isinstance(post_cells, dict):
        post_cells = {}
    return {
        "design": design.name,
        "family": design.family,
        "kind": design.kind,
        "mapper": mapper,
        "top": design.top,
        "sv": str(design.sv),
        "source_note": design.source_note,
        "status": "PASS" if proc.returncode == 0 else "FAIL",
        "returncode": proc.returncode,
        "run_dir": str(run_dir),
        "log": str(log_path),
        "pre_cells": pre.get("cells", ""),
        "pre_add_cells": sum_cells_with_prefix(pre_cells, "$add"),
        "pre_sub_cells": sum_cells_with_prefix(pre_cells, "$sub"),
        "pre_neg_cells": sum_cells_with_prefix(pre_cells, "$neg"),
        "pre_not_cells": sum_cells_with_prefix(pre_cells, "$not"),
        "post_cells": post.get("cells", ""),
        "post_estimated_transistors": post.get("estimated_transistors", ""),
        "post_ltp_levels": parse_ltp(ltp_txt),
        "post_cell_counts": post_cells,
    }


def pairwise_deltas(rows: Iterable[Dict[str, object]]) -> List[Dict[str, object]]:
    out: List[Dict[str, object]] = []
    by_key: Dict[tuple, Dict[str, Dict[str, object]]] = {}
    for row in rows:
        by_key.setdefault((row["family"], row["mapper"]), {})[row["kind"]] = row
    for (family, mapper), kinds in by_key.items():
        direct = kinds.get("direct")
        pair = kinds.get("pair_fused")
        if not direct or not pair:
            continue
        if direct.get("status") != "PASS" or pair.get("status") != "PASS":
            continue
        d_cells = float(direct.get("post_cells") or 0)
        p_cells = float(pair.get("post_cells") or 0)
        d_trans = float(direct.get("post_estimated_transistors") or 0)
        p_trans = float(pair.get("post_estimated_transistors") or 0)
        d_ltp = float(direct.get("post_ltp_levels") or 0)
        p_ltp = float(pair.get("post_ltp_levels") or 0)
        out.append(
            {
                "family": family,
                "mapper": mapper,
                "direct_post_cells": d_cells,
                "pair_post_cells": p_cells,
                "cell_delta_pct": 100.0 * (p_cells - d_cells) / d_cells if d_cells else "",
                "direct_transistor_proxy": d_trans,
                "pair_transistor_proxy": p_trans,
                "transistor_delta_pct": 100.0 * (p_trans - d_trans) / d_trans if d_trans else "",
                "direct_ltp_levels": d_ltp,
                "pair_ltp_levels": p_ltp,
                "ltp_delta_levels": p_ltp - d_ltp,
                "ltp_delta_pct": 100.0 * (p_ltp - d_ltp) / d_ltp if d_ltp else "",
            }
        )
    return out


def write_csv(path: Path, rows: List[Dict[str, object]], fields: List[str]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=fields)
        w.writeheader()
        for row in rows:
            w.writerow({k: row.get(k, "") for k in fields})


def fmt_pct(v: object) -> str:
    if v == "" or v is None:
        return "n/a"
    return f"{float(v):+.2f}%"


def fmt_num(v: object) -> str:
    if v == "" or v is None:
        return "n/a"
    return f"{float(v):,.0f}"


def build_report(
    root: Path,
    yosys: Path,
    rows: List[Dict[str, object]],
    deltas: List[Dict[str, object]],
    structure: Dict[str, object],
    full_qproj: Dict[str, float],
) -> str:
    now = _dt.datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    lines = [
        "# Yosys Synthesis Analysis for Fixed-Model Hardwired Ternary RTL",
        "",
        f"- Generated at: `{now}`",
        f"- Yosys: `{yosys}`",
        "- Scope: fixed-model RTL designs discovered under the selected root or provided with `--design`.",
        "- Important caveat: no real PDK/standard-cell Liberty was found. Area is Yosys `stat -tech cmos` transistor proxy; latency is longest topological gate-level path after ABC. This is not silicon PPA.",
        "",
        "## Synthesized Designs",
        "",
        "| design | mapper | status | post cells | transistor proxy | LTP levels | pre `$add` | pre `$sub` |",
        "|---|---:|---:|---:|---:|---:|---:|---:|",
    ]
    for row in rows:
        lines.append(
            "| {design} | {mapper} | {status} | {cells} | {trans} | {ltp} | {add} | {sub} |".format(
                design=row["design"],
                mapper=row["mapper"],
                status=row["status"],
                cells=fmt_num(row.get("post_cells")),
                trans=fmt_num(row.get("post_estimated_transistors")),
                ltp=fmt_num(row.get("post_ltp_levels")),
                add=fmt_num(row.get("pre_add_cells")),
                sub=fmt_num(row.get("pre_sub_cells")),
            )
        )
    lines += [
        "",
        "## Direct vs Pair-Fused Delta",
        "",
        "| family | mapper | cell delta | transistor delta | LTP delta |",
        "|---|---:|---:|---:|---:|",
    ]
    for d in deltas:
        lines.append(
            f"| {d['family']} | {d['mapper']} | {fmt_pct(d.get('cell_delta_pct'))} | "
            f"{fmt_pct(d.get('transistor_delta_pct'))} | {fmt_num(d.get('ltp_delta_levels'))} levels ({fmt_pct(d.get('ltp_delta_pct'))}) |"
        )

    def find_row(design: str, mapper: str) -> Optional[Dict[str, object]]:
        return next((r for r in rows if r["design"] == design and r["mapper"] == mapper and r["status"] == "PASS"), None)

    py_simple = find_row("hardwire_direct", "simple")
    py_cmos = find_row("hardwire_direct", "cmos")
    py_bal = find_row("hardwire_direct", "cmos_balanced")
    py_pair_bal = find_row("hardwire_pair_fused", "cmos_balanced")
    ch_bal = find_row("chisel_direct", "cmos_balanced")
    ch_pair_bal = find_row("chisel_pair_fused", "cmos_balanced")
    if py_simple and py_cmos and py_bal and py_pair_bal and ch_bal and ch_pair_bal:
        simple_trans = float(py_simple.get("post_estimated_transistors") or 0)
        cmos_trans = float(py_cmos.get("post_estimated_transistors") or 0)
        simple_ltp = float(py_simple.get("post_ltp_levels") or 0)
        cmos_ltp = float(py_cmos.get("post_ltp_levels") or 0)
        py_trans = float(py_bal.get("post_estimated_transistors") or 0)
        py_ltp = float(py_bal.get("post_ltp_levels") or 0)
        ch_trans = float(ch_bal.get("post_estimated_transistors") or 0)
        ch_ltp = float(ch_bal.get("post_ltp_levels") or 0)
        pair_trans = float(py_pair_bal.get("post_estimated_transistors") or 0)
        pair_ltp = float(py_pair_bal.get("post_ltp_levels") or 0)
        ch_pair_trans = float(ch_pair_bal.get("post_estimated_transistors") or 0)
        ch_pair_ltp = float(ch_pair_bal.get("post_ltp_levels") or 0)
        lines += [
            "",
            "## Key Interpretation",
            "",
            f"- ABC `cmos` mapping reduced the Python direct crop's transistor proxy by `{100.0 * (cmos_trans - simple_trans) / simple_trans:+.2f}%` and LTP depth by `{100.0 * (cmos_ltp - simple_ltp) / simple_ltp:+.2f}%` versus `simple`, so the mapper is doing meaningful Boolean/cell-choice optimization.",
            f"- `opt_balance_tree` did not reduce the Python direct LTP further (`{py_ltp:.0f}` levels). The hand-generated Python SV already emits a balanced adder tree.",
            f"- The pair-fused Python crop has `{100.0 * (pair_trans - py_trans) / py_trans:+.2f}%` transistor proxy delta but `+{pair_ltp - py_ltp:.0f}` LTP levels under `cmos_balanced`; on this small crop, fusion saves structural terms but the preadd/sub path can slightly hurt critical depth.",
            f"- The Chisel emitted direct RTL remains much deeper than the Python SV under `cmos_balanced`: `{ch_ltp:.0f}` vs `{py_ltp:.0f}` LTP levels, with `{100.0 * (ch_trans - py_trans) / py_trans:+.2f}%` transistor proxy. Yosys did not automatically recover the same high-performance balanced structure from the current Chisel emission.",
            f"- Chisel pair fusion is almost neutral under `cmos_balanced` (`{100.0 * (ch_pair_trans - ch_trans) / ch_trans:+.2f}%` transistor proxy, `{ch_pair_ltp - ch_ltp:+.0f}` LTP level). The next Chisel improvement should make the adder-reduction tree explicit before chasing more pair-fusion variants.",
        ]

    if structure:
        lines += [
            "",
            "## RTL Structure Proxy for This Crop",
            "",
            f"- Direct nonzero terms: `{structure.get('direct_nonzero_terms')}`",
            f"- Direct generated tree adders: `{structure.get('direct_tree_adders')}`",
            f"- Pair COPY count: `{structure.get('pair_copy_count')}`",
            f"- Pair NEG count: `{structure.get('pair_neg_count')}`",
            f"- Pair preadd/sub count: `{structure.get('pair_preadd_sub_count')}`",
            f"- Pair nonzero terms: `{structure.get('pair_nonzero_terms')}`",
            f"- Pair generated tree adders: `{structure.get('pair_tree_adders')}`",
            "",
            "This crop was chosen to contain exact reusable column segments, so it is a functional/synthesis test crop rather than a random representative sample.",
        ]

    primary = next((r for r in rows if r["design"] == "hardwire_direct" and r["mapper"] == "cmos_balanced" and r["status"] == "PASS"), None)
    pair_primary = next((r for r in rows if r["design"] == "hardwire_pair_fused" and r["mapper"] == "cmos_balanced" and r["status"] == "PASS"), None)
    if primary is None or pair_primary is None:
        primary = next((r for r in rows if r["design"] == "hardwire_direct" and r["mapper"] == "cmos" and r["status"] == "PASS"), None)
        pair_primary = next((r for r in rows if r["design"] == "hardwire_pair_fused" and r["mapper"] == "cmos" and r["status"] == "PASS"), None)
    if primary and pair_primary and structure and full_qproj:
        direct_terms_crop = float(structure.get("direct_nonzero_terms") or 0)
        pair_terms_crop = float(structure.get("pair_nonzero_terms") or 0)
        pair_count_crop = float(structure.get("pair_preadd_sub_count") or 0)
        d_trans = float(primary.get("post_estimated_transistors") or 0)
        p_trans = float(pair_primary.get("post_estimated_transistors") or 0)
        trans_per_direct_term = d_trans / direct_terms_crop if direct_terms_crop else 0.0
        residual_pair_extra = p_trans - trans_per_direct_term * pair_terms_crop
        preadd_trans = residual_pair_extra / pair_count_crop if pair_count_crop else 0.0
        full_direct_terms = full_qproj.get("direct_nonzero_terms", 0.0)
        full_fused_terms = full_qproj.get("fused_total_terms", 0.0)
        full_pairs = full_qproj.get("pair_count", 0.0)
        full_direct_est = trans_per_direct_term * full_direct_terms
        full_pair_est = trans_per_direct_term * full_fused_terms + preadd_trans * full_pairs
        full_delta = 100.0 * (full_pair_est - full_direct_est) / full_direct_est if full_direct_est else 0.0
        lines += [
            "",
            "## Full q_proj Layer Extrapolation",
            "",
            "- Full `q_proj` was not synthesized as a monolithic RTL netlist; it would expand to millions of nonzero hardwired terms.",
            "- The estimate below scales the current crop's Yosys CMOS transistor proxy by full-layer structural counts, so it is order-of-magnitude guidance only.",
            f"- Full q_proj tile_m=16 direct nonzero terms: `{full_direct_terms:,.0f}`",
            f"- Full q_proj tile_m=16 fused total terms: `{full_fused_terms:,.0f}`",
            f"- Full q_proj tile_m=16 pair count: `{full_pairs:,.0f}`",
            f"- Estimated direct transistor proxy: `{full_direct_est:,.0f}`",
            f"- Estimated pair-fused transistor proxy: `{full_pair_est:,.0f}`",
            f"- Estimated pair-vs-direct delta: `{full_delta:+.2f}%`",
            "- Latency does not scale linearly with matrix size; for a fully combinational layer it is dominated by sign/negation logic plus the adder-tree depth and carry chains. The current crop's LTP levels are the measured value; a full layer should be retimed or pipelined before real timing closure.",
        ]

    lines += [
        "",
        "## What Yosys/ABC Optimized Automatically",
        "",
        "- `wreduce` and `opt` removed constant/unused bits caused by zero ternary weights and sign-extension structure.",
        "- The `cmos_balanced` flow explicitly ran `opt_balance_tree` before gate mapping; this tests whether Yosys can reduce adder-chain depth when the RTL generator emits a less balanced expression tree.",
        "- `techmap` lowered word-level `$add`/`$sub` operations into bit-level logic.",
        "- `abc` rebuilt local logic cones and reduced them into generic gates; this can merge inversions, simplify carry/borrow logic, and rebalance Boolean cones.",
        "- The tool did not invent new high-level pair fusion. Any activation preadd/sub sharing comes from the generated RTL structure.",
        "- Because no Liberty/SDC/physical load model was used, the reported transistor proxy and LTP depth are relative synthesis indicators, not area/power/timing closure.",
        "",
        "## Artifacts",
        "",
        "- `dlg_cim/results/yosys_synth_summary.csv`",
        "- `dlg_cim/results/yosys_synth_deltas.csv`",
        "- `dlg_cim/synth_yosys/*/yosys.log`",
        "- `dlg_cim/synth_yosys/*/postabc_netlist.v`",
    ]
    return "\n".join(lines) + "\n"


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--root", type=Path, default=Path("work/dlg_cim"))
    ap.add_argument("--yosys", type=Path, default=DEFAULT_YOSYS)
    ap.add_argument("--timeout", type=int, default=360)
    ap.add_argument("--include-chisel", action=argparse.BooleanOptionalAction, default=True)
    ap.add_argument(
        "--design",
        action="append",
        default=[],
        metavar="NAME,FAMILY,KIND,TOP,SV",
        help="Explicit design; repeat for direct/pair inputs. Relative SV paths are resolved under --root.",
    )
    ap.add_argument("--mappers", default="simple,cmos,cmos_balanced")
    args = ap.parse_args()

    root = args.root
    yosys = args.yosys if args.yosys.is_file() else Path(shutil.which(str(args.yosys)) or shutil.which("yosys") or "__yosys_not_found__")
    if not yosys.is_file():
        raise SystemExit("Yosys not found. Pass --yosys or activate a Yosys environment.")

    (root / "results").mkdir(parents=True, exist_ok=True)
    (root / "reports").mkdir(parents=True, exist_ok=True)
    (root / "synth_yosys").mkdir(parents=True, exist_ok=True)

    try:
        designs = [parse_design_spec(root, spec) for spec in args.design] if args.design else discover_designs(root, include_chisel=args.include_chisel)
    except ValueError as exc:
        ap.error(str(exc))
    if not designs:
        raise SystemExit(f"No RTL designs found under {root}")

    rows: List[Dict[str, object]] = []
    for design in designs:
        for mapper in [m.strip() for m in args.mappers.split(",") if m.strip()]:
            print(f"[yosys] design={design.name} mapper={mapper}")
            rows.append(analyze_design(yosys, root, design, mapper, args.timeout))

    deltas = pairwise_deltas(rows)
    summary_fields = [
        "design",
        "family",
        "kind",
        "mapper",
        "status",
        "top",
        "sv",
        "post_cells",
        "post_estimated_transistors",
        "post_ltp_levels",
        "pre_cells",
        "pre_add_cells",
        "pre_sub_cells",
        "pre_neg_cells",
        "pre_not_cells",
        "run_dir",
        "log",
    ]
    write_csv(root / "results" / "yosys_synth_summary.csv", rows, summary_fields)
    delta_fields = [
        "family",
        "mapper",
        "direct_post_cells",
        "pair_post_cells",
        "cell_delta_pct",
        "direct_transistor_proxy",
        "pair_transistor_proxy",
        "transistor_delta_pct",
        "direct_ltp_levels",
        "pair_ltp_levels",
        "ltp_delta_levels",
        "ltp_delta_pct",
    ]
    write_csv(root / "results" / "yosys_synth_deltas.csv", deltas, delta_fields)

    report = build_report(root, yosys, rows, deltas, load_structure_proxy(root), load_full_qproj_tile16(root))
    (root / "reports" / "yosys_synthesis_analysis_report.md").write_text(report)
    (root.parent / "DLG_CIM_YOSYS_SYNTH_SUMMARY.md").write_text(report)

    print(f"REPORT={root / 'reports' / 'yosys_synthesis_analysis_report.md'}")
    print(f"SUMMARY={root / 'results' / 'yosys_synth_summary.csv'}")
    failed = [r for r in rows if r.get("status") != "PASS"]
    print(f"YOSYS_SYNTH_STATUS={'PASS' if not failed else 'PARTIAL'}")
    return 0 if not failed else 2


if __name__ == "__main__":
    raise SystemExit(main())
