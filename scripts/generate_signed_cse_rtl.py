#!/usr/bin/env python3
"""Generate unified Direct/COPYNEG/SignedCSE synthesizable SystemVerilog."""

from __future__ import annotations

import argparse
import csv
import json
import re
import shutil
import subprocess
import time
from pathlib import Path
from typing import Dict, List, Mapping, Sequence, Tuple

import numpy as np

if __package__:
    from . import run_entropy_reuse_analysis as entropy
    from . import run_signed_cse as cse
else:
    import run_entropy_reuse_analysis as entropy
    import run_signed_cse as cse


def write_csv(path: Path, rows: Sequence[Mapping[str, object]]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    fieldnames: List[str] = []
    seen = set()
    for row in rows:
        for key in row:
            if key not in seen:
                seen.add(key)
                fieldnames.append(key)
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(rows)


def write_json(path: Path, obj: object) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(obj, indent=2, ensure_ascii=False), encoding="utf-8")


def sv_literal(value: int, width: int) -> str:
    value = int(value)
    return f"-{width}'sd{abs(value)}" if value < 0 else f"{width}'sd{value}"


def artifact_stem(
    case_index: int,
    layer_index: int,
    projection: str,
    tile_m: int,
    weight_hash: str,
) -> str:
    projection_tags = {
        "q_proj": "q",
        "k_proj": "k",
        "v_proj": "v",
        "o_proj": "o",
        "up_proj": "up",
        "down_proj": "dn",
    }
    return (
        f"c{case_index:02d}_l{layer_index}_{projection_tags[projection]}"
        f"_t{tile_m}_h{weight_hash[:8]}"
    )


def module_header(
    module_name: str,
    m: int,
    n: int,
    x_width: int,
    acc_width: int,
    method: str,
    weight_hash: str,
) -> List[str]:
    return [
        "`default_nettype none",
        "// Auto-generated exact fixed-model ternary matrix-vector datapath.",
        f"// method={method} shape={m}x{n} weight_sha256_16={weight_hash}",
        "// Combinational contract: signed XW inputs, signed ACCW outputs, ACCW wrap.",
        "// No runtime weight memory, file I/O, initial block, or test-only datapath.",
        f"module {module_name} (",
        f"    input  logic [{n * x_width - 1}:0] i_x_flat,",
        f"    output logic [{m * acc_width - 1}:0] o_y_flat",
        ");",
        f"  localparam int XW = {x_width};",
        f"  localparam int ACCW = {acc_width};",
        f"  localparam int N = {n};",
        f"  localparam int M = {m};",
        "",
        "  function automatic logic signed [ACCW-1:0] sx_x(",
        "      input logic signed [XW-1:0] value",
        "  );",
        "    sx_x = $signed({{(ACCW-XW){value[XW-1]}}, value});",
        "  endfunction",
        "",
        "  function automatic logic signed [ACCW-1:0] sx_z(",
        "      input logic signed [XW:0] value",
        "  );",
        "    sx_z = $signed({{(ACCW-XW-1){value[XW]}}, value});",
        "  endfunction",
        "",
        "  function automatic logic signed [ACCW-1:0] neg_acc(",
        "      input logic signed [ACCW-1:0] value",
        "  );",
        "    neg_acc = $signed(~value) + "
        "$signed({{(ACCW-1){1'b0}}, 1'b1});",
        "  endfunction",
        "",
    ]


def emit_x_wires(lines: List[str], n: int) -> None:
    for col in range(n):
        lines.append(
            f"  wire signed [XW-1:0] x_{col} = "
            f"$signed(i_x_flat[{col}*XW +: XW]);"
        )
    lines.append("")


def emit_balanced_tree(
    lines: List[str],
    row: int,
    terms: Sequence[str],
    prefix: str,
) -> Tuple[str, int]:
    if not terms:
        name = f"{prefix}_r{row}_zero"
        lines.append(f"  wire signed [ACCW-1:0] {name} = '0;")
        return name, 0
    current = list(terms)
    level = 0
    adder_count = 0
    while len(current) > 1:
        next_level: List[str] = []
        for index in range(0, len(current), 2):
            if index + 1 >= len(current):
                next_level.append(current[index])
                continue
            name = f"{prefix}_r{row}_l{level}_{index // 2}"
            lines.append(
                f"  wire signed [ACCW-1:0] {name} = "
                f"{current[index]} + {current[index + 1]};"
            )
            next_level.append(name)
            adder_count += 1
        current = next_level
        level += 1
    return current[0], adder_count


def finish_module(lines: List[str]) -> str:
    lines.extend(["endmodule", "`default_nettype wire", ""])
    return "\n".join(lines)


def generate_direct_module(
    module_name: str,
    w: np.ndarray,
    x_width: int,
    acc_width: int,
    weight_hash: str,
) -> Tuple[str, Dict[str, int]]:
    m, n = w.shape
    lines = module_header(
        module_name,
        m,
        n,
        x_width,
        acc_width,
        "direct",
        weight_hash,
    )
    emit_x_wires(lines, n)
    pos_terms = 0
    neg_terms = 0
    tree_adders = 0
    for row in range(m):
        terms: List[str] = []
        for col in np.flatnonzero(w[row, :] != 0).tolist():
            coeff = int(w[row, col])
            term = f"d_r{row}_c{col}"
            if coeff == 1:
                lines.append(f"  wire signed [ACCW-1:0] {term} = sx_x(x_{col});")
                pos_terms += 1
            elif coeff == -1:
                lines.append(
                    f"  wire signed [ACCW-1:0] {term} = neg_acc(sx_x(x_{col}));"
                )
                neg_terms += 1
            else:
                raise AssertionError("direct generator received non-ternary weight")
            terms.append(term)
        output, adders = emit_balanced_tree(lines, row, terms, "d_sum")
        tree_adders += adders
        lines.append(
            f"  assign o_y_flat[{row}*ACCW +: ACCW] = $unsigned({output});"
        )
        lines.append("")
    return finish_module(lines), {
        "pos_terms": pos_terms,
        "neg_terms": neg_terms,
        "nonzero_terms": pos_terms + neg_terms,
        "tree_adders": tree_adders,
        "preadders": 0,
    }


def generate_copyneg_module(
    module_name: str,
    w: np.ndarray,
    mapping: Mapping[str, object],
    x_width: int,
    acc_width: int,
    weight_hash: str,
) -> Tuple[str, Dict[str, int]]:
    m, n = w.shape
    lines = module_header(
        module_name,
        m,
        n,
        x_width,
        acc_width,
        "cost_aware_copyneg",
        weight_hash,
    )
    emit_x_wires(lines, n)
    pair_names: Dict[Tuple[int, int, int, str], str] = {}
    pair_count = 0
    for tile_index, tile in enumerate(mapping["tiles"]):
        for pair_index, pair in enumerate(tile["pairs"]):
            base_col = int(pair["base_col"])
            target_col = int(pair["target_col"])
            op = str(pair["op"])
            operator = "+" if op == "COPY" else "-"
            name = f"p_z_t{tile_index}_{pair_index}"
            pair_names[(tile_index, base_col, target_col, op)] = name
            lines.append(
                f"  wire signed [XW:0] {name} = "
                f"$signed({{x_{base_col}[XW-1], x_{base_col}}}) {operator} "
                f"$signed({{x_{target_col}[XW-1], x_{target_col}}});"
            )
            pair_count += 1
    lines.append("")

    pos_terms = 0
    neg_terms = 0
    tree_adders = 0
    for tile_index, tile in enumerate(mapping["tiles"]):
        row_start = int(tile["row_start"])
        row_end = int(tile["row_end"])
        paired_cols = {
            int(col)
            for pair in tile["pairs"]
            for col in (pair["base_col"], pair["target_col"])
        }
        for row in range(row_start, row_end):
            terms: List[str] = []
            for pair_index, pair in enumerate(tile["pairs"]):
                base_col = int(pair["base_col"])
                target_col = int(pair["target_col"])
                op = str(pair["op"])
                coeff = int(w[row, base_col])
                if coeff == 0:
                    continue
                z_name = pair_names[(tile_index, base_col, target_col, op)]
                term = f"p_r{row}_z{pair_index}"
                if coeff == 1:
                    lines.append(
                        f"  wire signed [ACCW-1:0] {term} = sx_z({z_name});"
                    )
                    pos_terms += 1
                elif coeff == -1:
                    lines.append(
                        f"  wire signed [ACCW-1:0] {term} = "
                        f"neg_acc(sx_z({z_name}));"
                    )
                    neg_terms += 1
                else:
                    raise AssertionError("COPYNEG generator received non-ternary weight")
                terms.append(term)
            for col in range(n):
                if col in paired_cols:
                    continue
                coeff = int(w[row, col])
                if coeff == 0:
                    continue
                term = f"p_r{row}_c{col}"
                if coeff == 1:
                    lines.append(
                        f"  wire signed [ACCW-1:0] {term} = sx_x(x_{col});"
                    )
                    pos_terms += 1
                elif coeff == -1:
                    lines.append(
                        f"  wire signed [ACCW-1:0] {term} = "
                        f"neg_acc(sx_x(x_{col}));"
                    )
                    neg_terms += 1
                terms.append(term)
            output, adders = emit_balanced_tree(lines, row, terms, "p_sum")
            tree_adders += adders
            lines.append(
                f"  assign o_y_flat[{row}*ACCW +: ACCW] = $unsigned({output});"
            )
            lines.append("")
    return finish_module(lines), {
        "pos_terms": pos_terms,
        "neg_terms": neg_terms,
        "nonzero_terms": pos_terms + neg_terms,
        "tree_adders": tree_adders,
        "preadders": pair_count,
    }


def generate_cse_module(
    module_name: str,
    w: np.ndarray,
    mapping: Mapping[str, object],
    x_width: int,
    acc_width: int,
    weight_hash: str,
) -> Tuple[str, Dict[str, int]]:
    m, n = w.shape
    lines = module_header(
        module_name,
        m,
        n,
        x_width,
        acc_width,
        "binary_signed_cse",
        weight_hash,
    )
    emit_x_wires(lines, n)
    consumed = cse.cse_consumed_mask(w, mapping)
    consumer_by_row: Dict[int, List[Tuple[Mapping[str, object], int]]] = {}
    for expression in mapping["expressions"]:
        expr_id = int(expression["id"])
        col_i = int(expression["col_i"])
        col_j = int(expression["col_j"])
        operator = "+" if expression["op"] == "ADD" else "-"
        lines.append(
            f"  wire signed [XW:0] c_z_{expr_id} = "
            f"$signed({{x_{col_i}[XW-1], x_{col_i}}}) {operator} "
            f"$signed({{x_{col_j}[XW-1], x_{col_j}}});"
        )
        for consumer in expression["consumers"]:
            consumer_by_row.setdefault(int(consumer["row"]), []).append(
                (expression, int(consumer["sign"]))
            )
    lines.append("")

    pos_terms = 0
    neg_terms = 0
    tree_adders = 0
    for row in range(m):
        terms: List[str] = []
        for expression, sign in consumer_by_row.get(row, []):
            expr_id = int(expression["id"])
            term = f"c_r{row}_z{expr_id}"
            if sign == 1:
                lines.append(
                    f"  wire signed [ACCW-1:0] {term} = sx_z(c_z_{expr_id});"
                )
                pos_terms += 1
            elif sign == -1:
                lines.append(
                    f"  wire signed [ACCW-1:0] {term} = "
                    f"neg_acc(sx_z(c_z_{expr_id}));"
                )
                neg_terms += 1
            else:
                raise AssertionError("CSE consumer sign must be +/-1")
            terms.append(term)
        for col in np.flatnonzero((w[row, :] != 0) & (~consumed[row, :])).tolist():
            coeff = int(w[row, col])
            term = f"c_r{row}_c{col}"
            if coeff == 1:
                lines.append(f"  wire signed [ACCW-1:0] {term} = sx_x(x_{col});")
                pos_terms += 1
            elif coeff == -1:
                lines.append(
                    f"  wire signed [ACCW-1:0] {term} = neg_acc(sx_x(x_{col}));"
                )
                neg_terms += 1
            else:
                raise AssertionError("CSE direct fallback received non-ternary weight")
            terms.append(term)
        output, adders = emit_balanced_tree(lines, row, terms, "c_sum")
        tree_adders += adders
        lines.append(
            f"  assign o_y_flat[{row}*ACCW +: ACCW] = $unsigned({output});"
        )
        lines.append("")
    return finish_module(lines), {
        "pos_terms": pos_terms,
        "neg_terms": neg_terms,
        "nonzero_terms": pos_terms + neg_terms,
        "tree_adders": tree_adders,
        "preadders": len(mapping["expressions"]),
    }


def rtl_vectors(n: int, seed: int) -> List[Tuple[str, np.ndarray]]:
    rng = np.random.default_rng(seed)
    vectors: List[Tuple[str, np.ndarray]] = [
        ("all_zero", np.zeros(n, dtype=np.int64)),
        ("all_max_positive", np.full(n, 127, dtype=np.int64)),
        ("all_max_negative", np.full(n, -128, dtype=np.int64)),
        (
            "alternating_signs",
            np.array([127 if index % 2 == 0 else -128 for index in range(n)]),
        ),
    ]
    sparse = np.zeros(n, dtype=np.int64)
    selected = rng.choice(n, size=max(1, n // 16), replace=False)
    sparse[selected] = rng.integers(-128, 128, size=selected.size)
    vectors.append(("sparse_activation", sparse))
    for index in range(32):
        vectors.append(
            (
                f"random_int8_{index}",
                rng.integers(-128, 128, size=n, dtype=np.int64),
            )
        )
    return vectors


def generate_testbench(
    tb_name: str,
    direct_module: str,
    pair_module: str,
    cse_module: str,
    w: np.ndarray,
    vectors: Sequence[Tuple[str, np.ndarray]],
    x_width: int,
    acc_width: int,
) -> str:
    m, n = w.shape
    expected = [
        (w.astype(np.int64) @ vector.astype(np.int64)).tolist()
        for _, vector in vectors
    ]
    lines = [
        "`timescale 1ns/1ps",
        f"module {tb_name};",
        f"  localparam int XW = {x_width};",
        f"  localparam int ACCW = {acc_width};",
        f"  localparam int N = {n};",
        f"  localparam int M = {m};",
        "  logic signed [N*XW-1:0] i_x_flat;",
        "  logic signed [M*ACCW-1:0] y_direct;",
        "  logic signed [M*ACCW-1:0] y_pair;",
        "  logic signed [M*ACCW-1:0] y_cse;",
        "",
        f"  {direct_module} u_direct (",
        "      .i_x_flat(i_x_flat),",
        "      .o_y_flat(y_direct)",
        "  );",
        f"  {pair_module} u_pair (",
        "      .i_x_flat(i_x_flat),",
        "      .o_y_flat(y_pair)",
        "  );",
        f"  {cse_module} u_cse (",
        "      .i_x_flat(i_x_flat),",
        "      .o_y_flat(y_cse)",
        "  );",
        "",
        "  task automatic set_x(input integer index, input integer value);",
        "    i_x_flat[index*XW +: XW] = value[XW-1:0];",
        "  endtask",
        "",
        "  function automatic signed [ACCW-1:0] expected_y(",
        "      input integer test_case,",
        "      input integer row",
        "  );",
        "    begin",
        "      expected_y = '0;",
        "      case (test_case)",
    ]
    for test_index, values in enumerate(expected):
        lines.extend(
            [
                f"        {test_index}: begin",
                "          case (row)",
            ]
        )
        for row, value in enumerate(values):
            lines.append(
                f"            {row}: expected_y = {sv_literal(value, acc_width)};"
            )
        lines.extend(["            default: expected_y = '0;", "          endcase", "        end"])
    lines.extend(
        [
            "        default: expected_y = '0;",
            "      endcase",
            "    end",
            "  endfunction",
            "",
            "  initial begin : run_tests",
            "    integer errors;",
            "    integer checks;",
            "    integer row;",
            "    errors = 0;",
            "    checks = 0;",
        ]
    )
    for test_index, (_, vector) in enumerate(vectors):
        lines.append("    i_x_flat = '0;")
        for col, value in enumerate(vector.tolist()):
            lines.append(f"    set_x({col}, {int(value)});")
        lines.extend(
            [
                "    #1;",
                "    for (row = 0; row < M; row = row + 1) begin",
                f"      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y({test_index}, row)) begin",
                (
                    f'        $display("DIRECT_FAIL tc={test_index} row=%0d '
                    'got=%0d exp=%0d", row, '
                    f"$signed(y_direct[row*ACCW +: ACCW]), expected_y({test_index}, row));"
                ),
                "        errors = errors + 1;",
                "      end else begin",
                "        checks = checks + 1;",
                "      end",
                f"      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y({test_index}, row)) begin",
                (
                    f'        $display("COPYNEG_FAIL tc={test_index} row=%0d '
                    'got=%0d exp=%0d", row, '
                    f"$signed(y_pair[row*ACCW +: ACCW]), expected_y({test_index}, row));"
                ),
                "        errors = errors + 1;",
                "      end else begin",
                "        checks = checks + 1;",
                "      end",
                f"      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y({test_index}, row)) begin",
                (
                    f'        $display("CSE_FAIL tc={test_index} row=%0d '
                    'got=%0d exp=%0d", row, '
                    f"$signed(y_cse[row*ACCW +: ACCW]), expected_y({test_index}, row));"
                ),
                "        errors = errors + 1;",
                "      end else begin",
                "        checks = checks + 1;",
                "      end",
                "    end",
            ]
        )
    lines.extend(
        [
            "    if (errors == 0) begin",
            '      $display("UNIFIED_RTL_PASS checks=%0d", checks);',
            '      $display("SIM_SUMMARY PASS");',
            "    end else begin",
            '      $display("UNIFIED_RTL_FAIL errors=%0d checks=%0d", errors, checks);',
            '      $display("SIM_SUMMARY FAIL");',
            '      $fatal(1, "unified RTL validation failed");',
            "    end",
            "    $finish;",
            "  end",
            "endmodule",
            "",
        ]
    )
    return "\n".join(lines)


def static_design_scan(paths: Sequence[Path]) -> Tuple[bool, str]:
    banned_patterns = {
        "initial": r"\binitial\b",
        "delay": r"#\s*\d",
        "system_task": r"\$(display|fatal|finish|stop|random|urandom)",
        "file_io": r"\$f(open|read|write|display|scanf)",
        "readmem": r"\$readmem",
        "dynamic_array": r"\[\s*\]",
    }
    issues: List[str] = []
    for path in paths:
        text = path.read_text(encoding="utf-8", errors="ignore")
        text = re.sub(r"/\*.*?\*/", "", text, flags=re.DOTALL)
        text = re.sub(r"//.*", "", text)
        for name, pattern in banned_patterns.items():
            if re.search(pattern, text):
                issues.append(f"{path.name}:{name}")
    return not issues, "; ".join(issues)


def run_command(
    command: Sequence[str],
    cwd: Path,
    timeout: int,
) -> Tuple[int, str]:
    try:
        process = subprocess.run(
            list(command),
            cwd=str(cwd),
            text=True,
            stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT,
            timeout=timeout,
        )
        return process.returncode, process.stdout
    except Exception as exc:
        return 999, repr(exc)


def run_tool_checks(
    run_dir: Path,
    tb_path: Path,
    design_paths: Sequence[Path],
    tb_name: str,
    direct_module: str,
) -> List[Dict[str, object]]:
    run_dir.mkdir(parents=True, exist_ok=True)
    rows: List[Dict[str, object]] = []
    static_ok, static_details = static_design_scan(design_paths)
    rows.append(
        {
            "tool": "static_scan",
            "stage": "synthesizable_subset",
            "status": "PASS" if static_ok else "FAIL",
            "details": static_details,
        }
    )

    if shutil.which("iverilog") and shutil.which("vvp"):
        executable = run_dir / "unified_tb.vvp"
        code, output = run_command(
            [
                "iverilog",
                "-g2012",
                "-s",
                tb_name,
                "-o",
                str(executable),
                str(tb_path),
                *[str(path) for path in design_paths],
            ],
            run_dir,
            timeout=180,
        )
        (run_dir / "iverilog_compile.log").write_text(output, encoding="utf-8")
        rows.append(
            {
                "tool": "iverilog",
                "stage": "compile",
                "status": "PASS" if code == 0 else "FAIL",
                "details": "iverilog_compile.log",
            }
        )
        if code == 0:
            run_code, run_output = run_command(
                ["vvp", str(executable)],
                run_dir,
                timeout=180,
            )
            (run_dir / "iverilog_run.log").write_text(run_output, encoding="utf-8")
            passed = run_code == 0 and "UNIFIED_RTL_PASS" in run_output
            rows.append(
                {
                    "tool": "iverilog",
                    "stage": "simulation",
                    "status": "PASS" if passed else "FAIL",
                    "details": "iverilog_run.log",
                }
            )
    elif shutil.which("verilator"):
        help_code, help_output = run_command(["verilator", "--help"], run_dir, 60)
        if help_code == 0 and "--binary" in help_output:
            obj_dir = run_dir / "obj_dir"
            code, output = run_command(
                [
                    "verilator",
                    "-sv",
                    "--binary",
                    "--top-module",
                    tb_name,
                    "--Mdir",
                    str(obj_dir),
                    "-Wno-WIDTH",
                    "-Wno-UNSIGNED",
                    str(tb_path),
                    *[str(path) for path in design_paths],
                ],
                run_dir,
                timeout=300,
            )
            (run_dir / "verilator_build.log").write_text(output, encoding="utf-8")
            rows.append(
                {
                    "tool": "verilator",
                    "stage": "binary_build",
                    "status": "PASS" if code == 0 else "FAIL",
                    "details": "verilator_build.log",
                }
            )
            if code == 0:
                executable = obj_dir / f"V{tb_name}"
                run_code, run_output = run_command([str(executable)], run_dir, 180)
                (run_dir / "verilator_run.log").write_text(run_output, encoding="utf-8")
                passed = run_code == 0 and "UNIFIED_RTL_PASS" in run_output
                rows.append(
                    {
                        "tool": "verilator",
                        "stage": "simulation",
                        "status": "PASS" if passed else "FAIL",
                        "details": "verilator_run.log",
                    }
                )
        else:
            rows.append(
                {
                    "tool": "verilator",
                    "stage": "simulation",
                    "status": "PARTIAL",
                    "details": "installed Verilator lacks --binary",
                }
            )

    if shutil.which("yosys"):
        yosys_script = (
            "read_verilog -sv "
            + " ".join(str(path) for path in design_paths)
            + f"; hierarchy -check -top {direct_module}; proc; opt; check; stat"
        )
        code, output = run_command(
            ["yosys", "-p", yosys_script],
            run_dir,
            timeout=240,
        )
        (run_dir / "yosys_check.log").write_text(output, encoding="utf-8")
        rows.append(
            {
                "tool": "yosys",
                "stage": "read_proc_opt_check",
                "status": "PASS" if code == 0 else "FAIL",
                "details": "yosys_check.log",
            }
        )
    return rows


def parse_layer_crop_specs(values: Sequence[str]) -> Dict[int, str]:
    specs: Dict[int, str] = {}
    for value in values:
        layer_text, separator, crop_prefix = value.partition(":")
        if not separator or not crop_prefix:
            raise ValueError(f"invalid layer-crop spec {value!r}; expected LAYER:cropNN")
        specs[int(layer_text)] = crop_prefix
    return specs


def select_crops(
    manifest_path: Path,
    layer_crop_specs: Mapping[int, str],
    projections: Sequence[str],
    hardware_rows: int,
    hardware_cols: int,
) -> List[cse.HardwareCrop]:
    all_crops = cse.load_crop_manifest(
        manifest_path,
        hardware_rows,
        hardware_cols,
        set(layer_crop_specs),
        set(projections),
    )
    selected = [
        crop
        for crop in all_crops
        if crop.crop_id.startswith(layer_crop_specs[crop.layer_index] + "_")
    ]
    projection_order = {name: index for index, name in enumerate(entropy.PROJECTIONS)}
    selected.sort(key=lambda crop: (crop.layer_index, projection_order[crop.projection]))
    expected = len(layer_crop_specs) * len(projections)
    if len(selected) != expected:
        raise RuntimeError(
            f"fixed selection expected {expected} crops but found {len(selected)}"
        )
    return selected


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--repo-root", type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument("--model-roots", nargs="+", required=True)
    parser.add_argument(
        "--crop-manifest",
        type=Path,
        default=Path("results/representative_crops.csv"),
    )
    parser.add_argument(
        "--layer-crop",
        nargs="+",
        default=["0:crop00", "20:crop01"],
    )
    parser.add_argument(
        "--projections",
        nargs="+",
        choices=entropy.PROJECTIONS,
        default=list(entropy.PROJECTIONS),
    )
    parser.add_argument("--tile-m-list", nargs="+", type=int, default=[8, 16])
    parser.add_argument("--hardware-rows", type=int, default=16)
    parser.add_argument("--hardware-cols", type=int, default=64)
    parser.add_argument("--x-width", type=int, default=8)
    parser.add_argument("--acc-width", type=int, default=32)
    parser.add_argument("--max-fanout", type=int, default=16)
    parser.add_argument("--max-column-distance", type=int, default=64)
    parser.add_argument("--min-cse-usage", type=int, default=2)
    parser.add_argument("--seed", type=int, default=20260716)
    parser.add_argument("--run-tools", action="store_true")
    args = parser.parse_args()

    repo_root = args.repo_root.resolve()
    manifest_path = args.crop_manifest
    if not manifest_path.is_absolute():
        manifest_path = repo_root / manifest_path
    layer_crop_specs = parse_layer_crop_specs(args.layer_crop)
    crops = select_crops(
        manifest_path,
        layer_crop_specs,
        args.projections,
        args.hardware_rows,
        args.hardware_cols,
    )
    refs = entropy.discover_tensors(
        args.model_roots,
        list(layer_crop_specs),
        args.projections,
    )
    refs_by_key = {ref.key: ref for ref in refs}
    cost = cse.CostConfig(
        x_width=args.x_width,
        acc_width=args.acc_width,
        max_fanout=args.max_fanout,
        max_column_distance=args.max_column_distance,
        min_cse_usage=args.min_cse_usage,
    )
    rtl_dir = repo_root / "rtl" / "generated"
    sim_dir = repo_root / "sim" / "generated"
    mapping_dir = repo_root / "mapping" / "rtl"
    run_root = repo_root / "work" / "rtl_validation"
    design_rows: List[Dict[str, object]] = []
    validation_rows: List[Dict[str, object]] = []
    equivalence_rows: List[Dict[str, object]] = []

    for case_index, crop in enumerate(crops):
        ref = refs_by_key[crop.tensor_key]
        w, _, _ = entropy.load_tensor(ref)
        w_sub = np.ascontiguousarray(
            w[crop.row_start : crop.row_end, crop.col_start : crop.col_end],
            dtype=np.int8,
        )
        weight_hash = entropy.matrix_sha256_16(w_sub)
        for tile_m in args.tile_m_list:
            pair_mapping = cse.cost_aware_copyneg_mapping(w_sub, tile_m, cost)
            cse_mapping = cse.signed_cse_mapping(w_sub, tile_m, cost)
            base_stem = artifact_stem(
                case_index,
                crop.layer_index,
                crop.projection,
                tile_m,
                weight_hash,
            )
            direct_module = f"ft_{base_stem}_direct"
            pair_module = f"ft_{base_stem}_copyneg"
            cse_module = f"ft_{base_stem}_signed_cse"
            tb_name = f"tb_ft_{base_stem}"
            direct_path = rtl_dir / f"{direct_module}.sv"
            pair_path = rtl_dir / f"{pair_module}.sv"
            cse_path = rtl_dir / f"{cse_module}.sv"
            tb_path = sim_dir / f"{tb_name}.sv"

            direct_text, direct_counts = generate_direct_module(
                direct_module,
                w_sub,
                args.x_width,
                args.acc_width,
                weight_hash,
            )
            pair_text, pair_counts = generate_copyneg_module(
                pair_module,
                w_sub,
                pair_mapping,
                args.x_width,
                args.acc_width,
                weight_hash,
            )
            cse_text, cse_counts = generate_cse_module(
                cse_module,
                w_sub,
                cse_mapping,
                args.x_width,
                args.acc_width,
                weight_hash,
            )
            direct_path.parent.mkdir(parents=True, exist_ok=True)
            tb_path.parent.mkdir(parents=True, exist_ok=True)
            direct_path.write_text(direct_text, encoding="utf-8")
            pair_path.write_text(pair_text, encoding="utf-8")
            cse_path.write_text(cse_text, encoding="utf-8")
            vectors = rtl_vectors(
                w_sub.shape[1],
                entropy.stable_seed(args.seed, crop.case_id, tile_m),
            )
            tb_path.write_text(
                generate_testbench(
                    tb_name,
                    direct_module,
                    pair_module,
                    cse_module,
                    w_sub,
                    vectors,
                    args.x_width,
                    args.acc_width,
                ),
                encoding="utf-8",
            )

            identity = {
                "selection_rule": ",".join(args.layer_crop),
                "case_index": case_index,
                "model_id": crop.model_id,
                "layer_index": crop.layer_index,
                "projection": crop.projection,
                "crop_id": crop.crop_id,
                "case_id": crop.case_id,
                "artifact_stem": base_stem,
                "tile_m": tile_m,
                "shape_m": w_sub.shape[0],
                "shape_n": w_sub.shape[1],
                "x_width": args.x_width,
                "acc_width": args.acc_width,
                "weight_sha256_16": weight_hash,
                "representative_crop": True,
                "special_pair_selection": False,
            }
            for method, module, path, counts, mapping in (
                ("direct", direct_module, direct_path, direct_counts, None),
                ("copyneg", pair_module, pair_path, pair_counts, pair_mapping),
                ("signed_cse", cse_module, cse_path, cse_counts, cse_mapping),
            ):
                map_path = ""
                if mapping is not None:
                    mapping.update({"case": identity, "weight_sha256_16": weight_hash})
                    mapping["mapping_sha256_16"] = cse.mapping_hash(mapping)
                    concrete_map_path = (
                        mapping_dir / f"{base_stem}_{method}_mapping.json"
                    )
                    write_json(concrete_map_path, mapping)
                    map_path = str(concrete_map_path.relative_to(repo_root))
                design_rows.append(
                    {
                        **identity,
                        "method": method,
                        "top_module": module,
                        "rtl_file": str(path.relative_to(repo_root)),
                        "mapping_file": map_path,
                        **counts,
                    }
                )

            pair_recon = cse.reconstruct_pair(w_sub, pair_mapping)
            cse_recon = cse.reconstruct_cse(w_sub, cse_mapping)
            for vector_name, vector in vectors:
                expected = w_sub.astype(np.int64) @ vector.astype(np.int64)
                pair_actual = cse.eval_pair(w_sub, pair_mapping, vector)
                cse_actual = cse.eval_cse(w_sub, cse_mapping, vector)
                for method, recon, actual in (
                    ("copyneg", pair_recon, pair_actual),
                    ("signed_cse", cse_recon, cse_actual),
                ):
                    equivalence_rows.append(
                        {
                            **identity,
                            "method": method,
                            "vector": vector_name,
                            "weight_reconstruction_pass": bool(
                                np.array_equal(recon, w_sub)
                            ),
                            "matvec_pass": bool(np.array_equal(actual, expected)),
                            "pass": bool(
                                np.array_equal(recon, w_sub)
                                and np.array_equal(actual, expected)
                            ),
                        }
                    )

            if args.run_tools:
                check_rows = run_tool_checks(
                    run_root / base_stem,
                    tb_path,
                    [direct_path, pair_path, cse_path],
                    tb_name,
                    direct_module,
                )
            else:
                static_ok, details = static_design_scan(
                    [direct_path, pair_path, cse_path]
                )
                check_rows = [
                    {
                        "tool": "static_scan",
                        "stage": "synthesizable_subset",
                        "status": "PASS" if static_ok else "FAIL",
                        "details": details,
                    }
                ]
            for row in check_rows:
                validation_rows.append({**identity, **row})
            print(
                f"[{case_index + 1}/{len(crops)}] {crop.case_id} "
                f"tile={tile_m} generated",
                flush=True,
            )

    write_csv(repo_root / "results" / "rtl_design_manifest.csv", design_rows)
    write_csv(repo_root / "results" / "rtl_generation_validation.csv", validation_rows)
    write_csv(repo_root / "results" / "rtl_equivalence.csv", equivalence_rows)
    metadata = {
        "generated_at": time.strftime("%Y-%m-%d %H:%M:%S"),
        "selection_rule": args.layer_crop,
        "projection_count": len(args.projections),
        "crop_count": len(crops),
        "tile_m_list": args.tile_m_list,
        "design_count": len(design_rows),
        "testbench_count": len(crops) * len(args.tile_m_list),
        "equivalence_row_count": len(equivalence_rows),
        "all_equivalence_pass": bool(
            equivalence_rows and all(row["pass"] for row in equivalence_rows)
        ),
        "tool_failures": [
            row for row in validation_rows if row["status"] == "FAIL"
        ],
        "cost_config": cse.asdict(cost),
        "hardware_contract": {
            "latency": 0,
            "combinational": True,
            "x_width": args.x_width,
            "acc_width": args.acc_width,
            "overflow": "two's-complement wrap at ACCW",
            "weight_storage": "none; weights are elaborated into topology",
        },
    }
    write_json(repo_root / "results" / "rtl_generation_metadata.json", metadata)
    print(f"RTL_DESIGNS={len(design_rows)}")
    print(f"RTL_EQUIVALENCE_PASS={metadata['all_equivalence_pass']}")
    print(f"RTL_TOOL_FAILURES={len(metadata['tool_failures'])}")
    return (
        0
        if metadata["all_equivalence_pass"] and not metadata["tool_failures"]
        else 2
    )


if __name__ == "__main__":
    raise SystemExit(main())
