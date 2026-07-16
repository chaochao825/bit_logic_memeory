package bitnet

import circt.stage.ChiselStage

object EmitAll extends App {
  private val chiselArgs = Array(
    "--target-dir", "generated/rtl",
    "--split-verilog"
  )
  private val firtoolArgs = Array(
    "-disable-all-randomization",
    "-strip-debug-info"
  )

  ChiselStage.emitSystemVerilogFile(
    new DirectHardwiredTernary,
    args = chiselArgs,
    firtoolOpts = firtoolArgs
  )
  ChiselStage.emitSystemVerilogFile(
    new CopyNegHardwiredTernary,
    args = chiselArgs,
    firtoolOpts = firtoolArgs
  )
  ChiselStage.emitSystemVerilogFile(
    new SignedCseHardwiredTernary,
    args = chiselArgs,
    firtoolOpts = firtoolArgs
  )
}
