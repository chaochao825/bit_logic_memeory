#!/usr/bin/env python3
"""Freeze portable, text-only V4 evidence for publication and review."""

from __future__ import annotations

import argparse
import csv
import json
import re
from pathlib import Path
from typing import Any, Iterable


TEXT_SUFFIXES = {".csv", ".json", ".md"}
ABSOLUTE_WINDOWS_RE = re.compile(r"^[A-Za-z]:[\\/]")
ABSOLUTE_INLINE_RE = re.compile(
    r"(?P<path>(?<![A-Za-z0-9+.-])(?:[A-Za-z]:[\\/]|/(?:home|mnt|tmp)/)"
    r"[^\s`\"'<>]+)"
)
V4_MARKER = "synthesis_calibrated_vq_v4_noleak/"


def _parts_after(value: str, marker: str) -> str | None:
    normalized = value.replace("\\", "/")
    index = normalized.find(marker)
    if index < 0:
        return None
    return normalized[index + len(marker) :].lstrip("/")


def portable_uri(value: str) -> str:
    """Convert one path-valued scalar to a stable external URI."""

    if value.startswith("external://"):
        return value
    normalized = value.replace("\\", "/")
    relative = _parts_after(normalized, V4_MARKER)
    if relative is not None:
        return f"external://v4-work/{relative}"
    checkpoint_marker = "/BitBitforward/"
    if checkpoint_marker in normalized:
        tail = normalized.split(checkpoint_marker, 1)[1].lstrip("/")
        return f"external://bitnet-checkpoint/{tail}"
    if "/.cache/huggingface/" in normalized:
        tail = normalized.split("/.cache/huggingface/", 1)[1].lstrip("/")
        return f"external://huggingface-cache/{tail}"
    if "/zhuoziying/env/" in normalized:
        tail = normalized.split("/zhuoziying/env/", 1)[1].lstrip("/")
        return f"external://conda-env/{tail}"
    if "/EDA_flow/results/" in normalized or "/eda_flow/results/" in normalized:
        run_id = normalized.rstrip("/").split("/")[-1]
        return f"external://eda-archive/{run_id}"
    if normalized.startswith("/home/wangmeiqi/"):
        tail = normalized.split("/home/wangmeiqi/", 1)[1].lstrip("/")
        return f"external://remote210/{tail}"
    if normalized.startswith("/home/asic5/"):
        tail = normalized.split("/home/asic5/", 1)[1].lstrip("/")
        return f"external://eda169/{tail}"
    if normalized.startswith("work/"):
        return f"external://repo-work/{normalized[5:]}"
    if ABSOLUTE_WINDOWS_RE.match(value) or normalized.startswith(("/home/", "/mnt/", "/tmp/")):
        pieces = [part for part in normalized.split("/") if part]
        tail = "/".join(pieces[-4:])
        return f"external://host-path/{tail}"
    return value


def sanitize_scalar(value: str) -> str:
    stripped = value.strip()
    if (
        ABSOLUTE_WINDOWS_RE.match(stripped)
        or stripped.startswith(("/home/", "/mnt/", "/tmp/"))
        or stripped.replace("\\", "/").startswith("work/")
    ):
        return portable_uri(stripped)
    return value


def sanitize_json(value: Any) -> Any:
    if isinstance(value, dict):
        return {key: sanitize_json(item) for key, item in value.items()}
    if isinstance(value, list):
        return [sanitize_json(item) for item in value]
    if isinstance(value, str):
        return sanitize_scalar(value)
    return value


def sanitize_markdown(text: str) -> str:
    return ABSOLUTE_INLINE_RE.sub(
        lambda match: portable_uri(match.group("path").rstrip(".,);]"))
        + match.group("path")[len(match.group("path").rstrip(".,);]")) :],
        text,
    )


def freeze_json(source: Path, target: Path) -> None:
    payload = json.loads(source.read_text(encoding="utf-8"))
    target.write_text(
        json.dumps(sanitize_json(payload), indent=2, sort_keys=True) + "\n",
        encoding="utf-8",
    )


def freeze_csv(source: Path, target: Path) -> None:
    with source.open(encoding="utf-8", newline="") as handle:
        reader = csv.DictReader(handle)
        fieldnames = list(reader.fieldnames or [])
        rows = [
            {key: sanitize_scalar(value) for key, value in row.items()}
            for row in reader
        ]
    with target.open("w", encoding="utf-8", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=fieldnames, lineterminator="\n")
        writer.writeheader()
        writer.writerows(rows)


def freeze_file(source: Path, target: Path) -> None:
    target.parent.mkdir(parents=True, exist_ok=True)
    if source.suffix == ".json":
        freeze_json(source, target)
    elif source.suffix == ".csv":
        freeze_csv(source, target)
    elif source.suffix == ".md":
        target.write_text(
            sanitize_markdown(source.read_text(encoding="utf-8")),
            encoding="utf-8",
        )
    else:
        raise ValueError(f"unsupported publication file: {source}")


def iter_publication_files(source_root: Path) -> Iterable[Path]:
    for path in sorted(source_root.rglob("*")):
        if path.is_file() and path.suffix.lower() in TEXT_SUFFIXES:
            if "logs" not in path.relative_to(source_root).parts:
                yield path


def assert_portable(root: Path) -> None:
    failures: list[str] = []
    for path in iter_publication_files(root):
        text = path.read_text(encoding="utf-8", errors="replace")
        if ABSOLUTE_INLINE_RE.search(text):
            failures.append(path.as_posix())
    if failures:
        raise RuntimeError("absolute paths remain in: " + ", ".join(failures))


def freeze_results(source_root: Path, output_root: Path) -> list[Path]:
    written: list[Path] = []
    for source in iter_publication_files(source_root):
        target = output_root / source.relative_to(source_root)
        freeze_file(source, target)
        written.append(target)

    # Hardware manifests are generated directly in the publication directory.
    # Re-encode them in place after every DC run so local archive paths do not leak.
    hardware_root = output_root / "hardware"
    if hardware_root.exists():
        for path in iter_publication_files(hardware_root):
            freeze_file(path, path)
    assert_portable(output_root)
    return written


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    written = freeze_results(args.source.resolve(), args.output.resolve())
    print(f"FROZEN_FILES={len(written)}")
    print(f"OUTPUT={args.output.resolve()}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
