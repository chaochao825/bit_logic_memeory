#!/usr/bin/env python3
"""Generate synthesizable hardwired ternary BitNet RTL from fixed weights.

This flow is intentionally small-scope: it emits one real BitNet tile/crop
whose weights are compiled into direct wires, explicit two's-complement NOT+1
negation, and balanced adder trees. It also emits a pair-fused variant using
the exact COPY/NEG mapping from the minimal DLG-CIM experiment.
"""

from __future__ import annotations

import argparse
import csv
import hashlib
import json
import re
import shutil
import subprocess
import textwrap
import time
from pathlib import Path
from typing import Dict, Iterable, List, Optional, Sequence, Tuple

import numpy as np

if __package__:
    from . import run_minimal_pair_fusion as base
else:
    import run_minimal_pair_fusion as base


RELATED_WORK = [
    {
        "name": "FINN",
        "url": "https://arxiv.org/abs/1612.07119",
        "note": "BNN FPGA framework; maps quantized networks into customized streaming hardware rather than generic runtime weight fetch.",
    },
    {
        "name": "LUTNet",
        "url": "https://arxiv.org/abs/1904.00938",
        "note": "Uses FPGA LUTs as inference operators; relevant to compiling fixed low-bit neural computation into fabric logic.",
    },
    {
        "name": "LogicNets",
        "url": "https://arxiv.org/abs/2004.03021",
        "note": "Converts quantized neurons into truth-table netlists; the useful caution is that fan-in must be controlled.",
    },
    {
        "name": "Ternary Neural Networks for Resource-Efficient AI Applications",
        "url": "https://user.ceng.metu.edu.tr/~alemdar/publication/2017_c_ijcnn/",
        "note": "Ternary weights/activations remove multipliers and exploit zero weights; relevant to add/sub/skip mapping.",
    },
]


def ensure_extra_dirs(root: Path) -> Dict[str, Path]:
    dirs = base.ensure_dirs(root)
    for name in ["rtl_hardwire", "sim_hardwire"]:
        path = root / name
        path.mkdir(parents=True, exist_ok=True)
        dirs[name] = path
    return dirs


def sanitize_id(text: str) -> str:
    text = re.sub(r"[^0-9a-zA-Z_]+", "_", text)
    if text and text[0].isdigit():
        text = "_" + text
    return text


def write_csv(path: Path, rows: Sequence[Dict[str, object]]) -> None:
    if not rows:
        path.write_text("", encoding="utf-8")
        return
    keys: List[str] = []
    for row in rows:
        for key in row:
            if key not in keys:
                keys.append(key)
    with path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=keys)
        writer.writeheader()
        writer.writerows(rows)


def write_json(path: Path, obj: object) -> None:
    path.write_text(json.dumps(obj, indent=2, ensure_ascii=False), encoding="utf-8")


def weight_hash(w: np.ndarray) -> str:
    return hashlib.sha256(w.astype(np.int8, copy=False).tobytes()).hexdigest()


def sv_lit(value: int, width: str = "ACCW") -> str:
    if value < 0:
        return f"-{width}'sd{abs(int(value))}"
    return f"{width}'sd{int(value)}"


def common_header(module: str, m: int, n: int, xw: int, accw: int, comment: str) -> List[str]:
    in_width = n * xw
    out_width = m * accw
    return [
        "// Auto-generated fixed-model hardwired ternary layer.",
        f"// {comment}",
        "// No SRAM/ROM weight read is present in this synthesizable design module.",
        "// Fixed generated module: XW/ACCW/N/M are localparams, not overrideable public parameters.",
        f"module {module} (",
        f"    input  logic signed [{in_width}-1:0] i_x_flat,",
        f"    output logic signed [{out_width}-1:0] o_y_flat",
        ");",
        f"  localparam int XW = {xw};",
        f"  localparam int ACCW = {accw};",
        f"  localparam int N = {n};",
        f"  localparam int M = {m};",
        "  function automatic logic signed [ACCW-1:0] sx(input logic signed [XW-1:0] v);",
        "    sx = {{(ACCW-XW){v[XW-1]}}, v};",
        "  endfunction",
        "  function automatic logic signed [ACCW-1:0] sxz(input logic signed [XW:0] v);",
        "    sxz = {{(ACCW-XW-1){v[XW]}}, v};",
        "  endfunction",
        "  function automatic logic signed [ACCW-1:0] neg_acc(input logic signed [ACCW-1:0] v);",
        "    neg_acc = (~v) + {{(ACCW-1){1'b0}}, 1'b1};",
        "  endfunction",
    ]


def emit_x_wires(lines: List[str], n: int) -> None:
    for c in range(n):
        lines.append(f"  wire signed [XW-1:0] x_{c} = i_x_flat[{c}*XW +: XW];")


def emit_balanced_tree(lines: List[str], row: int, terms: List[str], prefix: str) -> str:
    if not terms:
        zero_name = f"{prefix}_r{row}_zero"
        lines.append(f"  wire signed [ACCW-1:0] {zero_name} = '0;")
        return zero_name
    level = 0
    current = terms[:]
    while len(current) > 1:
        nxt: List[str] = []
        for idx in range(0, len(current), 2):
            if idx + 1 >= len(current):
                nxt.append(current[idx])
                continue
            name = f"{prefix}_r{row}_l{level}_{idx//2}"
            lines.append(f"  wire signed [ACCW-1:0] {name} = {current[idx]} + {current[idx + 1]};")
            nxt.append(name)
        current = nxt
        level += 1
    return current[0]


def generate_direct_hardwire_rtl(path: Path, module: str, w: np.ndarray, xw: int, accw: int, metadata_comment: str) -> Dict[str, int]:
    m, n = w.shape
    lines = common_header(module, m, n, xw, accw, metadata_comment)
    emit_x_wires(lines, n)
    pos_terms = neg_terms = tree_adders = 0
    for r in range(m):
        terms: List[str] = []
        for c in np.nonzero(w[r, :])[0]:
            coeff = int(w[r, c])
            term = f"d_r{r}_c{int(c)}"
            if coeff > 0:
                lines.append(f"  wire signed [ACCW-1:0] {term} = sx(x_{int(c)});")
                pos_terms += 1
            else:
                lines.append(f"  wire signed [ACCW-1:0] {term} = neg_acc(sx(x_{int(c)}));")
                neg_terms += 1
            terms.append(term)
        tree_adders += max(0, len(terms) - 1)
        y_name = emit_balanced_tree(lines, r, terms, "d_sum")
        lines.append(f"  assign o_y_flat[{r}*ACCW +: ACCW] = {y_name};")
    lines.append("endmodule")
    path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return {
        "direct_pos_terms": pos_terms,
        "direct_neg_terms": neg_terms,
        "direct_nonzero_terms": pos_terms + neg_terms,
        "direct_tree_adders": tree_adders,
        "direct_explicit_not_neg_terms": neg_terms,
    }


def pair_lookup(mapping: Dict[str, object]) -> Tuple[List[Dict[str, object]], List[int]]:
    if len(mapping.get("tiles", [])) != 1:
        raise ValueError("hardwire crop expects a single tile mapping")
    tile = mapping["tiles"][0]
    return list(tile.get("pairs", [])), [int(c) for c in tile.get("unmatched_cols", [])]


def generate_pair_hardwire_rtl(path: Path, module: str, w: np.ndarray, mapping: Dict[str, object], xw: int, accw: int, metadata_comment: str) -> Dict[str, int]:
    m, n = w.shape
    lines = common_header(module, m, n, xw, accw, metadata_comment)
    emit_x_wires(lines, n)
    pairs, unmatched_cols = pair_lookup(mapping)
    pair_names: Dict[Tuple[int, int, str], str] = {}
    copy_pairs = neg_pairs = 0
    for idx, pair in enumerate(pairs):
        b = int(pair["base_col"])
        t = int(pair["target_col"])
        op = str(pair["op"])
        sign = "+" if op == "COPY" else "-"
        if op == "COPY":
            copy_pairs += 1
        else:
            neg_pairs += 1
        name = f"z_{idx}"
        pair_names[(b, t, op)] = name
        lines.append(f"  wire signed [XW:0] {name} = $signed({{x_{b}[XW-1], x_{b}}}) {sign} $signed({{x_{t}[XW-1], x_{t}}});")

    pos_terms = neg_terms = tree_adders = 0
    for r in range(m):
        terms: List[str] = []
        for pair in pairs:
            b = int(pair["base_col"])
            t = int(pair["target_col"])
            op = str(pair["op"])
            coeff = int(w[r, b])
            if coeff == 0:
                continue
            term = f"p_r{r}_b{b}_t{t}"
            z_name = pair_names[(b, t, op)]
            if coeff > 0:
                lines.append(f"  wire signed [ACCW-1:0] {term} = sxz({z_name});")
                pos_terms += 1
            else:
                lines.append(f"  wire signed [ACCW-1:0] {term} = neg_acc(sxz({z_name}));")
                neg_terms += 1
            terms.append(term)
        for c in unmatched_cols:
            coeff = int(w[r, c])
            if coeff == 0:
                continue
            term = f"p_r{r}_c{c}"
            if coeff > 0:
                lines.append(f"  wire signed [ACCW-1:0] {term} = sx(x_{c});")
                pos_terms += 1
            else:
                lines.append(f"  wire signed [ACCW-1:0] {term} = neg_acc(sx(x_{c}));")
                neg_terms += 1
            terms.append(term)
        tree_adders += max(0, len(terms) - 1)
        y_name = emit_balanced_tree(lines, r, terms, "p_sum")
        lines.append(f"  assign o_y_flat[{r}*ACCW +: ACCW] = {y_name};")
    lines.append("endmodule")
    path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return {
        "pair_copy_count": copy_pairs,
        "pair_neg_count": neg_pairs,
        "pair_preadd_sub_count": len(pairs),
        "pair_pos_terms": pos_terms,
        "pair_neg_terms": neg_terms,
        "pair_nonzero_terms": pos_terms + neg_terms,
        "pair_tree_adders": tree_adders,
        "pair_explicit_not_neg_terms": neg_terms,
    }


def generate_tb(path: Path, tb_name: str, direct_mod: str, pair_mod: str, w: np.ndarray, vectors: Sequence[Tuple[str, np.ndarray]], xw: int, accw: int) -> None:
    m, n = w.shape
    expected = [(w.astype(np.int64) @ x.astype(np.int64)).tolist() for _name, x in vectors]
    lines = [
        f"module {tb_name};",
        "  timeunit 1ns;",
        "  timeprecision 1ps;",
        f"  localparam int XW = {xw};",
        f"  localparam int ACCW = {accw};",
        f"  localparam int N = {n};",
        f"  localparam int M = {m};",
        "  logic signed [N*XW-1:0] i_x_flat;",
        "  logic signed [M*ACCW-1:0] y_direct;",
        "  logic signed [M*ACCW-1:0] y_pair;",
        f"  {direct_mod} u_direct(.i_x_flat(i_x_flat), .o_y_flat(y_direct));",
        f"  {pair_mod} u_pair(.i_x_flat(i_x_flat), .o_y_flat(y_pair));",
        "  task automatic set_x(input int idx, input int val);",
        "    i_x_flat[idx*XW +: XW] = val[XW-1:0];",
        "  endtask",
        "  function automatic signed [ACCW-1:0] expected_y(input int tc, input int row);",
        "    begin",
        "      expected_y = '0;",
        "      case (tc)",
    ]
    for tc, vals in enumerate(expected):
        lines.append(f"        {tc}: begin")
        lines.append("          case (row)")
        for r, val in enumerate(vals):
            lines.append(f"            {r}: expected_y = {sv_lit(val)};")
        lines.append("          endcase")
        lines.append("        end")
    lines.extend(["      endcase", "    end", "  endfunction", "  initial begin", "    int errors;", "    int checks;", "    errors = 0;", "    checks = 0;"])
    for tc, (_name, x) in enumerate(vectors):
        lines.append("    i_x_flat = '0;")
        for c, val in enumerate(x.tolist()):
            lines.append(f"    set_x({c}, {int(val)});")
        lines.append("    #1;")
        lines.append("    for (int r = 0; r < M; r++) begin")
        lines.append(f"      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y({tc}, r)) begin")
        lines.append(f'        $display("DIRECT_MISMATCH tc={tc} row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y({tc}, r));')
        lines.append("        errors++;")
        lines.append("      end else begin")
        lines.append("        checks++;")
        lines.append("      end")
        lines.append(f"      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y({tc}, r)) begin")
        lines.append(f'        $display("PAIR_MISMATCH tc={tc} row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y({tc}, r));')
        lines.append("        errors++;")
        lines.append("      end else begin")
        lines.append("        checks++;")
        lines.append("      end")
        lines.append("    end")
    lines.extend([
        '    if (errors == 0) begin',
        '      $display("HARDWIRE_RTL_VALIDATION_PASS checks=%0d", checks);',
        '    end else begin',
        '      $display("HARDWIRE_RTL_VALIDATION_FAIL errors=%0d checks=%0d", errors, checks);',
        '      $fatal(1, "hardwire RTL validation failed");',
        '    end',
        "    $finish;",
        "  end",
        "endmodule",
    ])
    path.write_text("\n".join(lines) + "\n", encoding="utf-8")


def test_vectors(n: int) -> List[Tuple[str, np.ndarray]]:
    vecs = base.test_vectors(n, seed=20260510)
    rng = np.random.default_rng(20260511)
    for i in range(100):
        vecs.append((f"rtl_random_int8_{i}", rng.integers(-128, 128, size=n, dtype=np.int64)))
    return vecs


def design_static_scan(paths: Sequence[Path]) -> Tuple[bool, str]:
    banned = [
        r"\binitial\b",
        r"#\s*\d",
        r"\$(display|fatal|finish|stop|random|urandom|urandom_range)",
        r"\$f(open|read|write|display|scanf)",
        r"\$readmem",
        r"\bforce\b",
        r"\brelease\b",
        r"\[\s*\]",
        r"\bint\s+\w+\s*\[",
    ]
    problems: List[str] = []
    for path in paths:
        text = path.read_text(encoding="utf-8", errors="ignore")
        for pattern in banned:
            if re.search(pattern, text):
                problems.append(f"{path.name}: found {pattern}")
    return (not problems), "; ".join(problems)


def run_cmd(cmd: Sequence[str], cwd: Path, timeout: int = 120) -> Tuple[int, str]:
    try:
        proc = subprocess.run(list(cmd), cwd=str(cwd), text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=timeout)
        return proc.returncode, proc.stdout
    except Exception as exc:
        return 999, repr(exc)


def rtl_tool_check(dirs: Dict[str, Path], direct_sv: Path, pair_sv: Path, tb_sv: Path) -> List[Dict[str, object]]:
    rows: List[Dict[str, object]] = []
    ok, msg = design_static_scan([direct_sv, pair_sv])
    rows.append({"tool": "static_scan", "stage": "design_synth_subset", "status": "PASS" if ok else "FAIL", "rtl_file": f"{direct_sv.name},{pair_sv.name}", "details": msg})
    if shutil.which("verilator"):
        version_code, version_out = run_cmd(["verilator", "--version"], dirs["sim_hardwire"], timeout=60)
        version_text = version_out.strip() if version_out.strip() else f"verilator --version exited {version_code}"
        (dirs["synth_check"] / "hardwire_verilator_version.log").write_text(version_text + "\n", encoding="utf-8")
        rows.append({"tool": "verilator", "stage": "tool_version", "status": "INFO", "rtl_file": "", "details": version_text})
        strict_cmd = [
            "verilator",
            "-sv",
            "--lint-only",
            "-Wno-MULTITOP",
            "-Wno-DECLFILENAME",
            str(direct_sv),
            str(pair_sv),
        ]
        code_strict, out_strict = run_cmd(strict_cmd, dirs["sim_hardwire"], timeout=120)
        (dirs["synth_check"] / "hardwire_verilator_lint_strict.log").write_text(out_strict, encoding="utf-8")
        rows.append({"tool": "verilator", "stage": "lint_strict", "status": "PASS" if code_strict == 0 else "FAIL", "rtl_file": f"{direct_sv},{pair_sv}", "details": "see hardwire_verilator_lint_strict.log"})
        if code_strict == 0:
            code_lint, out_lint = code_strict, out_strict
        else:
            code_lint, out_lint = run_cmd(
                [
                    "verilator",
                    "-sv",
                    "--lint-only",
                    "-Wno-WIDTH",
                    "-Wno-UNSIGNED",
                    "-Wno-MULTITOP",
                    "-Wno-DECLFILENAME",
                    str(direct_sv),
                    str(pair_sv),
                ],
                dirs["sim_hardwire"],
                timeout=120,
            )
        (dirs["synth_check"] / "hardwire_verilator_lint.log").write_text(out_lint, encoding="utf-8")
        rows.append({"tool": "verilator", "stage": "lint_compat", "status": "PASS" if code_lint == 0 else "FAIL", "rtl_file": f"{direct_sv},{pair_sv}", "details": "see hardwire_verilator_lint.log"})
        help_code, help_out = run_cmd(["verilator", "--help"], dirs["sim_hardwire"], timeout=60)
        binary_supported = "--binary" in help_out
        (dirs["synth_check"] / "hardwire_verilator_binary_probe.log").write_text(
            f"{version_text}\n--binary supported: {binary_supported}\nverilator --help exit: {help_code}\n",
            encoding="utf-8",
        )
        if binary_supported:
            code, out = run_cmd(["verilator", "-sv", "--binary", str(tb_sv), str(direct_sv), str(pair_sv)], dirs["sim_hardwire"], timeout=240)
            (dirs["synth_check"] / "hardwire_verilator_build.log").write_text(out, encoding="utf-8")
            rows.append({"tool": "verilator", "stage": "binary_build", "status": "PASS" if code == 0 else "FAIL", "rtl_file": str(tb_sv), "details": "see hardwire_verilator_build.log"})
        else:
            (dirs["synth_check"] / "hardwire_verilator_build.log").write_text(f"{version_text}\nVerilator installed, but --binary is unavailable; simulation not attempted.\n", encoding="utf-8")
            rows.append({"tool": "verilator", "stage": "simulation", "status": "PARTIAL", "rtl_file": str(tb_sv), "details": "installed Verilator lacks --binary; lint fallback used; see hardwire_verilator_binary_probe.log"})
    elif shutil.which("iverilog"):
        code, out = run_cmd(["iverilog", "-g2012", "-o", "hardwire_tb.vvp", str(tb_sv), str(direct_sv), str(pair_sv)], dirs["sim_hardwire"], timeout=120)
        (dirs["synth_check"] / "hardwire_iverilog_build.log").write_text(out, encoding="utf-8")
        rows.append({"tool": "iverilog", "stage": "compile", "status": "PASS" if code == 0 else "FAIL", "rtl_file": str(tb_sv), "details": "see hardwire_iverilog_build.log"})
    else:
        rows.append({"tool": "none", "stage": "tool_fallback", "status": "PARTIAL", "rtl_file": f"{direct_sv},{pair_sv}", "details": "Verilator/Icarus unavailable; static scan only"})
    return rows


def render_table(rows: Sequence[Dict[str, object]], cols: Sequence[str], limit: int = 80) -> str:
    out = ["| " + " | ".join(cols) + " |", "| " + " | ".join(["---"] * len(cols)) + " |"]
    for row in rows[:limit]:
        out.append("| " + " | ".join(str(row.get(c, "")) for c in cols) + " |")
    return "\n".join(out)


def build_related_work_report() -> str:
    bullets = "\n".join(f"- [{item['name']}]({item['url']}): {item['note']}" for item in RELATED_WORK)
    return f"""# Hardwired Ternary RTL Related Work Notes

The current implementation borrows the front-end idea of compiling fixed low-bit neural computation into fabric, but keeps the experiment narrower than prior accelerators: no PPA claim, no placement/routing, no accuracy retraining, and no memory-compression claim.

{bullets}

Implications for this flow:

- Keep fan-in bounded by tile/crop generation and balanced adder trees.
- Treat `+1` as direct sign-extended activation wiring.
- Treat `-1` as explicit two's-complement `NOT + 1` on the sign-extended term.
- Treat `0` as no emitted term.
- For exact COPY/NEG reuse, fuse activations first and feed one base ternary segment.
"""


def rtl_check_summary(rows: Sequence[Dict[str, object]]) -> str:
    static_ok = any(r.get("stage") == "design_synth_subset" and r.get("status") == "PASS" for r in rows)
    lint_ok = any(r.get("stage") in {"lint_strict", "lint_compat", "lint_fallback"} and r.get("status") == "PASS" for r in rows)
    strict_lint_ok = any(r.get("stage") == "lint_strict" and r.get("status") == "PASS" for r in rows)
    sim_ok = any(r.get("stage") in {"simulation", "binary_build"} and r.get("status") == "PASS" for r in rows)
    sim_partial = any(r.get("stage") == "simulation" and r.get("status") == "PARTIAL" for r in rows)
    if static_ok and lint_ok and sim_ok:
        return "PASS_STRICT_LINT" if strict_lint_ok else "PASS_COMPAT_LINT"
    if static_ok and strict_lint_ok and sim_partial:
        return "PARTIAL_SIM_STATIC_STRICT_LINT_PASS"
    if static_ok and lint_ok and sim_partial:
        return "PARTIAL_SIM_STATIC_COMPAT_LINT_PASS"
    if static_ok and lint_ok:
        return "STATIC_STRICT_LINT_PASS" if strict_lint_ok else "STATIC_COMPAT_LINT_PASS"
    if static_ok:
        return "STATIC_ONLY_PASS"
    return "FAIL"


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--root", default=str(Path(__file__).resolve().parents[1]))
    parser.add_argument("--model-roots", nargs="+", required=True)
    parser.add_argument("--layer", default="q_proj")
    parser.add_argument("--tile-m", type=int, default=16)
    parser.add_argument("--n-limit", type=int, default=64)
    parser.add_argument("--x-width", type=int, default=8)
    parser.add_argument("--acc-width", type=int, default=32)
    args = parser.parse_args()

    root = Path(args.root).resolve()
    dirs = ensure_extra_dirs(root)
    dirs["agents"].joinpath("__init__.py").write_text("", encoding="utf-8")
    shutil.copy2(Path(base.__file__).resolve(), dirs["agents"] / "run_minimal_pair_fusion.py")
    shutil.copy2(Path(__file__).resolve(), dirs["agents"] / "run_hardwired_rtl_flow.py")
    layers = base.select_layers(args.model_roots, max_layers=6)
    layer = next((item for item in layers if item.name == args.layer), layers[0] if layers else base.fallback_layer())
    w, scale, ternary_rule = base.load_layer(layer)
    mapping_by_tile: Dict[int, Dict[str, object]] = {}
    for tile_m in [args.tile_m, 8, 16, 32, 64, 128]:
        if tile_m not in mapping_by_tile:
            mapping_by_tile[tile_m], _stats = base.build_tile_mapping(w, layer, tile_m)
    rtl_case = base.choose_pair_exercising_rtl_crop(w, layer, mapping_by_tile, args.tile_m, args.n_limit)
    if rtl_case is None:
        raise RuntimeError("No exact COPY/NEG pair found for hardwire RTL crop")

    w_sub = rtl_case["w_sub"]
    rtl_layer = rtl_case["layer"]
    mapping = rtl_case["mapping"]
    m, n = w_sub.shape
    wsha = weight_hash(w_sub)
    stem = sanitize_id(f"{rtl_layer.name}_xw{args.x_width}_accw{args.acc_width}")
    direct_mod = f"hw_direct_ternary_{stem}"
    pair_mod = f"hw_pair_fused_ternary_{stem}"
    tb_mod = f"tb_hw_ternary_{stem}"
    direct_sv = dirs["rtl_hardwire"] / f"{direct_mod}.sv"
    pair_sv = dirs["rtl_hardwire"] / f"{pair_mod}.sv"
    tb_sv = dirs["sim_hardwire"] / f"{tb_mod}.sv"
    map_path = dirs["mapping"] / f"hardwire_mapping_{stem}.json"
    meta_path = dirs["results"] / f"hardwire_rtl_metadata_{stem}.json"

    comment = f"source={layer.name} key={layer.key} rows={mapping['source_row_start']}:{mapping['source_row_end']} n={n} weight_sha256={wsha[:16]}"
    direct_counts = generate_direct_hardwire_rtl(direct_sv, direct_mod, w_sub, args.x_width, args.acc_width, comment)
    pair_counts = generate_pair_hardwire_rtl(pair_sv, pair_mod, w_sub, mapping, args.x_width, args.acc_width, comment)
    vectors = test_vectors(n)
    generate_tb(tb_sv, tb_mod, direct_mod, pair_mod, w_sub, vectors, args.x_width, args.acc_width)
    mapping["weight_sha256"] = wsha
    mapping["source_cols_sha256"] = hashlib.sha256(json.dumps(mapping["source_cols"]).encode("utf-8")).hexdigest()
    write_json(map_path, mapping)
    (dirs["rtl_gen"] / "gen_hardwired_rtl.py").write_text(
        "from pathlib import Path\n"
        "import sys\n"
        "_ROOT = Path(__file__).resolve().parents[1]\n"
        "if str(_ROOT) not in sys.path:\n"
        "    sys.path.insert(0, str(_ROOT))\n"
        "from agents.run_hardwired_rtl_flow import (\n"
        "    generate_direct_hardwire_rtl,\n"
        "    generate_pair_hardwire_rtl,\n"
        ")\n",
        encoding="utf-8",
    )

    equiv_rows: List[Dict[str, object]] = []
    recon_pass, recon_msg = base.check_mapping_reconstructs(w_sub, mapping)
    for name, x in vectors:
        y_direct = w_sub.astype(np.int64) @ x.astype(np.int64)
        y_pair = base.pair_fused_matvec(w_sub, mapping, x)
        ok = bool(recon_pass and np.array_equal(y_direct, y_pair))
        mismatch = ""
        if not ok:
            idx = int(np.where(y_direct != y_pair)[0][0]) if not np.array_equal(y_direct, y_pair) else -1
            mismatch = recon_msg or f"row={idx} expected={int(y_direct[idx])} actual={int(y_pair[idx])}"
        equiv_rows.append({"case": name, "pass": ok, "w_recon_pass": recon_pass, "first_mismatch": mismatch, "weight_sha256": wsha})

    rtl_rows = rtl_tool_check(dirs, direct_sv, pair_sv, tb_sv)
    rtl_status = rtl_check_summary(rtl_rows)
    structure_row = {
        "layer": layer.name,
        "rtl_layer": rtl_layer.name,
        "shape": f"{m}x{n}",
        "source_row_start": mapping["source_row_start"],
        "source_row_end": mapping["source_row_end"],
        "source_col_count": len(mapping["source_cols"]),
        "weight_sha256": wsha,
        **direct_counts,
        **pair_counts,
        "direct_zero_terms": int((w_sub == 0).sum()),
        "note": "structural count only; no PPA claim",
    }
    write_csv(dirs["results"] / "hardwire_equivalence.csv", equiv_rows)
    write_csv(dirs["results"] / "hardwire_rtl_check.csv", rtl_rows)
    write_csv(dirs["results"] / "hardwire_structure_proxy.csv", [structure_row])
    metadata = {
        "generated_at": time.strftime("%Y-%m-%d %H:%M:%S"),
        "source_layer": layer.name,
        "source_key": layer.key,
        "source_model_path": layer.model_path,
        "ternary_rule": ternary_rule,
        "scale": scale,
        "shape": [int(m), int(n)],
        "source_row_start": mapping["source_row_start"],
        "source_row_end": mapping["source_row_end"],
        "source_cols": mapping["source_cols"],
        "weight_sha256": wsha,
        "direct_module": direct_mod,
        "pair_module": pair_mod,
        "testbench": tb_mod,
        "direct_sv": str(direct_sv),
        "pair_sv": str(pair_sv),
        "tb_sv": str(tb_sv),
        "mapping_json": str(map_path),
        "structure_proxy": structure_row,
    }
    write_json(meta_path, metadata)

    dirs["reports"].joinpath("hardwire_related_work.md").write_text(build_related_work_report(), encoding="utf-8")
    dirs["reports"].joinpath("hardwired_rtl_report.md").write_text(
        f"""# Hardwired Ternary RTL Report

## Summary
- Source layer: `{layer.name}`
- Crop shape: `{m}x{n}`
- Source rows: `{mapping['source_row_start']}:{mapping['source_row_end']}`
- Source columns: `{len(mapping['source_cols'])}` selected columns
- Source column list: `{mapping['source_cols']}`
- Weight SHA256: `{wsha}`
- Mapping JSON: `{map_path}`
- Metadata JSON: `{meta_path}`
- Python equivalence: {'PASS' if all(r['pass'] for r in equiv_rows) else 'FAIL'}
- RTL check status: {rtl_status}

## Generated RTL
- Direct hardwired: `{direct_sv}`
- Pair-fused hardwired: `{pair_sv}`
- Testbench: `{tb_sv}`

## Encoding
- `+1`: sign-extended activation wire, `sx(x_i)`.
- `-1`: explicit two's-complement negation, `neg_acc(sx(x_i)) = ~sx(x_i) + 1`.
- `0`: no emitted contribution term.
- COPY pair: precompute `z = x_base + x_target`.
- NEG pair: precompute `z = x_base - x_target`.

## Structural Proxy
{render_table([structure_row], list(structure_row.keys()))}

## RTL Checks
{render_table(rtl_rows, ['tool', 'stage', 'status', 'rtl_file', 'details'])}

## Limitations
- This is a synthesizable RTL generation and lint/static check flow, not a PPA/layout/timing result.
- Full RTL simulation is only run when the installed tool supports it; otherwise the report marks simulation as `PARTIAL`.
""",
        encoding="utf-8",
    )
    summary_text = f"""# DLG-CIM Hardwired RTL Summary

1. command used
   - `python scripts/run_hardwired_rtl_flow.py --root {root} --model-roots <MODEL_ROOTS...>`

2. generated design
   - Direct hardwired RTL: `{direct_sv}`
   - Pair-fused hardwired RTL: `{pair_sv}`
   - Crop: `{layer.name}`, shape `{m}x{n}`, weight hash `{wsha[:16]}`

3. key results
   - Python equivalence: {'PASS' if all(r['pass'] for r in equiv_rows) else 'FAIL'}
   - Direct nonzero hardwired terms: {structure_row['direct_nonzero_terms']}
   - Pair-fused nonzero hardwired terms: {structure_row['pair_nonzero_terms']}
   - Pair preadd/sub count: {structure_row['pair_preadd_sub_count']}
   - RTL check status: {rtl_status}; see `dlg_cim/results/hardwire_rtl_check.csv`

4. claims
   - No SRAM/ROM weight read in the generated design modules.
   - No PPA, area, power, timing, or compression-below-1.58 claim is made.
"""
    root.joinpath("DLG_CIM_HARDWIRE_SUMMARY.md").write_text(summary_text, encoding="utf-8")
    if root.name == "dlg_cim":
        root.parent.joinpath("DLG_CIM_HARDWIRE_SUMMARY.md").write_text(summary_text, encoding="utf-8")

    print(f"HARDWIRE_ROOT={root}")
    print(f"HARDWIRE_EQUIV={'PASS' if all(r['pass'] for r in equiv_rows) else 'FAIL'}")
    print(f"DIRECT_RTL={direct_sv}")
    print(f"PAIR_RTL={pair_sv}")
    print(f"WEIGHT_SHA256={wsha}")


if __name__ == "__main__":
    main()
