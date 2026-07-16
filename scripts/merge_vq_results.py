#!/usr/bin/env python3
"""Merge compatible VQ result families with deterministic deduplication."""

from __future__ import annotations

import argparse
import csv
import json
from pathlib import Path
from typing import Mapping, Sequence

if __package__:
    from . import vq_experiment
else:
    import vq_experiment


TABLES = {
    "vq_rate_distortion.csv": ("artifact_id", "escape_fraction_requested"),
    "vq_layer_output_error.csv": (
        "artifact_id",
        "escape_fraction_requested",
    ),
    "vq_index_entropy.csv": ("artifact_id",),
    "vq_local_palette.csv": ("artifact_id", "escape_fraction_requested"),
}


def read_csv(path: Path) -> list[dict[str, str]]:
    with path.open(newline="", encoding="utf-8") as handle:
        return list(csv.DictReader(handle))


def merge_rows(
    row_groups: Sequence[Sequence[Mapping[str, str]]],
    key_fields: Sequence[str],
) -> list[dict[str, str]]:
    merged = {}
    for rows in row_groups:
        for row in rows:
            key = tuple(str(row.get(field, "")) for field in key_fields)
            if any(not value for value in key):
                raise ValueError(f"missing merge key {key_fields}: {row}")
            existing = merged.get(key)
            candidate = dict(row)
            if existing is not None and existing != candidate:
                raise ValueError(f"conflicting duplicate result key {key}")
            merged[key] = candidate
    return [merged[key] for key in sorted(merged)]


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--repo-root",
        type=Path,
        default=Path(__file__).resolve().parents[1],
    )
    parser.add_argument(
        "--base-dir",
        type=Path,
        default=Path("results"),
    )
    parser.add_argument(
        "--extra-dir",
        action="append",
        type=Path,
        default=[],
    )
    parser.add_argument(
        "--output-dir",
        type=Path,
        default=Path("results"),
    )
    return parser


def resolve(repo_root: Path, path: Path) -> Path:
    return path if path.is_absolute() else repo_root / path


def main() -> int:
    args = build_parser().parse_args()
    repo_root = args.repo_root.resolve()
    base_dir = resolve(repo_root, args.base_dir)
    extra_dirs = [resolve(repo_root, path) for path in args.extra_dir]
    output_dir = resolve(repo_root, args.output_dir)
    metadata = {"sources": {}, "outputs": {}}
    for filename, key_fields in TABLES.items():
        sources = [base_dir / filename] + [
            directory / filename for directory in extra_dirs
        ]
        missing = [str(path) for path in sources if not path.is_file()]
        if missing:
            raise FileNotFoundError(", ".join(missing))
        groups = [read_csv(path) for path in sources]
        merged = merge_rows(groups, key_fields)
        output = output_dir / filename
        vq_experiment.write_csv(output, merged)
        metadata["sources"][filename] = {
            str(path): len(rows) for path, rows in zip(sources, groups)
        }
        metadata["outputs"][filename] = len(merged)
    output_dir.mkdir(parents=True, exist_ok=True)
    (output_dir / "vq_merge_metadata.json").write_text(
        json.dumps(metadata, indent=2),
        encoding="utf-8",
    )
    print(json.dumps(metadata["outputs"], sort_keys=True))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
