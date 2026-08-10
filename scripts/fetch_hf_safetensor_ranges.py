#!/usr/bin/env python3
"""Fetch selected tensors from a remote safetensors shard with HTTP ranges."""

from __future__ import annotations

import argparse
import hashlib
import json
import re
import struct
import time
import urllib.request
from pathlib import Path
from typing import Mapping, Sequence

import numpy as np


CONTENT_RANGE = re.compile(r"^bytes (\d+)-(\d+)/(\d+)$")
DTYPES: Mapping[str, np.dtype] = {
    "BOOL": np.dtype("?"),
    "I8": np.dtype("i1"),
    "U8": np.dtype("u1"),
    "I16": np.dtype("<i2"),
    "U16": np.dtype("<u2"),
    "I32": np.dtype("<i4"),
    "U32": np.dtype("<u4"),
    "I64": np.dtype("<i8"),
    "U64": np.dtype("<u8"),
    "F16": np.dtype("<f2"),
    "F32": np.dtype("<f4"),
    "F64": np.dtype("<f8"),
}


def _fetch_range(url: str, start: int, end: int, retries: int = 3) -> tuple[bytes, int]:
    if start < 0 or end <= start:
        raise ValueError("HTTP byte range must be nonempty and nonnegative")
    expected = end - start
    last_error: Exception | None = None
    for attempt in range(retries):
        request = urllib.request.Request(
            url,
            headers={
                "Range": f"bytes={start}-{end - 1}",
                "Accept-Encoding": "identity",
                "User-Agent": "bit-logic-memory-range-reader/1",
            },
        )
        try:
            with urllib.request.urlopen(request, timeout=120) as response:
                if response.status != 206:
                    raise ValueError(
                        f"range request returned HTTP {response.status}, expected 206"
                    )
                match = CONTENT_RANGE.match(response.headers.get("Content-Range", ""))
                if not match:
                    raise ValueError("range response is missing a valid Content-Range")
                observed_start, observed_end, total_size = map(int, match.groups())
                if (observed_start, observed_end) != (start, end - 1):
                    raise ValueError("server returned a different byte range")
                payload = response.read(expected + 1)
                if len(payload) != expected:
                    raise ValueError(
                        f"range payload has {len(payload)} bytes, expected {expected}"
                    )
                return payload, total_size
        except Exception as exc:  # pragma: no cover - retry path is network-specific.
            last_error = exc
            if attempt + 1 < retries:
                time.sleep(2**attempt)
    assert last_error is not None
    raise last_error


def fetch_header(url: str) -> tuple[dict[str, object], int, int, bytes]:
    prefix, total_size = _fetch_range(url, 0, 8)
    header_bytes = struct.unpack("<Q", prefix)[0]
    if header_bytes <= 2 or header_bytes > 1 << 30:
        raise ValueError("remote safetensors header length is invalid")
    raw_header, second_total = _fetch_range(url, 8, 8 + header_bytes)
    if second_total != total_size:
        raise ValueError("remote object size changed while reading its header")
    header = json.loads(raw_header.decode("utf-8"))
    if not isinstance(header, dict):
        raise ValueError("safetensors header is not a JSON object")
    return header, int(header_bytes), int(total_size), raw_header


def decode_tensor_payload(
    payload: bytes, dtype_name: str, shape: Sequence[int]
) -> np.ndarray:
    dimensions = tuple(int(value) for value in shape)
    if not dimensions or any(value <= 0 for value in dimensions):
        raise ValueError("tensor shape must contain positive dimensions")
    count = int(np.prod(dimensions, dtype=np.int64))
    if dtype_name == "BF16":
        if len(payload) != count * 2:
            raise ValueError("BF16 tensor payload length does not match its shape")
        words = np.frombuffer(payload, dtype="<u2")
        values = (words.astype(np.uint32) << 16).view(np.float32)
        return values.reshape(dimensions).copy()
    dtype = DTYPES.get(dtype_name)
    if dtype is None:
        raise ValueError(f"unsupported safetensors dtype {dtype_name!r}")
    if len(payload) != count * dtype.itemsize:
        raise ValueError("tensor payload length does not match its shape")
    values = np.frombuffer(payload, dtype=dtype)
    return values.reshape(dimensions).copy()


def fetch_tensors(
    url: str, tensor_names: Sequence[str], output_dir: Path
) -> list[dict[str, object]]:
    header, header_bytes, total_size, raw_header = fetch_header(url)
    data_start = 8 + header_bytes
    output_dir.mkdir(parents=True, exist_ok=True)
    rows: list[dict[str, object]] = []
    for tensor_name in tensor_names:
        entry = header.get(tensor_name)
        if not isinstance(entry, dict):
            raise ValueError(f"tensor {tensor_name!r} is absent from the shard header")
        dtype_name = str(entry.get("dtype"))
        shape = entry.get("shape")
        offsets = entry.get("data_offsets")
        if (
            not isinstance(shape, list)
            or not isinstance(offsets, list)
            or len(offsets) != 2
        ):
            raise ValueError(f"tensor {tensor_name!r} has invalid header metadata")
        relative_start, relative_end = map(int, offsets)
        absolute_start = data_start + relative_start
        absolute_end = data_start + relative_end
        if absolute_start < data_start or absolute_end > total_size:
            raise ValueError(f"tensor {tensor_name!r} points outside the shard")
        payload, observed_total = _fetch_range(url, absolute_start, absolute_end)
        if observed_total != total_size:
            raise ValueError("remote object size changed while fetching tensor data")
        tensor = decode_tensor_payload(payload, dtype_name, shape)
        output_name = tensor_name.replace(".", "_") + ".npy"
        output_path = output_dir / output_name
        np.save(output_path, tensor, allow_pickle=False)
        rows.append(
            {
                "tensor": tensor_name,
                "dtype": dtype_name,
                "shape": list(tensor.shape),
                "data_start": absolute_start,
                "data_end": absolute_end,
                "data_bytes": len(payload),
                "payload_sha256": hashlib.sha256(payload).hexdigest(),
                "output": output_name,
                "output_sha256": hashlib.sha256(output_path.read_bytes()).hexdigest(),
            }
        )
    manifest = {
        "format": "safetensors_http_range_extract_v1",
        "url": url,
        "remote_size": total_size,
        "header_bytes": header_bytes,
        "header_sha256": hashlib.sha256(raw_header).hexdigest(),
        "tensors": rows,
    }
    (output_dir / "range_extract_manifest.json").write_text(
        json.dumps(manifest, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    return rows


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--url", required=True)
    parser.add_argument("--tensor", action="append", required=True)
    parser.add_argument("--output-dir", type=Path, required=True)
    return parser


def main(argv: Sequence[str] | None = None) -> int:
    args = build_parser().parse_args(argv)
    rows = fetch_tensors(args.url, args.tensor, args.output_dir.resolve())
    print(json.dumps(rows, sort_keys=True))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
