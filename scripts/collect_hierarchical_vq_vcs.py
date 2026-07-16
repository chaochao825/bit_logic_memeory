#!/usr/bin/env python3
"""Collect archived VCS equivalence runs for hierarchical ternary VQ."""

from __future__ import annotations

import argparse
import csv
import json
import re
from pathlib import Path
from typing import Mapping, Sequence


def parse_sim_summary(text: str) -> dict[str, object]:
    match = re.search(
        r"SIM_SUMMARY\s+(PASS|FAIL)\s+tests=(\d+)\s+comparisons=(\d+)",
        text,
    )
    if not match:
        return {"summary_status": "", "tests": "", "comparisons": ""}
    return {
        "summary_status": match.group(1),
        "tests": int(match.group(2)),
        "comparisons": int(match.group(3)),
    }


def _write_csv(
    path: Path,
    rows: Sequence[Mapping[str, object]],
) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    fields: list[str] = []
    seen: set[str] = set()
    for row in rows:
        for field in row:
            if field not in seen:
                seen.add(field)
                fields.append(field)
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=fields)
        writer.writeheader()
        writer.writerows(rows)


def collect_run(
    archive_root: Path,
    spec: Mapping[str, object],
) -> dict[str, object]:
    run_id = str(spec["run_id"])
    run_dir = archive_root / run_id
    row: dict[str, object] = dict(spec)
    row["archive"] = f"external://eda-archive/{run_id}"
    payload_path = run_dir / "payload.json"
    log_path = (
        run_dir
        / "remote_bundle"
        / "stages"
        / "sim"
        / "artifacts"
        / "log"
        / "codex_sim.log"
    )
    if not payload_path.is_file() or not log_path.is_file():
        row.update(
            {
                "status": "FAIL",
                "failure_reason": "payload or simulation log missing",
            }
        )
        return row
    payload = json.loads(payload_path.read_text(encoding="utf-8-sig"))
    result = payload["results"][0]
    execution = result.get("execution", {})
    analysis = result.get("analysis", {})
    log_text = log_path.read_text(encoding="utf-8", errors="ignore")
    row.update(
        {
            "top_module": result.get("top_module", ""),
            "flist_count": result.get("flist", {}).get("count", ""),
            "returncode": execution.get("returncode", ""),
            "error_markers": execution.get("error_markers", ""),
            "raw_error_markers": execution.get("raw_error_markers", ""),
            "warning_markers": execution.get("warning_markers", ""),
            "duration_seconds": execution.get("duration_seconds", ""),
            "has_pass_marker": analysis.get("has_pass_marker", False),
        }
    )
    row.update(parse_sim_summary(log_text))
    expected_tests = int(spec["expected_tests"])
    expected_comparisons = int(spec["expected_comparisons"])
    healthy = (
        int(row["returncode"]) == 0
        and int(row["error_markers"]) == 0
        and int(row["raw_error_markers"]) == 0
        and int(row["warning_markers"]) == 0
        and bool(row["has_pass_marker"])
        and row["summary_status"] == "PASS"
        and int(row["tests"]) == expected_tests
        and int(row["comparisons"]) == expected_comparisons
    )
    row["status"] = "PASS" if healthy else "FAIL"
    row["failure_reason"] = "" if healthy else "VCS health gate failed"
    return row


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser()
    parser.add_argument("--manifest", type=Path, required=True)
    parser.add_argument("--archive-root", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    return parser


def main() -> int:
    args = build_parser().parse_args()
    specs = json.loads(args.manifest.read_text(encoding="utf-8"))
    rows = [collect_run(args.archive_root, spec) for spec in specs]
    _write_csv(args.output, rows)
    metadata = {
        "manifest": args.manifest.as_posix(),
        "archive_root": "external://eda-archive",
        "run_count": len(rows),
        "failed_runs": [
            row["run_id"] for row in rows if row["status"] != "PASS"
        ],
        "claim_boundary": (
            "The VCS runs establish bit-exact agreement for the generated "
            "16-row by 8-group crop and supplied vectors, not formal "
            "equivalence for every possible artifact."
        ),
    }
    args.output.with_suffix(".metadata.json").write_text(
        json.dumps(metadata, indent=2), encoding="utf-8"
    )
    print(json.dumps(metadata, indent=2))
    return 0 if not metadata["failed_runs"] else 2


if __name__ == "__main__":
    raise SystemExit(main())
