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
