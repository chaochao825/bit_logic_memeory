#!/usr/bin/env python3
"""Sequentially rebenchmark global and row-conditioned CTXPQ decoding."""

from __future__ import annotations

import argparse
import csv
import gc
import json
import statistics
import time
from pathlib import Path
from typing import Mapping, Sequence

if __package__:
    from . import context_index_priors
else:
    import context_index_priors


def _decode_once(stream: bytes) -> tuple[float, str]:
    started = time.perf_counter()
    _, metadata, _, _ = context_index_priors.decode_context_pq_stream(stream)
    return time.perf_counter() - started, str(metadata["reconstruction_sha256"])


def _write_csv(path: Path, rows: Sequence[Mapping[str, object]]) -> None:
    if path.exists():
        raise FileExistsError(path)
    fields: list[str] = []
    for row in rows:
        for key in row:
            if key not in fields:
                fields.append(key)
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=fields)
        writer.writeheader()
        writer.writerows(rows)


def benchmark(result_dir: Path, repetitions: int, warmups: int) -> dict[str, object]:
    result_paths = sorted(
        (result_dir / "endpoints").glob("layer*_*_proj/result.json")
    )
    endpoints = []
    for path in result_paths:
        result = json.loads(path.read_text(encoding="utf-8"))
        if result["dispatch_method"] == "row_histogram":
            endpoints.append(result)
    if len(endpoints) != 12:
        raise ValueError(f"expected 12 row-conditioned endpoints, found {len(endpoints)}")
    if repetitions <= 0 or warmups < 0:
        raise ValueError("invalid benchmark repetition count")

    rows: list[dict[str, object]] = []
    for endpoint_index, result in enumerate(endpoints):
        global_path = Path(str(result["global"]["path"]))
        adaptive_path = Path(str(result["adaptive"]["path"]))
        global_stream = global_path.read_bytes()
        adaptive_stream = adaptive_path.read_bytes()
        for _ in range(warmups):
            _decode_once(global_stream)
            _decode_once(adaptive_stream)
        global_times: list[float] = []
        adaptive_times: list[float] = []
        reconstruction_digests: set[str] = set()
        orders = []
        for replicate in range(repetitions):
            global_first = (endpoint_index + replicate) % 2 == 0
            order = ("global", "adaptive") if global_first else ("adaptive", "global")
            orders.append("->".join(order))
            for method in order:
                gc.collect()
                duration, digest = _decode_once(
                    global_stream if method == "global" else adaptive_stream
                )
                reconstruction_digests.add(digest)
                if method == "global":
                    global_times.append(duration)
                else:
                    adaptive_times.append(duration)
        if len(reconstruction_digests) != 1:
            raise AssertionError("global/adaptive reconstructions differ")
        global_median = float(statistics.median(global_times))
        adaptive_median = float(statistics.median(adaptive_times))
        rows.append(
            {
                "endpoint": result["endpoint"],
                "layer": result["layer"],
                "projection": result["projection"],
                "weight_count": result["weight_count"],
                "global_bytes": len(global_stream),
                "adaptive_bytes": len(adaptive_stream),
                "saved_bytes": len(global_stream) - len(adaptive_stream),
                "global_median_decode_seconds": global_median,
                "adaptive_median_decode_seconds": adaptive_median,
                "extra_adaptive_decode_seconds": adaptive_median - global_median,
                "global_times_json": json.dumps(global_times),
                "adaptive_times_json": json.dumps(adaptive_times),
                "orders": "|".join(orders),
                "reconstruction_sha256": next(iter(reconstruction_digests)),
            }
        )
        print(
            f"{result['endpoint']}: global={global_median:.6f}s "
            f"adaptive={adaptive_median:.6f}s",
            flush=True,
        )

    saved_bytes = sum(int(row["saved_bytes"]) for row in rows)
    extra_decode = sum(float(row["extra_adaptive_decode_seconds"]) for row in rows)
    break_even = saved_bytes / extra_decode if saved_bytes > 0 and extra_decode > 0 else None
    summary = {
        "status": "post_gate_engineering_sensitivity_benchmark",
        "gate_metrics_changed": False,
        "endpoint_count": len(rows),
        "repetitions": int(repetitions),
        "warmups": int(warmups),
        "execution": "single process; global/adaptive order alternates by endpoint and replicate",
        "saved_bytes": saved_bytes,
        "sum_global_median_decode_seconds": sum(
            float(row["global_median_decode_seconds"]) for row in rows
        ),
        "sum_adaptive_median_decode_seconds": sum(
            float(row["adaptive_median_decode_seconds"]) for row in rows
        ),
        "extra_adaptive_decode_seconds": extra_decode,
        "io_break_even_bandwidth_bytes_per_second": break_even,
        "io_break_even_bandwidth_megabytes_per_second": (
            None if break_even is None else break_even / 1e6
        ),
        "practical_load_acceleration_supported": False,
        "inference_compute_acceleration_supported": False,
        "rows": rows,
    }
    return summary


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--result-dir", type=Path, required=True)
    parser.add_argument("--repetitions", type=int, default=5)
    parser.add_argument("--warmups", type=int, default=1)
    return parser


def main(argv: Sequence[str] | None = None) -> int:
    args = build_parser().parse_args(argv)
    result_dir = args.result_dir.resolve()
    output_json = result_dir / "sequential_decode_benchmark.json"
    output_csv = result_dir / "sequential_decode_benchmark.csv"
    if output_json.exists() or output_csv.exists():
        raise FileExistsError("sequential benchmark outputs already exist")
    summary = benchmark(result_dir, args.repetitions, args.warmups)
    _write_csv(output_csv, summary["rows"])
    output_json.write_text(
        json.dumps(summary, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print(json.dumps({key: value for key, value in summary.items() if key != "rows"}, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
