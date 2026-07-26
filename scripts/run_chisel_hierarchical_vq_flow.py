#!/usr/bin/env python3
"""Generate Chisel RTL for a fixed hierarchical ternary VQ artifact."""

from __future__ import annotations

import argparse
import json
import math
import os
import shutil
import subprocess
import textwrap
import time
from pathlib import Path
from typing import Mapping, Sequence

import numpy as np

if __package__:
    from . import generate_hierarchical_vq_rtl as rtlgen
    from . import hierarchical_vq
    from . import hierarchical_vq_experiment
    from . import vq_core
    from . import vq_experiment
else:
    import generate_hierarchical_vq_rtl as rtlgen
    import hierarchical_vq
    import hierarchical_vq_experiment
    import vq_core
    import vq_experiment


CHISEL_VERSION = "7.11.0"
SCALA_VERSION = "2.13.18"
SBT_VERSION = "1.9.9"


def _scala_seq(values: Sequence[object]) -> str:
    return "Seq(" + ", ".join(str(value) for value in values) + ")"


def _scala_int_vector(values: np.ndarray) -> str:
    return _scala_seq([int(value) for value in values.reshape(-1)])


def _scala_matrix(matrix: np.ndarray, indent: str = "    ") -> str:
    rows = [
        indent + _scala_int_vector(np.asarray(row))
        for row in np.asarray(matrix)
    ]
    return "Seq(\n" + ",\n".join(rows) + "\n  )"


def _scala_tensor(tensor: np.ndarray) -> str:
    planes = []
    for plane in np.asarray(tensor):
        rows = [
            "      " + _scala_int_vector(np.asarray(row))
            for row in plane
        ]
        planes.append("    Seq(\n" + ",\n".join(rows) + "\n    )")
    return "Seq(\n" + ",\n".join(planes) + "\n  )"


def _scala_ragged_tensor(tensors: Sequence[np.ndarray]) -> str:
    planes = []
    for tensor in tensors:
        matrix = np.asarray(tensor)
        rows = [
            "      " + _scala_int_vector(np.asarray(row))
            for row in matrix
        ]
        planes.append("    Seq(\n" + ",\n".join(rows) + "\n    )")
    return "Seq(\n" + ",\n".join(planes) + "\n  )"


def _scala_bigint_matrix(matrix: np.ndarray) -> str:
    rows = [
        "    "
        + _scala_seq([f'BigInt("{int(value)}")' for value in row])
        for row in np.asarray(matrix)
    ]
    return "Seq(\n" + ",\n".join(rows) + "\n  )"


def _scala_lazy_matrix(
    name: str,
    matrix: np.ndarray,
    *,
    bigint: bool = False,
) -> str:
    values = np.asarray(matrix)
    element_type = "BigInt" if bigint else "Int"
    methods = []
    references = []
    for index, row in enumerate(values):
        method_name = f"{name}Row{index}"
        if bigint:
            payload = _scala_seq(
                [f'BigInt("{int(value)}")' for value in row]
            )
        else:
            payload = _scala_int_vector(np.asarray(row))
        methods.append(
            f"  private def {method_name}: Seq[{element_type}] = {payload}"
        )
        references.append(f"    {method_name}")
    aggregate = (
        f"  lazy val {name}: Seq[Seq[{element_type}]] = Seq(\n"
        + ",\n".join(references)
        + "\n  )"
    )
    return "\n".join([*methods, aggregate])


def _scala_lazy_tensor(name: str, tensor: np.ndarray) -> str:
    values = np.asarray(tensor)
    methods = []
    references = []
    for index, plane in enumerate(values):
        method_name = f"{name}Plane{index}"
        payload = _scala_matrix(np.asarray(plane))
        methods.append(
            f"  private def {method_name}: Seq[Seq[Int]] = {payload}"
        )
        references.append(f"    {method_name}")
    aggregate = (
        f"  lazy val {name}: Seq[Seq[Seq[Int]]] = Seq(\n"
        + ",\n".join(references)
        + "\n  )"
    )
    return "\n".join([*methods, aggregate])


def _scala_lazy_ragged_tensor(
    name: str,
    tensors: Sequence[np.ndarray],
) -> str:
    methods = []
    references = []
    for index, tensor in enumerate(tensors):
        method_name = f"{name}Plane{index}"
        payload = _scala_matrix(np.asarray(tensor))
        methods.append(
            f"  private def {method_name}: Seq[Seq[Int]] = {payload}"
        )
        references.append(f"    {method_name}")
    aggregate = (
        f"  lazy val {name}: Seq[Seq[Seq[Int]]] = Seq(\n"
        + ",\n".join(references)
        + "\n  )"
    )
    return "\n".join([*methods, aggregate])


def exact_residual_blocks(
    original_blocks: np.ndarray,
    reconstructed_blocks: np.ndarray,
    route_kind: np.ndarray,
) -> np.ndarray:
    original = vq_core.validate_ternary(original_blocks, "original blocks")
    reconstructed = vq_core.validate_ternary(
        reconstructed_blocks, "reconstructed blocks"
    )
    routes = np.asarray(route_kind, dtype=np.int8)
    if original.shape != reconstructed.shape:
        raise ValueError("original and reconstructed block shapes do not match")
    if routes.shape != original.shape[:2]:
        raise ValueError("route_kind does not match block rows/groups")
    residual = original.astype(np.int16) - reconstructed.astype(np.int16)
    if np.any(residual < -2) or np.any(residual > 2):
        raise ValueError("ternary reconstruction produced an invalid residual")
    fallback = routes == hierarchical_vq.ROUTE_FALLBACK
    if np.any(residual[fallback] != 0):
        raise ValueError("fallback routes must already be exact")
    return residual.astype(np.int8)


def render_generated_case(
    *,
    stem: str,
    original_blocks: np.ndarray,
    reconstructed_blocks: np.ndarray,
    plan: hierarchical_vq.HardwiredHybridPlan,
    metadata: Mapping[str, object],
    x_width: int,
    acc_width: int,
    random_tests: int,
    seed: int,
) -> str:
    original = vq_core.validate_ternary(original_blocks, "original blocks")
    reconstructed = vq_core.validate_ternary(
        reconstructed_blocks, "reconstructed blocks"
    )
    if original.shape != reconstructed.shape:
        raise ValueError("original and reconstructed crops must match")
    rows, groups, vector_dim = original.shape
    vectors = rtlgen.deterministic_vectors(
        groups * vector_dim,
        x_width,
        random_count=random_tests,
        seed=seed,
    )
    expected_direct = vectors @ original.reshape(rows, -1).T.astype(np.int64)
    expected_hybrid = (
        vectors @ reconstructed.reshape(rows, -1).T.astype(np.int64)
    )
    route_kind = np.asarray(plan.route_kind, dtype=np.int8)
    route_index = np.asarray(plan.route_index, dtype=np.int32)
    residual = exact_residual_blocks(original, reconstructed, route_kind)
    original_scala = _scala_lazy_tensor("originalBlocks", original)
    global_head_scala = _scala_lazy_matrix(
        "globalHead", plan.global_head_codebook
    )
    local_heads_scala = _scala_lazy_ragged_tensor(
        "localHeads", plan.local_head_codebooks
    )
    route_kind_scala = _scala_lazy_matrix("routeKind", route_kind)
    route_index_scala = _scala_lazy_matrix("routeIndex", route_index)
    residual_scala = _scala_lazy_tensor("residualBlocks", residual)
    inputs_scala = _scala_lazy_matrix("inputs", vectors)
    expected_direct_scala = _scala_lazy_matrix(
        "expectedDirect", expected_direct, bigint=True
    )
    expected_hybrid_scala = _scala_lazy_matrix(
        "expectedHybrid", expected_hybrid, bigint=True
    )
    return textwrap.dedent(
        f"""\
        package bitnethvq

        object GeneratedCase {{
          val artifactId: String = "{hierarchical_vq_experiment.artifact_id(metadata)}"
          val artifactRouteHash: String = "{metadata['route_sha256_16']}"
          val weightRegionHash: String = "{metadata['region_sha256_16']}"
          val rows: Int = {rows}
          val groups: Int = {groups}
          val vectorDim: Int = {vector_dim}
          val xWidth: Int = {x_width}
          val partialWidth: Int = {rtlgen.signed_sum_width(vector_dim, x_width)}
          val accWidth: Int = {acc_width}
          val groupWidth: Int = {max(1, math.ceil(math.log2(groups)))}
          val directModuleName: String = "ChiselHvqDirect_{stem}"
          val hybridModuleName: String = "ChiselHvqHybrid_{stem}"
          val exactResidualModuleName: String = "ChiselHvqExactResidual_{stem}"

          val routeFallback: Int = {hierarchical_vq.ROUTE_FALLBACK}
          val routeGlobal: Int = {hierarchical_vq.ROUTE_GLOBAL}
          val routeLocal: Int = {hierarchical_vq.ROUTE_LOCAL}

        {original_scala}
        {global_head_scala}
        {local_heads_scala}
          val groupClusters: Seq[Int] = {_scala_int_vector(plan.group_clusters)}
        {route_kind_scala}
        {route_index_scala}
        {residual_scala}

        {inputs_scala}
        {expected_direct_scala}
        {expected_hybrid_scala}
          lazy val expectedResidualExact: Seq[Seq[BigInt]] = expectedDirect

          require(originalBlocks.length == rows)
          require(originalBlocks.forall(_.length == groups))
          require(originalBlocks.flatten.forall(_.length == vectorDim))
          require(originalBlocks.flatten.flatten.forall(v => v >= -1 && v <= 1))
          require(routeKind.length == rows && routeKind.forall(_.length == groups))
          require(routeIndex.length == rows && routeIndex.forall(_.length == groups))
          require(residualBlocks.length == rows)
          require(residualBlocks.forall(_.length == groups))
          require(residualBlocks.flatten.forall(_.length == vectorDim))
          require(residualBlocks.flatten.flatten.forall(v => v >= -2 && v <= 2))
          require(groupClusters.length == groups)

          def hybridCodeword(row: Int, group: Int): Seq[Int] =
            routeKind(row)(group) match {{
              case value if value == routeFallback => originalBlocks(row)(group)
              case value if value == routeGlobal =>
                globalHead(routeIndex(row)(group))
              case value if value == routeLocal =>
                localHeads(groupClusters(group))(routeIndex(row)(group))
              case other =>
                throw new IllegalArgumentException(s"invalid route kind $other")
            }}

          def twos(value: BigInt, width: Int): BigInt = {{
            val modulus = BigInt(1) << width
            value.mod(modulus)
          }}

          def pack(values: Seq[BigInt], width: Int): BigInt =
            values.zipWithIndex.foldLeft(BigInt(0)) {{
              case (acc, (value, index)) =>
                acc | (twos(value, width) << (index * width))
            }}

          def inputGroupBits(input: Seq[Int], group: Int): BigInt = {{
            val start = group * vectorDim
            pack(input.slice(start, start + vectorDim).map(BigInt(_)), xWidth)
          }}

          def outputBits(values: Seq[BigInt]): BigInt =
            pack(values, accWidth)
        }}
        """
    )


def render_hardware(stem: str) -> str:
    return textwrap.dedent(
        f"""\
        package bitnethvq

        import chisel3._
        import chisel3.util.{{Cat, MuxLookup}}

        object TernaryMath {{
          def signExtend(value: SInt, width: Int): SInt =
            value.pad(width).asSInt

          def negate(value: SInt, width: Int): SInt =
            ((~signExtend(value, width).asUInt) +% 1.U(width.W)).asSInt

          def signedTerm(value: SInt, sign: Int, width: Int): SInt =
            sign match {{
              case 1  => signExtend(value, width)
              case -1 => negate(value, width)
              case other =>
                throw new IllegalArgumentException(s"invalid ternary sign $other")
            }}

          def double(value: SInt, width: Int): SInt = {{
            val extended = signExtend(value, width).asUInt
            (extended << 1)(width - 1, 0).asSInt
          }}

          def scaledTerm(value: SInt, coefficient: Int, width: Int): SInt =
            coefficient match {{
              case 2  => double(value, width)
              case 1  => signExtend(value, width)
              case -1 => negate(value, width)
              case -2 => negate(double(value, width), width)
              case other =>
                throw new IllegalArgumentException(
                  s"invalid residual coefficient $other"
                )
            }}

          def balancedAdd(terms: Seq[SInt], width: Int): SInt = {{
            if (terms.isEmpty) 0.S(width.W)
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

          def dot(codeword: Seq[Int], x: Seq[SInt]): SInt = {{
            require(codeword.length == GeneratedCase.vectorDim)
            val terms = codeword.zip(x).collect {{
              case (sign, value) if sign != 0 =>
                signedTerm(value, sign, GeneratedCase.partialWidth)
            }}
            balancedAdd(terms, GeneratedCase.partialWidth)
          }}

          def residualDot(coefficients: Seq[Int], x: Seq[SInt]): SInt = {{
            require(coefficients.length == GeneratedCase.vectorDim)
            val terms = coefficients.zip(x).collect {{
              case (coefficient, value) if coefficient != 0 =>
                scaledTerm(value, coefficient, GeneratedCase.partialWidth)
            }}
            balancedAdd(terms, GeneratedCase.partialWidth)
          }}

          def addModulo(left: SInt, right: SInt): SInt =
            (left.asUInt +% right.asUInt).asSInt
        }}

        abstract class StreamingLayerBase extends RawModule {{
          val gg_clk = IO(Input(Clock()))
          val gg_rst_n = IO(Input(Bool()))
          val i_w_start = IO(Input(Bool()))
          val i_w_valid = IO(Input(Bool()))
          val i_w_x_flat = IO(Input(UInt(
            (GeneratedCase.vectorDim * GeneratedCase.xWidth).W
          )))
          val o_r_valid = IO(Output(Bool()))
          val o_r_y_flat = IO(Output(UInt(
            (GeneratedCase.rows * GeneratedCase.accWidth).W
          )))

          protected val x: Seq[SInt] =
            (0 until GeneratedCase.vectorDim).map {{ index =>
              i_w_x_flat(
                (index + 1) * GeneratedCase.xWidth - 1,
                index * GeneratedCase.xWidth
              ).asSInt.suggestName(s"x_$index")
            }}

          protected def connectStreaming(
              contributions: Seq[Seq[SInt]]
          ): Unit = {{
            require(contributions.length == GeneratedCase.rows)
            require(contributions.forall(_.length == GeneratedCase.groups))
            val group = withClock(gg_clk) {{
              Reg(UInt(GeneratedCase.groupWidth.W))
            }}
            val accumulators = Seq.tabulate(GeneratedCase.rows) {{ row =>
              withClock(gg_clk) {{
                Reg(SInt(GeneratedCase.accWidth.W))
                  .suggestName(s"acc_$row")
              }}
            }}
            val outputs = Seq.tabulate(GeneratedCase.rows) {{ row =>
              withClock(gg_clk) {{
                Reg(SInt(GeneratedCase.accWidth.W))
                  .suggestName(s"result_$row")
              }}
            }}
            val outputValid = withClock(gg_clk) {{
              Reg(Bool())
            }}
            val selectedGroup = Mux(
              i_w_start,
              0.U(GeneratedCase.groupWidth.W),
              group
            )
            val selected = contributions.zipWithIndex.map {{
              case (rowContributions, row) =>
                MuxLookup(
                  selectedGroup,
                  0.S(GeneratedCase.partialWidth.W)
                )(
                  rowContributions.zipWithIndex.map {{
                    case (value, index) => index.U -> value
                  }}
                ).suggestName(s"selected_$row")
            }}
            val next = selected.zip(accumulators).map {{
              case (partial, accumulator) =>
                val extended = partial.pad(GeneratedCase.accWidth).asSInt
                val base = Mux(
                  i_w_start,
                  0.S(GeneratedCase.accWidth.W),
                  accumulator
                )
                (base.asUInt +% extended.asUInt).asSInt
            }}

            withClock(gg_clk) {{
              when(!gg_rst_n) {{
                group := 0.U
                outputValid := false.B
                for (row <- 0 until GeneratedCase.rows) {{
                  accumulators(row) := 0.S
                  outputs(row) := 0.S
                }}
              }}.otherwise {{
                outputValid := false.B
                when(i_w_valid) {{
                  when(selectedGroup === (GeneratedCase.groups - 1).U) {{
                    group := 0.U
                    outputValid := true.B
                    for (row <- 0 until GeneratedCase.rows) {{
                      outputs(row) := next(row)
                      accumulators(row) := 0.S
                    }}
                  }}.otherwise {{
                    group := selectedGroup +% 1.U
                    for (row <- 0 until GeneratedCase.rows) {{
                      accumulators(row) := next(row)
                    }}
                  }}
                }}
              }}
            }}
            o_r_valid := outputValid
            o_r_y_flat := Cat(outputs.reverse.map(_.asUInt))
          }}
        }}

        final class DirectStreamingLayer extends StreamingLayerBase {{
          override def desiredName: String = GeneratedCase.directModuleName
          private val contributions =
            (0 until GeneratedCase.rows).map {{ row =>
              (0 until GeneratedCase.groups).map {{ group =>
                TernaryMath.dot(
                  GeneratedCase.originalBlocks(row)(group),
                  x
                ).suggestName(s"direct_r${{row}}_g${{group}}")
              }}
            }}
          connectStreaming(contributions)
        }}

        final class HybridStreamingLayer extends StreamingLayerBase {{
          override def desiredName: String = GeneratedCase.hybridModuleName
          private val globalDots =
            GeneratedCase.globalHead.zipWithIndex.map {{
              case (codeword, index) =>
                TernaryMath.dot(codeword, x)
                  .suggestName(s"global_head_$index")
            }}
          private val localDots =
            GeneratedCase.localHeads.zipWithIndex.map {{
              case (codebook, cluster) =>
                codebook.zipWithIndex.map {{
                  case (codeword, index) =>
                    TernaryMath.dot(codeword, x)
                      .suggestName(s"local_${{cluster}}_head_$index")
                }}
            }}
          private val contributions =
            (0 until GeneratedCase.rows).map {{ row =>
              (0 until GeneratedCase.groups).map {{ group =>
                GeneratedCase.routeKind(row)(group) match {{
                  case value if value == GeneratedCase.routeFallback =>
                    TernaryMath.dot(
                      GeneratedCase.originalBlocks(row)(group),
                      x
                    ).suggestName(s"fallback_r${{row}}_g${{group}}")
                  case value if value == GeneratedCase.routeGlobal =>
                    globalDots(GeneratedCase.routeIndex(row)(group))
                  case value if value == GeneratedCase.routeLocal =>
                    localDots(GeneratedCase.groupClusters(group))(
                      GeneratedCase.routeIndex(row)(group)
                    )
                  case other =>
                    throw new IllegalArgumentException(
                      s"invalid route kind $other"
                    )
                }}
              }}
            }}
          connectStreaming(contributions)
        }}

        final class ExactResidualHybridStreamingLayer
            extends StreamingLayerBase {{
          override def desiredName: String =
            GeneratedCase.exactResidualModuleName
          private val globalDots =
            GeneratedCase.globalHead.zipWithIndex.map {{
              case (codeword, index) =>
                TernaryMath.dot(codeword, x)
                  .suggestName(s"global_head_$index")
            }}
          private val localDots =
            GeneratedCase.localHeads.zipWithIndex.map {{
              case (codebook, cluster) =>
                codebook.zipWithIndex.map {{
                  case (codeword, index) =>
                    TernaryMath.dot(codeword, x)
                      .suggestName(s"local_${{cluster}}_head_$index")
                }}
            }}
          private def corrected(
              base: SInt,
              row: Int,
              group: Int
          ): SInt = {{
            val correction = TernaryMath.residualDot(
              GeneratedCase.residualBlocks(row)(group),
              x
            )
            TernaryMath.addModulo(base, correction)
          }}
          private val contributions =
            (0 until GeneratedCase.rows).map {{ row =>
              (0 until GeneratedCase.groups).map {{ group =>
                GeneratedCase.routeKind(row)(group) match {{
                  case value if value == GeneratedCase.routeFallback =>
                    TernaryMath.dot(
                      GeneratedCase.originalBlocks(row)(group),
                      x
                    ).suggestName(s"fallback_r${{row}}_g${{group}}")
                  case value if value == GeneratedCase.routeGlobal =>
                    corrected(
                      globalDots(GeneratedCase.routeIndex(row)(group)),
                      row,
                      group
                    ).suggestName(s"exact_global_r${{row}}_g${{group}}")
                  case value if value == GeneratedCase.routeLocal =>
                    corrected(
                      localDots(GeneratedCase.groupClusters(group))(
                        GeneratedCase.routeIndex(row)(group)
                      ),
                      row,
                      group
                    ).suggestName(s"exact_local_r${{row}}_g${{group}}")
                  case other =>
                    throw new IllegalArgumentException(
                      s"invalid route kind $other"
                    )
                }}
              }}
            }}
          connectStreaming(contributions)
        }}
        """
    )


def render_emit() -> str:
    return textwrap.dedent(
        """\
        package bitnethvq

        import circt.stage.ChiselStage
        import java.nio.charset.StandardCharsets
        import java.nio.file.{Files, Paths}
        import scala.jdk.CollectionConverters._

        object EmitAll extends App {
          val target = Array("--target-dir", "generated/rtl", "--split-verilog")
          val firtool = Array(
            "-disable-all-randomization",
            "-strip-debug-info",
            "--lowering-options=disallowLocalVariables,disallowPackedArrays"
          )
          ChiselStage.emitSystemVerilogFile(
            new DirectStreamingLayer,
            args = target,
            firtoolOpts = firtool
          )
          ChiselStage.emitSystemVerilogFile(
            new HybridStreamingLayer,
            args = target,
            firtoolOpts = firtool
          )
          ChiselStage.emitSystemVerilogFile(
            new ExactResidualHybridStreamingLayer,
            args = target,
            firtoolOpts = firtool
          )
          val rtlDir = Paths.get("generated/rtl")
          val stream = Files.list(rtlDir)
          val sourcePaths =
            try {
              stream.iterator.asScala
                .filter(_.getFileName.toString.endsWith(".sv"))
                .toSeq
                .sortBy(_.getFileName.toString)
            } finally {
              stream.close()
            }
          sourcePaths.foreach { path =>
            val normalized =
              Files.readString(path, StandardCharsets.UTF_8).stripTrailing() +
                System.lineSeparator
            Files.writeString(
              path,
              normalized,
              StandardCharsets.UTF_8
            )
          }
          val sources = sourcePaths.map(_.getFileName.toString)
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
        package bitnethvq

        import chisel3._
        import chisel3.simulator.HasSimulator
        import chisel3.simulator.scalatest.ChiselSim
        import org.scalatest.flatspec.AnyFlatSpec
        import org.scalatest.matchers.should.Matchers
        import svsim.verilator.Backend

        final class StreamingLayerSpec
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

          private def reset(dut: StreamingLayerBase): Unit = {
            dut.gg_rst_n.poke(false.B)
            dut.i_w_valid.poke(false.B)
            dut.i_w_start.poke(false.B)
            dut.i_w_x_flat.poke(0.U)
            dut.gg_clk.step()
            dut.gg_rst_n.poke(true.B)
          }

          private def check(
              dut: StreamingLayerBase,
              expected: Seq[Seq[BigInt]],
              implementation: String
          ): Unit = {
            reset(dut)
            for (((input, output), testId) <-
                GeneratedCase.inputs.zip(expected).zipWithIndex) {
              for (group <- 0 until GeneratedCase.groups) {
                dut.i_w_start.poke((group == 0).B)
                dut.i_w_valid.poke(true.B)
                dut.i_w_x_flat.poke(
                  GeneratedCase.inputGroupBits(input, group).U
                )
                dut.gg_clk.step()
              }
              withClue(s"$implementation test=$testId") {
                dut.o_r_valid.expect(true.B)
                dut.o_r_y_flat.expect(
                  GeneratedCase.outputBits(output).U
                )
              }
            }
          }

          behavior of "fixed hierarchical ternary streaming layers"

          it should "match the original ternary crop in direct form" in {
            simulateRaw(new DirectStreamingLayer) { dut =>
              check(dut, GeneratedCase.expectedDirect, "direct")
            }
          }

          it should "match the compiled hierarchy and exact fallback" in {
            simulateRaw(new HybridStreamingLayer) { dut =>
              check(dut, GeneratedCase.expectedHybrid, "hybrid")
            }
          }

          it should "recover the original crop with exact residual logic" in {
            simulateRaw(new ExactResidualHybridStreamingLayer) { dut =>
              check(
                dut,
                GeneratedCase.expectedResidualExact,
                "exact-residual"
              )
            }
          }
        }
        """
    )


def write_project(
    project: Path,
    *,
    stem: str,
    original_blocks: np.ndarray,
    reconstructed_blocks: np.ndarray,
    plan: hierarchical_vq.HardwiredHybridPlan,
    metadata: Mapping[str, object],
    x_width: int,
    acc_width: int,
    random_tests: int,
    seed: int,
) -> tuple[str, str, str, str]:
    (project / "project").mkdir(parents=True, exist_ok=True)
    main_dir = project / "src" / "main" / "scala" / "bitnethvq"
    test_dir = project / "src" / "test" / "scala" / "bitnethvq"
    tb_dir = project / "generated" / "tb"
    main_dir.mkdir(parents=True, exist_ok=True)
    test_dir.mkdir(parents=True, exist_ok=True)
    tb_dir.mkdir(parents=True, exist_ok=True)
    direct_name = f"ChiselHvqDirect_{stem}"
    hybrid_name = f"ChiselHvqHybrid_{stem}"
    exact_residual_name = f"ChiselHvqExactResidual_{stem}"
    testbench_name = f"tb_chisel_hvq_{stem}"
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
                name := "bitnet-hierarchical-vq-hardwired",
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
    (main_dir / "GeneratedCase.scala").write_text(
        render_generated_case(
            stem=stem,
            original_blocks=original_blocks,
            reconstructed_blocks=reconstructed_blocks,
            plan=plan,
            metadata=metadata,
            x_width=x_width,
            acc_width=acc_width,
            random_tests=random_tests,
            seed=seed,
        ),
        encoding="ascii",
    )
    (main_dir / "StreamingLayer.scala").write_text(
        render_hardware(stem), encoding="ascii"
    )
    (main_dir / "Emit.scala").write_text(render_emit(), encoding="ascii")
    (test_dir / "StreamingLayerSpec.scala").write_text(
        render_test(), encoding="ascii"
    )
    testbench = rtlgen.generate_testbench(
        testbench_name,
        direct_name,
        hybrid_name,
        original_blocks,
        reconstructed_blocks,
        exact_residual_module=exact_residual_name,
        exact_residual_blocks=original_blocks,
        x_width=x_width,
        acc_width=acc_width,
        random_count=random_tests,
        seed=seed,
    )
    (tb_dir / f"{testbench_name}.sv").write_text(
        testbench, encoding="ascii"
    )
    (project / "README.md").write_text(
        textwrap.dedent(
            f"""\
            # Chisel Hierarchical Ternary VQ

            This project is generated from `{hierarchical_vq_experiment.artifact_id(metadata)}`.
            Original ternary blocks, global/local hardwired heads, routes, and
            direct fallback blocks are Scala elaboration-time constants. The
            production modules expose no runtime scalar weight memory or port.

            ```bash
            sbt -batch compile
            sbt -batch "Test / compile"
            sbt -batch "runMain bitnethvq.EmitAll"
            ```

            The independent SystemVerilog testbench is
            `generated/tb/{testbench_name}.sv`. It checks the direct,
            approximate hierarchical, and exact-residual hierarchical modules
            against independently computed Python references.

            Hardware contract:

            - one accepted activation group per cycle;
            - `i_w_start` identifies group zero of a new vector;
            - registered result after the final accepted group;
            - synchronous active-low reset;
            - no backpressure;
            - no runtime scalar ternary weight memory.

            CIRCT emission uses:

            ```text
            --lowering-options=disallowLocalVariables,disallowPackedArrays
            ```

            This removes generated local procedural variables and packed-array
            forms that are inconvenient for the available Yosys flow. The
            emitted production modules contain no `initial`, file I/O, DPI,
            or runtime weight memory.

            See [VALIDATION_AND_SYNTHESIS.md](VALIDATION_AND_SYNTHESIS.md) for
            VCS, Yosys, Icarus, and Design Compiler evidence.
            """
        ),
        encoding="ascii",
    )
    return direct_name, hybrid_name, exact_residual_name, testbench_name


def run_command(
    command: Sequence[str],
    cwd: Path,
    timeout: int,
) -> tuple[int, str]:
    try:
        launch = list(command)
        executable = shutil.which(launch[0])
        if os.name == "nt":
            batch = (
                shutil.which(f"{launch[0]}.bat")
                or shutil.which(f"{launch[0]}.cmd")
            )
            if batch:
                launch = [
                    "cmd.exe",
                    "/d",
                    "/c",
                    batch,
                    *launch[1:],
                ]
            elif executable:
                launch[0] = executable
        elif executable:
            launch[0] = executable
        environment = dict(os.environ)
        java_options = environment.get("JAVA_TOOL_OPTIONS", "").strip()
        utf8_option = "-Dfile.encoding=UTF-8"
        if utf8_option not in java_options:
            environment["JAVA_TOOL_OPTIONS"] = " ".join(
                value
                for value in (java_options, utf8_option)
                if value
            )
        completed = subprocess.run(
            launch,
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
    parser.add_argument(
        "--repo-root",
        type=Path,
        default=Path(__file__).resolve().parents[1],
    )
    parser.add_argument("--artifact", type=Path, required=True)
    parser.add_argument(
        "--weight-artifact",
        type=Path,
        help=(
            "Optional local mirror of the artifact's weight tensor. The "
            "embedded provenance and hash checks remain authoritative."
        ),
    )
    parser.add_argument(
        "--project-dir",
        type=Path,
        default=Path("chisel_hierarchical_vq"),
    )
    parser.add_argument("--rows", type=int, default=16)
    parser.add_argument("--groups", type=int, default=8)
    parser.add_argument("--row-start", type=int, default=0)
    parser.add_argument("--group-start", type=int, default=0)
    parser.add_argument(
        "--module-stem",
        help=(
            "Optional short synthesizable-name stem. Full artifact, crop, and "
            "hash provenance remains in flow_status.json."
        ),
    )
    parser.add_argument("--x-width", type=int, default=8)
    parser.add_argument("--acc-width", type=int)
    parser.add_argument("--random-tests", type=int, default=20)
    parser.add_argument("--seed", type=int, default=20260717)
    parser.add_argument("--run", action="store_true")
    parser.add_argument("--run-tests", action="store_true")
    parser.add_argument("--sbt", default="sbt")
    parser.add_argument("--timeout", type=int, default=1800)
    return parser


def main() -> int:
    args = build_parser().parse_args()
    repo_root = args.repo_root.resolve()
    artifact_path = (
        args.artifact
        if args.artifact.is_absolute()
        else repo_root / args.artifact
    )
    project = (
        args.project_dir
        if args.project_dir.is_absolute()
        else repo_root / args.project_dir
    )
    _, metadata = hierarchical_vq_experiment.load_hybrid_artifact(
        artifact_path
    )
    weight_path = (
        args.weight_artifact
        if args.weight_artifact is not None
        else vq_experiment.resolve_repo_path(
            str(metadata["weight_artifact"]), repo_root
        )
    )
    if not weight_path.is_absolute():
        weight_path = repo_root / weight_path
    matrix, _, weight_metadata = vq_experiment.load_weight_artifact(
        weight_path
    )
    blocks, layout = vq_core.blockify_rows(
        matrix, int(metadata["vector_dim"])
    )
    plan, metadata = hierarchical_vq_experiment.load_hybrid_artifact(
        artifact_path,
        original_blocks=blocks,
    )
    if args.row_start < 0 or args.group_start < 0:
        raise ValueError("crop offsets must be non-negative")
    if args.row_start >= layout.rows or args.group_start >= layout.group_count:
        raise ValueError("crop offset is outside the weight matrix")
    rows = min(args.rows, layout.rows - args.row_start)
    groups = min(args.groups, layout.group_count - args.group_start)
    row_end = args.row_start + rows
    group_end = args.group_start + groups
    original_crop = blocks[
        args.row_start:row_end, args.group_start:group_end
    ].copy()
    compact_plan = rtlgen.compact_plan_for_crop(
        plan,
        blocks,
        rows=rows,
        groups=groups,
        row_start=args.row_start,
        group_start=args.group_start,
    )
    reconstructed_crop = hierarchical_vq.reconstruct_hybrid_blocks(
        original_crop, compact_plan
    )
    required_acc_width = rtlgen.signed_sum_width(
        groups * layout.vector_dim, args.x_width
    )
    acc_width = (
        required_acc_width
        if args.acc_width is None
        else max(required_acc_width, args.acc_width)
    )
    descriptive_stem = rtlgen.sanitize_id(
        f"l{metadata['layer_index']}_{metadata['projection']}"
        f"_d{layout.vector_dim}_rs{args.row_start}_r{rows}"
        f"_gs{args.group_start}_g{groups}"
        f"_h{metadata['head_entries']}"
        f"_e{metadata['max_hamming_fraction']}"
        f"_m{metadata['route_sha256_16'][:8]}"
        f"_{weight_metadata['region_sha256_16'][:8]}"
    )
    stem = (
        rtlgen.sanitize_id(args.module_stem)
        if args.module_stem
        else descriptive_stem
    )
    if not stem:
        raise ValueError("module stem must contain an identifier character")
    direct_name, hybrid_name, exact_residual_name, testbench_name = write_project(
        project,
        stem=stem,
        original_blocks=original_crop,
        reconstructed_blocks=reconstructed_crop,
        plan=compact_plan,
        metadata=metadata,
        x_width=args.x_width,
        acc_width=acc_width,
        random_tests=args.random_tests,
        seed=args.seed,
    )
    residual_crop = exact_residual_blocks(
        original_crop,
        reconstructed_crop,
        compact_plan.route_kind,
    )
    status: dict[str, object] = {
        "generated_at": time.strftime("%Y-%m-%d %H:%M:%S"),
        "artifact": vq_experiment.repo_relative(
            artifact_path, repo_root
        ),
        "artifact_id": hierarchical_vq_experiment.artifact_id(metadata),
        "descriptive_stem": descriptive_stem,
        "module_stem": stem,
        "project": vq_experiment.repo_relative(project, repo_root),
        "direct_top": direct_name,
        "hybrid_top": hybrid_name,
        "exact_residual_top": exact_residual_name,
        "testbench_top": testbench_name,
        "rows": rows,
        "groups": groups,
        "row_start": args.row_start,
        "group_start": args.group_start,
        "vector_dim": layout.vector_dim,
        "x_width": args.x_width,
        "acc_width": acc_width,
        "route_sha256_16": metadata["route_sha256_16"],
        "weight_region_sha256_16": weight_metadata["region_sha256_16"],
        "hardwired_blocks": int(
            np.count_nonzero(
                compact_plan.route_kind != hierarchical_vq.ROUTE_FALLBACK
            )
        ),
        "fallback_blocks": int(
            np.count_nonzero(
                compact_plan.route_kind == hierarchical_vq.ROUTE_FALLBACK
            )
        ),
        "exact_residual_nonzero_coefficients": int(
            np.count_nonzero(residual_crop)
        ),
        "exact_residual_nonzero_blocks": int(
            np.count_nonzero(np.any(residual_crop != 0, axis=2))
        ),
        "reset_style": "synchronous_active_low",
        "generate_status": "PASS",
        "compile_status": "NOT_RUN",
        "test_status": "NOT_RUN",
        "emit_status": "NOT_RUN",
    }
    exit_code = 0
    results = project / "results"
    results.mkdir(parents=True, exist_ok=True)
    if args.run:
        compile_rc, compile_output = run_command(
            [args.sbt, "-batch", "compile"], project, args.timeout
        )
        (results / "sbt_compile.log").write_text(
            compile_output, encoding="utf-8"
        )
        status["compile_status"] = (
            "PASS" if compile_rc == 0 else "FAIL"
        )
        if args.run_tests:
            test_rc, test_output = run_command(
                [args.sbt, "-batch", "test"], project, args.timeout
            )
            (results / "sbt_test.log").write_text(
                test_output, encoding="utf-8"
            )
            status["test_status"] = "PASS" if test_rc == 0 else "FAIL"
        else:
            test_rc = 0
            status["test_status"] = "DEFERRED_TO_VCS"
        emit_rc, emit_output = run_command(
            [args.sbt, "-batch", "runMain bitnethvq.EmitAll"],
            project,
            args.timeout,
        )
        (results / "sbt_emit.log").write_text(
            emit_output, encoding="utf-8"
        )
        status["emit_status"] = "PASS" if emit_rc == 0 else "FAIL"
        exit_code = (
            0
            if compile_rc == 0 and test_rc == 0 and emit_rc == 0
            else 2
        )
    (results / "flow_status.json").write_text(
        json.dumps(status, indent=2) + "\n", encoding="utf-8"
    )
    print(json.dumps(status, indent=2))
    return exit_code


if __name__ == "__main__":
    raise SystemExit(main())
