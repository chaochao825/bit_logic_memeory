package bitnethvq

import chisel3._
import chisel3.util.{Cat, MuxLookup}

object TernaryMath {
  def signExtend(value: SInt, width: Int): SInt =
    value.pad(width).asSInt

  def negate(value: SInt, width: Int): SInt =
    ((~signExtend(value, width).asUInt) +% 1.U(width.W)).asSInt

  def signedTerm(value: SInt, sign: Int, width: Int): SInt =
    sign match {
      case 1  => signExtend(value, width)
      case -1 => negate(value, width)
      case other =>
        throw new IllegalArgumentException(s"invalid ternary sign $other")
    }

  def double(value: SInt, width: Int): SInt = {
    val extended = signExtend(value, width).asUInt
    (extended << 1)(width - 1, 0).asSInt
  }

  def scaledTerm(value: SInt, coefficient: Int, width: Int): SInt =
    coefficient match {
      case 2  => double(value, width)
      case 1  => signExtend(value, width)
      case -1 => negate(value, width)
      case -2 => negate(double(value, width), width)
      case other =>
        throw new IllegalArgumentException(
          s"invalid residual coefficient $other"
        )
    }

  def balancedAdd(terms: Seq[SInt], width: Int): SInt = {
    if (terms.isEmpty) 0.S(width.W)
    else {
      def reduce(level: Seq[SInt]): SInt =
        if (level.length == 1) level.head
        else reduce(level.grouped(2).map {
          case Seq(left, right) =>
            (left.asUInt +% right.asUInt).asSInt
          case Seq(left) => left
        }.toSeq)
      reduce(terms)
    }
  }

  def dot(codeword: Seq[Int], x: Seq[SInt]): SInt = {
    require(codeword.length == GeneratedCase.vectorDim)
    val terms = codeword.zip(x).collect {
      case (sign, value) if sign != 0 =>
        signedTerm(value, sign, GeneratedCase.partialWidth)
    }
    balancedAdd(terms, GeneratedCase.partialWidth)
  }

  def residualDot(coefficients: Seq[Int], x: Seq[SInt]): SInt = {
    require(coefficients.length == GeneratedCase.vectorDim)
    val terms = coefficients.zip(x).collect {
      case (coefficient, value) if coefficient != 0 =>
        scaledTerm(value, coefficient, GeneratedCase.partialWidth)
    }
    balancedAdd(terms, GeneratedCase.partialWidth)
  }

  def addModulo(left: SInt, right: SInt): SInt =
    (left.asUInt +% right.asUInt).asSInt
}

abstract class StreamingLayerBase extends RawModule {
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
    (0 until GeneratedCase.vectorDim).map { index =>
      i_w_x_flat(
        (index + 1) * GeneratedCase.xWidth - 1,
        index * GeneratedCase.xWidth
      ).asSInt.suggestName(s"x_$index")
    }

  protected def connectStreaming(
      contributions: Seq[Seq[SInt]]
  ): Unit = {
    require(contributions.length == GeneratedCase.rows)
    require(contributions.forall(_.length == GeneratedCase.groups))
    val group = withClock(gg_clk) {
      Reg(UInt(GeneratedCase.groupWidth.W))
    }
    val accumulators = Seq.tabulate(GeneratedCase.rows) { row =>
      withClock(gg_clk) {
        Reg(SInt(GeneratedCase.accWidth.W))
          .suggestName(s"acc_$row")
      }
    }
    val outputs = Seq.tabulate(GeneratedCase.rows) { row =>
      withClock(gg_clk) {
        Reg(SInt(GeneratedCase.accWidth.W))
          .suggestName(s"result_$row")
      }
    }
    val outputValid = withClock(gg_clk) {
      Reg(Bool())
    }
    val selectedGroup = Mux(
      i_w_start,
      0.U(GeneratedCase.groupWidth.W),
      group
    )
    val selected = contributions.zipWithIndex.map {
      case (rowContributions, row) =>
        MuxLookup(
          selectedGroup,
          0.S(GeneratedCase.partialWidth.W)
        )(
          rowContributions.zipWithIndex.map {
            case (value, index) => index.U -> value
          }
        ).suggestName(s"selected_$row")
    }
    val next = selected.zip(accumulators).map {
      case (partial, accumulator) =>
        val extended = partial.pad(GeneratedCase.accWidth).asSInt
        val base = Mux(
          i_w_start,
          0.S(GeneratedCase.accWidth.W),
          accumulator
        )
        (base.asUInt +% extended.asUInt).asSInt
    }

    withClock(gg_clk) {
      when(!gg_rst_n) {
        group := 0.U
        outputValid := false.B
        for (row <- 0 until GeneratedCase.rows) {
          accumulators(row) := 0.S
          outputs(row) := 0.S
        }
      }.otherwise {
        outputValid := false.B
        when(i_w_valid) {
          when(selectedGroup === (GeneratedCase.groups - 1).U) {
            group := 0.U
            outputValid := true.B
            for (row <- 0 until GeneratedCase.rows) {
              outputs(row) := next(row)
              accumulators(row) := 0.S
            }
          }.otherwise {
            group := selectedGroup +% 1.U
            for (row <- 0 until GeneratedCase.rows) {
              accumulators(row) := next(row)
            }
          }
        }
      }
    }
    o_r_valid := outputValid
    o_r_y_flat := Cat(outputs.reverse.map(_.asUInt))
  }
}

final class DirectStreamingLayer extends StreamingLayerBase {
  override def desiredName: String = GeneratedCase.directModuleName
  private val contributions =
    (0 until GeneratedCase.rows).map { row =>
      (0 until GeneratedCase.groups).map { group =>
        TernaryMath.dot(
          GeneratedCase.originalBlocks(row)(group),
          x
        ).suggestName(s"direct_r${row}_g${group}")
      }
    }
  connectStreaming(contributions)
}

final class HybridStreamingLayer extends StreamingLayerBase {
  override def desiredName: String = GeneratedCase.hybridModuleName
  private val globalDots =
    GeneratedCase.globalHead.zipWithIndex.map {
      case (codeword, index) =>
        TernaryMath.dot(codeword, x)
          .suggestName(s"global_head_$index")
    }
  private val localDots =
    GeneratedCase.localHeads.zipWithIndex.map {
      case (codebook, cluster) =>
        codebook.zipWithIndex.map {
          case (codeword, index) =>
            TernaryMath.dot(codeword, x)
              .suggestName(s"local_${cluster}_head_$index")
        }
    }
  private val contributions =
    (0 until GeneratedCase.rows).map { row =>
      (0 until GeneratedCase.groups).map { group =>
        GeneratedCase.routeKind(row)(group) match {
          case value if value == GeneratedCase.routeFallback =>
            TernaryMath.dot(
              GeneratedCase.originalBlocks(row)(group),
              x
            ).suggestName(s"fallback_r${row}_g${group}")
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
        }
      }
    }
  connectStreaming(contributions)
}

final class ExactResidualHybridStreamingLayer
    extends StreamingLayerBase {
  override def desiredName: String =
    GeneratedCase.exactResidualModuleName
  private val globalDots =
    GeneratedCase.globalHead.zipWithIndex.map {
      case (codeword, index) =>
        TernaryMath.dot(codeword, x)
          .suggestName(s"global_head_$index")
    }
  private val localDots =
    GeneratedCase.localHeads.zipWithIndex.map {
      case (codebook, cluster) =>
        codebook.zipWithIndex.map {
          case (codeword, index) =>
            TernaryMath.dot(codeword, x)
              .suggestName(s"local_${cluster}_head_$index")
        }
    }
  private def corrected(
      base: SInt,
      row: Int,
      group: Int
  ): SInt = {
    val correction = TernaryMath.residualDot(
      GeneratedCase.residualBlocks(row)(group),
      x
    )
    TernaryMath.addModulo(base, correction)
  }
  private val contributions =
    (0 until GeneratedCase.rows).map { row =>
      (0 until GeneratedCase.groups).map { group =>
        GeneratedCase.routeKind(row)(group) match {
          case value if value == GeneratedCase.routeFallback =>
            TernaryMath.dot(
              GeneratedCase.originalBlocks(row)(group),
              x
            ).suggestName(s"fallback_r${row}_g${group}")
          case value if value == GeneratedCase.routeGlobal =>
            corrected(
              globalDots(GeneratedCase.routeIndex(row)(group)),
              row,
              group
            ).suggestName(s"exact_global_r${row}_g${group}")
          case value if value == GeneratedCase.routeLocal =>
            corrected(
              localDots(GeneratedCase.groupClusters(group))(
                GeneratedCase.routeIndex(row)(group)
              ),
              row,
              group
            ).suggestName(s"exact_local_r${row}_g${group}")
          case other =>
            throw new IllegalArgumentException(
              s"invalid route kind $other"
            )
        }
      }
    }
  connectStreaming(contributions)
}
