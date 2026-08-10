#!/usr/bin/env python3
"""Merge independently executed row-conditioned-prior projection results."""

from __future__ import annotations

import argparse
import csv
import hashlib
import json
import shutil
from pathlib import Path
from typing import Mapping, Sequence

if __package__:
    from . import run_row_conditioned_index_prior as runner
else:
    import run_row_conditioned_index_prior as runner


def _read_csv(path: Path) -> list[dict[str, str]]:
    with path.open(newline="", encoding="utf-8") as handle:
        return list(csv.DictReader(handle))


def _file_sha256(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def _verify_manifest(root: Path) -> None:
    rows = json.loads((root / "artifact_manifest.json").read_text(encoding="utf-8"))
    if not isinstance(rows, list) or not rows:
        raise ValueError(f"part artifact manifest is empty: {root}")
    for row in rows:
        path = root / str(row["path"])
        if (
            not path.is_file()
            or path.stat().st_size != int(row["bytes"])
            or _file_sha256(path) != row["sha256"]
        ):
            raise ValueError(f"part artifact manifest mismatch: {path}")


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--repo-root", type=Path, default=Path(__file__).resolve().parents[1]
    )
    parser.add_argument("--input-dir", type=Path, action="append", required=True)
    parser.add_argument("--output-dir", type=Path, required=True)
    parser.add_argument(
        "--protocol",
        type=Path,
        default=Path("configs/row_conditioned_index_prior_v1.json"),
    )
    parser.add_argument("--scope", choices=("crop", "full"), required=True)
    return parser


def main(argv: Sequence[str] | None = None) -> int:
    args = build_parser().parse_args(argv)
    repo_root = args.repo_root.resolve()
    protocol_path = runner._resolve(args.protocol, repo_root)
    output_dir = runner._resolve(args.output_dir, repo_root)
    inputs = [runner._resolve(path, repo_root) for path in args.input_dir]
    if output_dir.exists() and any(output_dir.iterdir()):
        raise FileExistsError(f"merge output is not empty: {output_dir}")
    output_dir.mkdir(parents=True, exist_ok=True)
    protocol_bytes = protocol_path.read_bytes()
    protocol = json.loads(protocol_bytes)
    row_contract: Mapping[str, object] = protocol["row_class_contract"]
    decision_contract: Mapping[str, object] = protocol["decision_contract"]
    primary_k = int(row_contract["primary_class_count"])

    result_rows: list[dict[str, object]] = []
    input_manifests: list[object] = []
    observed_projections: set[str] = set()
    merge_sources: list[dict[str, object]] = []
    for input_dir in inputs:
        _verify_manifest(input_dir)
        if (input_dir / "protocol.json").read_bytes() != protocol_bytes:
            raise ValueError(f"part protocol differs from frozen protocol: {input_dir}")
        part_rows = _read_csv(input_dir / "row_conditioned_index_results.csv")
        projections = {row["projection"] for row in part_rows}
        if not projections or projections & observed_projections:
            raise ValueError("part results have empty or duplicate projections")
        if any(row["scope"] != args.scope for row in part_rows):
            raise ValueError("part scope differs from merge scope")
        if any(
            row["index_roundtrip"] != "True"
            or row["fixed_indices"] != "True"
            or row["fixed_codebooks"] != "True"
            or int(row["index_stream_bytes"]) * 8
            != int(row["index_stream_accounted_bits"])
            or len(row["index_stream_sha256"]) != 64
            or len(row["original_etpq_sha256"]) != 64
            for row in part_rows
        ):
            raise ValueError("part fixed-representation invariant failed")
        integrated_rows = [
            row for row in part_rows if row["source_kind"] == "row_conditioned"
        ]
        if any(
            row.get("integrated_etpq_roundtrip") != "True"
            or int(row.get("integrated_etpq_total_bits", -1))
            != int(row["replacement_etpq_total_bits"])
            for row in integrated_rows
        ):
            raise ValueError("part integrated ETPQ invariant failed")
        global_rows = [row for row in part_rows if row["source_kind"] == "global"]
        if len(global_rows) != len(projections) or any(
            int(row["index_gain_bits"]) != 0 for row in global_rows
        ):
            raise ValueError("part K=1 accounting invariant failed")
        observed_projections.update(projections)
        result_rows.extend(part_rows)
        part_inputs = json.loads(
            (input_dir / "input_manifest.json").read_text(encoding="utf-8")
        )
        if not isinstance(part_inputs, list):
            raise ValueError("part input manifest is not a list")
        input_manifests.extend(part_inputs)
        merge_sources.append(
            {
                "input_dir": str(input_dir),
                "artifact_manifest_sha256": _file_sha256(
                    input_dir / "artifact_manifest.json"
                ),
                "projections": sorted(projections),
            }
        )
        for projection in projections:
            source = input_dir / "streams" / projection
            destination = output_dir / "streams" / projection
            if not source.is_dir() or destination.exists():
                raise ValueError(f"invalid or duplicate stream directory: {source}")
            destination.parent.mkdir(parents=True, exist_ok=True)
            shutil.copytree(source, destination)

    expected_projections = set(protocol["scopes"][args.scope]["candidates"])
    if observed_projections != expected_projections:
        raise ValueError(
            f"merged projections {sorted(observed_projections)} do not match "
            f"protocol {sorted(expected_projections)}"
        )
    summaries = runner._summaries(result_rows, primary_k)
    aggregate = runner._aggregate_primary(
        result_rows,
        primary_k=primary_k,
        minimum_gain_bpw=float(
            decision_contract["minimum_complete_physical_gain_bpw"]
        ),
        scope=args.scope,
    )
    runner._write_csv(output_dir / "row_conditioned_index_results.csv", result_rows)
    runner._write_csv(output_dir / "row_conditioned_index_summary.csv", summaries)
    (output_dir / "aggregate_primary.json").write_text(
        json.dumps(aggregate, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    (output_dir / "input_manifest.json").write_text(
        json.dumps(input_manifests, indent=2, sort_keys=True) + "\n",
        encoding="utf-8",
    )
    (output_dir / "merge_sources.json").write_text(
        json.dumps(merge_sources, indent=2, sort_keys=True) + "\n",
        encoding="utf-8",
    )
    shutil.copyfile(protocol_path, output_dir / "protocol.json")
    runner._render_report(output_dir, protocol, summaries, aggregate)
    artifacts = []
    for path in sorted(output_dir.rglob("*")):
        if path.is_file() and path.name != "artifact_manifest.json":
            artifacts.append(
                {
                    "path": str(path.relative_to(output_dir)).replace("\\", "/"),
                    "bytes": path.stat().st_size,
                    "sha256": runner._sha256(path),
                }
            )
    (output_dir / "artifact_manifest.json").write_text(
        json.dumps(artifacts, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print(json.dumps(aggregate, sort_keys=True))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
