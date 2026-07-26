#!/usr/bin/env python3
"""Generate streaming fixed-model hierarchical VQ RTL and self-checking TB."""

from __future__ import annotations

import argparse
import math
import re
import shutil
import subprocess
from pathlib import Path
from typing import Dict, Mapping, Sequence

import numpy as np

if __package__:
    from . import hierarchical_vq
    from . import hierarchical_vq_experiment
    from . import vq_core
    from . import vq_experiment
else:
    import hierarchical_vq
    import hierarchical_vq_experiment
    import vq_core
    import vq_experiment


def sanitize_id(text: str) -> str:
    return re.sub(r"[^0-9A-Za-z_]+", "_", text).strip("_")


def signed_sum_width(term_count: int, x_width: int) -> int:
    if term_count <= 0 or x_width <= 1:
        raise ValueError("term_count must be positive and x_width must exceed one")
    maximum_magnitude = term_count * (1 << (x_width - 1))
    return 1 + int(math.ceil(math.log2(maximum_magnitude + 1)))


def sv_signed_literal(value: int, width: int) -> str:
    return (
        f"-{width}'sd{abs(int(value))}"
        if value < 0
        else f"{width}'sd{int(value)}"
    )


def _module_header(
    module_name: str,
    *,
    rows: int,
    groups: int,
    vector_dim: int,
    x_width: int,
    acc_width: int,
    method: str,
) -> list[str]:
    partial_width = signed_sum_width(vector_dim, x_width)
    return [
        "`timescale 1ns/1ps",
        "`default_nettype none",
        "// Auto-generated fixed-model streaming ternary layer.",
        f"// method={method} rows={rows} groups={groups} vector_dim={vector_dim}",
        "// One accepted activation group per cycle; no backpressure.",
        "// i_w_start marks the first accepted group of a new vector.",
        "// o_r_valid pulses with the registered full-row accumulated result.",
        "// No runtime scalar weight memory, file I/O, or simulation-only datapath.",
        f"module {module_name} #(",
        f"    parameter integer XW = {x_width},",
        f"    parameter integer ACCW = {acc_width}",
        ") (",
        "    input  wire                         gg_clk,",
        "    input  wire                         gg_rst_n,",
        "    input  wire                         i_w_start,",
        "    input  wire                         i_w_valid,",
        f"    input  wire [{vector_dim}*XW-1:0]    i_w_x_flat,",
        "    output reg                          o_r_valid,",
        f"    output wire [{rows}*ACCW-1:0]        o_r_y_flat",
        ");",
        f"  localparam integer ROWS = {rows};",
        f"  localparam integer GROUPS = {groups};",
        f"  localparam integer D = {vector_dim};",
        f"  localparam integer PW = {partial_width};",
        f"  localparam integer GW = {max(1, math.ceil(math.log2(groups)))};",
        "  localparam signed [PW-1:0] PW_ZERO = $signed({PW{1'b0}});",
        "  localparam signed [ACCW-1:0] ACC_ZERO = $signed({ACCW{1'b0}});",
        "",
        "  reg [GW-1:0] r_group;",
        "  wire [GW-1:0] w_group = i_w_start ? {GW{1'b0}} : r_group;",
        "",
    ]


def _emit_input_wires(lines: list[str], vector_dim: int) -> None:
    for column in range(vector_dim):
        lines.append(
            f"  wire signed [XW-1:0] w_x_{column} = "
            f"$signed(i_w_x_flat[{column}*XW +: XW]);"
        )
    lines.append("")


def _emit_dot_tree(
    lines: list[str],
    codeword: np.ndarray,
    prefix: str,
) -> tuple[str, int, int]:
    vector = vq_core.validate_ternary(codeword, prefix).reshape(-1)
    terms = []
    for column in np.flatnonzero(vector != 0).tolist():
        term = f"{prefix}_c{column}"
        extended = (
            f"$signed({{{{(PW-XW){{w_x_{column}[XW-1]}}}}, "
            f"w_x_{column}}})"
        )
        expression = extended if int(vector[column]) == 1 else f"-({extended})"
        lines.append(f"  wire signed [PW-1:0] {term} = {expression};")
        terms.append(term)
    if not terms:
        name = f"{prefix}_zero"
        lines.append(f"  wire signed [PW-1:0] {name} = '0;")
        return name, 0, 0
    current = terms
    adders = 0
    depth = 0
    while len(current) > 1:
        next_level = []
        for index in range(0, len(current), 2):
            if index + 1 == len(current):
                next_level.append(current[index])
                continue
            name = f"{prefix}_l{depth}_{index // 2}"
            lines.append(
                f"  wire signed [PW-1:0] {name} = "
                f"$signed({current[index]}) + $signed({current[index + 1]});"
            )
            next_level.append(name)
            adders += 1
        current = next_level
        depth += 1
    return current[0], adders, depth


def _emit_stream_control(
    lines: list[str],
    contributions: Sequence[str],
    *,
    rows: int,
    groups: int,
) -> None:
    for row in range(rows):
        lines.extend(
            [
                f"  reg signed [ACCW-1:0] r_acc_{row};",
                f"  reg signed [ACCW-1:0] r_y_{row};",
                f"  wire signed [ACCW-1:0] w_contrib_acc_{row} = "
                f"$signed({{{{(ACCW-PW){{{contributions[row]}[PW-1]}}}}, "
                f"{contributions[row]}}});",
                f"  wire signed [ACCW-1:0] w_next_{row} = "
                f"(i_w_start ? ACC_ZERO : r_acc_{row}) "
                f"+ w_contrib_acc_{row};",
                f"  assign o_r_y_flat[{row}*ACCW +: ACCW] = "
                f"$unsigned(r_y_{row});",
                "",
            ]
        )
    lines.extend(
        [
            "  always @(posedge gg_clk or negedge gg_rst_n) begin",
            "    if (gg_rst_n == 1'b0) begin",
            "      r_group <= {GW{1'b0}};",
            "      o_r_valid <= 1'b0;",
        ]
    )
    for row in range(rows):
        lines.append(f"      r_acc_{row} <= ACC_ZERO;")
        lines.append(f"      r_y_{row} <= ACC_ZERO;")
    lines.extend(
        [
            "    end else begin",
            "      o_r_valid <= 1'b0;",
            "      if (i_w_valid == 1'b1) begin",
            f"        if (w_group == {groups - 1}) begin",
            "          r_group <= {GW{1'b0}};",
            "          o_r_valid <= 1'b1;",
        ]
    )
    for row in range(rows):
        lines.append(f"          r_y_{row} <= w_next_{row};")
        lines.append(f"          r_acc_{row} <= ACC_ZERO;")
    lines.extend(
        [
            "        end else begin",
            "          r_group <= w_group + {{(GW-1){1'b0}}, 1'b1};",
        ]
    )
    for row in range(rows):
        lines.append(f"          r_acc_{row} <= w_next_{row};")
    lines.extend(
        [
            "        end",
            "      end",
            "    end",
            "  end",
            "",
            "endmodule",
            "`default_nettype wire",
            "",
        ]
    )


def generate_direct_streaming_layer(
    module_name: str,
    blocks: np.ndarray,
    *,
    x_width: int,
    acc_width: int,
) -> tuple[str, Dict[str, int]]:
    original = vq_core.validate_ternary(blocks, "direct blocks")
    rows, groups, vector_dim = original.shape
    lines = _module_header(
        module_name,
        rows=rows,
        groups=groups,
        vector_dim=vector_dim,
        x_width=x_width,
        acc_width=acc_width,
        method="direct_hardwired_streaming",
    )
    _emit_input_wires(lines, vector_dim)
    dots: dict[tuple[int, int], str] = {}
    terms = 0
    adders = 0
    max_depth = 0
    for row in range(rows):
        for group in range(groups):
            prefix = f"w_direct_r{row}_g{group}"
            output, tree_adders, depth = _emit_dot_tree(
                lines,
                original[row, group],
                prefix,
            )
            dots[(row, group)] = output
            terms += int(np.count_nonzero(original[row, group]))
            adders += tree_adders
            max_depth = max(max_depth, depth)
    contributions = []
    for row in range(rows):
        name = f"w_contrib_{row}"
        contributions.append(name)
        lines.extend(
            [
                f"  reg signed [PW-1:0] {name};",
                "  always @* begin",
                f"    {name} = PW_ZERO;",
                "    case (w_group)",
            ]
        )
        for group in range(groups):
            lines.append(f"      {group}: {name} = {dots[(row, group)]};")
        lines.extend(["      default: " + name + " = PW_ZERO;", "    endcase", "  end", ""])
    _emit_stream_control(lines, contributions, rows=rows, groups=groups)
    return "\n".join(lines), {
        "nonzero_terms": terms,
        "tree_adders": adders,
        "max_dot_depth": max_depth,
        "head_entries": 0,
        "fallback_blocks": rows * groups,
    }


def compact_plan_for_crop(
    plan: hierarchical_vq.HardwiredHybridPlan,
    original_blocks: np.ndarray,
    *,
    rows: int,
    groups: int,
    row_start: int = 0,
    group_start: int = 0,
) -> hierarchical_vq.HardwiredHybridPlan:
    if rows <= 0 or groups <= 0:
        raise ValueError("crop dimensions must be positive")
    if row_start < 0 or group_start < 0:
        raise ValueError("crop offsets must be non-negative")
    row_end = row_start + rows
    group_end = group_start + groups
    if row_end > plan.route_kind.shape[0] or group_end > plan.route_kind.shape[1]:
        raise ValueError("crop extends beyond the hybrid plan")
    route_kind = plan.route_kind[row_start:row_end, group_start:group_end].copy()
    route_index = plan.route_index[row_start:row_end, group_start:group_end].copy()
    group_clusters = plan.group_clusters[group_start:group_end].copy()

    global_used = np.unique(route_index[route_kind == hierarchical_vq.ROUTE_GLOBAL])
    global_used = global_used.astype(np.int32)
    global_remap = {
        int(old): new for new, old in enumerate(global_used.tolist())
    }
    for old, new in global_remap.items():
        route_index[
            (route_kind == hierarchical_vq.ROUTE_GLOBAL) & (route_index == old)
        ] = new
    global_head = plan.global_head_codebook[global_used].copy()
    global_source = plan.global_head_source_ids[global_used].copy()

    local_heads = []
    local_sources = []
    for cluster, codebook in enumerate(plan.local_head_codebooks):
        cluster_groups = np.flatnonzero(group_clusters == cluster)
        if cluster_groups.size:
            local_mask = np.zeros(route_kind.shape, dtype=bool)
            local_mask[:, cluster_groups] = (
                route_kind[:, cluster_groups] == hierarchical_vq.ROUTE_LOCAL
            )
            used = np.unique(route_index[local_mask]).astype(np.int32)
        else:
            used = np.zeros(0, dtype=np.int32)
        remap = {int(old): new for new, old in enumerate(used.tolist())}
        for old, new in remap.items():
            route_index[
                local_mask & (route_index == old)
            ] = new
        local_heads.append(codebook[used].copy())
        local_sources.append(plan.local_head_source_ids[cluster][used].copy())
    original = vq_core.validate_ternary(original_blocks, "crop blocks")[
        row_start:row_end, group_start:group_end
    ]
    fallback = np.where(
        route_kind[:, :, None] == hierarchical_vq.ROUTE_FALLBACK,
        original,
        0,
    ).astype(np.int8)
    return hierarchical_vq.HardwiredHybridPlan(
        global_head_codebook=global_head,
        global_head_source_ids=global_source,
        local_head_codebooks=tuple(local_heads),
        local_head_source_ids=tuple(local_sources),
        group_clusters=group_clusters,
        route_kind=route_kind,
        route_index=route_index,
        fallback_blocks=fallback,
        block_error=plan.block_error[
            row_start:row_end, group_start:group_end
        ].copy(),
        hamming_fraction=plan.hamming_fraction[
            row_start:row_end, group_start:group_end
        ].copy(),
        selected_source_kind=np.zeros(0, dtype=np.int8),
        selected_source_cluster=np.zeros(0, dtype=np.int32),
        selected_source_id=np.zeros(0, dtype=np.int32),
        selected_frequency=np.zeros(0, dtype=np.int64),
        selected_reuse_score=np.zeros(0, dtype=np.float64),
        max_hamming_fraction=plan.max_hamming_fraction,
        distortion_type=plan.distortion_type,
    )


def generate_hybrid_streaming_layer(
    module_name: str,
    blocks: np.ndarray,
    plan: hierarchical_vq.HardwiredHybridPlan,
    *,
    x_width: int,
    acc_width: int,
) -> tuple[str, Dict[str, int]]:
    original = vq_core.validate_ternary(blocks, "hybrid blocks")
    rows, groups, vector_dim = original.shape
    if plan.route_kind.shape != (rows, groups):
        raise ValueError("hybrid plan does not match RTL block crop")
    lines = _module_header(
        module_name,
        rows=rows,
        groups=groups,
        vector_dim=vector_dim,
        x_width=x_width,
        acc_width=acc_width,
        method="hierarchical_head_plus_exact_direct_fallback",
    )
    _emit_input_wires(lines, vector_dim)
    global_dots = []
    local_dots: list[list[str]] = []
    terms = 0
    adders = 0
    max_depth = 0
    for index, codeword in enumerate(plan.global_head_codebook):
        output, tree_adders, depth = _emit_dot_tree(
            lines, codeword, f"w_global_h{index}"
        )
        global_dots.append(output)
        terms += int(np.count_nonzero(codeword))
        adders += tree_adders
        max_depth = max(max_depth, depth)
    for cluster, codebook in enumerate(plan.local_head_codebooks):
        cluster_dots = []
        for index, codeword in enumerate(codebook):
            output, tree_adders, depth = _emit_dot_tree(
                lines, codeword, f"w_local_q{cluster}_h{index}"
            )
            cluster_dots.append(output)
            terms += int(np.count_nonzero(codeword))
            adders += tree_adders
            max_depth = max(max_depth, depth)
        local_dots.append(cluster_dots)

    fallback_dots: dict[tuple[int, int], str] = {}
    for row in range(rows):
        for group in range(groups):
            if int(plan.route_kind[row, group]) != hierarchical_vq.ROUTE_FALLBACK:
                continue
            output, tree_adders, depth = _emit_dot_tree(
                lines,
                original[row, group],
                f"w_fallback_r{row}_g{group}",
            )
            fallback_dots[(row, group)] = output
            terms += int(np.count_nonzero(original[row, group]))
            adders += tree_adders
            max_depth = max(max_depth, depth)

    contributions = []
    for row in range(rows):
        name = f"w_contrib_{row}"
        contributions.append(name)
        lines.extend(
            [
                f"  reg signed [PW-1:0] {name};",
                "  always @* begin",
                f"    {name} = PW_ZERO;",
                "    case (w_group)",
            ]
        )
        for group in range(groups):
            kind = int(plan.route_kind[row, group])
            index = int(plan.route_index[row, group])
            if kind == hierarchical_vq.ROUTE_GLOBAL:
                expression = global_dots[index]
            elif kind == hierarchical_vq.ROUTE_LOCAL:
                cluster = int(plan.group_clusters[group])
                expression = local_dots[cluster][index]
            elif kind == hierarchical_vq.ROUTE_FALLBACK:
                expression = fallback_dots[(row, group)]
            else:
                raise ValueError(f"invalid route kind {kind}")
            lines.append(f"      {group}: {name} = {expression};")
        lines.extend(["      default: " + name + " = PW_ZERO;", "    endcase", "  end", ""])
    _emit_stream_control(lines, contributions, rows=rows, groups=groups)
    return "\n".join(lines), {
        "nonzero_terms": terms,
        "tree_adders": adders,
        "max_dot_depth": max_depth,
        "head_entries": int(
            plan.global_head_codebook.shape[0]
            + sum(book.shape[0] for book in plan.local_head_codebooks)
        ),
        "fallback_blocks": int(
            np.count_nonzero(plan.route_kind == hierarchical_vq.ROUTE_FALLBACK)
        ),
        "hardwired_blocks": int(
            np.count_nonzero(plan.route_kind != hierarchical_vq.ROUTE_FALLBACK)
        ),
    }


def deterministic_vectors(
    cols: int,
    x_width: int,
    *,
    random_count: int,
    seed: int,
) -> np.ndarray:
    minimum = -(1 << (x_width - 1))
    maximum = (1 << (x_width - 1)) - 1
    directed = [
        np.zeros(cols, dtype=np.int64),
        np.full(cols, maximum, dtype=np.int64),
        np.full(cols, minimum, dtype=np.int64),
        np.asarray(
            [maximum if index % 2 == 0 else minimum for index in range(cols)],
            dtype=np.int64,
        ),
        np.asarray(
            [0 if index % 4 else maximum for index in range(cols)],
            dtype=np.int64,
        ),
    ]
    rng = np.random.default_rng(seed)
    random = rng.integers(
        minimum,
        maximum + 1,
        size=(random_count, cols),
        dtype=np.int64,
    )
    return np.concatenate([np.stack(directed), random], axis=0)


def generate_testbench(
    module_name: str,
    direct_module: str,
    hybrid_module: str,
    original_blocks: np.ndarray,
    reconstructed_blocks: np.ndarray,
    *,
    exact_residual_module: str | None = None,
    exact_residual_blocks: np.ndarray | None = None,
    x_width: int,
    acc_width: int,
    random_count: int = 20,
    seed: int = 20260717,
) -> str:
    if (exact_residual_module is None) != (exact_residual_blocks is None):
        raise ValueError(
            "exact_residual_module and exact_residual_blocks must both be provided"
        )
    original = vq_core.validate_ternary(original_blocks, "original blocks")
    reconstructed = vq_core.validate_ternary(
        reconstructed_blocks, "reconstructed blocks"
    )
    if original.shape != reconstructed.shape:
        raise ValueError("reference block shapes do not match")
    exact_residual = None
    if exact_residual_blocks is not None:
        exact_residual = vq_core.validate_ternary(
            exact_residual_blocks, "exact residual reference blocks"
        )
        if exact_residual.shape != original.shape:
            raise ValueError("exact residual reference block shape does not match")
    rows, groups, vector_dim = original.shape
    original_matrix = original.reshape(rows, groups * vector_dim)
    reconstructed_matrix = reconstructed.reshape(rows, groups * vector_dim)
    vectors = deterministic_vectors(
        original_matrix.shape[1],
        x_width,
        random_count=random_count,
        seed=seed,
    )
    expected_direct = vectors @ original_matrix.T.astype(np.int64)
    expected_hybrid = vectors @ reconstructed_matrix.T.astype(np.int64)
    expected_exact_residual = (
        None
        if exact_residual is None
        else vectors @ exact_residual.reshape(rows, -1).T.astype(np.int64)
    )
    exact_enabled = exact_residual_module is not None
    valid_high_condition = (
        "direct_valid !== 1'b1 || hybrid_valid !== 1'b1"
        + (" || exact_residual_valid !== 1'b1" if exact_enabled else "")
    )
    valid_low_condition = (
        "direct_valid !== 1'b0 || hybrid_valid !== 1'b0"
        + (" || exact_residual_valid !== 1'b0" if exact_enabled else "")
    )
    valid_display_args = (
        "direct_valid, hybrid_valid, exact_residual_valid"
        if exact_enabled
        else "direct_valid, hybrid_valid"
    )
    valid_display_format = (
        "direct=%b hybrid=%b exact_residual=%b"
        if exact_enabled
        else "direct=%b hybrid=%b"
    )
    lines = [
        "`timescale 1ns/1ps",
        "`default_nettype none",
        f"module {module_name};",
        f"  localparam integer XW = {x_width};",
        f"  localparam integer ACCW = {acc_width};",
        f"  localparam integer ROWS = {rows};",
        f"  localparam integer GROUPS = {groups};",
        f"  localparam integer D = {vector_dim};",
        f"  localparam integer TESTS = {vectors.shape[0]};",
        "  reg gg_clk;",
        "  reg gg_rst_n;",
        "  reg i_w_start;",
        "  reg i_w_valid;",
        "  reg [D*XW-1:0] i_w_x_flat;",
        "  wire direct_valid;",
        "  wire hybrid_valid;",
        *(["  wire exact_residual_valid;"] if exact_enabled else []),
        "  wire [ROWS*ACCW-1:0] direct_y_flat;",
        "  wire [ROWS*ACCW-1:0] hybrid_y_flat;",
        *(
            ["  wire [ROWS*ACCW-1:0] exact_residual_y_flat;"]
            if exact_enabled
            else []
        ),
        "  integer comparisons;",
        "",
        f"  {direct_module} u_direct (",
        "      .gg_clk(gg_clk),",
        "      .gg_rst_n(gg_rst_n),",
        "      .i_w_start(i_w_start),",
        "      .i_w_valid(i_w_valid),",
        "      .i_w_x_flat(i_w_x_flat),",
        "      .o_r_valid(direct_valid),",
        "      .o_r_y_flat(direct_y_flat)",
        "  );",
        f"  {hybrid_module} u_hybrid (",
        "      .gg_clk(gg_clk),",
        "      .gg_rst_n(gg_rst_n),",
        "      .i_w_start(i_w_start),",
        "      .i_w_valid(i_w_valid),",
        "      .i_w_x_flat(i_w_x_flat),",
        "      .o_r_valid(hybrid_valid),",
        "      .o_r_y_flat(hybrid_y_flat)",
        "  );",
        *(
            [
                f"  {exact_residual_module} u_exact_residual (",
                "      .gg_clk(gg_clk),",
                "      .gg_rst_n(gg_rst_n),",
                "      .i_w_start(i_w_start),",
                "      .i_w_valid(i_w_valid),",
                "      .i_w_x_flat(i_w_x_flat),",
                "      .o_r_valid(exact_residual_valid),",
                "      .o_r_y_flat(exact_residual_y_flat)",
                "  );",
            ]
            if exact_enabled
            else []
        ),
        "",
        "  always #5 gg_clk = ~gg_clk;",
        "",
        "  task automatic load_group(input integer test_id, input integer group_id);",
        "    begin",
        "      i_w_x_flat = {D*XW{1'b0}};",
        "      case (test_id)",
    ]
    for test_id, vector in enumerate(vectors):
        lines.append(f"        {test_id}: begin")
        for group in range(groups):
            lines.append(f"          if (group_id == {group}) begin")
            for column in range(vector_dim):
                value = int(vector[group * vector_dim + column])
                lines.append(
                    f"            i_w_x_flat[{column}*XW +: XW] = "
                    f"{sv_signed_literal(value, x_width)};"
                )
            lines.append("          end")
        lines.append("        end")
    lines.extend(
        [
            "        default: i_w_x_flat = {D*XW{1'b0}};",
            "      endcase",
            "    end",
            "  endtask",
            "",
            "  task automatic check_result(input integer test_id);",
            "    begin",
            f"      if ({valid_high_condition}) begin",
            f'        $display("VALID_MISMATCH test=%0d {valid_display_format}", test_id, {valid_display_args});',
            "        $fatal(1);",
            "      end",
            "      case (test_id)",
        ]
    )
    for test_id in range(vectors.shape[0]):
        lines.append(f"        {test_id}: begin")
        for row in range(rows):
            direct_value = int(expected_direct[test_id, row])
            hybrid_value = int(expected_hybrid[test_id, row])
            row_checks = [
                    f"          if ($signed(direct_y_flat[{row}*ACCW +: ACCW]) "
                    f"!== {sv_signed_literal(direct_value, acc_width)}) begin",
                    f'            $display("DIRECT_MISMATCH test={test_id} row={row} expected={direct_value} actual=%0d", $signed(direct_y_flat[{row}*ACCW +: ACCW]));',
                    "            $fatal(1);",
                    "          end",
                    "          comparisons = comparisons + 1;",
                    f"          if ($signed(hybrid_y_flat[{row}*ACCW +: ACCW]) "
                    f"!== {sv_signed_literal(hybrid_value, acc_width)}) begin",
                    f'            $display("HYBRID_MISMATCH test={test_id} row={row} expected={hybrid_value} actual=%0d", $signed(hybrid_y_flat[{row}*ACCW +: ACCW]));',
                    "            $fatal(1);",
                    "          end",
                    "          comparisons = comparisons + 1;",
                ]
            if expected_exact_residual is not None:
                exact_value = int(expected_exact_residual[test_id, row])
                row_checks.extend(
                    [
                        f"          if ($signed(exact_residual_y_flat[{row}*ACCW +: ACCW]) "
                        f"!== {sv_signed_literal(exact_value, acc_width)}) begin",
                        f'            $display("EXACT_RESIDUAL_MISMATCH test={test_id} row={row} expected={exact_value} actual=%0d", $signed(exact_residual_y_flat[{row}*ACCW +: ACCW]));',
                        "            $fatal(1);",
                        "          end",
                        "          comparisons = comparisons + 1;",
                    ]
                )
            lines.extend(row_checks)
        lines.append("        end")
    lines.extend(
        [
            '        default: $fatal(1, "invalid test id");',
            "      endcase",
            "    end",
            "  endtask",
            "",
            "  integer test_id;",
            "  integer group_id;",
            "  initial begin",
            "    gg_clk = 1'b0;",
            "    gg_rst_n = 1'b0;",
            "    i_w_start = 1'b0;",
            "    i_w_valid = 1'b0;",
            "    i_w_x_flat = {D*XW{1'b0}};",
            "    comparisons = 0;",
            "    repeat (3) @(posedge gg_clk);",
            "    #1 gg_rst_n = 1'b1;",
            "    for (test_id = 0; test_id < TESTS; test_id = test_id + 1) begin",
            "      for (group_id = 0; group_id < GROUPS; group_id = group_id + 1) begin",
            "        @(negedge gg_clk);",
            "        i_w_start = (group_id == 0);",
            "        i_w_valid = 1'b1;",
            "        load_group(test_id, group_id);",
            "        @(posedge gg_clk);",
            "        #1;",
            "        if (group_id + 1 < GROUPS) begin",
            f"          if ({valid_low_condition}) begin",
            '            $display("EARLY_VALID test=%0d group=%0d", test_id, group_id);',
            "            $fatal(1);",
            "          end",
            "        end else begin",
            "          check_result(test_id);",
            "        end",
            "      end",
            "      @(negedge gg_clk);",
            "      i_w_start = 1'b0;",
            "      i_w_valid = 1'b0;",
            "      i_w_x_flat = {D*XW{1'b0}};",
            "      @(posedge gg_clk);",
            "      #1;",
            f"      if ({valid_low_condition}) begin",
            '        $display("VALID_NOT_PULSE test=%0d", test_id);',
            "        $fatal(1);",
            "      end",
            "    end",
            '    $display("SIM_SUMMARY PASS tests=%0d comparisons=%0d", TESTS, comparisons);',
            "    $finish;",
            "  end",
            "endmodule",
            "`default_nettype wire",
            "",
        ]
    )
    return "\n".join(lines)


def static_rtl_scan(text: str) -> list[str]:
    issues = []
    forbidden = ("initial begin", "$read", "$fopen", "real ", "shortreal", "DPI")
    for pattern in forbidden:
        if pattern in text:
            issues.append(f"forbidden synthesizable construct: {pattern}")
    if "default_nettype none" not in text:
        issues.append("missing default_nettype none")
    if "always @(posedge gg_clk or negedge gg_rst_n)" not in text:
        issues.append("missing explicit sequential clock/reset block")
    return issues


def run_local_tools(
    direct_path: Path,
    hybrid_path: Path,
    testbench_path: Path,
    testbench_top: str,
    direct_top: str,
    hybrid_top: str,
    output_dir: Path,
) -> list[Mapping[str, object]]:
    rows: list[Mapping[str, object]] = []
    output_dir.mkdir(parents=True, exist_ok=True)
    verilator = shutil.which("verilator")
    if verilator:
        for top, source in ((direct_top, direct_path), (hybrid_top, hybrid_path)):
            completed = subprocess.run(
                [
                    verilator,
                    "--lint-only",
                    "-sv",
                    "-Wall",
                    "-Wno-fatal",
                    "--top-module",
                    top,
                    str(source),
                ],
                text=True,
                encoding="utf-8",
                errors="replace",
                stdout=subprocess.PIPE,
                stderr=subprocess.STDOUT,
                check=False,
            )
            (output_dir / f"verilator_lint_{top}.log").write_text(
                completed.stdout, encoding="utf-8"
            )
            rows.append(
                {
                    "tool": "verilator",
                    "stage": "lint",
                    "top_module": top,
                    "status": "PASS" if completed.returncode == 0 else "FAIL",
                    "returncode": completed.returncode,
                }
            )
        help_run = subprocess.run(
            [verilator, "--help"],
            text=True,
            encoding="utf-8",
            errors="replace",
            stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT,
            check=False,
        )
        if "--binary" in help_run.stdout:
            object_dir = output_dir / "verilator_obj"
            compile_run = subprocess.run(
                [
                    verilator,
                    "--binary",
                    "--timing",
                    "-sv",
                    "-Wall",
                    "-Wno-fatal",
                    "--top-module",
                    testbench_top,
                    "--Mdir",
                    str(object_dir),
                    str(direct_path),
                    str(hybrid_path),
                    str(testbench_path),
                ],
                text=True,
                encoding="utf-8",
                errors="replace",
                stdout=subprocess.PIPE,
                stderr=subprocess.STDOUT,
                check=False,
            )
            (output_dir / "verilator_compile.log").write_text(
                compile_run.stdout, encoding="utf-8"
            )
            simulation = None
            executable = object_dir / f"V{testbench_top}"
            if compile_run.returncode == 0 and executable.is_file():
                simulation = subprocess.run(
                    [str(executable)],
                    text=True,
                    encoding="utf-8",
                    errors="replace",
                    stdout=subprocess.PIPE,
                    stderr=subprocess.STDOUT,
                    check=False,
                )
                (output_dir / "verilator_sim.log").write_text(
                    simulation.stdout, encoding="utf-8"
                )
            rows.append(
                {
                    "tool": "verilator",
                    "stage": "simulation",
                    "status": (
                        "PASS"
                        if simulation is not None
                        and simulation.returncode == 0
                        and "SIM_SUMMARY PASS" in simulation.stdout
                        else "FAIL"
                    ),
                    "compile_returncode": compile_run.returncode,
                    "run_returncode": (
                        simulation.returncode if simulation is not None else ""
                    ),
                }
            )
        else:
            version_run = subprocess.run(
                [verilator, "--version"],
                text=True,
                encoding="utf-8",
                errors="replace",
                stdout=subprocess.PIPE,
                stderr=subprocess.STDOUT,
                check=False,
            )
            rows.append(
                {
                    "tool": "verilator",
                    "stage": "simulation",
                    "status": "UNSUPPORTED",
                    "reason": (
                        f"{version_run.stdout.strip()} lacks --binary timing "
                        "testbench support"
                    ),
                }
            )
    else:
        rows.extend(
            [
                {"tool": "verilator", "stage": "lint", "status": "UNAVAILABLE"},
                {
                    "tool": "verilator",
                    "stage": "simulation",
                    "status": "UNAVAILABLE",
                },
            ]
        )

    iverilog = shutil.which("iverilog")
    vvp = shutil.which("vvp")
    if iverilog and vvp:
        executable = output_dir / "hierarchical_vq_tb.vvp"
        compile_run = subprocess.run(
            [
                iverilog,
                "-g2012",
                "-s",
                testbench_top,
                "-o",
                str(executable),
                str(direct_path),
                str(hybrid_path),
                str(testbench_path),
            ],
            text=True,
            encoding="utf-8",
            errors="replace",
            stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT,
            check=False,
        )
        (output_dir / "iverilog_compile.log").write_text(
            compile_run.stdout, encoding="utf-8"
        )
        simulation = None
        if compile_run.returncode == 0:
            simulation = subprocess.run(
                [vvp, str(executable)],
                text=True,
                encoding="utf-8",
                errors="replace",
                stdout=subprocess.PIPE,
                stderr=subprocess.STDOUT,
                check=False,
            )
            (output_dir / "iverilog_sim.log").write_text(
                simulation.stdout, encoding="utf-8"
            )
        rows.append(
            {
                "tool": "iverilog",
                "stage": "simulation",
                "status": (
                    "PASS"
                    if simulation is not None
                    and simulation.returncode == 0
                    and "SIM_SUMMARY PASS" in simulation.stdout
                    else "FAIL"
                ),
                "compile_returncode": compile_run.returncode,
                "run_returncode": (
                    simulation.returncode if simulation is not None else ""
                ),
            }
        )
    else:
        rows.append(
            {"tool": "iverilog", "stage": "simulation", "status": "UNAVAILABLE"}
        )

    yosys = shutil.which("yosys")
    for top, source in ((direct_top, direct_path), (hybrid_top, hybrid_path)):
        if yosys:
            script = (
                f"read_verilog -sv {source.as_posix()}; "
                f"hierarchy -check -top {top}; proc; opt; check; stat"
            )
            completed = subprocess.run(
                [yosys, "-p", script],
                text=True,
                encoding="utf-8",
                errors="replace",
                stdout=subprocess.PIPE,
                stderr=subprocess.STDOUT,
                check=False,
            )
            (output_dir / f"yosys_{top}.log").write_text(
                completed.stdout, encoding="utf-8"
            )
            rows.append(
                {
                    "tool": "yosys",
                    "stage": "synth_check",
                    "top_module": top,
                    "status": (
                        "PASS"
                        if completed.returncode == 0
                        and "ERROR:" not in completed.stdout
                        else "FAIL"
                    ),
                    "returncode": completed.returncode,
                }
            )
        else:
            rows.append(
                {
                    "tool": "yosys",
                    "stage": "synth_check",
                    "top_module": top,
                    "status": "UNAVAILABLE",
                }
            )
    return rows


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser()
    parser.add_argument("--repo-root", type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument("--artifact", type=Path, required=True)
    parser.add_argument("--rows", type=int, default=16)
    parser.add_argument("--groups", type=int, default=8)
    parser.add_argument("--x-width", type=int, default=8)
    parser.add_argument("--acc-width", type=int)
    parser.add_argument("--random-tests", type=int, default=20)
    parser.add_argument("--seed", type=int, default=20260717)
    parser.add_argument(
        "--rtl-dir", type=Path, default=Path("rtl/hierarchical_vq")
    )
    parser.add_argument(
        "--sim-dir", type=Path, default=Path("sim/hierarchical_vq")
    )
    parser.add_argument(
        "--result",
        type=Path,
        default=Path("results/hierarchical_vq_rtl_generation.csv"),
    )
    parser.add_argument(
        "--run-local-tools",
        action=argparse.BooleanOptionalAction,
        default=True,
    )
    return parser


def main() -> int:
    args = build_parser().parse_args()
    repo_root = args.repo_root.resolve()

    def resolve(path: Path) -> Path:
        return path if path.is_absolute() else repo_root / path

    artifact_path = resolve(args.artifact)
    with np.load(artifact_path, allow_pickle=False) as data:
        metadata = __import__("json").loads(str(data["metadata_json"].item()))
    weight_path = vq_experiment.resolve_repo_path(
        str(metadata["weight_artifact"]), repo_root
    )
    matrix, _, weight_metadata = vq_experiment.load_weight_artifact(weight_path)
    blocks, layout = vq_core.blockify_rows(
        matrix, int(metadata["vector_dim"])
    )
    plan, _ = hierarchical_vq_experiment.load_hybrid_artifact(
        artifact_path,
        original_blocks=blocks,
    )
    rows = min(args.rows, layout.rows)
    groups = min(args.groups, layout.group_count)
    cropped_blocks = blocks[:rows, :groups].copy()
    cropped_plan = compact_plan_for_crop(
        plan,
        blocks,
        rows=rows,
        groups=groups,
    )
    cols = groups * layout.vector_dim
    required_acc_width = signed_sum_width(cols, args.x_width)
    acc_width = (
        required_acc_width
        if args.acc_width is None
        else max(required_acc_width, args.acc_width)
    )
    stem = sanitize_id(
        f"hvq_l{metadata['layer_index']}_{metadata['projection']}"
        f"_d{layout.vector_dim}_r{rows}_g{groups}"
        f"_h{metadata['head_entries']}"
        f"_e{metadata['max_hamming_fraction']}"
        f"_m{metadata['route_sha256_16'][:8]}"
        f"_{weight_metadata['region_sha256_16'][:8]}"
    )
    direct_module = f"{stem}_direct"
    hybrid_module = f"{stem}_hybrid"
    testbench_top = f"tb_{stem}"
    direct_rtl, direct_stats = generate_direct_streaming_layer(
        direct_module,
        cropped_blocks,
        x_width=args.x_width,
        acc_width=acc_width,
    )
    hybrid_rtl, hybrid_stats = generate_hybrid_streaming_layer(
        hybrid_module,
        cropped_blocks,
        cropped_plan,
        x_width=args.x_width,
        acc_width=acc_width,
    )
    direct_issues = static_rtl_scan(direct_rtl)
    hybrid_issues = static_rtl_scan(hybrid_rtl)
    if direct_issues or hybrid_issues:
        raise RuntimeError(
            f"static RTL scan failed: direct={direct_issues}, hybrid={hybrid_issues}"
        )
    reconstructed = hierarchical_vq.reconstruct_hybrid_blocks(
        cropped_blocks, cropped_plan
    )
    testbench = generate_testbench(
        testbench_top,
        direct_module,
        hybrid_module,
        cropped_blocks,
        reconstructed,
        x_width=args.x_width,
        acc_width=acc_width,
        random_count=args.random_tests,
        seed=args.seed,
    )
    rtl_dir = resolve(args.rtl_dir)
    sim_dir = resolve(args.sim_dir)
    rtl_dir.mkdir(parents=True, exist_ok=True)
    sim_dir.mkdir(parents=True, exist_ok=True)
    direct_path = rtl_dir / f"{direct_module}.sv"
    hybrid_path = rtl_dir / f"{hybrid_module}.sv"
    testbench_path = sim_dir / f"{testbench_top}.sv"
    direct_path.write_text(direct_rtl, encoding="utf-8")
    hybrid_path.write_text(hybrid_rtl, encoding="utf-8")
    testbench_path.write_text(testbench, encoding="utf-8")

    validation_rows = []
    if args.run_local_tools:
        validation_rows = run_local_tools(
            direct_path,
            hybrid_path,
            testbench_path,
            testbench_top,
            direct_module,
            hybrid_module,
            repo_root / "work" / "hierarchical_vq_rtl_local" / stem,
        )
    output_rows = [
        {
            "design_id": stem,
            "implementation": "direct",
            "top_module": direct_module,
            "rtl": vq_experiment.repo_relative(direct_path, repo_root),
            "testbench": vq_experiment.repo_relative(testbench_path, repo_root),
            "rows": rows,
            "groups": groups,
            "vector_dim": layout.vector_dim,
            "x_width": args.x_width,
            "acc_width": acc_width,
            **direct_stats,
            "static_scan": "PASS",
        },
        {
            "design_id": stem,
            "implementation": "hierarchical_hybrid",
            "top_module": hybrid_module,
            "rtl": vq_experiment.repo_relative(hybrid_path, repo_root),
            "testbench": vq_experiment.repo_relative(testbench_path, repo_root),
            "rows": rows,
            "groups": groups,
            "vector_dim": layout.vector_dim,
            "x_width": args.x_width,
            "acc_width": acc_width,
            **hybrid_stats,
            "static_scan": "PASS",
        },
    ]
    result_path = resolve(args.result)
    vq_experiment.write_csv(result_path, output_rows)
    vq_experiment.write_json(
        result_path.with_suffix(".metadata.json"),
        {
            "artifact": vq_experiment.repo_relative(artifact_path, repo_root),
            "weight_artifact": vq_experiment.repo_relative(
                weight_path, repo_root
            ),
            "testbench_top": testbench_top,
            "expected_tests": args.random_tests + 5,
            "expected_comparisons": (args.random_tests + 5) * rows * 2,
            "local_validation": validation_rows,
            "contract": {
                "throughput": "one input group per accepted cycle",
                "latency": (
                    "GROUPS accepted cycles from i_w_start to registered "
                    "o_r_valid result"
                ),
                "backpressure": "none",
                "reset": "asynchronous active-low",
                "runtime_weight_memory": "none",
            },
        },
    )
    print(f"HIERARCHICAL_RTL_TOP={hybrid_module}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
