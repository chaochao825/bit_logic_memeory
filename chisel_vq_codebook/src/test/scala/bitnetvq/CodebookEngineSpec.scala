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
