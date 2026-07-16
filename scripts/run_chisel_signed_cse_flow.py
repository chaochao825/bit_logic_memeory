#!/usr/bin/env python3
"""Generate and validate a canonical Chisel fixed-model ternary datapath.

The generated project elaborates one representative BitNet weight crop into
three purely combinational implementations:

* direct hardwired ternary terms;
* exact cost-aware COPY/NEG activation fusion;
* exact binary signed common-subexpression elimination (Signed CSE).

Weights and mappings exist only as Scala elaboration-time constants. Emitted
SystemVerilog contains the resulting arithmetic topology and no runtime weight
memory.
"""

from __future__ import annotations

import argparse
import csv
import json
import os
import re
import shutil
import subprocess
import textwrap
import time
from pathlib import Path
from typing import Dict, List, Mapping, Sequence, Tuple

import numpy as np

if __package__:
    from . import generate_signed_cse_rtl as rtlgen
    from . import run_entropy_reuse_analysis as entropy
    from . import run_signed_cse as cse
else:
    import generate_signed_cse_rtl as rtlgen
    import run_entropy_reuse_analysis as entropy
    import run_signed_cse as cse


SBT_VERSION = "1.9.9"


def write_csv(path: Path, rows: Sequence[Mapping[str, object]]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    fieldnames: List[str] = []
    seen: set[str] = set()
    for row in rows:
        for key in row:
            if key not in seen:
                seen.add(key)
                fieldnames.append(key)
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(rows)


def write_json(path: Path, obj: object) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(obj, indent=2, ensure_ascii=False), encoding="utf-8")


def run_command(
    command: Sequence[str],
    cwd: Path,
    timeout: int,
    env: Mapping[str, str] | None = None,
) -> Tuple[int, str]:
    try:
        process = subprocess.run(
            list(command),
            cwd=str(cwd),
            text=True,
            stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT,
            timeout=timeout,
            env=None if env is None else dict(env),
        )
        return process.returncode, process.stdout
    except Exception as exc:
        return 999, repr(exc)


def scala_seq_int(values: Sequence[int]) -> str:
    return "Seq(" + ", ".join(str(int(value)) for value in values) + ")"


def scala_seq_bigint(values: Sequence[int]) -> str:
    return "Seq(" + ", ".join(f'BigInt("{int(value)}")' for value in values) + ")"


def scala_matrix(matrix: np.ndarray) -> str:
    rows = [f"    {scala_seq_int(row)}" for row in matrix.tolist()]
    return "Seq(\n" + ",\n".join(rows) + "\n  )"


def scala_nested_cases(rows: Sequence[Sequence[str]]) -> str:
    rendered = []
    for row in rows:
        rendered.append("    Seq(" + ", ".join(row) + ")")
    return "Seq(\n" + ",\n".join(rendered) + "\n  )"


def scala_vectors(vectors: Sequence[Tuple[str, np.ndarray]]) -> str:
    rows = []
    for name, vector in vectors:
        rows.append(f'    ("{name}", {scala_seq_int(vector.tolist())})')
    return "Seq(\n" + ",\n".join(rows) + "\n  )"


def pair_elaboration_data(
    w: np.ndarray,
    mapping: Mapping[str, object],
) -> Tuple[List[Dict[str, object]], List[List[Tuple[int, int]]], List[List[Tuple[int, int]]]]:
    expressions: List[Dict[str, object]] = []
    uses_by_row: List[List[Tuple[int, int]]] = [[] for _ in range(w.shape[0])]
    consumed = np.zeros_like(w, dtype=bool)
    for tile in mapping["tiles"]:
        row_start = int(tile["row_start"])
        row_end = int(tile["row_end"])
        for pair in tile["pairs"]:
            expr_id = len(expressions)
            base_col = int(pair["base_col"])
            target_col = int(pair["target_col"])
            expressions.append(
                {
                    "id": expr_id,
                    "col_i": base_col,
                    "col_j": target_col,
                    "op": "ADD" if pair["op"] == "COPY" else "SUB",
                }
            )
            for row in range(row_start, row_end):
                sign = int(w[row, base_col])
                if sign == 0:
                    continue
                uses_by_row[row].append((expr_id, sign))
                consumed[row, base_col] = True
                consumed[row, target_col] = True
    direct_by_row: List[List[Tuple[int, int]]] = []
    for row in range(w.shape[0]):
        direct_by_row.append(
            [
                (col, int(w[row, col]))
                for col in range(w.shape[1])
                if int(w[row, col]) != 0 and not bool(consumed[row, col])
            ]
        )
    return expressions, uses_by_row, direct_by_row


def cse_elaboration_data(
    w: np.ndarray,
    mapping: Mapping[str, object],
) -> Tuple[List[Dict[str, object]], List[List[Tuple[int, int]]], List[List[Tuple[int, int]]]]:
    expressions: List[Dict[str, object]] = []
    uses_by_row: List[List[Tuple[int, int]]] = [[] for _ in range(w.shape[0])]
    consumed = cse.cse_consumed_mask(w, mapping)
    for expression in mapping["expressions"]:
        expr_id = int(expression["id"])
        if expr_id != len(expressions):
            raise AssertionError("Signed CSE expression IDs must be dense and ordered")
        expressions.append(
            {
                "id": expr_id,
                "col_i": int(expression["col_i"]),
                "col_j": int(expression["col_j"]),
                "op": str(expression["op"]),
            }
        )
        for consumer in expression["consumers"]:
            uses_by_row[int(consumer["row"])].append(
                (expr_id, int(consumer["sign"]))
            )
    direct_by_row: List[List[Tuple[int, int]]] = []
    for row in range(w.shape[0]):
        direct_by_row.append(
            [
                (col, int(w[row, col]))
                for col in range(w.shape[1])
                if int(w[row, col]) != 0 and not bool(consumed[row, col])
            ]
        )
    return expressions, uses_by_row, direct_by_row


def render_exprs(expressions: Sequence[Mapping[str, object]]) -> str:
    values = [
        (
            f'FusedExpr({int(expr["id"])}, {int(expr["col_i"])}, '
            f'{int(expr["col_j"])}, "{expr["op"]}")'
        )
        for expr in expressions
    ]
    return "Seq(" + ", ".join(values) + ")"


def render_fused_uses(rows: Sequence[Sequence[Tuple[int, int]]]) -> str:
    return scala_nested_cases(
        [
            [f"FusedUse({int(expr_id)}, {int(sign)})" for expr_id, sign in row]
            for row in rows
        ]
    )


def render_direct_uses(rows: Sequence[Sequence[Tuple[int, int]]]) -> str:
    return scala_nested_cases(
        [
            [f"DirectUse({int(col)}, {int(sign)})" for col, sign in row]
            for row in rows
        ]
    )


def semantic_mapping(mapping: Mapping[str, object]) -> Dict[str, object]:
    result = dict(mapping)
    result.pop("mapping_sha256_16", None)
    result.pop("case", None)
    result.pop("weight_sha256_16", None)
    return result


def compare_tracked_mapping(
    path: Path,
    generated: Mapping[str, object],
) -> Tuple[str, str]:
    if not path.exists():
        return "PARTIAL", f"tracked mapping not found: {path}"
    tracked = json.loads(path.read_text(encoding="utf-8"))
    if semantic_mapping(tracked) != semantic_mapping(generated):
        return "FAIL", f"semantic mapping mismatch: {path}"
    return "PASS", str(path)


def generate_build_files(
    project: Path,
    chisel_version: str,
    scala_version: str,
) -> None:
    (project / "project").mkdir(parents=True, exist_ok=True)
    (project / "project" / "build.properties").write_text(
        f"sbt.version={SBT_VERSION}\n",
        encoding="utf-8",
    )
    (project / "build.sbt").write_text(
        textwrap.dedent(
            f"""\
            ThisBuild / scalaVersion := "{scala_version}"

            val chiselVersion = "{chisel_version}"

            lazy val root = (project in file("."))
              .settings(
                name := "bitnet-fixed-ternary-signed-cse",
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
        encoding="utf-8",
    )


def generate_verilator_wrapper(project: Path) -> Tuple[Dict[str, str], str]:
    tools = project / "tools"
    tools.mkdir(parents=True, exist_ok=True)
    real_verilator = shutil.which("verilator") or "/usr/local/bin/verilator"
    wrapper = tools / "verilator"
    wrapper.write_text(
        textwrap.dedent(
            f"""\
            #!/usr/bin/env bash
            set -e
            real="{real_verilator}"
            args=("-Wno-UNOPTFLAT")
            previous=""
            for arg in "$@"; do
              if [ "$previous" = "-j" ] && [ "$arg" = "0" ]; then
                args+=("1")
              else
                args+=("$arg")
              fi
              previous="$arg"
            done
            exec "$real" "${{args[@]}}"
            """
        ),
        encoding="utf-8",
    )
    wrapper.chmod(0o755)
    env = os.environ.copy()
    env["PATH"] = f"{tools}:{env.get('PATH', '')}"
    return env, str(wrapper)


def generate_scala_sources(
    project: Path,
    *,
    w: np.ndarray,
    pair_mapping: Mapping[str, object],
    cse_mapping: Mapping[str, object],
    vectors: Sequence[Tuple[str, np.ndarray]],
    artifact_stem: str,
    weight_hash: str,
    x_width: int,
    acc_width: int,
) -> None:
    main_dir = project / "src" / "main" / "scala" / "bitnet"
    test_dir = project / "src" / "test" / "scala" / "bitnet"
    main_dir.mkdir(parents=True, exist_ok=True)
    test_dir.mkdir(parents=True, exist_ok=True)

    pair_exprs, pair_uses, pair_direct = pair_elaboration_data(w, pair_mapping)
    cse_exprs, cse_uses, cse_direct = cse_elaboration_data(w, cse_mapping)
    direct_uses = [
        [
            (col, int(w[row, col]))
            for col in range(w.shape[1])
            if int(w[row, col]) != 0
        ]
        for row in range(w.shape[0])
    ]
    module_suffix = re.sub(r"[^0-9A-Za-z_]", "_", artifact_stem)

    (main_dir / "GeneratedCase.scala").write_text(
        textwrap.dedent(
            f"""\
            package bitnet

            final case class FusedExpr(id: Int, colI: Int, colJ: Int, op: String)
            final case class FusedUse(exprId: Int, sign: Int)
            final case class DirectUse(col: Int, sign: Int)

            object GeneratedCase {{
              val artifactStem: String = "{artifact_stem}"
              val weightSha256_16: String = "{weight_hash}"
              val pairMappingSha256_16: String = "{pair_mapping["mapping_sha256_16"]}"
              val cseMappingSha256_16: String = "{cse_mapping["mapping_sha256_16"]}"
              val xWidth: Int = {x_width}
              val accWidth: Int = {acc_width}
              val m: Int = {int(w.shape[0])}
              val n: Int = {int(w.shape[1])}

              val weights: Seq[Seq[Int]] = {scala_matrix(w)}

              val directUsesByRow: Seq[Seq[DirectUse]] =
                {render_direct_uses(direct_uses)}

              val copyNegExpressions: Seq[FusedExpr] =
                {render_exprs(pair_exprs)}
              val copyNegUsesByRow: Seq[Seq[FusedUse]] =
                {render_fused_uses(pair_uses)}
              val copyNegDirectByRow: Seq[Seq[DirectUse]] =
                {render_direct_uses(pair_direct)}

              val signedCseExpressions: Seq[FusedExpr] =
                {render_exprs(cse_exprs)}
              val signedCseUsesByRow: Seq[Seq[FusedUse]] =
                {render_fused_uses(cse_uses)}
              val signedCseDirectByRow: Seq[Seq[DirectUse]] =
                {render_direct_uses(cse_direct)}
            }}
            """
        ),
        encoding="utf-8",
    )

    (main_dir / "HardwiredTernary.scala").write_text(
        textwrap.dedent(
            f"""\
            package bitnet

            import chisel3._
            import chisel3.util.Cat

            object HardwireMath {{
              def signExtend(value: SInt): SInt =
                value.pad(GeneratedCase.accWidth).asSInt

              def negateWrap(value: SInt): SInt =
                ((~value.asUInt) +% 1.U(GeneratedCase.accWidth.W)).asSInt

              def signedTerm(value: SInt, sign: Int): SInt = sign match {{
                case 1  => signExtend(value)
                case -1 => negateWrap(signExtend(value))
                case other => throw new IllegalArgumentException(
                  s"term sign must be +/-1, got $other"
                )
              }}

              def addWrap(left: SInt, right: SInt): SInt =
                (left.asUInt +% right.asUInt).asSInt

              def balancedAdd(terms: Seq[SInt]): SInt = {{
                if (terms.isEmpty) {{
                  0.S(GeneratedCase.accWidth.W)
                }} else {{
                  def reduce(level: Seq[SInt]): SInt = {{
                    if (level.length == 1) level.head
                    else {{
                      val next = level.grouped(2).map {{
                        case Seq(left, right) => addWrap(left, right)
                        case Seq(left)        => left
                      }}.toSeq
                      reduce(next)
                    }}
                  }}
                  reduce(terms)
                }}
              }}

              def buildExpressions(x: Seq[SInt], defs: Seq[FusedExpr], prefix: String): Seq[SInt] =
                defs.map {{ expr =>
                  require(expr.id >= 0 && expr.id < defs.length, "invalid expression ID")
                  require(expr.colI >= 0 && expr.colI < GeneratedCase.n, "invalid colI")
                  require(expr.colJ >= 0 && expr.colJ < GeneratedCase.n, "invalid colJ")
                  val left = x(expr.colI).pad(GeneratedCase.xWidth + 1).asSInt
                  val right = x(expr.colJ).pad(GeneratedCase.xWidth + 1).asSInt
                  val value = expr.op match {{
                    case "ADD" => left +% right
                    case "SUB" => left -% right
                    case other => throw new IllegalArgumentException(
                      s"unsupported fused expression op: $other"
                    )
                  }}
                  value.suggestName(s"${{prefix}}_z_${{expr.id}}")
                }}
            }}

            abstract class HardwiredTernaryBase extends RawModule {{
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

              protected val x: Seq[SInt] = (0 until GeneratedCase.n).map {{ col =>
                i_x_flat(
                  (col + 1) * GeneratedCase.xWidth - 1,
                  col * GeneratedCase.xWidth
                ).asSInt.suggestName(s"x_$col")
              }}

              protected def directTerms(uses: Seq[DirectUse]): Seq[SInt] =
                uses.map {{ use =>
                  require(use.col >= 0 && use.col < GeneratedCase.n, "invalid direct column")
                  HardwireMath.signedTerm(x(use.col), use.sign)
                }}

              protected def fusedTerms(z: Seq[SInt], uses: Seq[FusedUse]): Seq[SInt] =
                uses.map {{ use =>
                  require(use.exprId >= 0 && use.exprId < z.length, "invalid fused expression ID")
                  HardwireMath.signedTerm(z(use.exprId), use.sign)
                }}

              protected def writeRows(rows: Seq[SInt]): Unit = {{
                require(rows.length == GeneratedCase.m, "row result count mismatch")
                o_y_flat := Cat(rows.reverse.map(_.asUInt))
              }}
            }}

            final class DirectHardwiredTernary extends HardwiredTernaryBase {{
              override def desiredName: String = "ChiselDirect_{module_suffix}"

              private val rowResults = GeneratedCase.directUsesByRow.zipWithIndex.map {{
                case (uses, row) =>
                  HardwireMath.balancedAdd(directTerms(uses)).suggestName(s"direct_y_$row")
              }}
              writeRows(rowResults)
            }}

            final class CopyNegHardwiredTernary extends HardwiredTernaryBase {{
              override def desiredName: String = "ChiselCopyNeg_{module_suffix}"

              private val z = HardwireMath.buildExpressions(
                x,
                GeneratedCase.copyNegExpressions,
                "copyneg"
              )
              private val rowResults = (0 until GeneratedCase.m).map {{ row =>
                val terms =
                  fusedTerms(z, GeneratedCase.copyNegUsesByRow(row)) ++
                  directTerms(GeneratedCase.copyNegDirectByRow(row))
                HardwireMath.balancedAdd(terms).suggestName(s"copyneg_y_$row")
              }}
              writeRows(rowResults)
            }}

            final class SignedCseHardwiredTernary extends HardwiredTernaryBase {{
              override def desiredName: String = "ChiselSignedCSE_{module_suffix}"

              private val z = HardwireMath.buildExpressions(
                x,
                GeneratedCase.signedCseExpressions,
                "signed_cse"
              )
              private val rowResults = (0 until GeneratedCase.m).map {{ row =>
                val terms =
                  fusedTerms(z, GeneratedCase.signedCseUsesByRow(row)) ++
                  directTerms(GeneratedCase.signedCseDirectByRow(row))
                HardwireMath.balancedAdd(terms).suggestName(s"signed_cse_y_$row")
              }}
              writeRows(rowResults)
            }}
            """
        ),
        encoding="utf-8",
    )

    (main_dir / "Emit.scala").write_text(
        textwrap.dedent(
            """\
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
            """
        ),
        encoding="utf-8",
    )

    expected_vectors = [
        w.astype(np.int64) @ vector.astype(np.int64) for _, vector in vectors
    ]
    expected_text = "Seq(\n" + ",\n".join(
        f"    {scala_seq_bigint(values.tolist())}" for values in expected_vectors
    ) + "\n  )"
    (test_dir / "HardwiredTernarySpec.scala").write_text(
        textwrap.dedent(
            f"""\
            package bitnet

            import chisel3._
            import chisel3.simulator.scalatest.ChiselSim
            import org.scalatest.flatspec.AnyFlatSpec
            import org.scalatest.matchers.should.Matchers

            object GeneratedVectors {{
              val inputs: Seq[(String, Seq[Int])] = {scala_vectors(vectors)}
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
                pack(values.map(BigInt(_)), GeneratedCase.xWidth)

              def outputBits(values: Seq[BigInt]): BigInt =
                pack(values, GeneratedCase.accWidth)
            }}

            final class HardwiredTernarySpec
                extends AnyFlatSpec
                with Matchers
                with ChiselSim {{

              behavior of "fixed-model ternary Chisel RTL"

              private def check(
                  dut: HardwiredTernaryBase,
                  method: String
              ): Unit = {{
                for ((((name, input), expected), index) <-
                    GeneratedVectors.inputs.zip(GeneratedVectors.expected).zipWithIndex) {{
                  withClue(s"$method vector=$index name=$name") {{
                    dut.i_x_flat.poke(GeneratedVectors.inputBits(input).U)
                    dut.o_y_flat.expect(GeneratedVectors.outputBits(expected).U)
                  }}
                }}
              }}

              it should "match the original weights in direct form" in {{
                simulateRaw(new DirectHardwiredTernary) {{ dut =>
                  check(dut, "direct")
                }}
              }}

              it should "match the original weights after COPYNEG fusion" in {{
                simulateRaw(new CopyNegHardwiredTernary) {{ dut =>
                  check(dut, "copyneg")
                }}
              }}

              it should "match the original weights after Signed CSE" in {{
                simulateRaw(new SignedCseHardwiredTernary) {{ dut =>
                  check(dut, "signed_cse")
                }}
              }}
            }}
            """
        ),
        encoding="utf-8",
    )


def static_rtl_scan(
    rtl_dir: Path,
    expected_modules: Sequence[str],
) -> Tuple[str, str, List[str]]:
    rtl_files = sorted(rtl_dir.glob("*.sv"))
    if not rtl_files:
        return "FAIL", "no emitted SystemVerilog files", []
    combined = "\n".join(
        path.read_text(encoding="utf-8", errors="ignore") for path in rtl_files
    )
    issues = []
    banned = {
        "initial block": r"\binitial\b",
        "file I/O": r"\$f(?:open|read|write|display|scanf)",
        "readmem": r"\$readmem",
        "simulation stop": r"\$(?:fatal|finish|stop)\b",
    }
    for label, pattern in banned.items():
        if re.search(pattern, combined):
            issues.append(label)
    for module in expected_modules:
        if not re.search(rf"\bmodule\s+{re.escape(module)}\b", combined):
            issues.append(f"missing module {module}")
    if "i_x_flat" not in combined or "o_y_flat" not in combined:
        issues.append("flat-port contract missing")
    status = "PASS" if not issues else "FAIL"
    details = (
        f"{len(rtl_files)} RTL files; no banned production constructs"
        if not issues
        else "; ".join(issues)
    )
    return status, details, [str(path) for path in rtl_files]


def normalize_emitted_rtl_files(rtl_files: Sequence[str | Path]) -> int:
    """Remove trailing blank lines from generated RTL without hand-editing it."""

    changed = 0
    for rtl_file in rtl_files:
        path = Path(rtl_file)
        text = path.read_text(encoding="utf-8")
        lines = text.splitlines()
        while lines and not lines[-1].strip():
            lines.pop()
        normalized = "\n".join(lines) + ("\n" if lines else "")
        if normalized != text:
            with path.open("w", encoding="utf-8", newline="\n") as handle:
                handle.write(normalized)
            changed += 1
    return changed


def reproducible_sbt_details(
    command: Sequence[str],
    code: int,
    chisel_version: str,
    scala_version: str,
    detail_suffix: str = "",
) -> str:
    """Record a replayable command without citing repository-ignored logs."""

    rendered = " ".join(
        f'"{argument}"' if any(char.isspace() for char in argument) else argument
        for argument in command
    )
    return (
        f"exit={code}; command={rendered}; sbt={SBT_VERSION}; "
        f"scala={scala_version}; chisel={chisel_version}; "
        f"raw_log=local-only (*.log ignored){detail_suffix}"
    )


def write_emitted_rtl_filelist(
    rtl_dir: Path,
    rtl_files: Sequence[str | Path],
) -> Path:
    """Replace CIRCT's last-emission filelist with the complete module set."""

    names = sorted(Path(path).name for path in rtl_files)
    if not names:
        raise ValueError("cannot write an empty emitted RTL filelist")
    filelist = rtl_dir / "filelist.f"
    filelist.write_text("\n".join(names) + "\n", encoding="utf-8")
    return filelist


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--repo-root",
        type=Path,
        default=Path(__file__).resolve().parents[1],
    )
    parser.add_argument("--model-roots", nargs="+", required=True)
    parser.add_argument(
        "--crop-manifest",
        type=Path,
        default=Path("results/representative_crops.csv"),
    )
    parser.add_argument("--layer-crop", nargs="+", default=["0:crop00", "20:crop01"])
    parser.add_argument(
        "--projections",
        nargs="+",
        choices=entropy.PROJECTIONS,
        default=list(entropy.PROJECTIONS),
    )
    parser.add_argument("--case-index", type=int, default=0)
    parser.add_argument("--tile-m", type=int, default=16)
    parser.add_argument("--hardware-rows", type=int, default=16)
    parser.add_argument("--hardware-cols", type=int, default=64)
    parser.add_argument("--x-width", type=int, default=8)
    parser.add_argument("--acc-width", type=int, default=32)
    parser.add_argument("--max-fanout", type=int, default=16)
    parser.add_argument("--max-column-distance", type=int, default=64)
    parser.add_argument("--min-cse-usage", type=int, default=2)
    parser.add_argument("--seed", type=int, default=20260716)
    parser.add_argument("--chisel-version", default="7.11.0")
    parser.add_argument("--scala-version", default="2.13.18")
    parser.add_argument("--run-sbt", action="store_true")
    args = parser.parse_args()

    repo_root = args.repo_root.resolve()
    project = repo_root / "chisel_signed_cse"
    project.mkdir(parents=True, exist_ok=True)
    (project / "results").mkdir(parents=True, exist_ok=True)
    (project / "reports").mkdir(parents=True, exist_ok=True)

    manifest_path = args.crop_manifest
    if not manifest_path.is_absolute():
        manifest_path = repo_root / manifest_path
    layer_crop_specs = rtlgen.parse_layer_crop_specs(args.layer_crop)
    crops = rtlgen.select_crops(
        manifest_path,
        layer_crop_specs,
        args.projections,
        args.hardware_rows,
        args.hardware_cols,
    )
    if args.case_index < 0 or args.case_index >= len(crops):
        raise ValueError(
            f"case-index {args.case_index} outside selected crop range 0:{len(crops)}"
        )
    crop = crops[args.case_index]
    refs = entropy.discover_tensors(
        args.model_roots,
        list(layer_crop_specs),
        args.projections,
    )
    refs_by_key = {ref.key: ref for ref in refs}
    ref = refs_by_key.get(crop.tensor_key)
    if ref is None:
        raise RuntimeError(f"selected tensor not found: {crop.tensor_key}")
    full_weight, _, ternary_rule = entropy.load_tensor(ref)
    w = np.ascontiguousarray(
        full_weight[crop.row_start : crop.row_end, crop.col_start : crop.col_end],
        dtype=np.int8,
    )
    if not set(np.unique(w).tolist()).issubset({-1, 0, 1}):
        raise AssertionError("canonical crop is not ternary")
    weight_hash = entropy.matrix_sha256_16(w)
    artifact_stem = rtlgen.artifact_stem(
        args.case_index,
        crop.layer_index,
        crop.projection,
        args.tile_m,
        weight_hash,
    )
    cost = cse.CostConfig(
        x_width=args.x_width,
        acc_width=args.acc_width,
        max_fanout=args.max_fanout,
        max_column_distance=args.max_column_distance,
        min_cse_usage=args.min_cse_usage,
    )
    pair_mapping = cse.cost_aware_copyneg_mapping(w, args.tile_m, cost)
    cse_mapping = cse.signed_cse_mapping(w, args.tile_m, cost)
    pair_mapping["weight_sha256_16"] = weight_hash
    pair_mapping["mapping_sha256_16"] = cse.mapping_hash(pair_mapping)
    cse_mapping["weight_sha256_16"] = weight_hash
    cse_mapping["mapping_sha256_16"] = cse.mapping_hash(cse_mapping)

    pair_recon = cse.reconstruct_pair(w, pair_mapping)
    cse_recon = cse.reconstruct_cse(w, cse_mapping)
    reconstruction_pass = bool(
        np.array_equal(pair_recon, w) and np.array_equal(cse_recon, w)
    )
    if not reconstruction_pass:
        raise AssertionError("generated mapping does not reconstruct the source weight")

    vectors = rtlgen.rtl_vectors(
        w.shape[1],
        entropy.stable_seed(args.seed, crop.case_id, args.tile_m),
    )
    for _, vector in vectors:
        expected = w.astype(np.int64) @ vector.astype(np.int64)
        if not np.array_equal(cse.eval_pair(w, pair_mapping, vector), expected):
            raise AssertionError("COPYNEG Python reference mismatch")
        if not np.array_equal(cse.eval_cse(w, cse_mapping, vector), expected):
            raise AssertionError("Signed CSE Python reference mismatch")

    mapping_root = repo_root / "mapping" / "rtl"
    pair_tracked = (
        mapping_root / f"{artifact_stem}_copyneg_mapping.json"
    )
    cse_tracked = (
        mapping_root / f"{artifact_stem}_signed_cse_mapping.json"
    )
    pair_map_status, pair_map_details = compare_tracked_mapping(
        pair_tracked,
        pair_mapping,
    )
    cse_map_status, cse_map_details = compare_tracked_mapping(
        cse_tracked,
        cse_mapping,
    )
    if pair_map_status == "PASS":
        pair_map_details = entropy.public_path(pair_tracked, repo_root)
    if cse_map_status == "PASS":
        cse_map_details = entropy.public_path(cse_tracked, repo_root)

    generate_build_files(project, args.chisel_version, args.scala_version)
    generate_scala_sources(
        project,
        w=w,
        pair_mapping=pair_mapping,
        cse_mapping=cse_mapping,
        vectors=vectors,
        artifact_stem=artifact_stem,
        weight_hash=weight_hash,
        x_width=args.x_width,
        acc_width=args.acc_width,
    )
    sbt_env, verilator_wrapper = generate_verilator_wrapper(project)

    module_suffix = re.sub(r"[^0-9A-Za-z_]", "_", artifact_stem)
    expected_modules = [
        f"ChiselDirect_{module_suffix}",
        f"ChiselCopyNeg_{module_suffix}",
        f"ChiselSignedCSE_{module_suffix}",
    ]
    standalone_tb_name = f"tb_ChiselUnified_{module_suffix}"
    standalone_tb_path = (
        project / "generated" / "sim" / f"{standalone_tb_name}.sv"
    )
    standalone_tb_path.parent.mkdir(parents=True, exist_ok=True)
    standalone_tb_path.write_text(
        rtlgen.generate_testbench(
            standalone_tb_name,
            expected_modules[0],
            expected_modules[1],
            expected_modules[2],
            w,
            vectors,
            args.x_width,
            args.acc_width,
        ),
        encoding="utf-8",
    )
    status_rows: List[Dict[str, object]] = [
        {
            "step": "weight_and_python_equivalence",
            "status": "PASS",
            "details": (
                f"weight={weight_hash}; vectors={len(vectors)}; "
                f"pair_expr={sum(len(tile['pairs']) for tile in pair_mapping['tiles'])}; "
                f"cse_expr={len(cse_mapping['expressions'])}"
            ),
        },
        {
            "step": "tracked_copyneg_mapping_match",
            "status": pair_map_status,
            "details": pair_map_details,
        },
        {
            "step": "tracked_signed_cse_mapping_match",
            "status": cse_map_status,
            "details": cse_map_details,
        },
        {
            "step": "generate_chisel_project",
            "status": "PASS",
            "details": entropy.public_path(project, repo_root),
        },
        {
            "step": "generate_standalone_systemverilog_tb",
            "status": "PASS",
            "details": str(standalone_tb_path.relative_to(repo_root)),
        },
    ]

    if args.run_sbt:
        compile_ok = True
        for step, command, timeout in (
            ("sbt_compile", ["sbt", "-batch", "compile"], 1200),
            ("sbt_test", ["sbt", "-batch", "test"], 1800),
            (
                "sbt_emit",
                ["sbt", "-batch", "runMain bitnet.EmitAll"],
                1800,
            ),
        ):
            if not compile_ok:
                status_rows.append(
                    {
                        "step": step,
                        "status": "SKIPPED",
                        "details": "earlier compile/test failure",
                    }
                )
                continue
            code, output = run_command(
                command,
                project,
                timeout=timeout,
                env=sbt_env,
            )
            log_path = project / "results" / f"{step}.log"
            log_path.write_text(output, encoding="utf-8")
            legacy_verilator = (
                step == "sbt_test"
                and code != 0
                and "VerilatedContext" in output
                and "eventsPending" in output
            )
            status = (
                "PASS"
                if code == 0
                else "PARTIAL"
                if legacy_verilator
                else "FAIL"
            )
            detail_suffix = (
                "; ChiselSim requires a newer Verilator than installed 4.x; "
                "standalone VCS validation is required"
                if legacy_verilator
                else ""
            )
            status_rows.append(
                {
                    "step": step,
                    "status": status,
                    "details": reproducible_sbt_details(
                        command,
                        code,
                        args.chisel_version,
                        args.scala_version,
                        detail_suffix,
                    ),
                }
            )
            if code != 0 and step == "sbt_compile":
                compile_ok = False
    else:
        for step in ("sbt_compile", "sbt_test", "sbt_emit"):
            status_rows.append(
                {
                    "step": step,
                    "status": "SKIPPED",
                    "details": "run with --run-sbt",
                }
            )

    rtl_dir = project / "generated" / "rtl"
    normalized_rtl_count = 0
    if args.run_sbt:
        normalized_rtl_count = normalize_emitted_rtl_files(
            sorted(rtl_dir.glob("*.sv"))
        )
    rtl_status, rtl_details, rtl_files = static_rtl_scan(
        rtl_dir,
        expected_modules,
    )
    rtl_filelist: Path | None = None
    if args.run_sbt and rtl_status == "PASS":
        rtl_filelist = write_emitted_rtl_filelist(
            rtl_dir,
            rtl_files,
        )
        rtl_details += (
            f"; normalized_rtl_files={normalized_rtl_count}; "
            f"complete filelist={rtl_filelist.relative_to(repo_root)}"
        )
    status_rows.append(
        {
            "step": "emitted_rtl_static_scan",
            "status": rtl_status if args.run_sbt else "SKIPPED",
            "details": rtl_details if args.run_sbt else "RTL emission not requested",
        }
    )
    write_csv(project / "results" / "chisel_flow_status.csv", status_rows)
    write_json(
        project / "results" / "chisel_case_metadata.json",
        {
            "generated_at": time.strftime("%Y-%m-%d %H:%M:%S"),
            "model_id": crop.model_id,
            "tensor_key": crop.tensor_key,
            "ternary_rule": ternary_rule,
            "case_index": args.case_index,
            "case_id": crop.case_id,
            "artifact_stem": artifact_stem,
            "shape": [int(w.shape[0]), int(w.shape[1])],
            "source_rows": [crop.row_start, crop.row_end],
            "source_cols": [crop.col_start, crop.col_end],
            "weight_sha256_16": weight_hash,
            "tile_m": args.tile_m,
            "x_width": args.x_width,
            "acc_width": args.acc_width,
            "pair_mapping_sha256_16": pair_mapping["mapping_sha256_16"],
            "cse_mapping_sha256_16": cse_mapping["mapping_sha256_16"],
            "copyneg_expression_count": sum(
                len(tile["pairs"]) for tile in pair_mapping["tiles"]
            ),
            "signed_cse_expression_count": len(cse_mapping["expressions"]),
            "test_vector_count": len(vectors),
            "chisel_version": args.chisel_version,
            "scala_version": args.scala_version,
            "verilator_wrapper": entropy.public_path(verilator_wrapper, repo_root),
            "expected_modules": expected_modules,
            "emitted_rtl_files": [
                entropy.public_path(path, repo_root) for path in rtl_files
            ],
            "emitted_rtl_filelist": (
                entropy.public_path(rtl_filelist, repo_root)
                if rtl_filelist is not None
                else ""
            ),
        },
    )
    write_json(project / "results" / "copyneg_mapping.json", pair_mapping)
    write_json(project / "results" / "signed_cse_mapping.json", cse_mapping)

    if any(row["status"] == "FAIL" for row in status_rows):
        overall = "FAIL"
    elif any(row["status"] == "PARTIAL" for row in status_rows):
        overall = "PARTIAL"
    else:
        overall = "PASS"
    status_lines = "\n".join(
        f"- {row['step']}: **{row['status']}** - {row['details']}"
        for row in status_rows
    )
    (project / "README.md").write_text(
        textwrap.dedent(
            f"""\
            # Chisel Fixed-Model Ternary Signed CSE

            This generated Chisel 7 project is the canonical implementation of
            `{artifact_stem}` (`{w.shape[0]}x{w.shape[1]}`, weight hash
            `{weight_hash}`).

            Production modules:

            - `{expected_modules[0]}`
            - `{expected_modules[1]}`
            - `{expected_modules[2]}`

            Run:

            ```bash
            sbt -batch test
            sbt -batch "runMain bitnet.EmitAll"
            ```

            The weights and mappings are Scala elaboration-time constants. The
            emitted SystemVerilog is a combinational arithmetic topology and
            does not implement runtime weight SRAM/ROM.
            """
        ),
        encoding="utf-8",
    )
    report = textwrap.dedent(
        f"""\
        # Chisel Signed CSE Flow Report

        ## Summary

        - Overall: **{overall}**
        - Canonical case: `{artifact_stem}`
        - Shape: `{w.shape[0]}x{w.shape[1]}`
        - Weight SHA256-16: `{weight_hash}`
        - COPYNEG expressions: `{sum(len(tile["pairs"]) for tile in pair_mapping["tiles"])}`
        - Signed CSE expressions: `{len(cse_mapping["expressions"])}`
        - Test vectors: `{len(vectors)}`
        - Chisel / Scala: `{args.chisel_version}` / `{args.scala_version}`
        - Standalone testbench: `{standalone_tb_path.relative_to(repo_root)}`

        ## Checks

        """
    )
    report += status_lines
    report += textwrap.dedent(
        f"""\

        ## Hardware Contract

        - Purely combinational `RawModule`; no clock or reset.
        - Flat unsigned bit-pack ports; each input lane is interpreted as
          signed two's-complement `XW={args.x_width}`.
        - Each output lane is signed two's-complement `ACCW={args.acc_width}`
          with explicit modular wrap semantics.
        - `+1` emits a sign-extended activation term.
        - `-1` emits explicit two's-complement negation.
        - `0` emits no term.
        - COPYNEG and Signed CSE pre-add/sub nodes use `XW+1` bits.
        - Row reductions are balanced combinational adder trees.

        ## Claim Boundary

        Passing this flow establishes bit-exact elaboration and synthesizable
        RTL generation for the selected fixed-model crop. It does not by
        itself establish area, power, timing, or PPA improvement.
        """
    )
    (project / "reports" / "chisel_signed_cse_report.md").write_text(
        report,
        encoding="utf-8",
    )
    print(f"CHISEL_PROJECT={project}")
    print(f"CHISEL_ARTIFACT={artifact_stem}")
    print(f"CHISEL_WEIGHT_SHA256_16={weight_hash}")
    print(f"CHISEL_OVERALL={overall}")
    return 0 if overall in {"PASS", "PARTIAL"} else 1


if __name__ == "__main__":
    raise SystemExit(main())
