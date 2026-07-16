package bitnet

import chisel3._
import chisel3.util.Cat

object HardwireMath {
  def signExtend(value: SInt): SInt =
    value.pad(GeneratedCase.accWidth).asSInt

  def negateWrap(value: SInt): SInt =
    ((~value.asUInt) +% 1.U(GeneratedCase.accWidth.W)).asSInt

  def signedTerm(value: SInt, sign: Int): SInt = sign match {
    case 1  => signExtend(value)
    case -1 => negateWrap(signExtend(value))
    case other => throw new IllegalArgumentException(
      s"term sign must be +/-1, got $other"
    )
  }

  def addWrap(left: SInt, right: SInt): SInt =
    (left.asUInt +% right.asUInt).asSInt

  def balancedAdd(terms: Seq[SInt]): SInt = {
    if (terms.isEmpty) {
      0.S(GeneratedCase.accWidth.W)
    } else {
      def reduce(level: Seq[SInt]): SInt = {
        if (level.length == 1) level.head
        else {
          val next = level.grouped(2).map {
            case Seq(left, right) => addWrap(left, right)
            case Seq(left)        => left
          }.toSeq
          reduce(next)
        }
      }
      reduce(terms)
    }
  }

  def buildExpressions(x: Seq[SInt], defs: Seq[FusedExpr], prefix: String): Seq[SInt] =
    defs.map { expr =>
      require(expr.id >= 0 && expr.id < defs.length, "invalid expression ID")
      require(expr.colI >= 0 && expr.colI < GeneratedCase.n, "invalid colI")
      require(expr.colJ >= 0 && expr.colJ < GeneratedCase.n, "invalid colJ")
      val left = x(expr.colI).pad(GeneratedCase.xWidth + 1).asSInt
      val right = x(expr.colJ).pad(GeneratedCase.xWidth + 1).asSInt
      val value = expr.op match {
        case "ADD" => left +% right
        case "SUB" => left -% right
        case other => throw new IllegalArgumentException(
          s"unsupported fused expression op: $other"
        )
      }
      value.suggestName(s"${prefix}_z_${expr.id}")
    }
}

abstract class HardwiredTernaryBase extends RawModule {
  require(GeneratedCase.xWidth > 0, "xWidth must be positive")
  require(GeneratedCase.accWidth >= GeneratedCase.xWidth + 2,
    "accWidth must cover direct and fused terms")
  require(GeneratedCase.weights.length == GeneratedCase.m,
    "weight row count mismatch")
  require(GeneratedCase.weights.forall(_.length == GeneratedCase.n),
    "weight column count mismatch")
  require(GeneratedCase.weights.flatten.forall(v => v >= -1 && v <= 1),
    "weights must be ternary")

  val i_x_flat = IO(Input(UInt((GeneratedCase.n * GeneratedCase.xWidth).W)))
  val o_y_flat = IO(Output(UInt((GeneratedCase.m * GeneratedCase.accWidth).W)))

  protected val x: Seq[SInt] = (0 until GeneratedCase.n).map { col =>
    i_x_flat(
      (col + 1) * GeneratedCase.xWidth - 1,
      col * GeneratedCase.xWidth
    ).asSInt.suggestName(s"x_$col")
  }

  protected def directTerms(uses: Seq[DirectUse]): Seq[SInt] =
    uses.map { use =>
      require(use.col >= 0 && use.col < GeneratedCase.n, "invalid direct column")
      HardwireMath.signedTerm(x(use.col), use.sign)
    }

  protected def fusedTerms(z: Seq[SInt], uses: Seq[FusedUse]): Seq[SInt] =
    uses.map { use =>
      require(use.exprId >= 0 && use.exprId < z.length, "invalid fused expression ID")
      HardwireMath.signedTerm(z(use.exprId), use.sign)
    }

  protected def writeRows(rows: Seq[SInt]): Unit = {
    require(rows.length == GeneratedCase.m, "row result count mismatch")
    o_y_flat := Cat(rows.reverse.map(_.asUInt))
  }
}

final class DirectHardwiredTernary extends HardwiredTernaryBase {
  override def desiredName: String = "ChiselDirect_c00_l0_q_t16_h9eb2bc08"

  private val rowResults = GeneratedCase.directUsesByRow.zipWithIndex.map {
    case (uses, row) =>
      HardwireMath.balancedAdd(directTerms(uses)).suggestName(s"direct_y_$row")
  }
  writeRows(rowResults)
}

final class CopyNegHardwiredTernary extends HardwiredTernaryBase {
  override def desiredName: String = "ChiselCopyNeg_c00_l0_q_t16_h9eb2bc08"

  private val z = HardwireMath.buildExpressions(
    x,
    GeneratedCase.copyNegExpressions,
    "copyneg"
  )
  private val rowResults = (0 until GeneratedCase.m).map { row =>
    val terms =
      fusedTerms(z, GeneratedCase.copyNegUsesByRow(row)) ++
      directTerms(GeneratedCase.copyNegDirectByRow(row))
    HardwireMath.balancedAdd(terms).suggestName(s"copyneg_y_$row")
  }
  writeRows(rowResults)
}

final class SignedCseHardwiredTernary extends HardwiredTernaryBase {
  override def desiredName: String = "ChiselSignedCSE_c00_l0_q_t16_h9eb2bc08"

  private val z = HardwireMath.buildExpressions(
    x,
    GeneratedCase.signedCseExpressions,
    "signed_cse"
  )
  private val rowResults = (0 until GeneratedCase.m).map { row =>
    val terms =
      fusedTerms(z, GeneratedCase.signedCseUsesByRow(row)) ++
      directTerms(GeneratedCase.signedCseDirectByRow(row))
    HardwireMath.balancedAdd(terms).suggestName(s"signed_cse_y_$row")
  }
  writeRows(rowResults)
}
