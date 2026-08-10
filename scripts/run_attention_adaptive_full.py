#!/usr/bin/env python3
"""Run the frozen full-matrix projection-adaptive context experiment."""

from __future__ import annotations

import argparse
import concurrent.futures
import csv
import gc
import hashlib
import json
import math
import os
import platform
import shlex
import shutil
import statistics
import sys
import time
import traceback
from pathlib import Path
from typing import Mapping, Sequence

# Endpoint-level parallelism is explicit. Avoid hidden BLAS oversubscription.
os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
os.environ.setdefault("OMP_NUM_THREADS", "1")
os.environ.setdefault("MKL_NUM_THREADS", "1")

import numpy as np

if __package__:
    from . import context_index_priors
    from . import entropy_task_pq
    from . import synthesis_calibrated_hybrid as hybrid_codec
    from . import vq_attribution
    from . import vq_core
else:
    import context_index_priors
    import entropy_task_pq
    import synthesis_calibrated_hybrid as hybrid_codec
    import vq_attribution
    import vq_core


def _sha256_file(path: Path, chunk_bytes: int = 8 * 1024 * 1024) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as handle:
        while True:
            chunk = handle.read(chunk_bytes)
            if not chunk:
                break
            digest.update(chunk)
    return digest.hexdigest()


def _array_sha256(values: np.ndarray) -> str:
    array = np.ascontiguousarray(values)
    return hashlib.sha256(array.tobytes()).hexdigest()


def _write_json(path: Path, payload: Mapping[str, object]) -> None:
    if path.exists():
        raise FileExistsError(f"refusing to overwrite {path}")
    path.parent.mkdir(parents=True, exist_ok=True)
    temporary = path.with_suffix(path.suffix + f".tmp.{os.getpid()}")
    temporary.write_text(
        json.dumps(payload, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    os.replace(temporary, path)


def _write_csv(path: Path, rows: Sequence[Mapping[str, object]]) -> None:
    if path.exists():
        raise FileExistsError(f"refusing to overwrite {path}")
    fields: list[str] = []
    for row in rows:
        for key in row:
            if key not in fields:
                fields.append(key)
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=fields)
        writer.writeheader()
        writer.writerows(rows)


def _percentile(values: Sequence[float], quantile: float) -> float:
    array = np.asarray(values, dtype=np.float64)
    if array.size == 0:
        return float("nan")
    return float(np.quantile(array, quantile, method="linear"))


def _row_split(rows: int, fraction: float, seed: int) -> tuple[np.ndarray, np.ndarray]:
    if not 0.0 < fraction < 1.0:
        raise ValueError("row split fraction must lie in (0, 1)")
    fit_count = int(math.floor(rows * fraction))
    if fit_count <= 0 or fit_count >= rows:
        raise ValueError("row split leaves an empty partition")
    order = np.random.default_rng(seed).permutation(rows)
    return np.sort(order[:fit_count]), np.sort(order[fit_count:])


def _endpoint_seed(protocol: Mapping[str, object], layer: int, projection: str) -> int:
    projections = list(protocol["endpoint_contract"]["projections"])
    base = int(protocol["representation_contract"]["seed"])
    return base + int(layer) * 1000 + projections.index(projection) * 10


def _control_seed(
    protocol: Mapping[str, object],
    layer: int,
    projection: str,
    kind: str,
    replicate: int,
) -> int:
    projections = list(protocol["endpoint_contract"]["projections"])
    kinds = list(protocol["control_contract"]["kinds"])
    base = int(protocol["control_contract"]["seed_base"])
    return (
        base
        + kinds.index(kind) * 1_000_000
        + int(replicate) * 10_000
        + int(layer) * 100
        + projections.index(projection)
    )


def _tensor_name(protocol: Mapping[str, object], layer: int, projection: str) -> str:
    template = protocol["endpoint_contract"]["tensor_templates"][projection]
    return str(template).format(layer=int(layer))


class CheckpointReader:
    """Lazily read one tensor at a time from an indexed safetensors checkpoint."""

    def __init__(self, root: Path, index_name: str):
        self.root = root.resolve()
        self.index_path = self.root / index_name
        if not self.index_path.is_file():
            raise FileNotFoundError(self.index_path)
        index = json.loads(self.index_path.read_text(encoding="utf-8"))
        self.weight_map = dict(index.get("weight_map", {}))
        if not self.weight_map:
            raise ValueError("checkpoint index has no weight_map")

    def describe_tensor(self, tensor_name: str) -> dict[str, object]:
        if tensor_name not in self.weight_map:
            raise KeyError(f"tensor not in checkpoint index: {tensor_name}")
        shard = self.root / self.weight_map[tensor_name]
        if not shard.is_file():
            raise FileNotFoundError(shard)
        stat = shard.stat()
        return {
            "tensor_name": tensor_name,
            "checkpoint_index": str(self.index_path),
            "checkpoint_index_sha256": _sha256_file(self.index_path),
            "shard_name": shard.name,
            "shard_size_bytes": int(stat.st_size),
            "shard_mtime_ns": int(stat.st_mtime_ns),
        }

    def load_float32(self, tensor_name: str) -> tuple[np.ndarray, dict[str, object]]:
        try:
            import torch
            from safetensors import safe_open
        except ImportError as exc:  # pragma: no cover - exercised on server 210.
            raise RuntimeError("torch and safetensors are required") from exc
        metadata = self.describe_tensor(tensor_name)
        shard = self.root / str(metadata["shard_name"])
        with safe_open(shard, framework="pt", device="cpu") as handle:
            tensor = handle.get_tensor(tensor_name)
            metadata["checkpoint_dtype"] = str(tensor.dtype)
            metadata["checkpoint_shape"] = [int(value) for value in tensor.shape]
            values = tensor.detach().to(dtype=torch.float32).contiguous().numpy()
        if values.ndim != 2 or not np.isfinite(values).all():
            raise ValueError(f"checkpoint tensor is not a finite matrix: {tensor_name}")
        return values, metadata


def ternarize_mean_abs(values: np.ndarray) -> tuple[np.ndarray, float]:
    matrix = np.asarray(values, dtype=np.float32)
    if matrix.ndim != 2 or not np.isfinite(matrix).all():
        raise ValueError("ternarization requires a finite matrix")
    scale = float(np.mean(np.abs(matrix), dtype=np.float64))
    if not math.isfinite(scale) or scale <= 0.0:
        result = np.zeros(matrix.shape, dtype=np.int8)
        return result, 0.0
    np.divide(matrix, scale, out=matrix)
    np.rint(matrix, out=matrix)
    np.clip(matrix, -1.0, 1.0, out=matrix)
    ternary = matrix.astype(np.int8)
    return vq_core.validate_ternary(ternary, "checkpoint ternary weight"), scale


def _fit_representation(
    weights: np.ndarray,
    contract: Mapping[str, object],
    seed: int,
) -> tuple[vq_attribution.QuantizedRepresentation, dict[str, object]]:
    blocks, layout = vq_core.blockify_rows(weights, int(contract["vector_dim"]))
    if layout.padded_cols != layout.cols:
        raise ValueError("decision endpoint columns must be divisible by vector_dim")
    flat, group_ids = vq_core.flatten_blocks(blocks)
    started = time.perf_counter()
    fit = vq_core.fit_product_ternary_vq(
        flat,
        group_ids,
        subvector_dim=int(contract["subvector_dim"]),
        k=int(contract["requested_k"]),
        distortion_type=str(contract["distortion"]),
        entropy_lambda=float(contract["entropy_lambda"]),
        seed=int(seed),
        max_iterations=int(contract["max_iterations"]),
        max_train_blocks=int(contract["max_train_blocks"]),
        chunk_size=int(contract["chunk_size"]),
    )
    representation = entropy_task_pq.canonicalize_representation(
        vq_attribution.representation_from_product_fit(fit, layout)
    )
    reconstructed = vq_attribution.reconstruct_representation(representation)
    difference = reconstructed.astype(np.int16) - weights.astype(np.int16)
    metadata = {
        "fit_seconds": time.perf_counter() - started,
        "active_ks": [int(book.shape[0]) for book in representation.codebooks],
        "index_sha256": _array_sha256(representation.indices),
        "reconstruction_sha256": vq_attribution.matrix_digest(reconstructed).hex(),
        "ternary_accuracy": float(np.mean(reconstructed == weights)),
        "weight_mse": float(np.mean(difference.astype(np.float64) ** 2)),
    }
    return representation, metadata


def assign_frozen_product_codebooks(
    weights: np.ndarray,
    reference: vq_attribution.QuantizedRepresentation,
    *,
    chunk_size: int,
) -> tuple[vq_attribution.QuantizedRepresentation, dict[str, object]]:
    """Assign a new source to fixed real-trained product codebooks."""

    blocks, layout = vq_core.blockify_rows(weights, reference.layout.vector_dim)
    if (
        layout.rows != reference.layout.rows
        or layout.cols != reference.layout.cols
        or layout.group_count != reference.layout.group_count
        or layout.padded_cols != layout.cols
    ):
        raise ValueError("control source geometry differs from the real representation")
    flat, group_ids = vq_core.flatten_blocks(blocks)
    product_count = len(reference.codebooks)
    subvector_dim = reference.layout.vector_dim // product_count
    indices = np.empty((flat.shape[0], product_count), dtype=np.int32)
    block_error = np.zeros(flat.shape[0], dtype=np.float64)
    started = time.perf_counter()
    for component, codebook in enumerate(reference.codebooks):
        start = component * subvector_dim
        end = start + subvector_dim
        component_indices, component_error = vq_core.assign_codewords(
            flat[:, start:end],
            codebook,
            group_ids,
            distortion_type="mse",
            chunk_size=int(chunk_size),
        )
        indices[:, component] = component_indices
        block_error += component_error
    representation = vq_attribution.QuantizedRepresentation(
        method="pq",
        layout=layout,
        codebooks=tuple(book.copy() for book in reference.codebooks),
        indices=indices,
    ).validated()
    reconstructed = vq_attribution.reconstruct_representation(representation)
    difference = reconstructed.astype(np.int16) - weights.astype(np.int16)
    return representation, {
        "assignment_seconds": time.perf_counter() - started,
        "index_sha256": _array_sha256(indices),
        "reconstruction_sha256": vq_attribution.matrix_digest(reconstructed).hex(),
        "ternary_accuracy": float(np.mean(reconstructed == weights)),
        "weight_mse": float(np.mean(difference.astype(np.float64) ** 2)),
        "mean_block_squared_error": float(block_error.mean()),
    }


def _save_representation(
    path: Path,
    representation: vq_attribution.QuantizedRepresentation,
    metadata: Mapping[str, object],
) -> None:
    if path.exists():
        raise FileExistsError(path)
    arrays: dict[str, object] = {
        "indices": np.asarray(representation.indices, dtype=np.int32),
        "valid_dims": np.asarray(representation.layout.valid_dims, dtype=np.int32),
        "metadata_json": json.dumps(metadata, sort_keys=True),
    }
    for component, codebook in enumerate(representation.codebooks):
        arrays[f"codebook_{component}"] = np.asarray(codebook, dtype=np.int8)
    np.savez_compressed(path, **arrays)


def _encode_stream(
    path: Path,
    weights: np.ndarray,
    representation: vq_attribution.QuantizedRepresentation,
    *,
    method: str,
    labels: np.ndarray | None,
) -> tuple[bytes, dict[str, object]]:
    if path.exists():
        raise FileExistsError(path)
    started = time.perf_counter()
    stream, reconstructed, accounting, canonical = (
        context_index_priors.encode_context_pq_stream(
            weights,
            representation,
            method=method,
            labels=labels,
            verify=True,
        )
    )
    expected = vq_attribution.reconstruct_representation(representation)
    if not np.array_equal(reconstructed, expected):
        raise AssertionError("context stream changed reconstruction")
    if not np.array_equal(
        reconstructed, vq_attribution.reconstruct_representation(canonical)
    ):
        raise AssertionError("canonical index remap changed reconstruction")
    provenance_pass = True
    for canonical_book, source_book in zip(
        canonical.codebooks, representation.codebooks
    ):
        for codeword in canonical_book:
            if not np.any(np.all(source_book == codeword[None, :], axis=1)):
                provenance_pass = False
                break
    if not provenance_pass:
        raise AssertionError("canonicalization introduced a new codeword")
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(stream)
    accounting = dict(accounting)
    accounting.update(
        {
            "path": str(path),
            "encode_verify_seconds": time.perf_counter() - started,
            "file_size_verified": path.stat().st_size == len(stream),
            "file_sha256": _sha256_file(path),
            "canonical_index_remap": not np.array_equal(
                canonical.indices, representation.indices
            ),
            "input_active_ks": [
                int(book.shape[0]) for book in representation.codebooks
            ],
            "canonical_active_ks": [
                int(book.shape[0]) for book in canonical.codebooks
            ],
            "canonical_codebook_provenance_pass": provenance_pass,
        }
    )
    if accounting["file_sha256"] != accounting["stream_sha256"]:
        raise AssertionError("written stream digest differs from encoder digest")
    return stream, accounting


def _load_saved_codebooks(path: Path) -> tuple[np.ndarray, ...]:
    with np.load(path, allow_pickle=False) as payload:
        keys = sorted(
            (key for key in payload.files if key.startswith("codebook_")),
            key=lambda key: int(key.rsplit("_", 1)[1]),
        )
        return tuple(np.asarray(payload[key], dtype=np.int8).copy() for key in keys)


def _validate_cached_stream(
    path: Path,
    accounting: Mapping[str, object],
    source_codebooks: Sequence[np.ndarray],
) -> tuple[str, str]:
    if not path.is_file():
        raise FileNotFoundError(f"cached stream is missing: {path}")
    stream = path.read_bytes()
    if len(stream) != int(accounting["total_bytes"]):
        raise AssertionError(f"cached stream size changed: {path}")
    digest = hashlib.sha256(stream).hexdigest()
    if digest != str(accounting["stream_sha256"]):
        raise AssertionError(f"cached stream digest changed: {path}")
    reconstructed, metadata, representation, _ = (
        context_index_priors.decode_context_pq_stream(stream)
    )
    reconstruction_digest = vq_attribution.matrix_digest(reconstructed).hex()
    if reconstruction_digest != str(accounting["reconstruction_sha256"]):
        raise AssertionError(f"cached reconstruction digest changed: {path}")
    if str(metadata["source_sha256"]) != str(accounting["source_sha256"]):
        raise AssertionError(f"cached source digest changed: {path}")
    if str(metadata["method"]) != str(accounting["method"]):
        raise AssertionError(f"cached entropy method changed: {path}")
    if len(representation.codebooks) != len(source_codebooks):
        raise AssertionError(f"cached product-codebook count changed: {path}")
    for cached_book, source_book in zip(representation.codebooks, source_codebooks):
        for codeword in cached_book:
            if not np.any(np.all(source_book == codeword[None, :], axis=1)):
                raise AssertionError(
                    f"cached stream contains a codeword outside its representation: {path}"
                )
    return reconstruction_digest, str(metadata["source_sha256"])


def _validate_cached_endpoint(
    *,
    protocol: Mapping[str, object],
    endpoint_dir: Path,
    cached: Mapping[str, object],
    checkpoint_override: str | None,
    layer: int,
    projection: str,
) -> None:
    expected_endpoint = f"layer{int(layer)}_{projection}"
    if str(cached.get("endpoint")) != expected_endpoint:
        raise AssertionError("cached endpoint identity differs from the frozen contract")

    checkpoint_contract = protocol["source_contract"]
    checkpoint_root = Path(
        checkpoint_override or str(checkpoint_contract["checkpoint_root"])
    )
    reader = CheckpointReader(
        checkpoint_root, str(checkpoint_contract["checkpoint_index"])
    )
    tensor_name = _tensor_name(protocol, int(layer), projection)
    float_weights, current_source = reader.load_float32(tensor_name)
    weights, ternary_scale = ternarize_mean_abs(float_weights)
    recorded_source = cached["source"]
    if vq_attribution.matrix_digest(weights).hex() != str(
        recorded_source["ternary_sha256"]
    ):
        raise AssertionError("cached endpoint no longer matches the checkpoint tensor")
    if [int(value) for value in weights.shape] != [
        int(value) for value in recorded_source["ternary_shape"]
    ]:
        raise AssertionError("cached checkpoint shape changed")
    if not math.isclose(
        ternary_scale,
        float(recorded_source["ternary_scale"]),
        rel_tol=0.0,
        abs_tol=1e-12,
    ):
        raise AssertionError("cached ternarization scale changed")
    for key in (
        "checkpoint_index_sha256",
        "shard_name",
        "shard_size_bytes",
        "shard_mtime_ns",
        "tensor_name",
    ):
        if current_source[key] != recorded_source[key]:
            raise AssertionError(f"cached checkpoint metadata changed: {key}")
    del float_weights, weights
    gc.collect()

    representation_path = endpoint_dir / "representation.npz"
    if not representation_path.is_file():
        raise FileNotFoundError(representation_path)
    if _sha256_file(representation_path) != str(cached["representation_sha256"]):
        raise AssertionError("cached representation digest changed")
    source_codebooks = _load_saved_codebooks(representation_path)

    stream_paths = {
        "global": endpoint_dir / "streams" / "global.ctxpq",
        "adaptive": (
            endpoint_dir / "streams" / "adaptive.ctxpq"
            if str(cached["dispatch_method"]) == "row_histogram"
            else endpoint_dir / "streams" / "global.ctxpq"
        ),
    }
    validated: dict[Path, tuple[str, str]] = {}
    for method in ("global", "adaptive"):
        path = stream_paths[method].resolve()
        if path not in validated:
            validated[path] = _validate_cached_stream(
                path, cached[method], source_codebooks
            )
        reconstruction_digest, source_digest = validated[path]
        if reconstruction_digest != str(cached[method]["reconstruction_sha256"]):
            raise AssertionError(f"cached {method} reconstruction differs")
        if source_digest != str(recorded_source["ternary_sha256"]):
            raise AssertionError(f"cached {method} stream names a different source")
    if (
        str(cached["global"]["reconstruction_sha256"])
        != str(cached["adaptive"]["reconstruction_sha256"])
    ):
        raise AssertionError("cached global/adaptive reconstructions differ")

    controls_path = endpoint_dir / "controls.csv"
    with controls_path.open(newline="", encoding="utf-8") as handle:
        control_rows = list(csv.DictReader(handle))
    if len(control_rows) != int(cached["control_count"]):
        raise AssertionError("cached control cardinality changed")
    controls_dir = endpoint_dir / "streams" / "controls"
    expected_control_paths: set[Path] = set()
    for row in control_rows:
        stem = (
            f"{row['source_kind']}_r{int(row['replicate']):02d}_s{int(row['seed'])}"
        )
        for method in ("global", "adaptive"):
            path = controls_dir / f"{stem}_{method}.ctxpq"
            expected_control_paths.add(path.resolve())
            if not path.is_file():
                raise FileNotFoundError(path)
            if path.stat().st_size * 8 != int(row[f"{method}_total_bits"]):
                raise AssertionError(f"cached control size changed: {path}")
            if _sha256_file(path) != str(row[f"{method}_stream_sha256"]):
                raise AssertionError(f"cached control digest changed: {path}")
    observed_control_paths = {
        path.resolve() for path in controls_dir.glob("*.ctxpq")
    }
    if observed_control_paths != expected_control_paths:
        raise AssertionError("cached control stream set changed")


def _timed_decode(stream: bytes, repetitions: int, warmups: int) -> dict[str, object]:
    for _ in range(int(warmups)):
        context_index_priors.decode_context_pq_stream(stream)
    timings = []
    reconstruction_sha256 = ""
    for _ in range(int(repetitions)):
        started = time.perf_counter()
        reconstructed, metadata, _, _ = context_index_priors.decode_context_pq_stream(
            stream
        )
        timings.append(time.perf_counter() - started)
        reconstruction_sha256 = str(metadata["reconstruction_sha256"])
        del reconstructed
    return {
        "decode_repetitions": int(repetitions),
        "decode_seconds": timings,
        "median_decode_seconds": float(statistics.median(timings)),
        "p95_decode_seconds": _percentile(timings, 0.95),
        "reconstruction_sha256": reconstruction_sha256,
    }


def _timed_decode_pair(
    global_stream: bytes,
    adaptive_stream: bytes,
    repetitions: int,
    warmups: int,
) -> tuple[dict[str, object], dict[str, object]]:
    for _ in range(int(warmups)):
        context_index_priors.decode_context_pq_stream(global_stream)
        context_index_priors.decode_context_pq_stream(adaptive_stream)
    timings: dict[str, list[float]] = {"global": [], "adaptive": []}
    reconstruction_sha256: dict[str, str] = {}
    orders = []
    for replicate in range(int(repetitions)):
        order = (
            ("global", "adaptive")
            if replicate % 2 == 0
            else ("adaptive", "global")
        )
        orders.append("->".join(order))
        for method in order:
            stream = global_stream if method == "global" else adaptive_stream
            started = time.perf_counter()
            reconstructed, metadata, _, _ = (
                context_index_priors.decode_context_pq_stream(stream)
            )
            timings[method].append(time.perf_counter() - started)
            reconstruction_sha256[method] = str(metadata["reconstruction_sha256"])
            del reconstructed
    result = []
    for method in ("global", "adaptive"):
        values = timings[method]
        result.append(
            {
                "decode_repetitions": int(repetitions),
                "decode_seconds": values,
                "median_decode_seconds": float(statistics.median(values)),
                "p95_decode_seconds": _percentile(values, 0.95),
                "reconstruction_sha256": reconstruction_sha256[method],
                "paired_decode_orders": orders,
            }
        )
    return result[0], result[1]


def _timed_read_decode(path: Path, repetitions: int, warmups: int) -> dict[str, object]:
    for _ in range(int(warmups)):
        context_index_priors.decode_context_pq_stream(path.read_bytes())
    timings = []
    for _ in range(int(repetitions)):
        started = time.perf_counter()
        context_index_priors.decode_context_pq_stream(path.read_bytes())
        timings.append(time.perf_counter() - started)
    return {
        "read_decode_seconds": timings,
        "median_read_decode_seconds": float(statistics.median(timings)),
        "p95_read_decode_seconds": _percentile(timings, 0.95),
        "read_cache_note": "OS page cache was not flushed; this is a warm read-plus-decode measurement",
    }


def _benchmark_packed_ternary(
    path: Path,
    weights: np.ndarray,
    repetitions: int,
    warmups: int,
) -> dict[str, object]:
    payload = hybrid_codec.pack_ternary(weights)
    if path.exists():
        raise FileExistsError(path)
    path.write_bytes(payload)
    for _ in range(int(warmups)):
        hybrid_codec.unpack_ternary(payload, weights.size)
    timings = []
    for _ in range(int(repetitions)):
        started = time.perf_counter()
        decoded = hybrid_codec.unpack_ternary(payload, weights.size)
        timings.append(time.perf_counter() - started)
    if not np.array_equal(decoded.reshape(weights.shape), weights):
        raise AssertionError("packed ternary baseline did not round-trip")
    return {
        "method": "packed_base3_exact_ternary",
        "total_bytes": len(payload),
        "total_bpw": len(payload) * 8.0 / weights.size,
        "median_decode_seconds": float(statistics.median(timings)),
        "p95_decode_seconds": _percentile(timings, 0.95),
        "decode_seconds": timings,
        "roundtrip": True,
        "file_sha256": _sha256_file(path),
    }


def _benchmark_pair(
    global_path: Path,
    global_stream: bytes,
    adaptive_path: Path,
    adaptive_stream: bytes,
    *,
    weight_count: int,
    repetitions: int,
    warmups: int,
) -> dict[str, object]:
    if adaptive_path.resolve() == global_path.resolve():
        global_timing = _timed_decode(global_stream, repetitions, warmups)
        global_read = _timed_read_decode(global_path, repetitions, warmups)
        adaptive_timing = dict(global_timing)
        adaptive_read = dict(global_read)
    else:
        global_timing, adaptive_timing = _timed_decode_pair(
            global_stream, adaptive_stream, repetitions, warmups
        )
        global_read = _timed_read_decode(global_path, repetitions, warmups)
        adaptive_read = _timed_read_decode(adaptive_path, repetitions, warmups)
    saved_bytes = len(global_stream) - len(adaptive_stream)
    extra_decode = (
        float(adaptive_timing["median_decode_seconds"])
        - float(global_timing["median_decode_seconds"])
    )
    if saved_bytes > 0 and extra_decode > 0.0:
        break_even = saved_bytes / extra_decode
        break_even_status = "adaptive wins below this I/O bandwidth"
    elif saved_bytes >= 0 and extra_decode <= 0.0:
        break_even = None
        break_even_status = "adaptive is no larger and did not decode slower in this run"
    else:
        break_even = None
        break_even_status = "no storage-side break-even advantage"
    return {
        "weight_count": int(weight_count),
        "global_bytes": len(global_stream),
        "adaptive_bytes": len(adaptive_stream),
        "saved_bytes": int(saved_bytes),
        "global": {**global_timing, **global_read},
        "adaptive": {**adaptive_timing, **adaptive_read},
        "extra_adaptive_decode_seconds": extra_decode,
        "io_break_even_bandwidth_bytes_per_second": break_even,
        "io_break_even_status": break_even_status,
        "global_decode_weights_per_second": weight_count
        / float(global_timing["median_decode_seconds"]),
        "adaptive_decode_weights_per_second": weight_count
        / float(adaptive_timing["median_decode_seconds"]),
    }


def _projection_scope(protocol: Mapping[str, object], layer: int) -> str:
    endpoint = protocol["endpoint_contract"]
    if layer in [int(value) for value in endpoint["development_layers"]]:
        return "development"
    if layer in [int(value) for value in endpoint["confirmation_layers"]]:
        return "confirmation"
    raise ValueError(f"layer {layer} is outside the frozen endpoint contract")


def run_endpoint(
    protocol_path: str,
    output_root: str,
    checkpoint_override: str | None,
    layer: int,
    projection: str,
) -> dict[str, object]:
    protocol_file = Path(protocol_path).resolve()
    protocol = json.loads(protocol_file.read_text(encoding="utf-8"))
    root = Path(output_root).resolve()
    endpoint_name = f"layer{int(layer)}_{projection}"
    endpoint_dir = root / "endpoints" / endpoint_name
    result_path = endpoint_dir / "result.json"
    if result_path.is_file():
        cached = json.loads(result_path.read_text(encoding="utf-8"))
        _validate_cached_endpoint(
            protocol=protocol,
            endpoint_dir=endpoint_dir,
            cached=cached,
            checkpoint_override=checkpoint_override,
            layer=int(layer),
            projection=projection,
        )
        print(f"VALIDATED CACHED {endpoint_name}", flush=True)
        return cached
    if endpoint_dir.exists() and any(endpoint_dir.iterdir()):
        raise FileExistsError(f"incomplete nonempty endpoint directory: {endpoint_dir}")
    endpoint_dir.mkdir(parents=True, exist_ok=True)
    (endpoint_dir / "streams" / "controls").mkdir(parents=True)

    started_endpoint = time.perf_counter()
    checkpoint_contract = protocol["source_contract"]
    checkpoint_root = Path(
        checkpoint_override or str(checkpoint_contract["checkpoint_root"])
    )
    reader = CheckpointReader(
        checkpoint_root, str(checkpoint_contract["checkpoint_index"])
    )
    tensor_name = _tensor_name(protocol, int(layer), projection)
    float_weights, source_metadata = reader.load_float32(tensor_name)
    weights, ternary_scale = ternarize_mean_abs(float_weights)
    del float_weights
    gc.collect()
    if weights.shape[1] % int(protocol["representation_contract"]["vector_dim"]):
        raise ValueError(f"{endpoint_name} columns are not vector-dimension divisible")
    source_metadata.update(
        {
            "ternary_rule": str(checkpoint_contract["ternary_rule"]),
            "ternary_scale": ternary_scale,
            "ternary_shape": [int(value) for value in weights.shape],
            "ternary_sha256": vq_attribution.matrix_digest(weights).hex(),
            "count_neg": int(np.count_nonzero(weights == -1)),
            "count_zero": int(np.count_nonzero(weights == 0)),
            "count_pos": int(np.count_nonzero(weights == 1)),
            "fallback_used": False,
        }
    )
    fit_rows, heldout_rows = _row_split(
        weights.shape[0],
        float(protocol["row_split"]["fit_fraction"]),
        int(protocol["row_split"]["seed"]),
    )
    representation, fit_metadata = _fit_representation(
        weights,
        protocol["representation_contract"],
        _endpoint_seed(protocol, int(layer), projection),
    )
    representation_metadata = {
        "endpoint": endpoint_name,
        "source": source_metadata,
        "fit": fit_metadata,
        "contract": protocol["representation_contract"],
    }
    representation_path = endpoint_dir / "representation.npz"
    _save_representation(representation_path, representation, representation_metadata)

    active_ks = tuple(int(book.shape[0]) for book in representation.codebooks)
    global_path = endpoint_dir / "streams" / "global.ctxpq"
    global_stream, global_accounting = _encode_stream(
        global_path, weights, representation, method="global", labels=None
    )
    dispatch = dict(protocol["dispatch_contract"][projection])
    dispatch_method = str(dispatch["method"])
    labels: np.ndarray | None = None
    partition_metadata: Mapping[str, object] = {}
    heldout_score: Mapping[str, object] = {}
    if dispatch_method == "row_histogram":
        partition = context_index_priors.fit_context_partition(
            "row_histogram",
            weights=weights,
            indices=representation.indices,
            group_count=representation.layout.group_count,
            active_ks=active_ks,
            fit_rows=fit_rows,
            classes=int(dispatch["classes"]),
        )
        labels = partition.labels
        partition_metadata = partition.metadata
        heldout_score = context_index_priors.score_heldout_context(
            representation.indices,
            rows=representation.layout.rows,
            group_count=representation.layout.group_count,
            active_ks=active_ks,
            method="row_histogram",
            labels=labels,
            fit_rows=fit_rows,
            heldout_rows=heldout_rows,
        )
        np.savez_compressed(
            endpoint_dir / "row_partition.npz",
            labels=labels,
            fit_rows=fit_rows,
            heldout_rows=heldout_rows,
            metadata_json=json.dumps(partition.metadata, sort_keys=True),
        )
        adaptive_path = endpoint_dir / "streams" / "adaptive.ctxpq"
        adaptive_stream, adaptive_accounting = _encode_stream(
            adaptive_path,
            weights,
            representation,
            method="row_histogram",
            labels=labels,
        )
    elif dispatch_method == "global":
        adaptive_path = global_path
        adaptive_stream = global_stream
        adaptive_accounting = dict(global_accounting)
        adaptive_accounting["path"] = str(global_path)
    else:
        raise ValueError(f"unsupported frozen dispatch method {dispatch_method}")

    performance = protocol["performance_contract"]
    benchmark = _benchmark_pair(
        global_path,
        global_stream,
        adaptive_path,
        adaptive_stream,
        weight_count=weights.size,
        repetitions=int(performance["decode_repetitions"]),
        warmups=int(performance["decode_warmups"]),
    )
    benchmark["packed_ternary"] = _benchmark_packed_ternary(
        endpoint_dir / "streams" / "packed_ternary.bin",
        weights,
        int(performance["decode_repetitions"]),
        int(performance["decode_warmups"]),
    )

    control_rows: list[dict[str, object]] = []
    scope = _projection_scope(protocol, int(layer))
    if dispatch_method == "row_histogram":
        count_key = f"{scope}_seed_count"
        seed_count = int(protocol["control_contract"][count_key])
        for kind in protocol["control_contract"]["kinds"]:
            for replicate in range(seed_count):
                seed = _control_seed(
                    protocol, int(layer), projection, str(kind), replicate
                )
                control_weights = vq_attribution.generate_source(
                    weights, str(kind), seed=seed
                )
                audit = vq_attribution.audit_source(
                    weights, control_weights, kind=str(kind), seed=seed
                )
                if not bool(audit["invariant_pass"]):
                    raise AssertionError(f"control invariant failed: {audit}")
                control_representation, control_fit = assign_frozen_product_codebooks(
                    control_weights,
                    representation,
                    chunk_size=int(protocol["representation_contract"]["chunk_size"]),
                )
                control_partition = context_index_priors.fit_context_partition(
                    "row_histogram",
                    weights=control_weights,
                    indices=control_representation.indices,
                    group_count=control_representation.layout.group_count,
                    active_ks=active_ks,
                    fit_rows=fit_rows,
                    classes=int(dispatch["classes"]),
                )
                control_score = context_index_priors.score_heldout_context(
                    control_representation.indices,
                    rows=control_representation.layout.rows,
                    group_count=control_representation.layout.group_count,
                    active_ks=active_ks,
                    method="row_histogram",
                    labels=control_partition.labels,
                    fit_rows=fit_rows,
                    heldout_rows=heldout_rows,
                )
                stem = f"{kind}_r{replicate:02d}_s{seed}"
                control_global_path = (
                    endpoint_dir / "streams" / "controls" / f"{stem}_global.ctxpq"
                )
                _, control_global = _encode_stream(
                    control_global_path,
                    control_weights,
                    control_representation,
                    method="global",
                    labels=None,
                )
                control_adaptive_path = (
                    endpoint_dir / "streams" / "controls" / f"{stem}_adaptive.ctxpq"
                )
                _, control_adaptive = _encode_stream(
                    control_adaptive_path,
                    control_weights,
                    control_representation,
                    method="row_histogram",
                    labels=control_partition.labels,
                )
                control_rows.append(
                    {
                        "endpoint": endpoint_name,
                        "evaluation_scope": scope,
                        "layer": int(layer),
                        "projection": projection,
                        "source_kind": str(kind),
                        "replicate": int(replicate),
                        "seed": int(seed),
                        "weight_count": int(control_weights.size),
                        "global_total_bits": int(control_global["total_bits"]),
                        "adaptive_total_bits": int(control_adaptive["total_bits"]),
                        "physical_gain_bpw": (
                            int(control_global["total_bits"])
                            - int(control_adaptive["total_bits"])
                        )
                        / control_weights.size,
                        "global_roundtrip": bool(
                            control_global["decoder_exact_reconstruction"]
                        ),
                        "adaptive_roundtrip": bool(
                            control_adaptive["decoder_exact_reconstruction"]
                        ),
                        "global_codebook_provenance_pass": bool(
                            control_global["canonical_codebook_provenance_pass"]
                        ),
                        "adaptive_codebook_provenance_pass": bool(
                            control_adaptive["canonical_codebook_provenance_pass"]
                        ),
                        "global_stream_sha256": control_global["stream_sha256"],
                        "adaptive_stream_sha256": control_adaptive["stream_sha256"],
                        "heldout_net_gain_bpw": float(
                            control_score["heldout_net_gain_bpw"]
                        ),
                        **{f"audit_{key}": value for key, value in audit.items()},
                        **{f"assignment_{key}": value for key, value in control_fit.items()},
                    }
                )
                del control_weights, control_representation
                gc.collect()

    _write_csv(endpoint_dir / "controls.csv", control_rows)
    result = {
        "endpoint": endpoint_name,
        "evaluation_scope": scope,
        "layer": int(layer),
        "projection": projection,
        "dispatch_method": dispatch_method,
        "dispatch": dispatch,
        "rows": int(weights.shape[0]),
        "cols": int(weights.shape[1]),
        "weight_count": int(weights.size),
        "source": source_metadata,
        "fit": fit_metadata,
        "partition": dict(partition_metadata),
        "heldout": dict(heldout_score),
        "global": global_accounting,
        "adaptive": adaptive_accounting,
        "physical_gain_bits": int(global_accounting["total_bits"])
        - int(adaptive_accounting["total_bits"]),
        "physical_gain_bpw": (
            int(global_accounting["total_bits"])
            - int(adaptive_accounting["total_bits"])
        )
        / weights.size,
        "all_real_streams_roundtrip": bool(
            global_accounting["decoder_exact_reconstruction"]
            and adaptive_accounting["decoder_exact_reconstruction"]
        ),
        "all_control_streams_roundtrip": all(
            bool(
                row["global_roundtrip"]
                and row["adaptive_roundtrip"]
                and row["global_codebook_provenance_pass"]
                and row["adaptive_codebook_provenance_pass"]
            )
            for row in control_rows
        ),
        "control_count": len(control_rows),
        "representation_path": str(representation_path),
        "representation_sha256": _sha256_file(representation_path),
        "benchmark": benchmark,
        "endpoint_seconds": time.perf_counter() - started_endpoint,
    }
    _write_json(result_path, result)
    print(
        f"PASS {endpoint_name}: gain={result['physical_gain_bpw']:.6f} bpw "
        f"seconds={result['endpoint_seconds']:.1f}",
        flush=True,
    )
    return result


def _weighted_gain(rows: Sequence[Mapping[str, object]]) -> float:
    weight_count = sum(int(row["weight_count"]) for row in rows)
    if weight_count <= 0:
        return float("nan")
    gain_bits = sum(int(row["physical_gain_bits"]) for row in rows)
    return gain_bits / weight_count


def _control_aggregate_rows(
    control_rows: Sequence[Mapping[str, object]],
    *,
    scope: str,
    kind: str,
) -> list[dict[str, object]]:
    selected = [
        row
        for row in control_rows
        if row["evaluation_scope"] == scope and row["source_kind"] == kind
    ]
    result = []
    replicates = sorted({int(row["replicate"]) for row in selected})
    for replicate in replicates:
        rows = [row for row in selected if int(row["replicate"]) == replicate]
        weights = sum(int(row["weight_count"]) for row in rows)
        gain_bits = sum(
            int(row["global_total_bits"]) - int(row["adaptive_total_bits"])
            for row in rows
        )
        result.append(
            {
                "evaluation_scope": scope,
                "source_kind": kind,
                "replicate": replicate,
                "endpoint_count": len(rows),
                "weight_count": weights,
                "aggregate_gain_bpw": gain_bits / weights if weights else float("nan"),
            }
        )
    return result


def _benchmark_summary(results: Sequence[Mapping[str, object]]) -> dict[str, object]:
    global_bytes = sum(int(row["benchmark"]["global_bytes"]) for row in results)
    adaptive_bytes = sum(int(row["benchmark"]["adaptive_bytes"]) for row in results)
    global_decode = sum(
        float(row["benchmark"]["global"]["median_decode_seconds"])
        for row in results
    )
    adaptive_decode = sum(
        float(row["benchmark"]["adaptive"]["median_decode_seconds"])
        for row in results
    )
    saved = global_bytes - adaptive_bytes
    extra = adaptive_decode - global_decode
    break_even = saved / extra if saved > 0 and extra > 0 else None
    return {
        "endpoint_count": len(results),
        "global_total_bytes": global_bytes,
        "adaptive_total_bytes": adaptive_bytes,
        "saved_bytes": saved,
        "global_sum_median_decode_seconds": global_decode,
        "adaptive_sum_median_decode_seconds": adaptive_decode,
        "extra_adaptive_decode_seconds": extra,
        "io_break_even_bandwidth_bytes_per_second": break_even,
        "io_break_even_bandwidth_gigabytes_per_second": (
            None if break_even is None else break_even / 1e9
        ),
        "inference_compute_acceleration_claimed": False,
    }


def _build_report(
    protocol: Mapping[str, object],
    results: Sequence[Mapping[str, object]],
    control_aggregates: Sequence[Mapping[str, object]],
    gate: Mapping[str, object],
    benchmark: Mapping[str, object],
) -> str:
    lines = [
        "# Attention-Adaptive Full-Matrix Result",
        "",
        "## Decision",
        "",
        f"- Full gate: **{'PASS' if gate['pass'] else 'FAIL'}**",
        f"- Conditional ECVQ: **{gate['conditional_ecvq_status']}**",
        f"- Confirmation all-projection gain: `{gate['confirmation_all_projection_gain_bpw']:.6f} bpw`",
        f"- Confirmation q/k/v gain: `{gate['confirmation_qkv_gain_bpw']:.6f} bpw`",
        "- No inference-compute acceleration is claimed by entropy recoding.",
        "",
        "## Endpoint Results",
        "",
        "| Scope | Endpoint | Dispatch | Shape | Accuracy | Global bpw | Adaptive bpw | Gain bpw |",
        "|---|---|---|---:|---:|---:|---:|---:|",
    ]
    for row in sorted(results, key=lambda item: (int(item["layer"]), str(item["projection"]))):
        lines.append(
            "| {evaluation_scope} | {endpoint} | {dispatch_method} | {rows}x{cols} | {accuracy:.6f} | {global_bpw:.6f} | {adaptive_bpw:.6f} | {gain:.6f} |".format(
                evaluation_scope=row["evaluation_scope"],
                endpoint=row["endpoint"],
                dispatch_method=row["dispatch_method"],
                rows=row["rows"],
                cols=row["cols"],
                accuracy=float(row["fit"]["ternary_accuracy"]),
                global_bpw=float(row["global"]["total_bpw"]),
                adaptive_bpw=float(row["adaptive"]["total_bpw"]),
                gain=float(row["physical_gain_bpw"]),
            )
        )
    lines.extend(
        [
            "",
            "## Control Attribution",
            "",
            "| Scope | Control | Replicate | Endpoints | Aggregate gain bpw |",
            "|---|---|---:|---:|---:|",
        ]
    )
    for row in control_aggregates:
        lines.append(
            "| {evaluation_scope} | {source_kind} | {replicate} | {endpoint_count} | {aggregate_gain_bpw:.6f} |".format(
                **row
            )
        )
    lines.extend(
        [
            "",
            "The controls use the real-trained frozen codebooks and fresh assignments. They attribute the contextual-rate gain under that transform; they are not separately optimized rate-distortion baselines.",
            "",
            "## Gate Checks",
            "",
        ]
    )
    for key, value in gate["checks"].items():
        lines.append(f"- `{key}`: **{'PASS' if value else 'FAIL'}**")
    lines.extend(
        [
            "",
            "## Runtime Boundary",
            "",
            f"- Global bytes: `{benchmark['global_total_bytes']}`",
            f"- Adaptive bytes: `{benchmark['adaptive_total_bytes']}`",
            f"- Saved bytes: `{benchmark['saved_bytes']}`",
            f"- Sum of global median decode times: `{benchmark['global_sum_median_decode_seconds']:.6f} s`",
            f"- Sum of adaptive median decode times: `{benchmark['adaptive_sum_median_decode_seconds']:.6f} s`",
            f"- I/O break-even bandwidth: `{benchmark['io_break_even_bandwidth_gigabytes_per_second']} GB/s`",
            "",
            "The decoder benchmark materializes a reconstructed ternary matrix in Python. It measures artifact loading/decoding, not the latency of a fused PQ matrix-multiplication kernel. The PQ lookup count and downstream arithmetic are unchanged by the probability model.",
            "",
            "## Interpretation",
            "",
            "A row-conditioned prior and conditional ECVQ are established source-coding ideas. Any contribution is limited to the BitNet-specific row-composition latent, projection-adaptive dispatch, complete executable-rate accounting, and attribution controls; the conditional-rate assignment objective is not claimed as new.",
        ]
    )
    return "\n".join(lines) + "\n"


def merge_results(protocol_path: Path, output_root: Path) -> dict[str, object]:
    protocol = json.loads(protocol_path.read_text(encoding="utf-8"))
    endpoint_contract = protocol["endpoint_contract"]
    layers = [int(value) for value in endpoint_contract["development_layers"]] + [
        int(value) for value in endpoint_contract["confirmation_layers"]
    ]
    projections = [str(value) for value in endpoint_contract["projections"]]
    expected = [f"layer{layer}_{projection}" for layer in layers for projection in projections]
    results = []
    missing = []
    control_rows: list[dict[str, object]] = []
    for endpoint in expected:
        path = output_root / "endpoints" / endpoint / "result.json"
        if not path.is_file():
            missing.append(endpoint)
            continue
        result = json.loads(path.read_text(encoding="utf-8"))
        results.append(result)
        controls_path = output_root / "endpoints" / endpoint / "controls.csv"
        if controls_path.is_file():
            with controls_path.open(newline="", encoding="utf-8") as handle:
                for row in csv.DictReader(handle):
                    converted = dict(row)
                    for key in (
                        "layer",
                        "replicate",
                        "seed",
                        "weight_count",
                        "global_total_bits",
                        "adaptive_total_bits",
                    ):
                        converted[key] = int(converted[key])
                    for key in ("physical_gain_bpw", "heldout_net_gain_bpw"):
                        converted[key] = float(converted[key])
                    control_rows.append(converted)
    if missing:
        gate = {
            "pass": False,
            "conditional_ecvq_status": "closed_incomplete_full_matrix_run",
            "missing_endpoints": missing,
            "checks": {"all_frozen_endpoints_complete": False},
        }
        _write_json(output_root / "full_gate.json", gate)
        return gate

    confirmation = [row for row in results if row["evaluation_scope"] == "confirmation"]
    confirmation_qkv = [
        row for row in confirmation if row["projection"] in {"q_proj", "k_proj", "v_proj"}
    ]
    all_projection_gain = _weighted_gain(confirmation)
    qkv_gain = _weighted_gain(confirmation_qkv)
    positive_fraction = sum(float(row["physical_gain_bpw"]) > 0.0 for row in confirmation_qkv) / len(
        confirmation_qkv
    )
    projection_medians = {
        projection: float(
            statistics.median(
                float(row["physical_gain_bpw"])
                for row in confirmation_qkv
                if row["projection"] == projection
            )
        )
        for projection in ("q_proj", "k_proj", "v_proj")
    }
    layer_qkv_gains = {
        str(layer): _weighted_gain(
            [row for row in confirmation_qkv if int(row["layer"]) == layer]
        )
        for layer in [int(value) for value in endpoint_contract["confirmation_layers"]]
    }
    control_aggregates: list[dict[str, object]] = []
    control_q95 = {}
    for scope in ("development", "confirmation"):
        for kind in protocol["control_contract"]["kinds"]:
            aggregate = _control_aggregate_rows(control_rows, scope=scope, kind=str(kind))
            control_aggregates.extend(aggregate)
            if scope == "confirmation":
                control_q95[str(kind)] = _percentile(
                    [float(row["aggregate_gain_bpw"]) for row in aggregate], 0.95
                )
    gate_contract = protocol["full_gate"]
    all_roundtrip = all(
        bool(row["all_real_streams_roundtrip"])
        and bool(row["all_control_streams_roundtrip"])
        for row in results
    )
    no_fallback = all(not bool(row["source"]["fallback_used"]) for row in results)
    margins = {kind: qkv_gain - value for kind, value in control_q95.items()}
    checks = {
        "all_frozen_endpoints_complete": len(results) == len(expected),
        "all_real_and_control_streams_roundtrip": all_roundtrip,
        "no_source_fallback": no_fallback,
        "confirmation_all_projection_gain": all_projection_gain
        >= float(gate_contract["minimum_confirmation_all_projection_aggregate_gain_bpw"]),
        "confirmation_qkv_gain": qkv_gain
        >= float(gate_contract["minimum_confirmation_qkv_aggregate_gain_bpw"]),
        "positive_qkv_endpoint_fraction": positive_fraction
        >= float(gate_contract["minimum_positive_qkv_confirmation_endpoint_fraction"]),
        "positive_each_qkv_projection_median": all(
            value > 0.0 for value in projection_medians.values()
        ),
        "positive_each_confirmation_layer_qkv_aggregate": all(
            value > 0.0 for value in layer_qkv_gains.values()
        ),
        "real_above_matched_marginal_iid_q95": margins.get(
            "matched_marginal_iid", float("-inf")
        )
        >= float(gate_contract["minimum_real_qkv_gain_above_each_control_q95_bpw"]),
        "real_above_per_row_shuffle_q95": margins.get(
            "per_row_shuffle", float("-inf")
        )
        >= float(gate_contract["minimum_real_qkv_gain_above_each_control_q95_bpw"]),
    }
    gate_pass = all(checks.values())
    gate = {
        "pass": gate_pass,
        "conditional_ecvq_status": "open" if gate_pass else "closed_full_gate_failed",
        "endpoint_count": len(results),
        "confirmation_all_projection_gain_bpw": all_projection_gain,
        "confirmation_qkv_gain_bpw": qkv_gain,
        "confirmation_positive_qkv_endpoint_fraction": positive_fraction,
        "confirmation_projection_median_gain_bpw": projection_medians,
        "confirmation_layer_qkv_gain_bpw": layer_qkv_gains,
        "confirmation_control_q95_gain_bpw": control_q95,
        "real_minus_control_q95_bpw": margins,
        "checks": checks,
        "thresholds": gate_contract,
    }
    benchmark = _benchmark_summary(results)

    result_rows = []
    benchmark_rows = []
    for row in results:
        result_rows.append(
            {
                "endpoint": row["endpoint"],
                "evaluation_scope": row["evaluation_scope"],
                "layer": row["layer"],
                "projection": row["projection"],
                "dispatch_method": row["dispatch_method"],
                "rows": row["rows"],
                "cols": row["cols"],
                "weight_count": row["weight_count"],
                "ternary_accuracy": row["fit"]["ternary_accuracy"],
                "weight_mse": row["fit"]["weight_mse"],
                "global_total_bits": row["global"]["total_bits"],
                "global_total_bpw": row["global"]["total_bpw"],
                "adaptive_total_bits": row["adaptive"]["total_bits"],
                "adaptive_total_bpw": row["adaptive"]["total_bpw"],
                "physical_gain_bits": row["physical_gain_bits"],
                "physical_gain_bpw": row["physical_gain_bpw"],
                "heldout_net_gain_bits": row["heldout"].get(
                    "heldout_net_gain_bits", 0.0
                ),
                "heldout_net_gain_bpw": row["heldout"].get(
                    "heldout_net_gain_bpw", 0.0
                ),
                "all_real_streams_roundtrip": row["all_real_streams_roundtrip"],
                "all_control_streams_roundtrip": row["all_control_streams_roundtrip"],
                "fit_seconds": row["fit"]["fit_seconds"],
                "endpoint_seconds": row["endpoint_seconds"],
            }
        )
        benchmark_rows.append(
            {
                "endpoint": row["endpoint"],
                "projection": row["projection"],
                "dispatch_method": row["dispatch_method"],
                "global_bytes": row["benchmark"]["global_bytes"],
                "adaptive_bytes": row["benchmark"]["adaptive_bytes"],
                "saved_bytes": row["benchmark"]["saved_bytes"],
                "global_median_decode_seconds": row["benchmark"]["global"][
                    "median_decode_seconds"
                ],
                "adaptive_median_decode_seconds": row["benchmark"]["adaptive"][
                    "median_decode_seconds"
                ],
                "extra_adaptive_decode_seconds": row["benchmark"][
                    "extra_adaptive_decode_seconds"
                ],
                "io_break_even_bandwidth_bytes_per_second": row["benchmark"][
                    "io_break_even_bandwidth_bytes_per_second"
                ],
                "packed_ternary_bytes": row["benchmark"]["packed_ternary"][
                    "total_bytes"
                ],
                "packed_ternary_median_decode_seconds": row["benchmark"][
                    "packed_ternary"
                ]["median_decode_seconds"],
            }
        )
    _write_csv(output_root / "endpoint_results.csv", result_rows)
    _write_csv(output_root / "control_results.csv", control_rows)
    _write_csv(output_root / "control_aggregates.csv", control_aggregates)
    _write_csv(output_root / "decode_benchmarks.csv", benchmark_rows)
    _write_json(output_root / "full_gate.json", gate)
    _write_json(output_root / "benchmark_summary.json", benchmark)
    report = _build_report(protocol, results, control_aggregates, gate, benchmark)
    report_path = output_root / "ATTENTION_ADAPTIVE_FULL_RESULT.md"
    if report_path.exists():
        raise FileExistsError(report_path)
    report_path.write_text(report, encoding="utf-8")
    manifest_files = [
        output_root / "protocol.json",
        output_root / "RUN_COMMAND.txt",
        output_root / "RUN_HISTORY.jsonl",
        output_root / "runtime_environment.json",
        output_root / "endpoint_results.csv",
        output_root / "control_results.csv",
        output_root / "control_aggregates.csv",
        output_root / "decode_benchmarks.csv",
        output_root / "full_gate.json",
        output_root / "benchmark_summary.json",
        report_path,
    ]
    manifest = {
        "generated_at_epoch_seconds": time.time(),
        "files": [
            {
                "path": str(path.relative_to(output_root)),
                "bytes": path.stat().st_size,
                "sha256": _sha256_file(path),
            }
            for path in manifest_files
        ],
        "endpoint_result_sha256": {
            row["endpoint"]: _sha256_file(
                output_root / "endpoints" / str(row["endpoint"]) / "result.json"
            )
            for row in results
        },
    }
    _write_json(output_root / "artifact_manifest.json", manifest)
    return gate


def _validate_protocol(protocol: Mapping[str, object]) -> None:
    if int(protocol.get("protocol_version", -1)) != 1:
        raise ValueError("unsupported attention-adaptive protocol version")
    endpoint = protocol["endpoint_contract"]
    projections = [str(value) for value in endpoint["projections"]]
    if set(projections) != set(protocol["dispatch_contract"]):
        raise ValueError("dispatch must cover exactly the frozen projections")
    if bool(protocol["source_contract"]["synthetic_fallback_allowed"]):
        raise ValueError("decision protocol cannot permit synthetic fallback")
    if str(protocol["conditional_ecvq_stage"]["status"]) != "closed_until_full_gate_passes":
        raise ValueError("conditional ECVQ must start closed")


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--protocol", type=Path, default=Path("configs/attention_adaptive_full_v1.json")
    )
    parser.add_argument("--output-dir", type=Path, required=True)
    parser.add_argument("--checkpoint-root", type=Path)
    parser.add_argument("--workers", type=int, default=4)
    parser.add_argument("--endpoint", help="run one endpoint, for example layer20_q_proj")
    parser.add_argument("--merge-only", action="store_true")
    parser.add_argument("--resume", action="store_true")
    return parser


def main(argv: Sequence[str] | None = None) -> int:
    args = build_parser().parse_args(argv)
    protocol_path = args.protocol.resolve()
    protocol = json.loads(protocol_path.read_text(encoding="utf-8"))
    _validate_protocol(protocol)
    output_root = args.output_dir.resolve()
    protocol_snapshot = output_root / "protocol.json"
    if not output_root.exists():
        output_root.mkdir(parents=True)
        shutil.copy2(protocol_path, protocol_snapshot)
        (output_root / "RUN_COMMAND.txt").write_text(
            shlex.join([sys.executable, *sys.argv]) + "\n", encoding="utf-8"
        )
        _write_json(
            output_root / "runtime_environment.json",
            {
                "hostname": platform.node(),
                "platform": platform.platform(),
                "python_executable": sys.executable,
                "python_version": platform.python_version(),
                "numpy_version": np.__version__,
                "cpu_count": os.cpu_count(),
            },
        )
    else:
        if not args.resume and not args.merge_only:
            raise FileExistsError(
                f"output directory exists; use --resume only for the same frozen run: {output_root}"
            )
        if not protocol_snapshot.is_file():
            raise ValueError("existing output directory has no protocol snapshot")
        if _sha256_file(protocol_snapshot) != _sha256_file(protocol_path):
            raise ValueError("protocol differs from the frozen output snapshot")
    with (output_root / "RUN_HISTORY.jsonl").open("a", encoding="utf-8") as handle:
        handle.write(
            json.dumps(
                {
                    "record_type": "live",
                    "epoch_seconds": time.time(),
                    "argv": [sys.executable, *sys.argv],
                    "endpoint": args.endpoint,
                    "merge_only": bool(args.merge_only),
                    "resume": bool(args.resume),
                    "workers": int(args.workers),
                },
                sort_keys=True,
            )
            + "\n"
        )
    if args.merge_only:
        gate = merge_results(protocol_snapshot, output_root)
        print(json.dumps(gate, indent=2, sort_keys=True))
        return 0 if not gate.get("missing_endpoints") else 2

    endpoint_contract = protocol["endpoint_contract"]
    layers = [int(value) for value in endpoint_contract["development_layers"]] + [
        int(value) for value in endpoint_contract["confirmation_layers"]
    ]
    projections = [str(value) for value in endpoint_contract["projections"]]
    endpoints = [(layer, projection) for layer in layers for projection in projections]
    if args.endpoint:
        selected = [
            item
            for item in endpoints
            if f"layer{item[0]}_{item[1]}" == args.endpoint
        ]
        if len(selected) != 1:
            raise ValueError(f"endpoint is outside the frozen contract: {args.endpoint}")
        run_endpoint(
            str(protocol_snapshot),
            str(output_root),
            None if args.checkpoint_root is None else str(args.checkpoint_root),
            selected[0][0],
            selected[0][1],
        )
        return 0

    failures = []
    worker_count = max(1, min(int(args.workers), len(endpoints)))
    with concurrent.futures.ProcessPoolExecutor(max_workers=worker_count) as executor:
        futures = {
            executor.submit(
                run_endpoint,
                str(protocol_snapshot),
                str(output_root),
                None if args.checkpoint_root is None else str(args.checkpoint_root),
                layer,
                projection,
            ): (layer, projection)
            for layer, projection in endpoints
        }
        for future in concurrent.futures.as_completed(futures):
            layer, projection = futures[future]
            try:
                future.result()
            except Exception as exc:
                endpoint = f"layer{layer}_{projection}"
                failure = {
                    "endpoint": endpoint,
                    "error_type": type(exc).__name__,
                    "error": str(exc),
                    "traceback": "".join(
                        traceback.format_exception(type(exc), exc, exc.__traceback__)
                    ),
                }
                failures.append(failure)
                failure_path = output_root / "failures" / f"{endpoint}.json"
                if not failure_path.exists():
                    _write_json(failure_path, failure)
                print(f"FAIL {endpoint}: {exc}", file=sys.stderr, flush=True)
    if failures:
        _write_json(output_root / "run_failures.json", {"failures": failures})
        print(f"{len(failures)} endpoints failed; merge is intentionally withheld")
        return 2
    gate = merge_results(protocol_snapshot, output_root)
    print(json.dumps(gate, indent=2, sort_keys=True))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
