#!/usr/bin/env python3
"""Rebaseline exact VQ/PQ residual streams against the best direct entropy codec."""

from __future__ import annotations

import argparse
import csv
from collections import Counter, defaultdict
from pathlib import Path
from typing import Mapping, Sequence

if __package__:
    from . import vq_experiment
else:
    import vq_experiment


KEYS = ("projection", "source_kind", "source_seed", "source_sha256_16")


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--exact-results",
        type=Path,
        default=Path("results/attribution_stage1_q64_s4/exact_residual_results.csv"),
    )
    parser.add_argument(
        "--codec-results",
        type=Path,
        default=Path("results/lossless_entropy_boundaries_v2/lossless_codec_results.csv"),
    )
    parser.add_argument(
        "--output-csv",
        type=Path,
        default=Path("results/lossless_entropy_boundaries_v2/exact_residual_vs_best_lossless.csv"),
    )
    parser.add_argument(
        "--output-report",
        type=Path,
        default=Path("results/lossless_entropy_boundaries_v2/EXACT_RESIDUAL_REBASELINE.md"),
    )
    return parser


def _read(path: Path) -> list[dict[str, str]]:
    with path.open(newline="", encoding="utf-8") as handle:
        return list(csv.DictReader(handle))


def _key(row: Mapping[str, str]) -> tuple[str, ...]:
    return tuple(row[name] for name in KEYS)


def compare(
    exact_rows: Sequence[Mapping[str, str]],
    codec_rows: Sequence[Mapping[str, str]],
) -> list[dict[str, object]]:
    best: dict[tuple[str, ...], Mapping[str, str]] = {}
    for row in codec_rows:
        if row.get("status") != "PASS" or row.get("exact_roundtrip") != "True":
            continue
        key = _key(row)
        if key not in best or float(row["total_bpw"]) < float(best[key]["total_bpw"]):
            best[key] = row
    result: list[dict[str, object]] = []
    for row in exact_rows:
        key = _key(row)
        direct = best.get(key)
        if direct is None:
            raise ValueError(f"no exact direct lossless stream for source key {key}")
        if row.get("exact_exact_source_reconstruction") != "1.0":
            raise ValueError(f"exact residual candidate is not exact for source key {key}")
        candidate_bpw = float(row["exact_zlib_stream_bpw"])
        direct_bpw = float(direct["total_bpw"])
        result.append(
            {
                **dict(row),
                "best_direct_codec": direct["codec"],
                "best_direct_complete_bpw": direct_bpw,
                "exact_zlib_vs_best_direct_bpw": candidate_bpw - direct_bpw,
                "beats_best_direct": candidate_bpw < direct_bpw,
            }
        )
    return result


def write_report(path: Path, rows: Sequence[Mapping[str, object]]) -> None:
    wins = [row for row in rows if bool(row["beats_best_direct"])]
    by_projection: dict[str, list[Mapping[str, object]]] = defaultdict(list)
    for row in rows:
        by_projection[str(row["projection"])].append(row)
    direct_codecs = Counter(str(row["best_direct_codec"]) for row in rows)
    lines = [
        "# Exact VQ/PQ Residual Rebaseline",
        "",
        "## Result",
        "",
        f"- Exact candidates checked: `{len(rows)}`",
        f"- Candidates beating the best complete direct entropy stream: `{len(wins)}`",
        f"- Best-direct codec distribution: `{dict(direct_codecs)}`",
        "- Candidate rate is the executable zlib-wrapped exact VQ/PQ residual stream; direct rate includes model, framing, padding, header, source digest, and encoded-stream digest.",
        "",
        "| Projection | Candidates | Wins | Best delta, all sources | Median delta, all sources | Best delta, real weights |",
        "|---|---:|---:|---:|---:|---:|",
    ]
    for projection, group in sorted(by_projection.items()):
        deltas = sorted(float(row["exact_zlib_vs_best_direct_bpw"]) for row in group)
        real_deltas = sorted(
            float(row["exact_zlib_vs_best_direct_bpw"])
            for row in group
            if str(row["source_kind"]) == "real"
        )
        midpoint = len(deltas) // 2
        median = (
            deltas[midpoint]
            if len(deltas) % 2
            else (deltas[midpoint - 1] + deltas[midpoint]) / 2.0
        )
        lines.append(
            f"| {projection} | {len(group)} | "
            f"{sum(bool(row['beats_best_direct']) for row in group)} | "
            f"{min(deltas):+.6f} | {median:+.6f} | {min(real_deltas):+.6f} |"
        )
    lines.extend(
        [
            "",
            "## Conclusion",
            "",
            "An exact VQ/PQ residual representation is not a lossless compression win unless its complete stream beats the strongest direct entropy codec on the same source. The comparison does not alter approximate VQ/PQ rate-distortion results, but those index streams still need executable entropy coding and full metadata accounting.",
        ]
    )
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text("\n".join(lines) + "\n", encoding="utf-8")


def main(argv: Sequence[str] | None = None) -> int:
    args = build_parser().parse_args(argv)
    exact_rows = _read(args.exact_results)
    codec_rows = _read(args.codec_results)
    compared = compare(exact_rows, codec_rows)
    vq_experiment.write_csv(args.output_csv, compared)
    write_report(args.output_report, compared)
    print(f"EXACT_REBASELINE_ROWS={len(compared)}")
    print(f"EXACT_REBASELINE_WINS={sum(bool(row['beats_best_direct']) for row in compared)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
