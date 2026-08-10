#!/usr/bin/env python3
"""Benchmark exact entropy streams and report deployment-relevant boundaries."""

from __future__ import annotations

import argparse
import csv
import json
import platform
import statistics
import sys
import time
from pathlib import Path
from typing import Mapping, Sequence

import numpy as np

if __package__:
    from . import lossless_entropy_codecs as codecs
    from . import vq_experiment
else:
    import lossless_entropy_codecs as codecs
    import vq_experiment


def _resolve(path: Path, repo_root: Path) -> Path:
    return path if path.is_absolute() else repo_root / path


def _read_csv(path: Path) -> list[dict[str, str]]:
    with path.open(newline="", encoding="utf-8") as handle:
        return list(csv.DictReader(handle))


def _write_csv(path: Path, rows: Sequence[Mapping[str, object]]) -> None:
    fields: list[str] = []
    seen: set[str] = set()
    for row in rows:
        for key in row:
            if key not in seen:
                seen.add(key)
                fields.append(key)
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=fields)
        writer.writeheader()
        writer.writerows(rows)


def _deployment_fields(codec: str, rows: int, cols: int) -> dict[str, object]:
    row_offset_bits = 32 * (rows + 1)
    if codec.startswith("row_cluster_rans_k"):
        cluster_count = codecs._row_cluster_count(codec)
        minimum_symbol_lut_bytes = cluster_count * codecs.RANS_TOTAL
        frequency_state_bytes = cluster_count * 3 * 2 * 4
        return {
            "native_access_granularity": "row stream",
            "native_random_access": "O(rows) length scan",
            "optional_offset_index_bits": row_offset_bits,
            "optional_offset_index_bpw": row_offset_bits / (rows * cols),
            "probability_table_count": cluster_count,
            "minimum_symbol_lut_bytes": minimum_symbol_lut_bytes,
            "frequency_state_bytes": frequency_state_bytes,
            "materialized_row_scratch_bytes": cols,
            "fused_decode_feasibility": (
                "candidate: row symbols are independently decodable and may feed "
                "ternary MAC directly; no fused kernel is implemented"
            ),
        }
    if codec == "per_row_rans":
        return {
            "native_access_granularity": "row stream",
            "native_random_access": "O(rows) model/length scan",
            "optional_offset_index_bits": row_offset_bits,
            "optional_offset_index_bpw": row_offset_bits / (rows * cols),
            "probability_table_count": rows,
            "minimum_symbol_lut_bytes": 0,
            "frequency_state_bytes": rows * 3 * 4,
            "materialized_row_scratch_bytes": cols,
            "fused_decode_feasibility": (
                "candidate but one model per row; no fused kernel is implemented"
            ),
        }
    return {
        "native_access_granularity": "full stream",
        "native_random_access": "none",
        "optional_offset_index_bits": 0,
        "optional_offset_index_bpw": 0.0,
        "probability_table_count": 0,
        "minimum_symbol_lut_bytes": 0,
        "frequency_state_bytes": 0,
        "materialized_row_scratch_bytes": rows * cols,
        "fused_decode_feasibility": "not assessed",
    }


def benchmark_stream(
    stream: bytes,
    result_row: Mapping[str, str],
    *,
    warmups: int,
    repeats: int,
) -> dict[str, object]:
    codec = result_row["codec"]
    rows = int(result_row["rows"])
    cols = int(result_row["cols"])
    weight_count = int(result_row["weight_count"])
    for _ in range(warmups):
        decoded = codecs.decode(stream)
        if decoded.shape != (rows, cols):
            raise AssertionError("warmup decode shape mismatch")
    elapsed: list[float] = []
    decoded = None
    for _ in range(repeats):
        started = time.perf_counter()
        decoded = codecs.decode(stream)
        elapsed.append(time.perf_counter() - started)
    if decoded is None or decoded.shape != (rows, cols):
        raise AssertionError("timed decode did not produce the declared matrix")
    median_seconds = statistics.median(elapsed)
    return {
        "projection": result_row["projection"],
        "codec": codec,
        "status": "PASS",
        "exact_roundtrip": True,
        "rows": rows,
        "cols": cols,
        "weight_count": weight_count,
        "compressed_bytes": len(stream),
        "complete_bpw": float(result_row["total_bpw"]),
        "warmups": warmups,
        "repeats": repeats,
        "decode_seconds_min": min(elapsed),
        "decode_seconds_median": median_seconds,
        "decode_seconds_max": max(elapsed),
        "compressed_input_gb_per_s": len(stream) / median_seconds / 1e9,
        "output_gtrit_per_s": weight_count / median_seconds / 1e9,
        "rows_per_s": rows / median_seconds,
        "timing_scope": "single-threaded Python reference wall clock",
        **_deployment_fields(codec, rows, cols),
    }


def _write_report(output_dir: Path, rows: Sequence[Mapping[str, object]]) -> None:
    lines = [
        "# Lossless Entropy Deployment Baseline",
        "",
        "## Scope",
        "",
        "Every timed stream is a complete bit-exact BLMEC stream. Timing is the "
        "single-threaded Python reference decoder and is not a GPU, SIMD, tANS, "
        "or fused-kernel throughput claim.",
        "",
        "## Measurements",
        "",
        "| Projection | Codec | bpw | Median s | Input GB/s | Output Gtrit/s | Offset index bpw |",
        "|---|---|---:|---:|---:|---:|---:|",
    ]
    for row in rows:
        lines.append(
            f"| {row['projection']} | `{row['codec']}` | "
            f"{float(row['complete_bpw']):.6f} | "
            f"{float(row['decode_seconds_median']):.6f} | "
            f"{float(row['compressed_input_gb_per_s']):.6f} | "
            f"{float(row['output_gtrit_per_s']):.6f} | "
            f"{float(row['optional_offset_index_bpw']):.6f} |"
        )
    lines.extend(
        [
            "",
            "## Access and Tables",
            "",
            "The current streams frame independent rows but store row lengths "
            "sequentially. Native lookup therefore scans preceding lengths. A "
            "32-bit offset per row plus one terminal offset changes this to O(1) "
            "row lookup at the explicitly reported rate cost.",
            "",
            "For row-cluster rANS, `minimum_symbol_lut_bytes` counts one byte per "
            "12-bit rANS state per shared table. It is a lower implementation "
            "reference, not measured cache/SRAM area. Frequency/cumulative state "
            "is reported separately. A tANS implementation has not been built.",
            "",
            "## Decision",
            "",
            "Row-cluster rANS remains the deployment candidate because it stays "
            "near the enumerative rate with 16 shared models and row-parallel "
            "framing. Deployment throughput remains unresolved until a compiled "
            "CPU/GPU or hardware decoder is measured.",
        ]
    )
    (output_dir / "LOSSLESS_DEPLOYMENT_BASELINE.md").write_text(
        "\n".join(lines) + "\n", encoding="utf-8"
    )


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--repo-root", type=Path, default=Path(__file__).resolve().parents[1]
    )
    parser.add_argument("--codec-results", type=Path, required=True)
    parser.add_argument("--output-dir", type=Path, required=True)
    parser.add_argument(
        "--codecs",
        nargs="+",
        default=["row_cluster_rans_k16", "per_row_rans"],
    )
    parser.add_argument("--warmups", type=int, default=1)
    parser.add_argument("--repeats", type=int, default=3)
    return parser


def run(args: argparse.Namespace) -> Path:
    if args.warmups < 0 or args.repeats <= 0:
        raise ValueError("warmups must be non-negative and repeats positive")
    repo_root = args.repo_root.resolve()
    results_path = _resolve(args.codec_results, repo_root).resolve()
    output_dir = _resolve(args.output_dir, repo_root).resolve()
    if output_dir.exists() and any(output_dir.iterdir()):
        raise FileExistsError(f"output directory is not empty: {output_dir}")
    output_dir.mkdir(parents=True, exist_ok=True)
    source_root = results_path.parent
    candidates = [
        row
        for row in _read_csv(results_path)
        if row.get("status") == "PASS"
        and row.get("exact_roundtrip") == "True"
        and row.get("source_kind") == "real"
        and row.get("codec") in args.codecs
    ]
    expected = {
        (projection, codec)
        for projection in {row["projection"] for row in candidates}
        for codec in args.codecs
    }
    observed = {(row["projection"], row["codec"]) for row in candidates}
    if observed != expected or not candidates:
        raise ValueError("requested deployment stream matrix is incomplete")
    rows: list[dict[str, object]] = []
    for candidate in sorted(
        candidates, key=lambda row: (row["projection"], row["codec"])
    ):
        stream_path = source_root / candidate["stream_path"]
        row = benchmark_stream(
            stream_path.read_bytes(),
            candidate,
            warmups=args.warmups,
            repeats=args.repeats,
        )
        rows.append(row)
        print(
            f"DEPLOYMENT_BENCH={row['projection']}:{row['codec']}:"
            f"{float(row['decode_seconds_median']):.6f}s",
            flush=True,
        )
    _write_csv(output_dir / "lossless_deployment_benchmark.csv", rows)
    vq_experiment.write_json(
        output_dir / "protocol.json",
        {
            "python": sys.executable,
            "python_version": platform.python_version(),
            "numpy": np.__version__,
            "codec_versions": codecs.implementation_versions(),
            "warmups": args.warmups,
            "repeats": args.repeats,
            "codecs": list(args.codecs),
            "claim_limit": (
                "single-threaded Python reference decode only; no GPU, tANS, "
                "fused-kernel, energy, area, or PPA claim"
            ),
        },
    )
    _write_report(output_dir, rows)
    return output_dir


def main(argv: Sequence[str] | None = None) -> int:
    args = build_parser().parse_args(argv)
    run(args)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
