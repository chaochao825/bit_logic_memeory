#!/usr/bin/env python3
"""Generate a Chisel implementation of the fixed hardwired ternary crop.

The generated Chisel project intentionally mirrors the already-audited
SystemVerilog hardwire crop: q_proj rows 0:16, 64 selected columns, one COPY
pair and one NEG pair. Chisel uses Scala-time constants only; no hardware
weight ROM/SRAM is emitted by the module body.
"""

from __future__ import annotations

import argparse
import csv
import hashlib
import json
import os
import shutil
import subprocess
import textwrap
import time
from pathlib import Path
from typing import Dict, List, Sequence, Tuple

import numpy as np

if __package__:
    from . import run_minimal_pair_fusion as base
else:
    import run_minimal_pair_fusion as base


def run_cmd(cmd: Sequence[str], cwd: Path, timeout: int = 600, env: Dict[str, str] | None = None) -> Tuple[int, str]:
    try:
        proc = subprocess.run(list(cmd), cwd=str(cwd), text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=timeout, env=env)
        return proc.returncode, proc.stdout
    except Exception as exc:
        return 999, repr(exc)


def write_csv(path: Path, rows: Sequence[Dict[str, object]]) -> None:
    if not rows:
        path.write_text("", encoding="utf-8")
        return
    keys: List[str] = []
    for row in rows:
        for key in row:
            if key not in keys:
                keys.append(key)
    with path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=keys)
        writer.writeheader()
        writer.writerows(rows)


def write_json(path: Path, obj: object) -> None:
    path.write_text(json.dumps(obj, indent=2, ensure_ascii=False), encoding="utf-8")


def weight_hash(w: np.ndarray) -> str:
    return hashlib.sha256(w.astype(np.int8, copy=False).tobytes()).hexdigest()


def scala_seq_int(values: Sequence[int]) -> str:
    return "Seq(" + ", ".join(str(int(v)) for v in values) + ")"


def scala_matrix(rows: np.ndarray) -> str:
    row_text = []
    for row in rows.tolist():
        row_text.append("    " + scala_seq_int(row))
    return "Seq(\n" + ",\n".join(row_text) + "\n  )"


def test_vectors(n: int, limit_random: int = 12) -> List[Tuple[str, np.ndarray]]:
    vectors = base.test_vectors(n, seed=20260517)
    rng = np.random.default_rng(20260517)
    for i in range(limit_random):
        vectors.append((f"random_int8_extra_{i}", rng.integers(-128, 128, size=n, dtype=np.int64)))
    return vectors


def scala_test_vectors(vectors: Sequence[Tuple[str, np.ndarray]]) -> str:
    parts = []
    for name, vec in vectors:
        safe_name = name.replace("-", "_")
        parts.append(f'    ("{safe_name}", {scala_seq_int(vec.tolist())})')
    return "Seq(\n" + ",\n".join(parts) + "\n  )"


def generate_build_sbt(project: Path, chisel_version: str, scala_version: str) -> None:
    project.joinpath("project").mkdir(parents=True, exist_ok=True)
    project.joinpath("project", "build.properties").write_text("sbt.version=1.9.9\n", encoding="utf-8")
    project.joinpath("build.sbt").write_text(
        f"""ThisBuild / scalaVersion := "{scala_version}"

val chiselVersion = "{chisel_version}"

lazy val root = (project in file("."))
  .settings(
    name := "dlg-cim-chisel-hardwire",
    libraryDependencies ++= Seq(
      "org.chipsalliance" %% "chisel" % chiselVersion,
      "org.scalatest" %% "scalatest" % "3.2.19" % Test
    ),
    addCompilerPlugin(
      "org.chipsalliance" % "chisel-plugin" % chiselVersion cross CrossVersion.full
    ),
    Test / parallelExecution := false
  )
""",
        encoding="utf-8",
    )


def generate_verilator_wrapper(project: Path) -> Tuple[Dict[str, str], str]:
    """Scope a compatibility wrapper to this project for old Verilator only."""
    tools = project / "tools"
    tools.mkdir(parents=True, exist_ok=True)
    real_verilator = shutil.which("verilator") or "/usr/local/bin/verilator"
    wrapper = tools / "verilator"
    wrapper.write_text(
        f"""#!/usr/bin/env bash
set -e
real="{real_verilator}"
args=("-Wno-UNOPTFLAT")
prev=""
for arg in "$@"; do
  if [ "$prev" = "-j" ] && [ "$arg" = "0" ]; then
    args+=("1")
  else
    args+=("$arg")
  fi
  prev="$arg"
done
exec "$real" "${{args[@]}}"
""",
        encoding="utf-8",
    )
    wrapper.chmod(0o755)
    env = os.environ.copy()
    env["PATH"] = f"{tools}:{env.get('PATH', '')}"
    return env, str(wrapper)


def generate_chisel_sources(project: Path, w: np.ndarray, mapping: Dict[str, object], vectors: Sequence[Tuple[str, np.ndarray]], weight_sha: str, xw: int, accw: int) -> None:
    main_dir = project / "src" / "main" / "scala" / "dlgcim"
    test_dir = project / "src" / "test" / "scala" / "dlgcim"
    main_dir.mkdir(parents=True, exist_ok=True)
    test_dir.mkdir(parents=True, exist_ok=True)

    tile = mapping["tiles"][0]
    pairs = [(int(p["base_col"]), int(p["target_col"]), str(p["op"])) for p in tile["pairs"]]
    unmatched = [int(c) for c in tile["unmatched_cols"]]
    pair_text = "Seq(" + ", ".join(f'PairMap({b}, {t}, "{op}")' for b, t, op in pairs) + ")"

    main_dir.joinpath("HardwiredTernary.scala").write_text(
        f"""package dlgcim

import chisel3._
import chisel3.util.Cat
import circt.stage.ChiselStage

final case class PairMap(baseCol: Int, targetCol: Int, op: String)

object GeneratedHardwireData {{
  val xWidth: Int = {xw}
  val accWidth: Int = {accw}
  val m: Int = {int(w.shape[0])}
  val n: Int = {int(w.shape[1])}
  val weightSha256: String = "{weight_sha}"
  val sourceRows: (Int, Int) = ({int(mapping["source_row_start"])}, {int(mapping["source_row_end"])})
  val sourceCols: Seq[Int] = {scala_seq_int(mapping["source_cols"])}
  val weights: Seq[Seq[Int]] = {scala_matrix(w)}
  val pairs: Seq[PairMap] = {pair_text}
  val unmatchedCols: Seq[Int] = {scala_seq_int(unmatched)}
}}

object HardwireMath {{
  def sx(v: SInt, accWidth: Int): SInt = v.pad(accWidth).asSInt

  def negAcc(v: SInt, accWidth: Int): SInt = {{
    ((~v.asUInt) + 1.U(accWidth.W))(accWidth - 1, 0).asSInt
  }}

  def addWrap(a: SInt, b: SInt, accWidth: Int): SInt = {{
    (a.asUInt +& b.asUInt)(accWidth - 1, 0).asSInt
  }}

  def addTree(terms: Seq[SInt], accWidth: Int): SInt = {{
    require(accWidth > 0, "accWidth must be positive")
    if (terms.isEmpty) {{
      0.S(accWidth.W)
    }} else {{
      def loop(level: Seq[SInt]): SInt = {{
        if (level.length == 1) level.head
        else {{
          val next = level.grouped(2).map {{
            case Seq(a, b) => addWrap(a, b, accWidth)
            case Seq(a)    => a
          }}.toSeq
          loop(next)
        }}
      }}
      loop(terms)
    }}
  }}
}}

abstract class HardwiredTernaryBase extends RawModule {{
  require(GeneratedHardwireData.xWidth > 0, "xWidth must be positive")
  require(GeneratedHardwireData.accWidth > GeneratedHardwireData.xWidth + 1, "accWidth must cover input and fused-pair widths")
  require(GeneratedHardwireData.weights.length == GeneratedHardwireData.m, "weight row count mismatch")
  require(GeneratedHardwireData.weights.forall(_.length == GeneratedHardwireData.n), "weight column count mismatch")

  val i_x_flat = IO(Input(UInt((GeneratedHardwireData.n * GeneratedHardwireData.xWidth).W)))
  val o_y_flat = IO(Output(UInt((GeneratedHardwireData.m * GeneratedHardwireData.accWidth).W)))

  protected val x: Seq[SInt] = (0 until GeneratedHardwireData.n).map {{ col =>
    i_x_flat((col + 1) * GeneratedHardwireData.xWidth - 1, col * GeneratedHardwireData.xWidth).asSInt
  }}

  protected def writeRows(rows: Seq[SInt]): Unit = {{
    require(rows.length == GeneratedHardwireData.m, "row result count mismatch")
    o_y_flat := Cat(rows.reverse.map(_.asUInt))
  }}
}}

class DirectHardwiredTernary extends HardwiredTernaryBase {{
  override def desiredName: String = "ChiselDirectHardwiredTernary_q_proj_r0_16_n64"

  private val rowResults = (0 until GeneratedHardwireData.m).map {{ row =>
    val terms = GeneratedHardwireData.weights(row).zipWithIndex.collect {{
      case (1, col)  => HardwireMath.sx(x(col), GeneratedHardwireData.accWidth)
      case (-1, col) => HardwireMath.negAcc(HardwireMath.sx(x(col), GeneratedHardwireData.accWidth), GeneratedHardwireData.accWidth)
    }}
    HardwireMath.addTree(terms, GeneratedHardwireData.accWidth)
  }}
  writeRows(rowResults)
}}

class PairFusedHardwiredTernary extends HardwiredTernaryBase {{
  override def desiredName: String = "ChiselPairFusedHardwiredTernary_q_proj_r0_16_n64"

  private val z: Seq[SInt] = GeneratedHardwireData.pairs.map {{ pair =>
    val a = x(pair.baseCol).pad(GeneratedHardwireData.xWidth + 1).asSInt
    val b = x(pair.targetCol).pad(GeneratedHardwireData.xWidth + 1).asSInt
    pair.op match {{
      case "COPY" => (a + b).asSInt
      case "NEG"  => (a - b).asSInt
      case other  => throw new IllegalArgumentException(s"unsupported pair op: $other")
    }}
  }}

  private val rowResults = (0 until GeneratedHardwireData.m).map {{ row =>
    val pairTerms = GeneratedHardwireData.pairs.zipWithIndex.flatMap {{ case (pair, idx) =>
      GeneratedHardwireData.weights(row)(pair.baseCol) match {{
        case 1  => Some(HardwireMath.sx(z(idx), GeneratedHardwireData.accWidth))
        case -1 => Some(HardwireMath.negAcc(HardwireMath.sx(z(idx), GeneratedHardwireData.accWidth), GeneratedHardwireData.accWidth))
        case 0  => None
        case v  => throw new IllegalArgumentException(s"non-ternary pair weight: $v")
      }}
    }}
    val unmatchedTerms = GeneratedHardwireData.unmatchedCols.flatMap {{ col =>
      GeneratedHardwireData.weights(row)(col) match {{
        case 1  => Some(HardwireMath.sx(x(col), GeneratedHardwireData.accWidth))
        case -1 => Some(HardwireMath.negAcc(HardwireMath.sx(x(col), GeneratedHardwireData.accWidth), GeneratedHardwireData.accWidth))
        case 0  => None
        case v  => throw new IllegalArgumentException(s"non-ternary unmatched weight: $v")
      }}
    }}
    HardwireMath.addTree(pairTerms ++ unmatchedTerms, GeneratedHardwireData.accWidth)
  }}
  writeRows(rowResults)
}}

object EmitHardwiredTernary extends App {{
  ChiselStage.emitSystemVerilogFile(
    new DirectHardwiredTernary,
    args = Array("--target-dir", "generated/rtl", "--split-verilog"),
    firtoolOpts = Array("-disable-all-randomization", "-strip-debug-info")
  )
  ChiselStage.emitSystemVerilogFile(
    new PairFusedHardwiredTernary,
    args = Array("--target-dir", "generated/rtl", "--split-verilog"),
    firtoolOpts = Array("-disable-all-randomization", "-strip-debug-info")
  )
}}
""",
        encoding="utf-8",
    )

    test_dir.joinpath("HardwiredTernarySpec.scala").write_text(
        f"""package dlgcim

import chisel3._
import chisel3.simulator.scalatest.ChiselSim
import org.scalatest.flatspec.AnyFlatSpec
import org.scalatest.matchers.should.Matchers

object GeneratedHardwireTestVectors {{
  val vectors: Seq[(String, Seq[Int])] = {scala_test_vectors(vectors)}

  def twos(value: BigInt, width: Int): BigInt = {{
    val mod = BigInt(1) << width
    val masked = if (value < 0) mod + value else value
    masked & (mod - 1)
  }}

  def pack(values: Seq[BigInt], width: Int): BigInt = {{
    values.zipWithIndex.foldLeft(BigInt(0)) {{ case (acc, (value, idx)) =>
      acc | (twos(value, width) << (idx * width))
    }}
  }}

  def expected(x: Seq[Int]): Seq[BigInt] = {{
    GeneratedHardwireData.weights.map {{ row =>
      row.zip(x).map {{ case (w, xv) => BigInt(w) * BigInt(xv) }}.sum
    }}
  }}

  def inputBits(x: Seq[Int]): BigInt =
    pack(x.map(BigInt(_)), GeneratedHardwireData.xWidth)

  def outputBits(y: Seq[BigInt]): BigInt =
    pack(y, GeneratedHardwireData.accWidth)
}}

class HardwiredTernarySpec extends AnyFlatSpec with Matchers with ChiselSim {{
  behavior of "Chisel hardwired ternary BitNet crop"

  it should "match the Python reference for direct hardwired RTL" in {{
    simulateRaw(new DirectHardwiredTernary) {{ dut =>
      for ((name, x) <- GeneratedHardwireTestVectors.vectors) {{
        withClue(name) {{
          dut.i_x_flat.poke(GeneratedHardwireTestVectors.inputBits(x).U)
          dut.o_y_flat.expect(GeneratedHardwireTestVectors.outputBits(GeneratedHardwireTestVectors.expected(x)).U)
        }}
      }}
    }}
  }}

  it should "match the Python reference for pair-fused hardwired RTL" in {{
    simulateRaw(new PairFusedHardwiredTernary) {{ dut =>
      for ((name, x) <- GeneratedHardwireTestVectors.vectors) {{
        withClue(name) {{
          dut.i_x_flat.poke(GeneratedHardwireTestVectors.inputBits(x).U)
          dut.o_y_flat.expect(GeneratedHardwireTestVectors.outputBits(GeneratedHardwireTestVectors.expected(x)).U)
        }}
      }}
    }}
  }}
}}
""",
        encoding="utf-8",
    )


def generate_project_readme(project: Path, root: Path, weight_sha: str) -> None:
    project.joinpath("README.md").write_text(
        f"""# DLG-CIM Chisel Hardwired Ternary

This is a generated Chisel implementation of the audited DLG-CIM hardwired ternary crop.

- Source root: `{root}`
- Weight hash: `{weight_sha}`
- Design modules:
  - `DirectHardwiredTernary`
  - `PairFusedHardwiredTernary`
- Basic verification: `sbt test`
- RTL emission: `sbt "runMain dlgcim.EmitHardwiredTernary"`

The Chisel source uses Scala-time constants to elaborate direct wires, explicit two's-complement negation (`~x + 1`), zero-term elimination, and pair-fused activation preadd/sub paths. It should not infer runtime weight ROM/SRAM.
""",
        encoding="utf-8",
    )


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--root", default=str(Path(__file__).resolve().parents[1]))
    parser.add_argument("--model-roots", nargs="+", required=True)
    parser.add_argument("--layer", default="q_proj")
    parser.add_argument("--tile-m", type=int, default=16)
    parser.add_argument("--n-limit", type=int, default=64)
    parser.add_argument("--x-width", type=int, default=8)
    parser.add_argument("--acc-width", type=int, default=32)
    parser.add_argument("--chisel-version", default="7.11.0")
    parser.add_argument("--scala-version", default="2.13.18")
    parser.add_argument("--run-sbt", action="store_true")
    args = parser.parse_args()

    root = Path(args.root).resolve()
    dirs = base.ensure_dirs(root)
    project = root / "chisel_hardwire"
    project.mkdir(parents=True, exist_ok=True)
    for sub in ["reports", "results", "generated"]:
        (project / sub).mkdir(parents=True, exist_ok=True)

    layers = base.select_layers(args.model_roots, max_layers=6)
    layer = next((item for item in layers if item.name == args.layer), layers[0] if layers else base.fallback_layer())
    w, scale, ternary_rule = base.load_layer(layer)
    mapping_by_tile: Dict[int, Dict[str, object]] = {}
    for tile_m in [args.tile_m, 8, 16, 32, 64, 128]:
        if tile_m not in mapping_by_tile:
            mapping_by_tile[tile_m], _stats = base.build_tile_mapping(w, layer, tile_m)
    rtl_case = base.choose_pair_exercising_rtl_crop(w, layer, mapping_by_tile, args.tile_m, args.n_limit)
    if rtl_case is None:
        raise RuntimeError("No exact COPY/NEG pair found for Chisel hardwire crop")

    w_sub = rtl_case["w_sub"]
    mapping = rtl_case["mapping"]
    wsha = weight_hash(w_sub)
    mapping["weight_sha256"] = wsha
    mapping["source_cols_sha256"] = hashlib.sha256(json.dumps(mapping["source_cols"]).encode("utf-8")).hexdigest()
    vectors = test_vectors(w_sub.shape[1])

    generate_build_sbt(project, args.chisel_version, args.scala_version)
    sbt_env, verilator_wrapper = generate_verilator_wrapper(project)
    generate_chisel_sources(project, w_sub, mapping, vectors, wsha, args.x_width, args.acc_width)
    generate_project_readme(project, root, wsha)

    write_json(project / "results" / "chisel_hardwire_metadata.json", {
        "generated_at": time.strftime("%Y-%m-%d %H:%M:%S"),
        "root": str(root),
        "project": str(project),
        "source_layer": layer.name,
        "source_key": layer.key,
        "source_model_path": layer.model_path,
        "ternary_rule": ternary_rule,
        "scale": scale,
        "shape": [int(w_sub.shape[0]), int(w_sub.shape[1])],
        "source_row_start": mapping["source_row_start"],
        "source_row_end": mapping["source_row_end"],
        "source_cols": mapping["source_cols"],
        "weight_sha256": wsha,
        "source_cols_sha256": mapping["source_cols_sha256"],
        "chisel_version": args.chisel_version,
        "scala_version": args.scala_version,
        "test_vector_count": len(vectors),
        "verilator_wrapper": verilator_wrapper,
        "verilator_wrapper_note": "project-local wrapper rewrites old-Verilator-incompatible '-j 0' to '-j 1' and suppresses ChiselSim testbench UNOPTFLAT for old Verilator only",
    })
    write_json(project / "results" / "chisel_hardwire_mapping.json", mapping)

    rows: List[Dict[str, object]] = []
    rows.append({"step": "generate_project", "status": "PASS", "details": str(project)})

    if args.run_sbt:
        for name, cmd, timeout in [
            ("sbt_compile", ["sbt", "compile"], 900),
            ("sbt_test", ["sbt", "test"], 1200),
            ("sbt_emit", ["sbt", "runMain", "dlgcim.EmitHardwiredTernary"], 1200),
        ]:
            code, out = run_cmd(cmd, project, timeout=timeout, env=sbt_env)
            (project / "results" / f"{name}.log").write_text(out, encoding="utf-8")
            rows.append({"step": name, "status": "PASS" if code == 0 else "FAIL", "details": f"exit={code}; see chisel_hardwire/results/{name}.log"})
            if code != 0 and name in {"sbt_compile", "sbt_test"}:
                break
    else:
        rows.append({"step": "sbt_compile", "status": "SKIPPED", "details": "run with --run-sbt"})
        rows.append({"step": "sbt_test", "status": "SKIPPED", "details": "run with --run-sbt"})
        rows.append({"step": "sbt_emit", "status": "SKIPPED", "details": "run with --run-sbt"})

    write_csv(project / "results" / "chisel_flow_status.csv", rows)

    status_summary = ", ".join(f"{r['step']}={r['status']}" for r in rows)
    project.joinpath("reports", "chisel_hardwire_report.md").write_text(
        f"""# Chisel Hardwired Ternary Report

## Summary
- Project: `{project}`
- Source layer: `{layer.name}`
- Crop shape: `{w_sub.shape[0]}x{w_sub.shape[1]}`
- Source rows: `{mapping['source_row_start']}:{mapping['source_row_end']}`
- Source columns: `{mapping['source_cols']}`
- Weight SHA256: `{wsha}`
- Chisel version target: `{args.chisel_version}`
- Scala version target: `{args.scala_version}`
- Verilator wrapper: `{verilator_wrapper}`
- Flow status: {status_summary}

## Hardware Contract
- Combinational flat-port module.
- Input: packed activation vector, `N * XW = {w_sub.shape[1] * args.x_width}` bits.
- Output: packed accumulator vector, `M * ACCW = {w_sub.shape[0] * args.acc_width}` bits.
- `+1`: direct sign-extended activation contribution.
- `-1`: explicit two's-complement `~x + 1` contribution.
- `0`: no generated contribution term.
- COPY pair: `z = x_base + x_target`.
- NEG pair: `z = x_base - x_target`.

## Verification
- ScalaTest/ChiselSim testbench is generated in `src/test/scala/dlgcim/HardwiredTernarySpec.scala`.
- Test vector count: `{len(vectors)}`.
- SBT logs are stored in `chisel_hardwire/results` when `--run-sbt` is used.
- A project-local Verilator wrapper is used only for old-Verilator ChiselSim compatibility: it rewrites `-j 0` to `-j 1` and suppresses the generated `svsimTestbench` `UNOPTFLAT` warning.

## Claim Boundaries
- This Chisel flow does not claim PPA, area, power, timing, or compression below 1.58 bpp.
- The Chisel constants are elaboration-time generator data, not a runtime hardware weight memory.
""",
        encoding="utf-8",
    )
    root.joinpath("DLG_CIM_CHISEL_SUMMARY.md").write_text(
        f"""# DLG-CIM Chisel Hardwire Summary

1. command used
   - `python scripts/run_chisel_hardwire_flow.py --root {root} --model-roots <MODEL_ROOTS...> --run-sbt`

2. project
   - `{project}`

3. key artifacts
   - Chisel source: `{project / 'src/main/scala/dlgcim/HardwiredTernary.scala'}`
   - Testbench: `{project / 'src/test/scala/dlgcim/HardwiredTernarySpec.scala'}`
   - Report: `{project / 'reports/chisel_hardwire_report.md'}`

4. status
   - {status_summary}
""",
        encoding="utf-8",
    )

    print(f"CHISEL_PROJECT={project}")
    print(f"CHISEL_WEIGHT_SHA256={wsha}")
    print(f"CHISEL_STATUS={status_summary}")


if __name__ == "__main__":
    main()
