#!/usr/bin/env python3
"""Verify or repair canonical hashes for published Signed CSE mappings."""

from __future__ import annotations

import argparse
import csv
import json
from pathlib import Path
from typing import Dict, List, Mapping, MutableMapping, Sequence, Tuple

import run_signed_cse as cse


MappingKey = Tuple[str, str, str]


def read_csv(path: Path) -> Tuple[List[str], List[Dict[str, str]]]:
    with path.open(newline="", encoding="utf-8") as handle:
        reader = csv.DictReader(handle)
        return list(reader.fieldnames or []), list(reader)


def write_csv(
    path: Path,
    fieldnames: Sequence[str],
    rows: Sequence[Mapping[str, object]],
) -> None:
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(rows)


def row_key(row: Mapping[str, object]) -> MappingKey:
    return (
        str(row["case_id"]),
        str(row["tile_m"]),
        str(row["method"]),
    )


def repair_artifacts(
    repo_root: Path,
    analysis_path: Path,
    equivalence_path: Path,
    repair: bool,
) -> Dict[str, int]:
    analysis_fields, analysis_rows = read_csv(analysis_path)
    expected_hashes: Dict[MappingKey, str] = {}
    missing_files = 0
    stale_json_hashes = 0
    stale_analysis_hashes = 0

    for row in analysis_rows:
        relative = row.get("mapping_file", "").strip()
        if not relative:
            continue
        mapping_path = repo_root / relative
        if not mapping_path.exists():
            missing_files += 1
            continue
        mapping: MutableMapping[str, object] = json.loads(
            mapping_path.read_text(encoding="utf-8")
        )
        canonical_hash = cse.mapping_hash(mapping)
        key = row_key(row)
        expected_hashes[key] = canonical_hash
        if mapping.get("mapping_sha256_16") != canonical_hash:
            stale_json_hashes += 1
            if repair:
                mapping["mapping_sha256_16"] = canonical_hash
                mapping_path.write_text(
                    json.dumps(mapping, indent=2, ensure_ascii=False),
                    encoding="utf-8",
                )
        if row.get("mapping_sha256_16") != canonical_hash:
            stale_analysis_hashes += 1
            if repair:
                row["mapping_sha256_16"] = canonical_hash

    if repair and stale_analysis_hashes:
        write_csv(analysis_path, analysis_fields, analysis_rows)

    equivalence_fields, equivalence_rows = read_csv(equivalence_path)
    stale_equivalence_hashes = 0
    missing_equivalence_keys = 0
    for row in equivalence_rows:
        expected = expected_hashes.get(row_key(row))
        if expected is None:
            missing_equivalence_keys += 1
            continue
        if row.get("mapping_sha256_16") != expected:
            stale_equivalence_hashes += 1
            if repair:
                row["mapping_sha256_16"] = expected

    if repair and stale_equivalence_hashes:
        write_csv(equivalence_path, equivalence_fields, equivalence_rows)

    return {
        "mapping_count": len(expected_hashes),
        "missing_files": missing_files,
        "stale_json_hashes": stale_json_hashes,
        "stale_analysis_hashes": stale_analysis_hashes,
        "stale_equivalence_hashes": stale_equivalence_hashes,
        "missing_equivalence_keys": missing_equivalence_keys,
    }


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--repo-root",
        type=Path,
        default=Path(__file__).resolve().parents[1],
    )
    parser.add_argument(
        "--analysis",
        type=Path,
        default=Path("results/signed_cse_analysis.csv"),
    )
    parser.add_argument(
        "--equivalence",
        type=Path,
        default=Path("results/signed_cse_equivalence.csv"),
    )
    parser.add_argument("--repair", action="store_true")
    args = parser.parse_args()
    root = args.repo_root.resolve()
    analysis = args.analysis if args.analysis.is_absolute() else root / args.analysis
    equivalence = (
        args.equivalence
        if args.equivalence.is_absolute()
        else root / args.equivalence
    )

    result = repair_artifacts(
        root,
        analysis,
        equivalence,
        repair=args.repair,
    )
    for key, value in result.items():
        print(f"{key.upper()}={value}")

    failures = (
        result["missing_files"]
        + result["stale_json_hashes"]
        + result["stale_analysis_hashes"]
        + result["stale_equivalence_hashes"]
        + result["missing_equivalence_keys"]
    )
    if args.repair:
        follow_up = repair_artifacts(root, analysis, equivalence, repair=False)
        remaining = sum(
            value
            for key, value in follow_up.items()
            if key not in {"mapping_count"}
        )
        print(f"POST_REPAIR_REMAINING={remaining}")
        return 0 if remaining == 0 else 1
    return 0 if failures == 0 else 1


if __name__ == "__main__":
    raise SystemExit(main())
