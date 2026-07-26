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
