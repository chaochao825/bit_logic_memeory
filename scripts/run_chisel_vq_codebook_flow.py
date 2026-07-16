#!/usr/bin/env python3
"""Generate a Chisel 7 hardwired ternary codebook project from a VQ artifact."""

from __future__ import annotations

import argparse
import json
import math
import os
import subprocess
import textwrap
import time
from pathlib import Path
from typing import Mapping, Sequence

import numpy as np

if __package__:
    from . import generate_codebook_rtl as rtlgen
    from . import run_signed_cse as cse
    from . import vq_core
    from . import vq_experiment
else:
    import generate_codebook_rtl as rtlgen
    import run_signed_cse as cse
    import vq_core
    import vq_experiment


CHISEL_VERSION = "7.11.0"
SCALA_VERSION = "2.13.18"
SBT_VERSION = "1.9.9"


def probe_vectors(
    vector_dim: int,
    x_width: int,
    seed: int,
) -> list[tuple[str, np.ndarray]]:
    rng = np.random.default_rng(seed)
    minimum = -(1 << (x_width - 1))
    maximum = (1 << (x_width - 1)) - 1
    vectors = [
        ("all_zero", np.zeros(vector_dim, dtype=np.int64)),
        ("all_max_positive", np.full(vector_dim, maximum, dtype=np.int64)),
        ("all_max_negative", np.full(vector_dim, minimum, dtype=np.int64)),
        (
            "alternating",
            np.asarray(
                [
                    maximum if index % 2 == 0 else minimum
                    for index in range(vector_dim)
                ],
                dtype=np.int64,
            ),
        ),
    ]
    vectors.extend(
        (
            f"random_{index}",
            rng.integers(
                minimum,
                maximum + 1,
                size=vector_dim,
                dtype=np.int64,
            ),
        )
        for index in range(16)
    )
    return vectors


def scala_int_seq(values: Sequence[int]) -> str:
    return "Seq(" + ", ".join(str(int(value)) for value in values) + ")"


def scala_bigint_seq(values: Sequence[int]) -> str:
    return "Seq(" + ", ".join(f'BigInt("{int(value)}")' for value in values) + ")"


def scala_matrix(matrix: np.ndarray, indent: str = "    ") -> str:
    rows = [indent + scala_int_seq(row) for row in matrix.tolist()]
    return "Seq(\n" + ",\n".join(rows) + "\n  )"


def cse_elaboration(
    codebook: np.ndarray,
    mapping: Mapping[str, object],
) -> tuple[list[dict[str, object]], list[list[tuple[int, int]]], list[list[tuple[int, int]]]]:
    consumed = cse.cse_consumed_mask(codebook, mapping)
    expressions = []
    uses = [[] for _ in range(codebook.shape[0])]
    for expression in mapping["expressions"]:
        expr_id = int(expression["id"])
        if expr_id != len(expressions):
            raise ValueError("CSE expression IDs must be dense")
        expressions.append(
            {
                "id": expr_id,
                "col_i": int(expression["col_i"]),
                "col_j": int(expression["col_j"]),
                "op": str(expression["op"]),
            }
        )
        for consumer in expression["consumers"]:
            uses[int(consumer["row"])].append(
                (expr_id, int(consumer["sign"]))
            )
    direct = []
    for row in range(codebook.shape[0]):
        direct.append(
            [
                (col, int(codebook[row, col]))
                for col in range(codebook.shape[1])
                if int(codebook[row, col]) != 0 and not bool(consumed[row, col])
            ]
        )
    return expressions, uses, direct


def direct_uses(codebook: np.ndarray) -> list[list[tuple[int, int]]]:
    return [
        [
            (col, int(codebook[row, col]))
            for col in range(codebook.shape[1])
            if int(codebook[row, col]) != 0
        ]
        for row in range(codebook.shape[0])
    ]


def render_nested(rows: Sequence[Sequence[str]]) -> str:
    return "Seq(\n" + ",\n".join(
        "    Seq(" + ", ".join(row) + ")" for row in rows
    ) + "\n  )"


def render_generated_case(
    codebook: np.ndarray,
    mapping: Mapping[str, object],
    metadata: Mapping[str, object],
    x_width: int,
    reuse_rows: int,
    seed: int,
    stem: str,
) -> str:
    expressions, fused_uses, cse_direct = cse_elaboration(codebook, mapping)
    all_direct = direct_uses(codebook)
    vectors = probe_vectors(codebook.shape[1], x_width, seed)
    expected = [
        codebook.astype(np.int64) @ vector for _, vector in vectors
    ]
    expression_text = "Seq(" + ", ".join(
        f'FusedExpr({expr["id"]}, {expr["col_i"]}, {expr["col_j"]}, "{expr["op"]}")'
        for expr in expressions
    ) + ")"
    direct_text = render_nested(
        [
            [f"DirectUse({col}, {sign})" for col, sign in row]
            for row in all_direct
        ]
    )
    fused_text = render_nested(
        [
            [f"FusedUse({expr_id}, {sign})" for expr_id, sign in row]
            for row in fused_uses
        ]
    )
    cse_direct_text = render_nested(
        [
            [f"DirectUse({col}, {sign})" for col, sign in row]
            for row in cse_direct
        ]
    )
    vector_text = "Seq(\n" + ",\n".join(
        f'    ("{name}", {scala_int_seq(vector.tolist())})'
        for name, vector in vectors
    ) + "\n  )"
    expected_text = "Seq(\n" + ",\n".join(
        "    " + scala_bigint_seq(values.tolist()) for values in expected
    ) + "\n  )"
    return textwrap.dedent(
        f"""\
        package bitnetvq

        final case class FusedExpr(id: Int, colI: Int, colJ: Int, op: String)
        final case class FusedUse(exprId: Int, sign: Int)
        final case class DirectUse(col: Int, sign: Int)

        object GeneratedCodebook {{
          val artifactStem: String = "{stem}"
          val modelCheckpoint: String = "{metadata['model_checkpoint']}"
          val tensorSha256_16: String = "{metadata['tensor_sha256_16']}"
          val codebookSha256_16: String = "{metadata['codebook_sha256_16']}"
          val mappingSha256_16: String = "{mapping['mapping_sha256_16']}"
          val xWidth: Int = {x_width}
          val partialWidth: Int = {rtlgen.partial_width(codebook.shape[1], x_width)}
          val vectorDim: Int = {codebook.shape[1]}
          val codebookSize: Int = {codebook.shape[0]}
          val reuseRows: Int = {reuse_rows}
          val indexWidth: Int = {max(1, math.ceil(math.log2(codebook.shape[0])))}

          val codebook: Seq[Seq[Int]] = {scala_matrix(codebook)}
          val directUses: Seq[Seq[DirectUse]] = {direct_text}
          val expressions: Seq[FusedExpr] = {expression_text}
          val cseUses: Seq[Seq[FusedUse]] = {fused_text}
          val cseDirectUses: Seq[Seq[DirectUse]] = {cse_direct_text}

          val inputs: Seq[(String, Seq[Int])] = {vector_text}
          val expected: Seq[Seq[BigInt]] = {expected_text}

          def twos(value: BigInt, width: Int): BigInt = {{
            val modulus = BigInt(1) << width
            value.mod(modulus)
          }}

          def pack(values: Seq[BigInt], width: Int): BigInt =
            values.zipWithIndex.foldLeft(BigInt(0)) {{
              case (acc, (value, index)) =>
                acc | (twos(value, width) << (index * width))
            }}

          def inputBits(values: Seq[Int]): BigInt =
            pack(values.map(BigInt(_)), xWidth)

          def outputBits(values: Seq[BigInt]): BigInt =
            pack(values, partialWidth)
        }}
        """
    )


def render_hardware(stem: str) -> str:
    direct_name = f"ChiselCbDirect_{stem}"
    cse_name = f"ChiselCbCSE_{stem}"
    selector_name = f"ChiselCbSelector_{stem}"
    return textwrap.dedent(
        f"""\
        package bitnetvq

        import chisel3._
        import chisel3.util.Cat

        object CodebookMath {{
          private val pw = GeneratedCodebook.partialWidth

          def signExtend(value: SInt): SInt = value.pad(pw).asSInt

          def negate(value: SInt): SInt =
            ((~signExtend(value).asUInt) +% 1.U(pw.W)).asSInt

          def signedTerm(value: SInt, sign: Int): SInt = sign match {{
            case 1  => signExtend(value)
            case -1 => negate(value)
            case other =>
              throw new IllegalArgumentException(s"invalid ternary sign $other")
          }}

          def balancedAdd(terms: Seq[SInt]): SInt = {{
            if (terms.isEmpty) 0.S(pw.W)
            else {{
              def reduce(level: Seq[SInt]): SInt =
                if (level.length == 1) level.head
                else reduce(level.grouped(2).map {{
                  case Seq(left, right) =>
                    (left.asUInt +% right.asUInt).asSInt
                  case Seq(left) => left
                }}.toSeq)
              reduce(terms)
            }}
          }}
        }}

        abstract class CodebookEngineBase extends RawModule {{
          require(GeneratedCodebook.codebook.length == GeneratedCodebook.codebookSize)
          require(GeneratedCodebook.codebook.forall(_.length == GeneratedCodebook.vectorDim))
          require(GeneratedCodebook.codebook.flatten.forall(v => v >= -1 && v <= 1))

          val i_x_flat = IO(Input(UInt(
            (GeneratedCodebook.vectorDim * GeneratedCodebook.xWidth).W
          )))
          val o_partial_flat = IO(Output(UInt(
            (GeneratedCodebook.codebookSize * GeneratedCodebook.partialWidth).W
          )))

          protected val x: Seq[SInt] =
            (0 until GeneratedCodebook.vectorDim).map {{ index =>
              i_x_flat(
                (index + 1) * GeneratedCodebook.xWidth - 1,
                index * GeneratedCodebook.xWidth
              ).asSInt.suggestName(s"x_$index")
            }}

          protected def direct(uses: Seq[DirectUse]): Seq[SInt] =
            uses.map(use => CodebookMath.signedTerm(x(use.col), use.sign))

          protected def writeRows(rows: Seq[SInt]): Unit = {{
            require(rows.length == GeneratedCodebook.codebookSize)
            o_partial_flat := Cat(rows.reverse.map(_.asUInt))
          }}
        }}

        final class DirectCodebookEngine extends CodebookEngineBase {{
          override def desiredName: String = "{direct_name}"
          private val rows = GeneratedCodebook.directUses.zipWithIndex.map {{
            case (uses, row) =>
              CodebookMath.balancedAdd(direct(uses)).suggestName(s"direct_p_$row")
          }}
          writeRows(rows)
        }}

        final class SignedCseCodebookEngine extends CodebookEngineBase {{
          override def desiredName: String = "{cse_name}"
          private val expressions = GeneratedCodebook.expressions.map {{ expr =>
            val left = x(expr.colI).pad(GeneratedCodebook.xWidth + 1).asSInt
            val right = x(expr.colJ).pad(GeneratedCodebook.xWidth + 1).asSInt
            val value = expr.op match {{
              case "ADD" => left +% right
              case "SUB" => left -% right
              case other =>
                throw new IllegalArgumentException(s"invalid CSE op $other")
            }}
            value.suggestName(s"cse_z_${{expr.id}}")
          }}
          private val rows = (0 until GeneratedCodebook.codebookSize).map {{ row =>
            val fused = GeneratedCodebook.cseUses(row).map {{ use =>
              CodebookMath.signedTerm(expressions(use.exprId), use.sign)
            }}
            CodebookMath.balancedAdd(
              fused ++ direct(GeneratedCodebook.cseDirectUses(row))
            ).suggestName(s"cse_p_$row")
          }}
          writeRows(rows)
        }}

        final class CodebookSelector extends RawModule {{
          override def desiredName: String = "{selector_name}"
          val i_partial_flat = IO(Input(UInt(
            (GeneratedCodebook.codebookSize * GeneratedCodebook.partialWidth).W
          )))
          val i_code_idx_flat = IO(Input(UInt(
            (GeneratedCodebook.reuseRows * GeneratedCodebook.indexWidth).W
          )))
          val o_selected_flat = IO(Output(UInt(
            (GeneratedCodebook.reuseRows * GeneratedCodebook.partialWidth).W
          )))

          private val partials = Wire(Vec(
            GeneratedCodebook.codebookSize,
            SInt(GeneratedCodebook.partialWidth.W)
          ))
          for (index <- 0 until GeneratedCodebook.codebookSize) {{
            partials(index) := i_partial_flat(
              (index + 1) * GeneratedCodebook.partialWidth - 1,
              index * GeneratedCodebook.partialWidth
            ).asSInt
          }}
          private val selected = (0 until GeneratedCodebook.reuseRows).map {{ row =>
            val index = i_code_idx_flat(
              (row + 1) * GeneratedCodebook.indexWidth - 1,
              row * GeneratedCodebook.indexWidth
            )
            Mux(
              index < GeneratedCodebook.codebookSize.U,
              partials(index),
              0.S(GeneratedCodebook.partialWidth.W)
            )
          }}
          o_selected_flat := Cat(selected.reverse.map(_.asUInt))
        }}
        """
    )


def render_emit() -> str:
    return textwrap.dedent(
        """\
        package bitnetvq

        import circt.stage.ChiselStage
        import java.nio.charset.StandardCharsets
        import java.nio.file.{Files, Paths}
        import scala.jdk.CollectionConverters._

        object EmitAll extends App {
          val target = Array("--target-dir", "generated/rtl", "--split-verilog")
          val firtool = Array("-disable-all-randomization", "-strip-debug-info")
          ChiselStage.emitSystemVerilogFile(
            new DirectCodebookEngine, args = target, firtoolOpts = firtool
          )
          ChiselStage.emitSystemVerilogFile(
            new SignedCseCodebookEngine, args = target, firtoolOpts = firtool
          )
          ChiselStage.emitSystemVerilogFile(
            new CodebookSelector, args = target, firtoolOpts = firtool
          )
          val rtlDir = Paths.get("generated/rtl")
          val stream = Files.list(rtlDir)
          val sources =
            try {
              stream.iterator.asScala
                .map(_.getFileName.toString)
                .filter(_.endsWith(".sv"))
                .toSeq
                .sorted
            } finally {
              stream.close()
            }
          Files.writeString(
            rtlDir.resolve("filelist.f"),
            sources.mkString("", System.lineSeparator, System.lineSeparator),
            StandardCharsets.UTF_8
          )
        }
        """
    )


def render_test() -> str:
    return textwrap.dedent(
        """\
        package bitnetvq

        import chisel3._
        import chisel3.simulator.HasSimulator
        import chisel3.simulator.scalatest.ChiselSim
        import org.scalatest.flatspec.AnyFlatSpec
        import org.scalatest.matchers.should.Matchers
        import svsim.verilator.Backend

        final class CodebookEngineSpec
            extends AnyFlatSpec
            with Matchers
            with ChiselSim {

          implicit private val simulator: HasSimulator =
            HasSimulator.simulators.verilator(
              verilatorSettings =
                Backend.CompilationSettings.default
                  .withParallelism(
                    Some(
                      Backend.CompilationSettings.Parallelism.Uniform.default
                        .withNum(1)
                    )
                  )
                  .withDisabledWarnings(Seq("UNOPTFLAT"))
            )

          private def check(dut: CodebookEngineBase, method: String): Unit = {
            for ((((name, input), expected), index) <-
                GeneratedCodebook.inputs
                  .zip(GeneratedCodebook.expected)
                  .zipWithIndex) {
              withClue(s"$method vector=$index name=$name") {
                dut.i_x_flat.poke(GeneratedCodebook.inputBits(input).U)
                dut.o_partial_flat.expect(
                  GeneratedCodebook.outputBits(expected).U
                )
              }
            }
          }

          behavior of "hardwired ternary codebook engines"

          it should "match the original codebook in direct form" in {
            simulateRaw(new DirectCodebookEngine) { dut =>
              check(dut, "direct")
            }
          }

          it should "match the original codebook after Signed CSE" in {
            simulateRaw(new SignedCseCodebookEngine) { dut =>
              check(dut, "signed_cse")
            }
          }

          it should "select requested partial sums" in {
            simulateRaw(new CodebookSelector) { dut =>
              val partials = GeneratedCodebook.expected.head
              dut.i_partial_flat.poke(
                GeneratedCodebook.outputBits(partials).U
              )
              val indices = (0 until GeneratedCodebook.reuseRows)
                .map(_ % GeneratedCodebook.codebookSize)
              dut.i_code_idx_flat.poke(
                GeneratedCodebook.pack(
                  indices.map(BigInt(_)),
                  GeneratedCodebook.indexWidth
                ).U
              )
              val expected = indices.map(partials)
              dut.o_selected_flat.expect(
                GeneratedCodebook.outputBits(expected).U
              )
            }
          }
        }
        """
    )


def render_vcs_testbench(
    codebook: np.ndarray,
    x_width: int,
    reuse_rows: int,
    seed: int,
    stem: str,
) -> str:
    codebook_size, vector_dim = codebook.shape
    partial_width = rtlgen.partial_width(vector_dim, x_width)
    index_width = max(1, math.ceil(math.log2(codebook_size)))
    direct_name = f"ChiselCbDirect_{stem}"
    cse_name = f"ChiselCbCSE_{stem}"
    selector_name = f"ChiselCbSelector_{stem}"
    tb_name = f"tb_chisel_vq_{stem}"
    vectors = probe_vectors(vector_dim, x_width, seed)
    expected = [
        codebook.astype(np.int64) @ vector for _, vector in vectors
    ]
    lines = [
        "`timescale 1ns/1ps",
        "`default_nettype none",
        f"module {tb_name};",
        f"  localparam integer XW = {x_width};",
        f"  localparam integer PW = {partial_width};",
        f"  localparam integer D = {vector_dim};",
        f"  localparam integer K = {codebook_size};",
        f"  localparam integer R = {reuse_rows};",
        f"  localparam integer IW = {index_width};",
        "  reg [D*XW-1:0] i_x_flat;",
        "  reg [R*IW-1:0] i_code_idx_flat;",
        "  wire [K*PW-1:0] y_direct;",
        "  wire [K*PW-1:0] y_cse;",
        "  wire [R*PW-1:0] y_selected;",
        "  integer failures;",
        "  integer comparisons;",
        "  integer code_id;",
        "  integer select_row;",
        "  integer selected_code;",
        "",
        f"  {direct_name} u_direct (",
        "      .i_x_flat(i_x_flat),",
        "      .o_partial_flat(y_direct)",
        "  );",
        f"  {cse_name} u_cse (",
        "      .i_x_flat(i_x_flat),",
        "      .o_partial_flat(y_cse)",
        "  );",
        f"  {selector_name} u_selector (",
        "      .i_partial_flat(y_direct),",
        "      .i_code_idx_flat(i_code_idx_flat),",
        "      .o_selected_flat(y_selected)",
        "  );",
        "",
        "  function automatic signed [PW-1:0] expected_value;",
        "    input integer test_id;",
        "    input integer row;",
        "    begin",
        "      expected_value = '0;",
        "      case (test_id)",
    ]
    for test_id, values in enumerate(expected):
        lines.extend(
            [
                f"        {test_id}: begin",
                "          case (row)",
            ]
        )
        for row, value in enumerate(values.tolist()):
            lines.append(f"            {row}: expected_value = {int(value)};")
        lines.extend(
            [
                "            default: expected_value = '0;",
                "          endcase",
                "        end",
            ]
        )
    lines.extend(
        [
            "        default: expected_value = '0;",
            "      endcase",
            "    end",
            "  endfunction",
            "",
            "  task automatic set_indices;",
            "    input integer test_id;",
            "    begin",
            "      i_code_idx_flat = '0;",
            "      for (select_row = 0; select_row < R; select_row = select_row + 1) begin",
            "        selected_code = (select_row + test_id) % K;",
            "        i_code_idx_flat[select_row*IW +: IW] = selected_code[IW-1:0];",
            "      end",
            "    end",
            "  endtask",
            "",
            "  task automatic check_outputs;",
            "    input integer test_id;",
            "    reg signed [PW-1:0] expected;",
            "    begin",
            "      #1;",
            "      for (code_id = 0; code_id < K; code_id = code_id + 1) begin",
            "        expected = expected_value(test_id, code_id);",
            "        comparisons = comparisons + 2;",
            "        if ($signed(y_direct[code_id*PW +: PW]) !== expected) begin",
            '          $display("DIRECT_MISMATCH test=%0d code=%0d got=%0d exp=%0d", test_id, code_id, $signed(y_direct[code_id*PW +: PW]), expected);',
            "          failures = failures + 1;",
            "        end",
            "        if ($signed(y_cse[code_id*PW +: PW]) !== expected) begin",
            '          $display("CSE_MISMATCH test=%0d code=%0d got=%0d exp=%0d", test_id, code_id, $signed(y_cse[code_id*PW +: PW]), expected);',
            "          failures = failures + 1;",
            "        end",
            "      end",
            "      for (select_row = 0; select_row < R; select_row = select_row + 1) begin",
            "        selected_code = (select_row + test_id) % K;",
            "        expected = expected_value(test_id, selected_code);",
            "        comparisons = comparisons + 1;",
            "        if ($signed(y_selected[select_row*PW +: PW]) !== expected) begin",
            '          $display("SELECTOR_MISMATCH test=%0d row=%0d code=%0d got=%0d exp=%0d", test_id, select_row, selected_code, $signed(y_selected[select_row*PW +: PW]), expected);',
            "          failures = failures + 1;",
            "        end",
            "      end",
            "    end",
            "  endtask",
            "",
            "  initial begin",
            "    failures = 0;",
            "    comparisons = 0;",
            "    i_x_flat = '0;",
            "    i_code_idx_flat = '0;",
        ]
    )
    mask = (1 << x_width) - 1
    hex_digits = max(1, math.ceil(x_width / 4))
    for test_id, (_, vector) in enumerate(vectors):
        lines.extend(
            [
                "    i_x_flat = '0;",
                f"    set_indices({test_id});",
            ]
        )
        for index, value in enumerate(vector.tolist()):
            raw = int(value) & mask
            lines.append(
                f"    i_x_flat[{index}*XW +: XW] = "
                f"{x_width}'h{raw:0{hex_digits}X};"
            )
        lines.append(f"    check_outputs({test_id});")
    lines.extend(
        [
            "    if (failures == 0) begin",
            f'      $display("SIM_SUMMARY PASS tests={len(vectors)} comparisons=%0d", comparisons);',
            "      $finish;",
            "    end",
            '    $display("SIM_SUMMARY FAIL failures=%0d comparisons=%0d", failures, comparisons);',
            "    $fatal(1);",
            "  end",
            "endmodule",
            "`default_nettype wire",
            "",
        ]
    )
    return "\n".join(lines)


def write_project(
    project: Path,
    codebook: np.ndarray,
    mapping: Mapping[str, object],
    metadata: Mapping[str, object],
    x_width: int,
    reuse_rows: int,
    seed: int,
    stem: str,
) -> None:
    (project / "project").mkdir(parents=True, exist_ok=True)
    main_dir = project / "src" / "main" / "scala" / "bitnetvq"
    test_dir = project / "src" / "test" / "scala" / "bitnetvq"
    main_dir.mkdir(parents=True, exist_ok=True)
    test_dir.mkdir(parents=True, exist_ok=True)
    (project / "project" / "build.properties").write_text(
        f"sbt.version={SBT_VERSION}\n", encoding="ascii"
    )
    (project / "build.sbt").write_text(
        textwrap.dedent(
            f"""\
            ThisBuild / scalaVersion := "{SCALA_VERSION}"
            val chiselVersion = "{CHISEL_VERSION}"

            lazy val root = (project in file("."))
              .settings(
                name := "bitnet-vq-hardwired-codebook",
                libraryDependencies ++= Seq(
                  "org.chipsalliance" %% "chisel" % chiselVersion,
                  "org.scalatest" %% "scalatest" % "3.2.19" % Test
                ),
                addCompilerPlugin(
                  "org.chipsalliance" % "chisel-plugin" % chiselVersion cross CrossVersion.full
                ),
                scalacOptions ++= Seq("-deprecation", "-feature", "-unchecked"),
                Test / parallelExecution := false
              )
            """
        ),
        encoding="ascii",
    )
    (main_dir / "GeneratedCodebook.scala").write_text(
        render_generated_case(
            codebook, mapping, metadata, x_width, reuse_rows, seed, stem
        ),
        encoding="ascii",
    )
    (main_dir / "CodebookEngine.scala").write_text(
        render_hardware(stem), encoding="ascii"
    )
    (main_dir / "Emit.scala").write_text(render_emit(), encoding="ascii")
    (test_dir / "CodebookEngineSpec.scala").write_text(
        render_test(), encoding="ascii"
    )
    vcs_tb_dir = project / "generated" / "tb"
    vcs_tb_dir.mkdir(parents=True, exist_ok=True)
    vcs_tb_path = vcs_tb_dir / f"tb_chisel_vq_{stem}.sv"
    vcs_tb_path.write_text(
        render_vcs_testbench(
            codebook, x_width, reuse_rows, seed, stem
        ),
        encoding="ascii",
    )
    (project / "README.md").write_text(
        textwrap.dedent(
            f"""\
            # Chisel VQ Hardwired Codebook

            Canonical artifact: `{stem}`.

            The codebook is a Scala elaboration-time constant. Production RTL
            contains only fixed ternary add/subtract topology and a runtime
            partial-sum selector; it contains no weight SRAM or ROM.

            ```bash
            sbt -batch test
            sbt -batch "runMain bitnetvq.EmitAll"
            ```

            `generated/tb/tb_chisel_vq_{stem}.sv` is an independent,
            self-checking SystemVerilog testbench for the emitted direct,
            Signed-CSE, and selector RTL. It is intended for VCS when the
            local Verilator version is too old for the ChiselSim runtime.
            """
        ),
        encoding="ascii",
    )


def run_command(command: Sequence[str], cwd: Path, timeout: int) -> tuple[int, str]:
    try:
        environment = dict(os.environ)
        java_options = environment.get("JAVA_TOOL_OPTIONS", "").strip()
        utf8_option = "-Dfile.encoding=UTF-8"
        if utf8_option not in java_options:
            environment["JAVA_TOOL_OPTIONS"] = " ".join(
                value for value in (java_options, utf8_option) if value
            )
        completed = subprocess.run(
            list(command),
            cwd=str(cwd),
            stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT,
            text=True,
            encoding="utf-8",
            errors="replace",
            env=environment,
            timeout=timeout,
            check=False,
        )
        return completed.returncode, completed.stdout or ""
    except Exception as exc:
        return 999, repr(exc)


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser()
    parser.add_argument("--repo-root", type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument("--artifact", type=Path, required=True)
    parser.add_argument("--project-dir", type=Path, default=Path("chisel_vq_codebook"))
    parser.add_argument("--x-width", type=int, default=8)
    parser.add_argument("--reuse-rows", type=int, default=32)
    parser.add_argument("--seed", type=int, default=20260716)
    parser.add_argument("--run", action="store_true")
    parser.add_argument("--sbt", default="sbt")
    parser.add_argument("--timeout", type=int, default=1200)
    return parser


def main() -> int:
    args = build_parser().parse_args()
    repo_root = args.repo_root.resolve()
    artifact = args.artifact if args.artifact.is_absolute() else repo_root / args.artifact
    project = args.project_dir if args.project_dir.is_absolute() else repo_root / args.project_dir
    codebook, _, _, metadata = vq_experiment.load_vq_artifact(artifact)
    if codebook.ndim != 2 or codebook.shape[0] > 64:
        raise ValueError("Chisel hardware flow requires a non-product codebook with K <= 64")
    p_width = rtlgen.partial_width(codebook.shape[1], args.x_width)
    mapping = cse.signed_cse_mapping(
        codebook,
        tile_m=codebook.shape[0],
        cost=cse.CostConfig(
            x_width=args.x_width,
            acc_width=p_width,
            lambda_depth=0.25,
            lambda_distance=0.0,
            lambda_fanout=0.10,
            max_fanout=64,
            max_column_distance=codebook.shape[1],
            min_cse_usage=2,
        ),
    )
    if not np.array_equal(cse.reconstruct_cse(codebook, mapping), codebook):
        raise AssertionError("Chisel source mapping does not reconstruct codebook")
    stem = rtlgen.sanitize_id(
        f"l{metadata['layer_index']}_{metadata['projection']}"
        f"_d{codebook.shape[1]}_k{codebook.shape[0]}"
        f"_h{metadata['codebook_sha256_16']}"
    )
    write_project(
        project,
        codebook,
        mapping,
        metadata,
        args.x_width,
        args.reuse_rows,
        args.seed,
        stem,
    )
    status = {
        "generated_at": time.strftime("%Y-%m-%d %H:%M:%S"),
        "artifact": vq_experiment.repo_relative(artifact, repo_root),
        "artifact_id": vq_experiment.artifact_id(metadata),
        "codebook_sha256_16": metadata["codebook_sha256_16"],
        "mapping_sha256_16": mapping["mapping_sha256_16"],
        "project": vq_experiment.repo_relative(project, repo_root),
        "vcs_testbench": vq_experiment.repo_relative(
            project / "generated" / "tb" / f"tb_chisel_vq_{stem}.sv",
            repo_root,
        ),
        "generate_status": "PASS",
        "test_status": "NOT_RUN",
        "emit_status": "NOT_RUN",
    }
    exit_code = 0
    if args.run:
        results = project / "results"
        results.mkdir(parents=True, exist_ok=True)
        test_rc, test_output = run_command(
            [args.sbt, "-batch", "test"], project, args.timeout
        )
        (results / "sbt_test.log").write_text(test_output, encoding="utf-8")
        status["test_status"] = "PASS" if test_rc == 0 else "FAIL"
        emit_rc, emit_output = run_command(
            [args.sbt, "-batch", "runMain bitnetvq.EmitAll"],
            project,
            args.timeout,
        )
        (results / "sbt_emit.log").write_text(emit_output, encoding="utf-8")
        status["emit_status"] = "PASS" if emit_rc == 0 else "FAIL"
        exit_code = 0 if test_rc == 0 and emit_rc == 0 else 2
    (project / "results").mkdir(parents=True, exist_ok=True)
    (project / "results" / "flow_status.json").write_text(
        json.dumps(status, indent=2), encoding="utf-8"
    )
    print(json.dumps(status, indent=2))
    return exit_code


if __name__ == "__main__":
    raise SystemExit(main())
