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
