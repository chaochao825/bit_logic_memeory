#!/usr/bin/env python3
"""Build exact-capacity bounds without converting them into a PPA claim."""

from __future__ import annotations

import argparse
import csv
import math
from collections.abc import Mapping, Sequence
from pathlib import Path


RAW_TERNARY_BPW = 1.58
TOM_ROM_AREA_FRACTION = 0.58
PROJECTIONS = (
    "q_proj",
    "k_proj",
    "v_proj",
    "o_proj",
    "up_proj",
    "down_proj",
)


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--repo-root", type=Path, default=Path(__file__).resolve().parents[1]
    )
    parser.add_argument(
        "--results-root",
        type=Path,
        default=Path("results/source_function_transfer_v1"),
    )
    parser.add_argument(
        "--output-dir",
        type=Path,
        default=Path("results/source_function_transfer_v1/analysis"),
    )
    return parser


def resolve(path: Path, repo_root: Path) -> Path:
    return path if path.is_absolute() else repo_root / path


def read_csv(path: Path) -> list[dict[str, str]]:
    with path.open(newline="", encoding="utf-8") as handle:
        rows = list(csv.DictReader(handle))
    if not rows:
        raise ValueError(f"refusing empty table {path}")
    return rows


def write_csv(path: Path, rows: Sequence[Mapping[str, object]]) -> None:
    if not rows:
        raise ValueError(f"refusing empty output table {path}")
    path.parent.mkdir(parents=True, exist_ok=True)
    fieldnames = list(rows[0])
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(rows)


def parse_shape(text: str) -> tuple[int, int]:
    parts = text.split("x")
    if len(parts) != 2:
        raise ValueError(f"invalid matrix shape {text!r}")
    rows, cols = (int(value) for value in parts)
    if rows <= 0 or cols <= 0:
        raise ValueError(f"non-positive matrix shape {text!r}")
    return rows, cols


def best_exact_row(
    rows: Sequence[Mapping[str, str]], projection: str
) -> Mapping[str, str]:
    candidates = [
        row
        for row in rows
        if row["projection"] == projection
        and row["source_kind"] == "real"
        and row["status"] == "PASS"
        and row["exact_roundtrip"] == "True"
    ]
    if not candidates:
        raise ValueError(f"no exact result for {projection}")
    return min(candidates, key=lambda row: (float(row["total_bpw"]), row["codec"]))


def endpoint_rows(results_root: Path) -> list[dict[str, object]]:
    result: list[dict[str, object]] = []
    for manifest_path in sorted((results_root / "manifests").glob("*_weights.csv")):
        model_alias = manifest_path.name.removesuffix("_weights.csv")
        manifest = read_csv(manifest_path)
        manifest_by_key = {
            (int(row["layer_index"]), row["projection"]): row for row in manifest
        }
        if len(manifest_by_key) != len(manifest):
            raise ValueError(f"duplicate manifest identity in {manifest_path}")
        model_lossless = results_root / "lossless" / model_alias
        for layer_dir in sorted(model_lossless.glob("layer*")):
            layer = int(layer_dir.name.removeprefix("layer"))
            codec_rows = read_csv(layer_dir / "lossless_codec_results.csv")
            for projection in PROJECTIONS:
                manifest_row = manifest_by_key[(layer, projection)]
                exact = best_exact_row(codec_rows, projection)
                source_rows, source_cols = parse_shape(manifest_row["source_shape"])
                crop_rows, crop_cols = parse_shape(manifest_row["region_shape"])
                if crop_cols != source_cols:
                    raise ValueError("row crop changed the source column count")
                if int(exact["rows"]) * 2 != crop_rows:
                    raise ValueError("lossless rate does not use the frozen 128-row crop")
                if int(exact["cols"]) != source_cols:
                    raise ValueError("lossless and manifest column counts disagree")
                result.append(
                    {
                        "model": model_alias,
                        "layer": layer,
                        "projection": projection,
                        "codec": exact["codec"],
                        "crop_weight_count": int(exact["weight_count"]),
                        "crop_total_bits": int(exact["total_bits"]),
                        "crop_total_bpw": float(exact["total_bpw"]),
                        "source_weight_count": source_rows * source_cols,
                        "sampled_rate_shape_weighted_bits": float(exact["total_bpw"])
                        * source_rows
                        * source_cols,
                    }
                )
    if not result:
        raise ValueError("no source-function lossless endpoints found")
    return result


def aggregate_capacity(rows: Sequence[Mapping[str, object]]) -> list[dict[str, object]]:
    result: list[dict[str, object]] = []
    models = sorted({str(row["model"]) for row in rows})
    for model in models:
        model_rows = [row for row in rows if row["model"] == model]
        for projection in ("ALL", *PROJECTIONS):
            selected = (
                model_rows
                if projection == "ALL"
                else [row for row in model_rows if row["projection"] == projection]
            )
            if not selected:
                raise ValueError(f"missing projection {model}/{projection}")
            crop_weights = sum(int(row["crop_weight_count"]) for row in selected)
            crop_bits = sum(int(row["crop_total_bits"]) for row in selected)
            source_weights = sum(int(row["source_weight_count"]) for row in selected)
            sampled_bits = sum(
                float(row["sampled_rate_shape_weighted_bits"]) for row in selected
            )
            for basis, weights, bits in (
                ("measured_crop", crop_weights, float(crop_bits)),
                ("shape_reweighted_sampled_rate", source_weights, sampled_bits),
            ):
                bpw = bits / weights
                payload_reduction = 1.0 - bpw / RAW_TERNARY_BPW
                result.append(
                    {
                        "model": model,
                        "projection": projection,
                        "basis": basis,
                        "endpoint_count": len(selected),
                        "weight_count": weights,
                        "total_bpw": bpw,
                        "payload_reduction_vs_1p58": payload_reduction,
                        "tom_rom_area_fraction_assumption": TOM_ROM_AREA_FRACTION,
                        "illustrative_total_die_reduction_upper_bound": (
                            TOM_ROM_AREA_FRACTION * payload_reduction
                        ),
                        "local_ppa_claim": False,
                    }
                )
    return result


def hardware_boundaries(repo_root: Path) -> list[dict[str, object]]:
    synthesis = read_csv(repo_root / "results" / "synthesis_summary.csv")
    signed_cse = [row for row in synthesis if row["method"] == "signed_cse"]
    if not signed_cse:
        raise ValueError("missing Signed-CSE synthesis evidence")
    v4 = read_csv(
        repo_root
        / "results"
        / "synthesis_calibrated_vq_v4"
        / "hardware"
        / "dc_synthesis.csv"
    )
    by_comparison: dict[str, dict[str, Mapping[str, str]]] = {}
    for row in v4:
        comparison = row["comparison_id"]
        role = row["role"]
        by_comparison.setdefault(comparison, {})[role] = row
    exact_changes = []
    for comparison, paired in sorted(by_comparison.items()):
        if set(paired) != {"direct", "exact_residual"}:
            raise ValueError(f"incomplete V4 DC pair {comparison}")
        direct = float(paired["direct"]["total_cell_area"])
        exact = float(paired["exact_residual"]["total_cell_area"])
        exact_changes.append(1.0 - exact / direct)
    if not exact_changes or not all(math.isfinite(value) for value in exact_changes):
        raise ValueError("invalid exact-route area comparisons")
    return [
        {
            "evidence": "signed_cse_crop_dc",
            "case_count": sum(int(row["case_count"]) for row in signed_cse),
            "min_area_reduction": min(
                float(row["mean_area_reduction_pct_vs_direct"]) / 100.0
                for row in signed_cse
            ),
            "max_area_reduction": max(
                float(row["mean_area_reduction_pct_vs_direct"]) / 100.0
                for row in signed_cse
            ),
            "interpretation": "mean mapped area worsens at both tested tile sizes",
            "whole_chip_claim": False,
        },
        {
            "evidence": "v4_exact_route_crop_dc",
            "case_count": len(exact_changes),
            "min_area_reduction": min(exact_changes),
            "max_area_reduction": max(exact_changes),
            "interpretation": "localized mixed result under selected crop boundaries",
            "whole_chip_claim": False,
        },
    ]


def render_report(
    path: Path,
    capacity: Sequence[Mapping[str, object]],
    hardware: Sequence[Mapping[str, object]],
) -> None:
    aggregate = {
        (str(row["model"]), str(row["basis"])): row
        for row in capacity
        if row["projection"] == "ALL"
    }
    lines = [
        "# Source-Function Capacity And Area Claim Boundary",
        "",
        "## Exact Capacity",
        "",
        "| Model | Basis | Exact bpw | Payload change vs 1.58 | Illustrative die upper bound |",
        "|---|---|---:|---:|---:|",
    ]
    for key in sorted(aggregate):
        row = aggregate[key]
        lines.append(
            f"| {row['model']} | {row['basis']} | {float(row['total_bpw']):.6f} | "
            f"{float(row['payload_reduction_vs_1p58']):.2%} | "
            f"{float(row['illustrative_total_die_reduction_upper_bound']):.2%} |"
        )
    lines.extend(
        [
            "",
            "The die column is not PPA. It applies `0.58 * (1 - R/1.58)`, using "
            "TOM's reported 58% ROM-area fraction as an external illustration, "
            "and assumes free decoding plus area linear in stream bits. Neither "
            "assumption has been established for this repository.",
            "",
            "`shape_reweighted_sampled_rate` weights each sampled row rate by the "
            "full tensor shape. It is an exploratory extrapolation, not a full-row "
            "encoded stream.",
            "",
            "## Local Hardware Evidence",
            "",
            "| Evidence | Cases | Min area reduction | Max area reduction | Meaning |",
            "|---|---:|---:|---:|---|",
        ]
    )
    for row in hardware:
        lines.append(
            f"| {row['evidence']} | {int(row['case_count'])} | "
            f"{float(row['min_area_reduction']):.2%} | "
            f"{float(row['max_area_reduction']):.2%} | {row['interpretation']} |"
        )
    lines.extend(
        [
            "",
            "## Decision",
            "",
            "Current exact source coding supports capacity reduction on selected "
            "3B attention rows, but not a transferable whole-chip area saving. "
            "Existing mapped exact-topology evidence is Mixed. A chip claim needs "
            "a source-matched ROM/decoder/direct implementation under one access, "
            "clock, process, routing, and compute boundary.",
        ]
    )
    path.write_text("\n".join(lines) + "\n", encoding="utf-8")


def run(args: argparse.Namespace) -> Path:
    repo_root = args.repo_root.resolve()
    results_root = resolve(args.results_root, repo_root).resolve()
    output_dir = resolve(args.output_dir, repo_root).resolve()
    endpoints = endpoint_rows(results_root)
    capacity = aggregate_capacity(endpoints)
    hardware = hardware_boundaries(repo_root)
    write_csv(output_dir / "exact_capacity_endpoints.csv", endpoints)
    write_csv(output_dir / "exact_capacity_bounds.csv", capacity)
    write_csv(output_dir / "hardware_claim_boundaries.csv", hardware)
    render_report(output_dir / "CAPACITY_AND_AREA_BOUND.md", capacity, hardware)
    print(f"SOURCE_FUNCTION_CAPACITY_OUTPUT={output_dir}")
    return output_dir


def main(argv: Sequence[str] | None = None) -> int:
    args = build_parser().parse_args(argv)
    run(args)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
