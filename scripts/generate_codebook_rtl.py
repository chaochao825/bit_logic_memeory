#!/usr/bin/env python3
"""Generate synthesizable hardwired ternary codebook engines and selectors."""

from __future__ import annotations

import argparse
import hashlib
import json
import math
import re
from dataclasses import dataclass
from pathlib import Path
from typing import Dict, Mapping, Sequence, Tuple

import numpy as np

if __package__:
    from . import run_signed_cse as signed_cse
    from . import vq_core
    from . import vq_experiment
else:
    import run_signed_cse as signed_cse
    import vq_core
    import vq_experiment


@dataclass(frozen=True)
class SignalRange:
    name: str
    width: int
    minimum: int
    maximum: int


def sanitize_id(text: str) -> str:
    return re.sub(r"[^0-9A-Za-z_]+", "_", text).strip("_")


def partial_width(vector_dim: int, x_width: int) -> int:
    if vector_dim <= 0 or x_width <= 1:
        raise ValueError("vector_dim must be positive and x_width must exceed one")
    return 1 + int(
        math.ceil(math.log2(vector_dim * (2 ** (x_width - 1)) + 1))
    )


def signed_width(minimum: int, maximum: int) -> int:
    if minimum > maximum:
        raise ValueError("invalid numeric range")
    width = 1
    while minimum < -(1 << (width - 1)) or maximum > (1 << (width - 1)) - 1:
        width += 1
    return width


def rtl_sha256_16(text: str) -> str:
    return hashlib.sha256(text.encode("utf-8")).hexdigest()[:16]


def sign_extend(signal: SignalRange, target_width: int) -> str:
    if target_width < signal.width:
        raise ValueError(
            f"cannot sign-extend {signal.name} from {signal.width} to {target_width}"
        )
    if target_width == signal.width:
        return f"$signed({signal.name})"
    extension = target_width - signal.width
    return (
        f"$signed({{{{{extension}{{{signal.name}[{signal.width - 1}]}}}}, "
        f"{signal.name}}})"
    )


def module_header(
    module_name: str,
    vector_dim: int,
    codebook_size: int,
    x_width: int,
    p_width: int,
    method: str,
    codebook_hash: str,
) -> list[str]:
    return [
        "`timescale 1ns/1ps",
        "`default_nettype none",
        f"// method={method}",
        f"// codebook_sha256_16={codebook_hash}",
        f"module {module_name} #(",
        f"    parameter integer XW = {x_width},",
        f"    parameter integer PW = {p_width}",
        ") (",
        f"    input  wire signed [{vector_dim}*XW-1:0] i_x_flat,",
        f"    output wire signed [{codebook_size}*PW-1:0] o_partial_flat",
        ");",
        "",
    ]


def emit_x_wires(lines: list[str], vector_dim: int) -> list[SignalRange]:
    signals = []
    for index in range(vector_dim):
        name = f"x_{index}"
        lines.append(
            f"  wire signed [XW-1:0] {name} = "
            f"$signed(i_x_flat[{index}*XW +: XW]);"
        )
        signals.append(
            SignalRange(
                name=name,
                width=8,  # Replaced by the caller's parameter-aware helper.
                minimum=0,
                maximum=0,
            )
        )
    lines.append("")
    return signals


def fixed_term(
    lines: list[str],
    name: str,
    source: str,
    source_width_expr: str,
    negate: bool,
) -> str:
    extended = (
        f"$signed({{{{(PW-{source_width_expr}){{{source}[{source_width_expr}-1]}}}}, "
        f"{source}}})"
    )
    expression = f"-({extended})" if negate else extended
    lines.append(f"  wire signed [PW-1:0] {name} = {expression};")
    return name


def emit_fixed_tree(
    lines: list[str],
    row: int,
    terms: Sequence[str],
    prefix: str,
) -> Tuple[str, int, int]:
    if not terms:
        name = f"{prefix}_r{row}_zero"
        lines.append(f"  wire signed [PW-1:0] {name} = '0;")
        return name, 0, 0
    current = list(terms)
    level = 0
    adders = 0
    while len(current) > 1:
        next_level = []
        for index in range(0, len(current), 2):
            if index + 1 >= len(current):
                next_level.append(current[index])
                continue
            name = f"{prefix}_r{row}_l{level}_{index // 2}"
            lines.append(
                f"  wire signed [PW-1:0] {name} = "
                f"$signed({current[index]}) + $signed({current[index + 1]});"
            )
            next_level.append(name)
            adders += 1
        current = next_level
        level += 1
    return current[0], adders, level


def emit_width_tree(
    lines: list[str],
    row: int,
    terms: Sequence[SignalRange],
    prefix: str,
    output_width: int,
) -> Tuple[SignalRange, int, int, int]:
    if not terms:
        name = f"{prefix}_r{row}_zero"
        lines.append(f"  wire signed [{output_width - 1}:0] {name} = '0;")
        return SignalRange(name, output_width, 0, 0), 0, 0, output_width
    current = list(terms)
    level = 0
    adders = 0
    width_sum = 0
    while len(current) > 1:
        next_level: list[SignalRange] = []
        for index in range(0, len(current), 2):
            if index + 1 >= len(current):
                next_level.append(current[index])
                continue
            left = current[index]
            right = current[index + 1]
            minimum = left.minimum + right.minimum
            maximum = left.maximum + right.maximum
            width = signed_width(minimum, maximum)
            name = f"{prefix}_r{row}_l{level}_{index // 2}"
            lines.append(
                f"  wire signed [{width - 1}:0] {name} = "
                f"{sign_extend(left, width)} + {sign_extend(right, width)};"
            )
            next_level.append(SignalRange(name, width, minimum, maximum))
            adders += 1
            width_sum += width
        current = next_level
        level += 1
    return current[0], adders, level, width_sum


def finish_module(lines: list[str]) -> str:
    lines.extend(["endmodule", "`default_nettype wire", ""])
    return "\n".join(lines)


def generate_direct_engine(
    module_name: str,
    codebook: np.ndarray,
    x_width: int,
) -> Tuple[str, Dict[str, int]]:
    c = vq_core.validate_ternary(codebook, "codebook")
    codebook_size, vector_dim = c.shape
    p_width = partial_width(vector_dim, x_width)
    codebook_hash = vq_core.codebook_sha256_16(c)
    lines = module_header(
        module_name,
        vector_dim,
        codebook_size,
        x_width,
        p_width,
        "cb_direct",
        codebook_hash,
    )
    emit_x_wires(lines, vector_dim)
    term_count = 0
    tree_adders = 0
    max_depth = 0
    for row in range(codebook_size):
        terms = []
        for col in np.flatnonzero(c[row] != 0).tolist():
            coeff = int(c[row, col])
            name = f"d_r{row}_c{col}"
            terms.append(
                fixed_term(
                    lines,
                    name,
                    f"x_{col}",
                    "XW",
                    negate=coeff == -1,
                )
            )
            term_count += 1
        output, adders, depth = emit_fixed_tree(lines, row, terms, "d_sum")
        tree_adders += adders
        max_depth = max(max_depth, depth)
        lines.append(
            f"  assign o_partial_flat[{row}*PW +: PW] = $unsigned({output});"
        )
        lines.append("")
    return finish_module(lines), {
        "nonzero_terms": term_count,
        "preadders": 0,
        "tree_adders": tree_adders,
        "max_tree_depth": max_depth,
        "adder_width_sum": tree_adders * p_width,
        "partial_width": p_width,
    }


def _cse_sources(
    lines: list[str],
    codebook: np.ndarray,
    mapping: Mapping[str, object],
    x_width: int,
    width_aware: bool,
) -> tuple[Dict[int, SignalRange], Dict[int, list[tuple[Mapping[str, object], int]]]]:
    expressions: Dict[int, SignalRange] = {}
    consumers: Dict[int, list[tuple[Mapping[str, object], int]]] = {}
    x_min = -(1 << (x_width - 1))
    x_max = (1 << (x_width - 1)) - 1
    for expression in mapping["expressions"]:
        expr_id = int(expression["id"])
        col_i = int(expression["col_i"])
        col_j = int(expression["col_j"])
        if expression["op"] == "ADD":
            operator = "+"
            minimum = x_min + x_min
            maximum = x_max + x_max
        else:
            operator = "-"
            minimum = x_min - x_max
            maximum = x_max - x_min
        width = x_width + 1
        name = f"z_{expr_id}"
        lines.append(
            f"  wire signed [{width - 1}:0] {name} = "
            f"$signed({{x_{col_i}[XW-1], x_{col_i}}}) {operator} "
            f"$signed({{x_{col_j}[XW-1], x_{col_j}}});"
        )
        expressions[expr_id] = SignalRange(name, width, minimum, maximum)
        for consumer in expression["consumers"]:
            consumers.setdefault(int(consumer["row"]), []).append(
                (expression, int(consumer["sign"]))
            )
    lines.append("")
    return expressions, consumers


def generate_cse_engine(
    module_name: str,
    codebook: np.ndarray,
    mapping: Mapping[str, object],
    x_width: int,
    *,
    width_aware: bool,
) -> Tuple[str, Dict[str, int]]:
    c = vq_core.validate_ternary(codebook, "codebook")
    if not np.array_equal(signed_cse.reconstruct_cse(c, mapping), c):
        raise ValueError("signed-CSE mapping does not reconstruct the codebook")
    codebook_size, vector_dim = c.shape
    p_width = partial_width(vector_dim, x_width)
    method = "cb_width_aware_signed_cse" if width_aware else "cb_signed_cse"
    lines = module_header(
        module_name,
        vector_dim,
        codebook_size,
        x_width,
        p_width,
        method,
        vq_core.codebook_sha256_16(c),
    )
    emit_x_wires(lines, vector_dim)
    expressions, consumers = _cse_sources(
        lines, c, mapping, x_width, width_aware
    )
    consumed = signed_cse.cse_consumed_mask(c, mapping)
    x_min = -(1 << (x_width - 1))
    x_max = (1 << (x_width - 1)) - 1
    term_count = 0
    tree_adders = 0
    max_depth = 0
    adder_width_sum = len(expressions) * (x_width + 1)
    for row in range(codebook_size):
        if width_aware:
            ranged_terms: list[SignalRange] = []
            for expression, sign in consumers.get(row, []):
                source = expressions[int(expression["id"])]
                if sign == 1:
                    ranged_terms.append(source)
                else:
                    minimum = -source.maximum
                    maximum = -source.minimum
                    width = signed_width(minimum, maximum)
                    name = f"wc_r{row}_z{expression['id']}_neg"
                    lines.append(
                        f"  wire signed [{width - 1}:0] {name} = "
                        f"-({sign_extend(source, width)});"
                    )
                    ranged_terms.append(
                        SignalRange(name, width, minimum, maximum)
                    )
                term_count += 1
            for col in np.flatnonzero((c[row] != 0) & (~consumed[row])).tolist():
                coeff = int(c[row, col])
                if coeff == 1:
                    minimum, maximum = x_min, x_max
                else:
                    minimum, maximum = -x_max, -x_min
                width = signed_width(minimum, maximum)
                name = f"wc_r{row}_c{col}"
                source = SignalRange(f"x_{col}", x_width, x_min, x_max)
                expression_text = sign_extend(source, width)
                if coeff == -1:
                    expression_text = f"-({expression_text})"
                lines.append(
                    f"  wire signed [{width - 1}:0] {name} = {expression_text};"
                )
                ranged_terms.append(SignalRange(name, width, minimum, maximum))
                term_count += 1
            output, adders, depth, width_sum = emit_width_tree(
                lines, row, ranged_terms, "wc_sum", p_width
            )
            tree_adders += adders
            max_depth = max(max_depth, depth)
            adder_width_sum += width_sum
            lines.append(
                f"  assign o_partial_flat[{row}*PW +: PW] = "
                f"$unsigned({sign_extend(output, p_width)});"
            )
        else:
            fixed_terms: list[str] = []
            for expression, sign in consumers.get(row, []):
                source = expressions[int(expression["id"])]
                fixed_terms.append(
                    fixed_term(
                        lines,
                        f"c_r{row}_z{expression['id']}",
                        source.name,
                        str(source.width),
                        negate=sign == -1,
                    )
                )
                term_count += 1
            for col in np.flatnonzero((c[row] != 0) & (~consumed[row])).tolist():
                coeff = int(c[row, col])
                fixed_terms.append(
                    fixed_term(
                        lines,
                        f"c_r{row}_c{col}",
                        f"x_{col}",
                        "XW",
                        negate=coeff == -1,
                    )
                )
                term_count += 1
            output, adders, depth = emit_fixed_tree(
                lines, row, fixed_terms, "c_sum"
            )
            tree_adders += adders
            max_depth = max(max_depth, depth)
            adder_width_sum += adders * p_width
            lines.append(
                f"  assign o_partial_flat[{row}*PW +: PW] = $unsigned({output});"
            )
        lines.append("")
    return finish_module(lines), {
        "nonzero_terms": term_count,
        "preadders": len(expressions),
        "tree_adders": tree_adders,
        "max_tree_depth": max_depth,
        "adder_width_sum": adder_width_sum,
        "partial_width": p_width,
    }


def generate_selector_module(
    module_name: str,
    codebook_size: int,
    reuse_rows: int,
    p_width: int,
) -> str:
    index_width = max(1, int(math.ceil(math.log2(codebook_size))))
    lines = [
        "`timescale 1ns/1ps",
        "`default_nettype none",
        f"module {module_name} #(",
        f"    parameter integer PW = {p_width},",
        f"    parameter integer IW = {index_width}",
        ") (",
        f"    input  wire signed [{codebook_size}*PW-1:0] i_partial_flat,",
        f"    input  wire [{reuse_rows}*IW-1:0] i_code_idx_flat,",
        f"    output wire signed [{reuse_rows}*PW-1:0] o_selected_flat",
        ");",
        "",
    ]
    for row in range(reuse_rows):
        lines.extend(
            [
                f"  reg signed [PW-1:0] selected_{row};",
                "  always @* begin",
                f"    selected_{row} = '0;",
                f"    case (i_code_idx_flat[{row}*IW +: IW])",
            ]
        )
        for code_id in range(codebook_size):
            lines.append(
                f"      {index_width}'d{code_id}: selected_{row} = "
                f"$signed(i_partial_flat[{code_id}*PW +: PW]);"
            )
        lines.extend(
            [
                f"      default: selected_{row} = '0;",
                "    endcase",
                "  end",
                f"  assign o_selected_flat[{row}*PW +: PW] = "
                f"$unsigned(selected_{row});",
                "",
            ]
        )
    return finish_module(lines)


def generate_system_module(
    module_name: str,
    engine_module: str,
    selector_module: str,
    vector_dim: int,
    codebook_size: int,
    reuse_rows: int,
    x_width: int,
    p_width: int,
) -> str:
    index_width = max(1, int(math.ceil(math.log2(codebook_size))))
    return "\n".join(
        [
            "`timescale 1ns/1ps",
            "`default_nettype none",
            f"module {module_name} #(",
            f"    parameter integer XW = {x_width},",
            f"    parameter integer PW = {p_width},",
            f"    parameter integer IW = {index_width}",
            ") (",
            f"    input  wire signed [{vector_dim}*XW-1:0] i_x_flat,",
            f"    input  wire [{reuse_rows}*IW-1:0] i_code_idx_flat,",
            f"    output wire signed [{reuse_rows}*PW-1:0] o_selected_flat",
            ");",
            f"  wire signed [{codebook_size}*PW-1:0] partial_flat;",
            f"  {engine_module} #(.XW(XW), .PW(PW)) u_engine (",
            "      .i_x_flat(i_x_flat),",
            "      .o_partial_flat(partial_flat)",
            "  );",
            f"  {selector_module} #(.PW(PW), .IW(IW)) u_selector (",
            "      .i_partial_flat(partial_flat),",
            "      .i_code_idx_flat(i_code_idx_flat),",
            "      .o_selected_flat(o_selected_flat)",
            "  );",
            "endmodule",
            "`default_nettype wire",
            "",
        ]
    )


def generate_scalar_dot_bank(
    module_name: str,
    vector_dim: int,
    reuse_rows: int,
    x_width: int,
) -> Tuple[str, Dict[str, int]]:
    """Generate the programmable scalar-ternary arithmetic baseline.

    Each 2-bit runtime coefficient uses 00=0, 01=+1, and 10=-1. The weight
    storage itself is intentionally outside this module, matching the VQ
    system boundary where index storage is also outside the synthesized top.
    """

    if vector_dim <= 0 or reuse_rows <= 0:
        raise ValueError("vector_dim and reuse_rows must be positive")
    p_width = partial_width(vector_dim, x_width)
    lines = [
        "`timescale 1ns/1ps",
        "`default_nettype none",
        "// method=scalar_runtime_ternary_dot_bank",
        "// weight_encoding: 2'b00=0, 2'b01=+1, 2'b10=-1",
        f"module {module_name} #(",
        f"    parameter integer XW = {x_width},",
        f"    parameter integer PW = {p_width}",
        ") (",
        f"    input  wire signed [{vector_dim}*XW-1:0] i_x_flat,",
        f"    input  wire [{reuse_rows}*{vector_dim}*2-1:0] i_weight_flat,",
        f"    output wire signed [{reuse_rows}*PW-1:0] o_partial_flat",
        ");",
        "",
    ]
    emit_x_wires(lines, vector_dim)
    tree_adders = 0
    max_depth = 0
    for row in range(reuse_rows):
        terms = []
        for col in range(vector_dim):
            name = f"s_r{row}_c{col}"
            weight_lsb = (row * vector_dim + col) * 2
            extended = (
                f"$signed({{{{(PW-XW){{x_{col}[XW-1]}}}}, x_{col}}})"
            )
            lines.extend(
                [
                    f"  wire [1:0] w_r{row}_c{col} = "
                    f"i_weight_flat[{weight_lsb} +: 2];",
                    f"  wire signed [PW-1:0] {name} = "
                    f"(w_r{row}_c{col} == 2'b01) ? {extended} : "
                    f"(w_r{row}_c{col} == 2'b10) ? -({extended}) : '0;",
                ]
            )
            terms.append(name)
        output, adders, depth = emit_fixed_tree(
            lines, row, terms, "scalar_sum"
        )
        tree_adders += adders
        max_depth = max(max_depth, depth)
        lines.extend(
            [
                f"  assign o_partial_flat[{row}*PW +: PW] = "
                f"$unsigned({output});",
                "",
            ]
        )
    return finish_module(lines), {
        "runtime_weight_bits": reuse_rows * vector_dim * 2,
        "ternary_select_terms": reuse_rows * vector_dim,
        "tree_adders": tree_adders,
        "max_tree_depth": max_depth,
        "adder_width_sum": tree_adders * p_width,
        "partial_width": p_width,
    }


def generate_testbench(
    tb_name: str,
    direct_module: str,
    cse_module: str,
    width_module: str,
    codebook: np.ndarray,
    x_width: int,
    seed: int,
    system_modules: Tuple[str, str, str] | None = None,
    reuse_rows: int = 0,
) -> str:
    c = vq_core.validate_ternary(codebook, "codebook")
    codebook_size, vector_dim = c.shape
    p_width = partial_width(vector_dim, x_width)
    rng = np.random.default_rng(seed)
    maximum = (1 << (x_width - 1)) - 1
    minimum = -(1 << (x_width - 1))
    vectors = [
        np.zeros(vector_dim, dtype=np.int64),
        np.full(vector_dim, maximum, dtype=np.int64),
        np.full(vector_dim, minimum, dtype=np.int64),
        np.asarray(
            [maximum if index % 2 == 0 else minimum for index in range(vector_dim)],
            dtype=np.int64,
        ),
    ]
    vectors.extend(
        rng.integers(minimum, maximum + 1, size=vector_dim, dtype=np.int64)
        for _ in range(32)
    )
    expected = [(c.astype(np.int64) @ vector).tolist() for vector in vectors]
    if system_modules is not None and reuse_rows <= 0:
        raise ValueError("reuse_rows must be positive for system validation")
    index_width = max(1, int(math.ceil(math.log2(codebook_size))))
    lines = [
        "`timescale 1ns/1ps",
        f"module {tb_name};",
        f"  localparam integer XW = {x_width};",
        f"  localparam integer PW = {p_width};",
        f"  localparam integer D = {vector_dim};",
        f"  localparam integer K = {codebook_size};",
        "  reg signed [D*XW-1:0] i_x_flat;",
        "  wire signed [K*PW-1:0] y_direct;",
        "  wire signed [K*PW-1:0] y_cse;",
        "  wire signed [K*PW-1:0] y_width;",
        "  integer failures;",
        "  integer comparisons;",
        "  integer code_id;",
        "",
        f"  {direct_module} u_direct (.i_x_flat(i_x_flat), .o_partial_flat(y_direct));",
        f"  {cse_module} u_cse (.i_x_flat(i_x_flat), .o_partial_flat(y_cse));",
        f"  {width_module} u_width (.i_x_flat(i_x_flat), .o_partial_flat(y_width));",
    ]
    if system_modules is not None:
        system_direct, system_cse, system_width = system_modules
        lines.extend(
            [
                f"  localparam integer R = {reuse_rows};",
                f"  localparam integer IW = {index_width};",
                "  reg [R*IW-1:0] i_code_idx_flat;",
                "  wire signed [R*PW-1:0] y_system_direct;",
                "  wire signed [R*PW-1:0] y_system_cse;",
                "  wire signed [R*PW-1:0] y_system_width;",
                "  integer selected_row;",
                "  integer selected_code;",
                "",
                f"  {system_direct} u_system_direct (",
                "      .i_x_flat(i_x_flat),",
                "      .i_code_idx_flat(i_code_idx_flat),",
                "      .o_selected_flat(y_system_direct)",
                "  );",
                f"  {system_cse} u_system_cse (",
                "      .i_x_flat(i_x_flat),",
                "      .i_code_idx_flat(i_code_idx_flat),",
                "      .o_selected_flat(y_system_cse)",
                "  );",
                f"  {system_width} u_system_width (",
                "      .i_x_flat(i_x_flat),",
                "      .i_code_idx_flat(i_code_idx_flat),",
                "      .o_selected_flat(y_system_width)",
                "  );",
            ]
        )
    lines.extend(
        [
            "",
            "  function automatic signed [PW-1:0] expected_value;",
        "    input integer test_id;",
        "    input integer row;",
        "    begin",
        "      expected_value = '0;",
            "      case (test_id)",
        ]
    )
    for test_id, values in enumerate(expected):
        lines.append(f"        {test_id}: begin")
        lines.append("          case (row)")
        for row, value in enumerate(values):
            lines.append(f"            {row}: expected_value = {value};")
        lines.extend(["            default: expected_value = '0;", "          endcase", "        end"])
    lines.extend(
        [
            "        default: expected_value = '0;",
            "      endcase",
            "    end",
            "  endfunction",
            "",
            "  task automatic check_outputs;",
            "    input integer test_id;",
            "    reg signed [PW-1:0] expected;",
            "    begin",
            "      #1;",
            "      for (code_id = 0; code_id < K; code_id = code_id + 1) begin",
            "        expected = expected_value(test_id, code_id);",
            "        if ($signed(y_direct[code_id*PW +: PW]) !== expected) begin",
            '          $display("DIRECT_MISMATCH test=%0d code=%0d got=%0d exp=%0d", test_id, code_id, $signed(y_direct[code_id*PW +: PW]), expected);',
            "          failures = failures + 1;",
            "        end",
            "        comparisons = comparisons + 1;",
            "        if ($signed(y_cse[code_id*PW +: PW]) !== expected) begin",
            '          $display("CSE_MISMATCH test=%0d code=%0d got=%0d exp=%0d", test_id, code_id, $signed(y_cse[code_id*PW +: PW]), expected);',
            "          failures = failures + 1;",
            "        end",
            "        comparisons = comparisons + 1;",
            "        if ($signed(y_width[code_id*PW +: PW]) !== expected) begin",
            '          $display("WIDTH_MISMATCH test=%0d code=%0d got=%0d exp=%0d", test_id, code_id, $signed(y_width[code_id*PW +: PW]), expected);',
            "          failures = failures + 1;",
            "        end",
            "        comparisons = comparisons + 1;",
            "      end",
        ]
    )
    if system_modules is not None:
        lines.extend(
            [
                "      for (selected_row = 0; selected_row < R; "
                "selected_row = selected_row + 1) begin",
                "        selected_code = "
                "$unsigned(i_code_idx_flat[selected_row*IW +: IW]);",
                "        expected = expected_value(test_id, selected_code);",
                "        if ($signed(y_system_direct[selected_row*PW +: PW]) "
                "!== expected) begin",
                '          $display("SYSTEM_DIRECT_MISMATCH test=%0d row=%0d code=%0d got=%0d exp=%0d", test_id, selected_row, selected_code, $signed(y_system_direct[selected_row*PW +: PW]), expected);',
                "          failures = failures + 1;",
                "        end",
                "        comparisons = comparisons + 1;",
                "        if ($signed(y_system_cse[selected_row*PW +: PW]) "
                "!== expected) begin",
                '          $display("SYSTEM_CSE_MISMATCH test=%0d row=%0d code=%0d got=%0d exp=%0d", test_id, selected_row, selected_code, $signed(y_system_cse[selected_row*PW +: PW]), expected);',
                "          failures = failures + 1;",
                "        end",
                "        comparisons = comparisons + 1;",
                "        if ($signed(y_system_width[selected_row*PW +: PW]) "
                "!== expected) begin",
                '          $display("SYSTEM_WIDTH_MISMATCH test=%0d row=%0d code=%0d got=%0d exp=%0d", test_id, selected_row, selected_code, $signed(y_system_width[selected_row*PW +: PW]), expected);',
                "          failures = failures + 1;",
                "        end",
                "        comparisons = comparisons + 1;",
                "      end",
            ]
        )
    lines.extend(
        [
            "    end",
            "  endtask",
            "",
            "  task automatic set_indices;",
            "    input integer test_id;",
            "    begin",
        ]
    )
    if system_modules is not None:
        lines.extend(
            [
                "      i_code_idx_flat = '0;",
                "      for (selected_row = 0; selected_row < R; "
                "selected_row = selected_row + 1) begin",
                "        i_code_idx_flat[selected_row*IW +: IW] = "
                "(test_id * 17 + selected_row * 5) % K;",
                "      end",
            ]
        )
    lines.extend(
        [
            "    end",
            "  endtask",
            "",
            "  initial begin",
            "    failures = 0;",
            "    comparisons = 0;",
        ]
    )
    for test_id, vector in enumerate(vectors):
        lines.append("    i_x_flat = '0;")
        for index, value in enumerate(vector.tolist()):
            lines.append(
                f"    i_x_flat[{index}*XW +: XW] = {int(value)};"
            )
        lines.append(f"    set_indices({test_id});")
        lines.append(f"    check_outputs({test_id});")
    lines.extend(
        [
            "    if (failures == 0) begin",
            '      $display("SIM_SUMMARY PASS tests=36 comparisons=%0d", comparisons);',
            "      $finish;",
            "    end",
            '    $display("SIM_SUMMARY FAIL failures=%0d", failures);',
            "    $fatal(1);",
            "  end",
            "endmodule",
            "",
        ]
    )
    return "\n".join(lines)


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser()
    parser.add_argument("--repo-root", type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument("--artifacts", nargs="+", type=Path, required=True)
    parser.add_argument("--x-width", type=int, default=8)
    parser.add_argument("--reuse-rows", nargs="+", type=int, default=[8, 16, 32, 64])
    parser.add_argument("--seed", type=int, default=20260716)
    parser.add_argument("--max-fanout", type=int, default=64)
    parser.add_argument(
        "--manifest", type=Path, default=Path("results/codebook_rtl_manifest.csv")
    )
    parser.add_argument(
        "--validation-output",
        type=Path,
        default=Path("results/codebook_rtl_generation.csv"),
    )
    return parser


def main() -> int:
    args = build_parser().parse_args()
    repo_root = args.repo_root.resolve()
    manifest_rows = []
    validation_rows = []
    emitted_scalar_tops = set()
    for artifact_arg in args.artifacts:
        artifact_path = (
            artifact_arg if artifact_arg.is_absolute() else repo_root / artifact_arg
        )
        codebook, _, _, metadata = vq_experiment.load_vq_artifact(artifact_path)
        codebook_size, vector_dim = codebook.shape
        if codebook_size > 64:
            raise ValueError("hardware-first codebook generation is limited to K <= 64")
        p_width = partial_width(vector_dim, args.x_width)
        stem = sanitize_id(
            f"l{metadata['layer_index']}_{metadata['projection']}"
            f"_d{vector_dim}_k{codebook_size}_h{metadata['codebook_sha256_16']}"
        )
        direct_name = f"cb_direct_{stem}"
        cse_name = f"cb_cse_{stem}"
        width_name = f"cb_width_cse_{stem}"
        cost = signed_cse.CostConfig(
            x_width=args.x_width,
            acc_width=p_width,
            lambda_depth=0.25,
            lambda_distance=0.0,
            lambda_fanout=0.10,
            max_fanout=args.max_fanout,
            max_column_distance=vector_dim,
            min_cse_usage=2,
        )
        mapping = signed_cse.signed_cse_mapping(
            codebook, tile_m=codebook_size, cost=cost
        )
        if not np.array_equal(signed_cse.reconstruct_cse(codebook, mapping), codebook):
            raise AssertionError("generated CSE mapping failed exact reconstruction")
        mapping_dir = repo_root / "mapping" / "vq_codebook"
        mapping_path = mapping_dir / f"{stem}_signed_cse.json"
        vq_experiment.write_json(mapping_path, mapping)

        direct_rtl, direct_stats = generate_direct_engine(
            direct_name, codebook, args.x_width
        )
        cse_rtl, cse_stats = generate_cse_engine(
            cse_name, codebook, mapping, args.x_width, width_aware=False
        )
        width_rtl, width_stats = generate_cse_engine(
            width_name, codebook, mapping, args.x_width, width_aware=True
        )
        outputs = [
            (
                "direct",
                direct_name,
                repo_root / "rtl" / "codebook_direct" / f"{direct_name}.sv",
                direct_rtl,
                direct_stats,
            ),
            (
                "signed_cse",
                cse_name,
                repo_root / "rtl" / "codebook_signed_cse" / f"{cse_name}.sv",
                cse_rtl,
                cse_stats,
            ),
            (
                "width_aware_cse",
                width_name,
                repo_root / "rtl" / "codebook_signed_cse" / f"{width_name}.sv",
                width_rtl,
                width_stats,
            ),
        ]
        for method, module_name, path, rtl, stats in outputs:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(rtl, encoding="ascii")
            manifest_rows.append(
                {
                    "artifact_id": vq_experiment.artifact_id(metadata),
                    "vq_artifact": vq_experiment.repo_relative(artifact_path, repo_root),
                    "model_checkpoint": metadata["model_checkpoint"],
                    "layer_index": metadata["layer_index"],
                    "projection": metadata["projection"],
                    "tensor_sha256_16": metadata["tensor_sha256_16"],
                    "codebook_sha256_16": metadata["codebook_sha256_16"],
                    "vector_dim": vector_dim,
                    "codebook_size": codebook_size,
                    "x_width": args.x_width,
                    "partial_width": p_width,
                    "design_kind": "codebook_engine",
                    "method": method,
                    "top_module": module_name,
                    "rtl_file": vq_experiment.repo_relative(path, repo_root),
                    "rtl_sha256_16": rtl_sha256_16(rtl),
                    "mapping_file": (
                        ""
                        if method == "direct"
                        else vq_experiment.repo_relative(mapping_path, repo_root)
                    ),
                    "mapping_sha256_16": (
                        "" if method == "direct" else mapping["mapping_sha256_16"]
                    ),
                    **stats,
                }
            )

        selector_dir = repo_root / "rtl" / "vq_gemv"
        selector_dir.mkdir(parents=True, exist_ok=True)
        systems_by_reuse: Dict[int, Dict[str, str]] = {}
        for reuse_rows in args.reuse_rows:
            selector_name = f"cb_selector_k{codebook_size}_r{reuse_rows}_pw{p_width}"
            selector_rtl = generate_selector_module(
                selector_name, codebook_size, reuse_rows, p_width
            )
            selector_path = selector_dir / f"{selector_name}.sv"
            selector_path.write_text(selector_rtl, encoding="ascii")
            for method, engine_name in (
                ("direct", direct_name),
                ("signed_cse", cse_name),
                ("width_aware_cse", width_name),
            ):
                system_name = f"vq_cb_{method}_{stem}_r{reuse_rows}"
                system_rtl = generate_system_module(
                    system_name,
                    engine_name,
                    selector_name,
                    vector_dim,
                    codebook_size,
                    reuse_rows,
                    args.x_width,
                    p_width,
                )
                system_path = selector_dir / f"{system_name}.sv"
                system_path.write_text(system_rtl, encoding="ascii")
                systems_by_reuse.setdefault(reuse_rows, {})[method] = (
                    system_name
                )
                manifest_rows.append(
                    {
                        "artifact_id": vq_experiment.artifact_id(metadata),
                        "vq_artifact": vq_experiment.repo_relative(
                            artifact_path, repo_root
                        ),
                        "model_checkpoint": metadata["model_checkpoint"],
                        "layer_index": metadata["layer_index"],
                        "projection": metadata["projection"],
                        "tensor_sha256_16": metadata["tensor_sha256_16"],
                        "codebook_sha256_16": metadata["codebook_sha256_16"],
                        "vector_dim": vector_dim,
                        "codebook_size": codebook_size,
                        "reuse_rows": reuse_rows,
                        "x_width": args.x_width,
                        "partial_width": p_width,
                        "design_kind": "vq_partial_tile",
                        "method": f"{method}_plus_selector",
                        "top_module": system_name,
                        "rtl_file": ",".join(
                            [
                                vq_experiment.repo_relative(
                                    next(
                                        path
                                        for candidate_method, _, path, _, _ in outputs
                                        if candidate_method == method
                                    ),
                                    repo_root,
                                ),
                                vq_experiment.repo_relative(selector_path, repo_root),
                                vq_experiment.repo_relative(system_path, repo_root),
                            ]
                        ),
                        "rtl_sha256_16": rtl_sha256_16(system_rtl),
                        "mapping_file": (
                            ""
                            if method == "direct"
                            else vq_experiment.repo_relative(mapping_path, repo_root)
                        ),
                        "mapping_sha256_16": (
                            ""
                            if method == "direct"
                            else mapping["mapping_sha256_16"]
                        ),
                    }
                )
            scalar_name = (
                f"scalar_runtime_ternary_d{vector_dim}_r{reuse_rows}_pw{p_width}"
            )
            if scalar_name not in emitted_scalar_tops:
                scalar_rtl, scalar_stats = generate_scalar_dot_bank(
                    scalar_name,
                    vector_dim,
                    reuse_rows,
                    args.x_width,
                )
                scalar_path = selector_dir / f"{scalar_name}.sv"
                scalar_path.write_text(scalar_rtl, encoding="ascii")
                manifest_rows.append(
                    {
                        "artifact_id": "scalar_runtime_baseline",
                        "vq_artifact": "",
                        "model_checkpoint": metadata["model_checkpoint"],
                        "layer_index": "",
                        "projection": "",
                        "tensor_sha256_16": "",
                        "codebook_sha256_16": "",
                        "vector_dim": vector_dim,
                        "codebook_size": "",
                        "reuse_rows": reuse_rows,
                        "x_width": args.x_width,
                        "partial_width": p_width,
                        "design_kind": "scalar_partial_tile",
                        "method": "scalar_runtime_ternary",
                        "top_module": scalar_name,
                        "rtl_file": vq_experiment.repo_relative(
                            scalar_path, repo_root
                        ),
                        "rtl_sha256_16": rtl_sha256_16(scalar_rtl),
                        "mapping_file": "",
                        "mapping_sha256_16": "",
                        **scalar_stats,
                    }
                )
                emitted_scalar_tops.add(scalar_name)

        validation_reuse_rows = (
            32 if 32 in systems_by_reuse else max(systems_by_reuse)
        )
        validation_systems = systems_by_reuse[validation_reuse_rows]
        tb_name = f"tb_{stem}"
        tb = generate_testbench(
            tb_name,
            direct_name,
            cse_name,
            width_name,
            codebook,
            args.x_width,
            args.seed,
            system_modules=(
                validation_systems["direct"],
                validation_systems["signed_cse"],
                validation_systems["width_aware_cse"],
            ),
            reuse_rows=validation_reuse_rows,
        )
        tb_path = repo_root / "sim" / "vq_codebook" / f"{tb_name}.sv"
        tb_path.parent.mkdir(parents=True, exist_ok=True)
        tb_path.write_text(tb, encoding="ascii")
        validation_rows.append(
            {
                "artifact_id": vq_experiment.artifact_id(metadata),
                "codebook_sha256_16": metadata["codebook_sha256_16"],
                "mapping_exact": True,
                "direct_rtl_sha256_16": rtl_sha256_16(direct_rtl),
                "cse_rtl_sha256_16": rtl_sha256_16(cse_rtl),
                "width_rtl_sha256_16": rtl_sha256_16(width_rtl),
                "testbench": vq_experiment.repo_relative(tb_path, repo_root),
                "test_count": 36,
                "system_reuse_rows": validation_reuse_rows,
                "comparison_count": (
                    36
                    * 3
                    * (codebook_size + validation_reuse_rows)
                ),
                "status": "GENERATED_NOT_SIMULATED",
            }
        )
    manifest_path = args.manifest if args.manifest.is_absolute() else repo_root / args.manifest
    validation_path = (
        args.validation_output
        if args.validation_output.is_absolute()
        else repo_root / args.validation_output
    )
    vq_experiment.write_csv(manifest_path, manifest_rows)
    vq_experiment.write_csv(validation_path, validation_rows)
    print(f"RTL_MANIFEST_ROWS={len(manifest_rows)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
