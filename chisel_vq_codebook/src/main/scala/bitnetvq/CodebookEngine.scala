package bitnetvq

import chisel3._
import chisel3.util.Cat

object CodebookMath {
  private val pw = GeneratedCodebook.partialWidth

  def signExtend(value: SInt): SInt = value.pad(pw).asSInt

  def negate(value: SInt): SInt =
    ((~signExtend(value).asUInt) +% 1.U(pw.W)).asSInt

  def signedTerm(value: SInt, sign: Int): SInt = sign match {
    case 1  => signExtend(value)
    case -1 => negate(value)
    case other =>
      throw new IllegalArgumentException(s"invalid ternary sign $other")
  }

  def balancedAdd(terms: Seq[SInt]): SInt = {
    if (terms.isEmpty) 0.S(pw.W)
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
}

abstract class CodebookEngineBase extends RawModule {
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
    (0 until GeneratedCodebook.vectorDim).map { index =>
      i_x_flat(
        (index + 1) * GeneratedCodebook.xWidth - 1,
        index * GeneratedCodebook.xWidth
      ).asSInt.suggestName(s"x_$index")
    }

  protected def direct(uses: Seq[DirectUse]): Seq[SInt] =
    uses.map(use => CodebookMath.signedTerm(x(use.col), use.sign))

  protected def writeRows(rows: Seq[SInt]): Unit = {
    require(rows.length == GeneratedCodebook.codebookSize)
    o_partial_flat := Cat(rows.reverse.map(_.asUInt))
  }
}

final class DirectCodebookEngine extends CodebookEngineBase {
  override def desiredName: String = "ChiselCbDirect_l0_q_proj_d16_k64_h815b557416b2707d"
  private val rows = GeneratedCodebook.directUses.zipWithIndex.map {
    case (uses, row) =>
      CodebookMath.balancedAdd(direct(uses)).suggestName(s"direct_p_$row")
  }
  writeRows(rows)
}

final class SignedCseCodebookEngine extends CodebookEngineBase {
  override def desiredName: String = "ChiselCbCSE_l0_q_proj_d16_k64_h815b557416b2707d"
  private val expressions = GeneratedCodebook.expressions.map { expr =>
    val left = x(expr.colI).pad(GeneratedCodebook.xWidth + 1).asSInt
    val right = x(expr.colJ).pad(GeneratedCodebook.xWidth + 1).asSInt
    val value = expr.op match {
      case "ADD" => left +% right
      case "SUB" => left -% right
      case other =>
        throw new IllegalArgumentException(s"invalid CSE op $other")
    }
    value.suggestName(s"cse_z_${expr.id}")
  }
  private val rows = (0 until GeneratedCodebook.codebookSize).map { row =>
    val fused = GeneratedCodebook.cseUses(row).map { use =>
      CodebookMath.signedTerm(expressions(use.exprId), use.sign)
    }
    CodebookMath.balancedAdd(
      fused ++ direct(GeneratedCodebook.cseDirectUses(row))
    ).suggestName(s"cse_p_$row")
  }
  writeRows(rows)
}

final class CodebookSelector extends RawModule {
  override def desiredName: String = "ChiselCbSelector_l0_q_proj_d16_k64_h815b557416b2707d"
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
  for (index <- 0 until GeneratedCodebook.codebookSize) {
    partials(index) := i_partial_flat(
      (index + 1) * GeneratedCodebook.partialWidth - 1,
      index * GeneratedCodebook.partialWidth
    ).asSInt
  }
  private val selected = (0 until GeneratedCodebook.reuseRows).map { row =>
    val index = i_code_idx_flat(
      (row + 1) * GeneratedCodebook.indexWidth - 1,
      row * GeneratedCodebook.indexWidth
    )
    Mux(
      index < GeneratedCodebook.codebookSize.U,
      partials(index),
      0.S(GeneratedCodebook.partialWidth.W)
    )
  }
  o_selected_flat := Cat(selected.reverse.map(_.asUInt))
}
