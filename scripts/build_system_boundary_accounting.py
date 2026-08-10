#!/usr/bin/env python3
"""Build a declared storage-versus-hardwire system-boundary comparison."""

from __future__ import annotations

import argparse
import csv
from collections import defaultdict
from pathlib import Path
from typing import Mapping, Sequence

if __package__:
    from . import vq_experiment
else:
    import vq_experiment


PROJECTIONS = ("q_proj", "k_proj", "v_proj")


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


def _quality_by_projection(ppl_rows: Sequence[Mapping[str, str]]) -> dict[str, str]:
    result: dict[str, str] = {}
    for projection, scenario in (
        ("q_proj", "q_only"),
        ("k_proj", "k_only"),
        ("v_proj", "v_only"),
    ):
        rows = [row for row in ppl_rows if row["scenario"] == scenario]
        result[projection] = (
            "PASS"
            if rows and all(row["quality_gate_status"] == "PASS" for row in rows)
            else "FAIL"
        )
    joint = [row for row in ppl_rows if row["scenario"] == "qkv_joint"]
    result["qkv"] = (
        "PASS"
        if joint and all(row["quality_gate_status"] == "PASS" for row in joint)
        else "FAIL"
    )
    return result


def build_rows(
    lossless_rows: Sequence[Mapping[str, str]],
    etpq_rows: Mapping[str, Mapping[str, str]],
    ppl_rows: Sequence[Mapping[str, str]],
) -> list[dict[str, object]]:
    quality = _quality_by_projection(ppl_rows)
    rows: list[dict[str, object]] = []
    for projection in PROJECTIONS:
        exact = {
            row["codec"]: row
            for row in lossless_rows
            if row["projection"] == projection
            and row["source_kind"] == "real"
            and row["status"] == "PASS"
        }
        if not {"per_row_enumerative", "row_cluster_rans_k16"} <= set(exact):
            raise ValueError(f"missing exact system-boundary rows for {projection}")
        weight_count = int(exact["per_row_enumerative"]["weight_count"])
        common = {"scope": projection, "weight_count": weight_count}
        rows.extend(
            [
                {
                    **common,
                    "representation": "nominal_raw_1p58",
                    "runtime_weight_stream_bytes": weight_count * 1.58 / 8.0,
                    "complete_bpw": 1.58,
                    "complete_executable_stream": False,
                    "exact_weight_source": True,
                    "runtime_decoder": "fixed 1.58-bit convention",
                    "quality_gate": "not_required_exact",
                    "hardware_cost_status": "memory and decode not measured",
                },
                *[
                    {
                        **common,
                        "representation": codec,
                        "runtime_weight_stream_bytes": int(exact[codec]["total_bytes"]),
                        "complete_bpw": float(exact[codec]["total_bpw"]),
                        "complete_executable_stream": True,
                        "exact_weight_source": True,
                        "runtime_decoder": codec,
                        "quality_gate": "not_required_exact",
                        "hardware_cost_status": "decoder not synthesized",
                    }
                    for codec in ("per_row_enumerative", "row_cluster_rans_k16")
                ],
                {
                    **common,
                    "representation": "entropy_task_pq_c0",
                    "runtime_weight_stream_bytes": int(
                        etpq_rows[projection]["total_bytes"]
                    ),
                    "complete_bpw": float(etpq_rows[projection]["total_bpw"]),
                    "complete_executable_stream": True,
                    "exact_weight_source": False,
                    "runtime_decoder": "PQ codebooks + static rANS indices",
                    "quality_gate": quality[projection],
                    "hardware_cost_status": "decoder not synthesized",
                },
                {
                    **common,
                    "representation": "direct_hardwired_topology",
                    "runtime_weight_stream_bytes": 0,
                    "complete_bpw": "not_applicable",
                    "complete_executable_stream": False,
                    "exact_weight_source": True,
                    "runtime_decoder": "none; add/sub/skip topology",
                    "quality_gate": "not_required_exact",
                    "hardware_cost_status": (
                        "full 3200x3200 topology not synthesized or placed; logic, "
                        "routing, and activation distribution cost unresolved"
                    ),
                },
            ]
        )

    grouped: dict[str, list[Mapping[str, object]]] = defaultdict(list)
    for row in rows:
        grouped[str(row["representation"])].append(row)
    for representation, parts in grouped.items():
        numeric_bpw = all(isinstance(row["complete_bpw"], float) for row in parts)
        total_weights = sum(int(row["weight_count"]) for row in parts)
        total_bytes = sum(float(row["runtime_weight_stream_bytes"]) for row in parts)
        rows.append(
            {
                "scope": "qkv_aggregate",
                "weight_count": total_weights,
                "representation": representation,
                "runtime_weight_stream_bytes": total_bytes,
                "complete_bpw": (
                    total_bytes * 8.0 / total_weights
                    if numeric_bpw
                    else "not_applicable"
                ),
                "complete_executable_stream": all(
                    row["complete_executable_stream"] for row in parts
                ),
                "exact_weight_source": all(row["exact_weight_source"] for row in parts),
                "runtime_decoder": parts[0]["runtime_decoder"],
                "quality_gate": (
                    quality["qkv"]
                    if representation == "entropy_task_pq_c0"
                    else parts[0]["quality_gate"]
                ),
                "hardware_cost_status": parts[0]["hardware_cost_status"],
            }
        )
    return rows


def _write_report(output_dir: Path, rows: Sequence[Mapping[str, object]]) -> None:
    aggregate = {
        row["representation"]: row
        for row in rows
        if row["scope"] == "qkv_aggregate"
    }
    raw_bytes = float(aggregate["nominal_raw_1p58"]["runtime_weight_stream_bytes"])
    lines = [
        "# Fixed-Model Hardwired System Boundary",
        "",
        "## Compared Boundary",
        "",
        "The traffic column assumes one complete Q/K/V weight representation is "
        "consumed per declared layer invocation from the compared runtime-weight "
        "boundary. Cache residency or reuse across tokens must be modeled separately.",
        "",
        "| Representation | QKV runtime bytes | bpw | Exact | Quality gate |",
        "|---|---:|---:|---|---|",
    ]
    for name in (
        "nominal_raw_1p58",
        "per_row_enumerative",
        "row_cluster_rans_k16",
        "entropy_task_pq_c0",
        "direct_hardwired_topology",
    ):
        row = aggregate[name]
        bpw = row["complete_bpw"]
        bpw_text = bpw if isinstance(bpw, str) else f"{float(bpw):.6f}"
        lines.append(
            f"| `{name}` | {float(row['runtime_weight_stream_bytes']):,.0f} | "
            f"{bpw_text} | {row['exact_weight_source']} | {row['quality_gate']} |"
        )
    cluster_bytes = float(
        aggregate["row_cluster_rans_k16"]["runtime_weight_stream_bytes"]
    )
    etpq_bytes = float(aggregate["entropy_task_pq_c0"]["runtime_weight_stream_bytes"])
    lines.extend(
        [
            "",
            "## Interpretation",
            "",
            f"- Exact row-cluster rANS reduces the nominal runtime stream by "
            f"{100.0 * (1.0 - cluster_bytes / raw_bytes):.2f}% under this boundary.",
            f"- ETPQ reduces it by {100.0 * (1.0 - etpq_bytes / raw_bytes):.2f}%, "
            "but the joint QKV PPL gate fails; only V-only passes.",
            "- Direct hardwiring sets scalar-weight stream traffic to zero by "
            "moving weights into circuit topology. `bpw` is therefore not applicable, "
            "not zero.",
            "- The full `3200x3200` topology has not been synthesized, placed, or "
            "routed. Its logic, wire, congestion, activation fanout, and power cost "
            "remain unknown.",
            "",
            "## Existing Hardware Evidence",
            "",
            "The separate 2,560-wide direct-row probe mapped to 22,794 cells, "
            "29,892.744 library area units, and a 1.704 ns combinational path. "
            "Signed CSE usually improved sampled delay but increased mean mapped "
            "area and vectorless power. Those results define risk; they are not a "
            "full-layer estimate for this 3B checkpoint.",
            "",
            "## Decision",
            "",
            "Hardwired compute remains functionally valid but system benefit is "
            "unresolved. The next valid gate is a tiled mapped comparison against "
            "row-cluster decode plus the same accumulator boundary, including "
            "weight-memory traffic and activation distribution.",
        ]
    )
    (output_dir / "HARDWIRED_SYSTEM_BOUNDARY.md").write_text(
        "\n".join(lines) + "\n", encoding="utf-8"
    )


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--repo-root", type=Path, default=Path(__file__).resolve().parents[1]
    )
    parser.add_argument("--lossless-results", type=Path, required=True)
    parser.add_argument("--etpq-dir", type=Path, required=True)
    parser.add_argument("--ppl-results", type=Path, required=True)
    parser.add_argument("--output-dir", type=Path, required=True)
    return parser


def run(args: argparse.Namespace) -> Path:
    repo_root = args.repo_root.resolve()
    lossless_path = _resolve(args.lossless_results, repo_root).resolve()
    etpq_dir = _resolve(args.etpq_dir, repo_root).resolve()
    ppl_path = _resolve(args.ppl_results, repo_root).resolve()
    output_dir = _resolve(args.output_dir, repo_root).resolve()
    if output_dir.exists() and any(output_dir.iterdir()):
        raise FileExistsError(f"output directory is not empty: {output_dir}")
    output_dir.mkdir(parents=True, exist_ok=True)
    etpq_rows: dict[str, Mapping[str, str]] = {}
    for projection in PROJECTIONS:
        candidates = _read_csv(etpq_dir / projection / "candidate_results.csv")
        matches = [row for row in candidates if int(row["correction_count"]) == 0]
        if len(matches) != 1:
            raise ValueError(f"expected one zero-correction ETPQ row for {projection}")
        etpq_rows[projection] = matches[0]
    rows = build_rows(_read_csv(lossless_path), etpq_rows, _read_csv(ppl_path))
    _write_csv(output_dir / "system_boundary_accounting.csv", rows)
    _write_report(output_dir, rows)
    vq_experiment.write_json(
        output_dir / "protocol.json",
        {
            "traffic_boundary": (
                "one complete projection representation consumed per layer "
                "invocation from the compared runtime-weight boundary"
            ),
            "hardwire_bpw_policy": "not_applicable; topology is not a runtime stream",
            "claim_limit": (
                "accounting boundary only; no full-layer synthesis, placement, "
                "routing, energy, area, timing, or PPA claim"
            ),
        },
    )
    return output_dir


def main(argv: Sequence[str] | None = None) -> int:
    args = build_parser().parse_args(argv)
    run(args)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
