#!/usr/bin/env python3
"""Exact/approximate sparse-residual codec for fixed ternary VQ fabrics."""

from __future__ import annotations

import argparse
import csv
import hashlib
import json
import math
import struct
import zlib
from dataclasses import dataclass
from pathlib import Path
from typing import Iterable, Mapping, Sequence

import numpy as np

if __package__:
    from . import hierarchical_vq
    from . import hierarchical_vq_experiment
    from . import vq_core
else:
    import hierarchical_vq
    import hierarchical_vq_experiment
    import vq_core


MAGIC = b"SCHVQ3\0\0"
DIRECT_MAGIC = b"SCTRN3\0\0"
VERSION = 1
PREFIX = struct.Struct("<8sHHI")
RESIDUAL_TO_DIGIT = {-2: 0, -1: 1, 1: 2, 2: 3}
DIGIT_TO_RESIDUAL = np.asarray([-2, -1, 1, 2], dtype=np.int8)


def matrix_sha256(matrix: np.ndarray) -> str:
    values = np.ascontiguousarray(matrix)
    digest = hashlib.sha256()
    digest.update(str(values.dtype).encode("ascii"))
    digest.update(struct.pack("<I", values.ndim))
    digest.update(struct.pack(f"<{values.ndim}Q", *values.shape))
    digest.update(values.tobytes())
    return digest.hexdigest()


def _sha256(payload: bytes) -> str:
    return hashlib.sha256(payload).hexdigest()


def validate_residual(values: np.ndarray, name: str = "residual") -> np.ndarray:
    residual = np.asarray(values)
    if residual.ndim == 0:
        raise ValueError(f"{name} must be an array")
    if not np.isin(residual, (-2, -1, 0, 1, 2)).all():
        raise ValueError(
            f"{name} must use symbols -2,-1,0,1,2; got {np.unique(residual)}"
        )
    return residual.astype(np.int8, copy=False)


class BitWriter:
    def __init__(self) -> None:
        self._payload = bytearray()
        self._current = 0
        self._used = 0
        self.bit_length = 0

    def write_bit(self, bit: int) -> None:
        if bit not in (0, 1):
            raise ValueError("bit must be zero or one")
        self._current |= int(bit) << self._used
        self._used += 1
        self.bit_length += 1
        if self._used == 8:
            self._payload.append(self._current)
            self._current = 0
            self._used = 0

    def write_bits(self, value: int, width: int) -> None:
        if width < 0 or value < 0 or (width and value >= (1 << width)):
            raise ValueError("value does not fit requested bit width")
        for shift in range(width):
            self.write_bit((value >> shift) & 1)

    def finish(self) -> bytes:
        if self._used:
            self._payload.append(self._current)
            self._current = 0
            self._used = 0
        return bytes(self._payload)


class BitReader:
    def __init__(self, payload: bytes, bit_length: int) -> None:
        if bit_length < 0 or bit_length > len(payload) * 8:
            raise ValueError("invalid bit length")
        self._payload = payload
        self._bit_length = int(bit_length)
        self._position = 0

    @property
    def remaining(self) -> int:
        return self._bit_length - self._position

    def read_bit(self) -> int:
        if self._position >= self._bit_length:
            raise ValueError("truncated bitstream")
        byte = self._payload[self._position // 8]
        bit = (byte >> (self._position % 8)) & 1
        self._position += 1
        return bit

    def read_bits(self, width: int) -> int:
        if width < 0 or width > self.remaining:
            raise ValueError("truncated bitstream")
        value = 0
        for shift in range(width):
            value |= self.read_bit() << shift
        return value


def _digits_per_byte(radix: int) -> int:
    if radix < 2 or radix > 256:
        raise ValueError("radix must be between 2 and 256")
    width = 0
    capacity = 1
    while capacity * radix <= 256:
        capacity *= radix
        width += 1
    return width


def pack_radix(values: np.ndarray, radix: int) -> bytes:
    digits = np.asarray(values, dtype=np.int64).reshape(-1)
    if np.any(digits < 0) or np.any(digits >= radix):
        raise ValueError("radix digit out of range")
    per_byte = _digits_per_byte(radix)
    payload = bytearray()
    for start in range(0, digits.size, per_byte):
        value = 0
        scale = 1
        for digit in digits[start : start + per_byte]:
            value += int(digit) * scale
            scale *= radix
        payload.append(value)
    return bytes(payload)


def unpack_radix(payload: bytes, count: int, radix: int) -> np.ndarray:
    if count < 0:
        raise ValueError("count must be non-negative")
    per_byte = _digits_per_byte(radix)
    expected = (count + per_byte - 1) // per_byte
    if len(payload) != expected:
        raise ValueError("radix payload length mismatch")
    digits = np.empty(count, dtype=np.int64)
    position = 0
    for byte in payload:
        value = int(byte)
        for _ in range(per_byte):
            if position == count:
                break
            digits[position] = value % radix
            value //= radix
            position += 1
        if value:
            raise ValueError("non-canonical radix padding")
    return digits


def pack_ternary(values: np.ndarray) -> bytes:
    ternary = vq_core.validate_ternary(values, "ternary payload")
    return pack_radix(ternary.astype(np.int16).reshape(-1) + 1, 3)


def unpack_ternary(payload: bytes, count: int) -> np.ndarray:
    return (unpack_radix(payload, count, 3) - 1).astype(np.int8)


def _index_width(count: int) -> int:
    if count <= 0:
        raise ValueError("index domain must be non-empty")
    return 0 if count == 1 else int(math.ceil(math.log2(count)))


def _pack_fixed_width(values: Iterable[int], width: int) -> tuple[bytes, int]:
    writer = BitWriter()
    for value in values:
        writer.write_bits(int(value), width)
    return writer.finish(), writer.bit_length


def _unpack_fixed_width(
    payload: bytes,
    *,
    bit_length: int,
    count: int,
    width: int,
) -> np.ndarray:
    reader = BitReader(payload, bit_length)
    values = np.asarray([reader.read_bits(width) for _ in range(count)])
    if reader.remaining:
        raise ValueError("fixed-width stream has trailing logical bits")
    return values.astype(np.int32)


@dataclass(frozen=True)
class SparseResidual:
    rows: int
    cols: int
    flat_positions: np.ndarray
    values: np.ndarray
    scores: np.ndarray | None = None

    @classmethod
    def empty(cls, rows: int, cols: int) -> "SparseResidual":
        return cls(
            rows=int(rows),
            cols=int(cols),
            flat_positions=np.zeros(0, dtype=np.int64),
            values=np.zeros(0, dtype=np.int8),
            scores=np.zeros(0, dtype=np.float64),
        )

    def validated(self) -> "SparseResidual":
        positions = np.asarray(self.flat_positions, dtype=np.int64)
        values = np.asarray(self.values, dtype=np.int8)
        if self.rows <= 0 or self.cols <= 0:
            raise ValueError("sparse residual shape must be positive")
        if positions.ndim != 1 or values.shape != positions.shape:
            raise ValueError("residual positions and values must be rank-1 peers")
        if np.any(positions < 0) or np.any(positions >= self.rows * self.cols):
            raise ValueError("residual position out of range")
        if np.unique(positions).size != positions.size:
            raise ValueError("residual positions must be unique")
        if not np.isin(values, (-2, -1, 1, 2)).all():
            raise ValueError("stored residual values must be nonzero residual symbols")
        if self.scores is not None:
            scores = np.asarray(self.scores, dtype=np.float64)
            if scores.shape != positions.shape or not np.isfinite(scores).all():
                raise ValueError("residual scores must be finite and shape-matched")
        return self


def sparse_residual_from_matrix(residual: np.ndarray) -> SparseResidual:
    values = validate_residual(residual)
    if values.ndim != 2:
        raise ValueError("residual matrix must be rank-2")
    positions = np.flatnonzero(values.reshape(-1)).astype(np.int64)
    return SparseResidual(
        rows=values.shape[0],
        cols=values.shape[1],
        flat_positions=positions,
        values=values.reshape(-1)[positions].copy(),
    )


def select_sensitive_residual(
    residual: np.ndarray,
    *,
    row_importance: np.ndarray,
    calibration_activations: np.ndarray,
    max_count: int,
) -> SparseResidual:
    errors = validate_residual(residual)
    if errors.ndim != 2:
        raise ValueError("residual must be a rank-2 matrix")
    rows, cols = errors.shape
    importance = np.asarray(row_importance, dtype=np.float64)
    activations = np.asarray(calibration_activations, dtype=np.float64)
    if importance.shape != (rows,):
        raise ValueError("row_importance shape does not match residual")
    if not np.isfinite(importance).all() or np.any(importance < 0.0):
        raise ValueError("row_importance must be finite and non-negative")
    if activations.ndim != 2 or activations.shape[1] != cols:
        raise ValueError("calibration activations must have shape [samples, cols]")
    if not np.isfinite(activations).all() or activations.shape[0] == 0:
        raise ValueError("calibration activations must be finite and non-empty")
    if max_count < 0:
        raise ValueError("max_count must be non-negative")

    positions = np.flatnonzero(errors.reshape(-1)).astype(np.int64)
    if max_count == 0 or positions.size == 0:
        return SparseResidual.empty(rows, cols)
    row_ids = positions // cols
    col_ids = positions % cols
    second_moment = np.mean(np.square(activations), axis=0)
    residual_values = errors.reshape(-1)[positions]
    scores = (
        importance[row_ids]
        * second_moment[col_ids]
        * np.square(residual_values.astype(np.float64))
    )
    order = np.lexsort((positions, -scores))[: min(max_count, positions.size)]
    return SparseResidual(
        rows=rows,
        cols=cols,
        flat_positions=positions[order].copy(),
        values=residual_values[order].copy(),
        scores=scores[order].copy(),
    ).validated()


@dataclass(frozen=True)
class HybridBase:
    rows: int
    cols: int
    vector_dim: int
    valid_dims: np.ndarray
    global_heads: np.ndarray
    local_heads: tuple[np.ndarray, ...]
    group_clusters: np.ndarray
    route_kind: np.ndarray
    route_index: np.ndarray
    fallback_blocks: np.ndarray

    @property
    def group_count(self) -> int:
        return int(np.asarray(self.valid_dims).size)

    def validated(self) -> "HybridBase":
        valid = np.asarray(self.valid_dims, dtype=np.int32)
        global_heads = vq_core.validate_ternary(self.global_heads, "global heads")
        route_kind = np.asarray(self.route_kind, dtype=np.int8)
        route_index = np.asarray(self.route_index, dtype=np.int32)
        clusters = np.asarray(self.group_clusters, dtype=np.int32)
        fallback = vq_core.validate_ternary(
            self.fallback_blocks, "fallback blocks"
        )
        if self.rows <= 0 or self.cols <= 0 or self.vector_dim <= 0:
            raise ValueError("hybrid base dimensions must be positive")
        if valid.ndim != 1 or valid.size == 0:
            raise ValueError("valid_dims must be a non-empty vector")
        if np.any(valid <= 0) or np.any(valid > self.vector_dim):
            raise ValueError("valid_dims contains an invalid width")
        if int(valid.sum()) != self.cols:
            raise ValueError("valid_dims must sum to cols")
        if global_heads.ndim != 2 or global_heads.shape[1] != self.vector_dim:
            raise ValueError("global head shape mismatch")
        expected_routes = (self.rows, valid.size)
        if route_kind.shape != expected_routes or route_index.shape != expected_routes:
            raise ValueError("route array shape mismatch")
        if not np.isin(route_kind, (0, 1, 2)).all():
            raise ValueError("route_kind contains an invalid route")
        if clusters.shape != (valid.size,):
            raise ValueError("group cluster shape mismatch")
        if len(self.local_heads) == 0:
            raise ValueError("at least one local head bank is required")
        if np.any(clusters < 0) or np.any(clusters >= len(self.local_heads)):
            raise ValueError("group cluster index out of range")
        for bank in self.local_heads:
            checked = vq_core.validate_ternary(bank, "local head bank")
            if checked.ndim != 2 or checked.shape[1] != self.vector_dim:
                raise ValueError("local head shape mismatch")
        if fallback.shape != (self.rows, valid.size, self.vector_dim):
            raise ValueError("fallback block shape mismatch")
        if np.any(fallback[route_kind != hierarchical_vq.ROUTE_FALLBACK] != 0):
            raise ValueError("non-fallback routes must not carry fallback payload")
        for row in range(self.rows):
            for group in range(valid.size):
                kind = int(route_kind[row, group])
                index = int(route_index[row, group])
                if kind == hierarchical_vq.ROUTE_GLOBAL:
                    if index < 0 or index >= global_heads.shape[0]:
                        raise ValueError("global route index out of range")
                elif kind == hierarchical_vq.ROUTE_LOCAL:
                    bank = self.local_heads[int(clusters[group])]
                    if index < 0 or index >= bank.shape[0]:
                        raise ValueError("local route index out of range")
        return self

    def reconstruct_blocks(self) -> np.ndarray:
        self.validated()
        blocks = np.asarray(self.fallback_blocks, dtype=np.int8).copy()
        for row in range(self.rows):
            for group in range(self.group_count):
                kind = int(self.route_kind[row, group])
                index = int(self.route_index[row, group])
                if kind == hierarchical_vq.ROUTE_GLOBAL:
                    blocks[row, group] = self.global_heads[index]
                elif kind == hierarchical_vq.ROUTE_LOCAL:
                    cluster = int(self.group_clusters[group])
                    blocks[row, group] = self.local_heads[cluster][index]
        return blocks

    def reconstruct_matrix(self) -> np.ndarray:
        blocks = self.reconstruct_blocks()
        result = np.empty((self.rows, self.cols), dtype=np.int8)
        start = 0
        for group, width in enumerate(np.asarray(self.valid_dims, dtype=np.int32)):
            result[:, start : start + int(width)] = blocks[:, group, : int(width)]
            start += int(width)
        return result

    def eligible_flat_indices(self) -> np.ndarray:
        self.validated()
        mask = np.zeros((self.rows, self.cols), dtype=bool)
        start = 0
        for group, width in enumerate(np.asarray(self.valid_dims, dtype=np.int32)):
            mask[:, start : start + int(width)] = (
                self.route_kind[:, group] != hierarchical_vq.ROUTE_FALLBACK
            )[:, None]
            start += int(width)
        return np.flatnonzero(mask.reshape(-1)).astype(np.int64)

    def fallback_values(self) -> np.ndarray:
        values: list[np.ndarray] = []
        for row in range(self.rows):
            for group, width in enumerate(
                np.asarray(self.valid_dims, dtype=np.int32)
            ):
                if int(self.route_kind[row, group]) == hierarchical_vq.ROUTE_FALLBACK:
                    values.append(self.fallback_blocks[row, group, : int(width)])
        if not values:
            return np.zeros(0, dtype=np.int8)
        return np.concatenate(values).astype(np.int8, copy=False)


def hybrid_base_from_plan(
    plan: hierarchical_vq.HardwiredHybridPlan,
    layout: vq_core.BlockLayout,
) -> HybridBase:
    return HybridBase(
        rows=layout.rows,
        cols=layout.cols,
        vector_dim=layout.vector_dim,
        valid_dims=layout.valid_dims.copy(),
        global_heads=plan.global_head_codebook.copy(),
        local_heads=tuple(book.copy() for book in plan.local_head_codebooks),
        group_clusters=plan.group_clusters.copy(),
        route_kind=plan.route_kind.copy(),
        route_index=plan.route_index.copy(),
        fallback_blocks=plan.fallback_blocks.copy(),
    ).validated()


def _choose_rice_k(gaps: np.ndarray) -> int:
    if gaps.size == 0:
        return 0
    maximum = int(gaps.max())
    candidates = range(0, max(1, maximum.bit_length() + 1))
    return min(
        candidates,
        key=lambda k: int(np.sum(gaps >> k)) + gaps.size * (1 + k + 2),
    )


def encode_sparse_residual(
    ordinals: np.ndarray,
    values: np.ndarray,
    *,
    eligible_count: int,
) -> tuple[bytes, int, int]:
    positions = np.asarray(ordinals, dtype=np.int64)
    residuals = np.asarray(values, dtype=np.int8)
    if positions.ndim != 1 or residuals.shape != positions.shape:
        raise ValueError("residual ordinals and values must be rank-1 peers")
    if np.any(positions < 0) or np.any(positions >= eligible_count):
        raise ValueError("residual ordinal out of range")
    if positions.size and np.any(np.diff(positions) <= 0):
        raise ValueError("residual ordinals must be strictly increasing")
    if not np.isin(residuals, tuple(RESIDUAL_TO_DIGIT)).all():
        raise ValueError("residual payload contains zero or invalid symbols")
    previous = np.concatenate((np.array([-1], dtype=np.int64), positions[:-1]))
    gaps = positions - previous - 1
    rice_k = _choose_rice_k(gaps)
    writer = BitWriter()
    for gap, residual in zip(gaps, residuals):
        quotient = int(gap) >> rice_k
        for _ in range(quotient):
            writer.write_bit(0)
        writer.write_bit(1)
        if rice_k:
            writer.write_bits(int(gap) & ((1 << rice_k) - 1), rice_k)
        writer.write_bits(RESIDUAL_TO_DIGIT[int(residual)], 2)
    return writer.finish(), writer.bit_length, rice_k


def decode_sparse_residual(
    payload: bytes,
    *,
    bit_length: int,
    rice_k: int,
    count: int,
    eligible_count: int,
) -> tuple[np.ndarray, np.ndarray]:
    if rice_k < 0 or rice_k > 63 or count < 0 or eligible_count < 0:
        raise ValueError("invalid sparse residual metadata")
    reader = BitReader(payload, bit_length)
    ordinals = np.empty(count, dtype=np.int64)
    values = np.empty(count, dtype=np.int8)
    previous = -1
    for index in range(count):
        quotient = 0
        while reader.read_bit() == 0:
            quotient += 1
        remainder = reader.read_bits(rice_k) if rice_k else 0
        gap = (quotient << rice_k) | remainder
        ordinal = previous + gap + 1
        if ordinal >= eligible_count:
            raise ValueError("decoded residual ordinal out of range")
        ordinals[index] = ordinal
        values[index] = DIGIT_TO_RESIDUAL[reader.read_bits(2)]
        previous = ordinal
    if reader.remaining:
        raise ValueError("sparse residual stream has trailing logical bits")
    return ordinals, values


def _encode_route_indices(base: HybridBase) -> tuple[bytes, int]:
    writer = BitWriter()
    global_count = int(base.global_heads.shape[0])
    for row in range(base.rows):
        for group in range(base.group_count):
            kind = int(base.route_kind[row, group])
            if kind == hierarchical_vq.ROUTE_GLOBAL:
                writer.write_bits(
                    int(base.route_index[row, group]), _index_width(global_count)
                )
            elif kind == hierarchical_vq.ROUTE_LOCAL:
                cluster = int(base.group_clusters[group])
                writer.write_bits(
                    int(base.route_index[row, group]),
                    _index_width(int(base.local_heads[cluster].shape[0])),
                )
    return writer.finish(), writer.bit_length


def _decode_route_indices(
    payload: bytes,
    *,
    bit_length: int,
    route_kind: np.ndarray,
    group_clusters: np.ndarray,
    global_count: int,
    local_counts: Sequence[int],
) -> np.ndarray:
    reader = BitReader(payload, bit_length)
    indices = np.zeros(route_kind.shape, dtype=np.int32)
    for row in range(route_kind.shape[0]):
        for group in range(route_kind.shape[1]):
            kind = int(route_kind[row, group])
            if kind == hierarchical_vq.ROUTE_GLOBAL:
                indices[row, group] = reader.read_bits(_index_width(global_count))
            elif kind == hierarchical_vq.ROUTE_LOCAL:
                cluster = int(group_clusters[group])
                indices[row, group] = reader.read_bits(
                    _index_width(int(local_counts[cluster]))
                )
    if reader.remaining:
        raise ValueError("route-index stream has trailing logical bits")
    return indices


def _section(name: str, payload: bytes, bit_length: int, encoding: str) -> dict:
    return {
        "name": name,
        "encoding": encoding,
        "stored_bytes": len(payload),
        "bit_length": int(bit_length),
        "sha256": _sha256(payload),
    }


def encode_hybrid_stream(
    base: HybridBase,
    residual: SparseResidual,
    *,
    source_sha256: str,
    selection_policy: str,
    provenance: Mapping[str, object] | None = None,
) -> bytes:
    base.validated()
    selected = residual.validated()
    if (selected.rows, selected.cols) != (base.rows, base.cols):
        raise ValueError("residual shape does not match hybrid base")
    if len(source_sha256) != 64:
        raise ValueError("source_sha256 must be a full hexadecimal SHA-256")

    eligible = base.eligible_flat_indices()
    order = np.argsort(selected.flat_positions, kind="stable")
    flat_positions = selected.flat_positions[order]
    residual_values = selected.values[order]
    insertion = np.searchsorted(eligible, flat_positions)
    if insertion.size and (
        np.any(insertion >= eligible.size)
        or np.any(eligible[insertion] != flat_positions)
    ):
        raise ValueError("residual may correct only non-fallback codebook routes")

    candidate = base.reconstruct_matrix().astype(np.int16)
    candidate.reshape(-1)[flat_positions] += residual_values.astype(np.int16)
    if not np.isin(candidate, (-1, 0, 1)).all():
        raise ValueError("selected residual does not reconstruct ternary weights")
    candidate = candidate.astype(np.int8)
    reconstructed_sha256 = matrix_sha256(candidate)

    global_payload = pack_ternary(base.global_heads)
    local_concat = (
        np.concatenate(base.local_heads, axis=0)
        if base.local_heads
        else np.zeros((0, base.vector_dim), dtype=np.int8)
    )
    local_payload = pack_ternary(local_concat)
    cluster_count = len(base.local_heads)
    cluster_width = _index_width(cluster_count)
    cluster_payload, cluster_bits = _pack_fixed_width(
        base.group_clusters, cluster_width
    )
    route_payload = pack_radix(base.route_kind.reshape(-1), 3)
    route_index_payload, route_index_bits = _encode_route_indices(base)
    fallback_values = base.fallback_values()
    fallback_payload = pack_ternary(fallback_values)
    residual_payload, residual_bits, rice_k = encode_sparse_residual(
        insertion.astype(np.int64),
        residual_values,
        eligible_count=eligible.size,
    )

    payloads = [
        global_payload,
        local_payload,
        cluster_payload,
        route_payload,
        route_index_payload,
        fallback_payload,
        residual_payload,
    ]
    sections = [
        _section("global_heads", global_payload, len(global_payload) * 8, "base3x5"),
        _section("local_heads", local_payload, len(local_payload) * 8, "base3x5"),
        _section("group_clusters", cluster_payload, cluster_bits, "fixed_bits"),
        _section("route_kind", route_payload, len(route_payload) * 8, "base3x5"),
        _section("route_index", route_index_payload, route_index_bits, "variable_bits"),
        _section("fallback", fallback_payload, len(fallback_payload) * 8, "base3x5"),
        _section("residual", residual_payload, residual_bits, "rice_plus_2bit"),
    ]
    metadata = {
        "format": "synthesis_calibrated_hybrid_vq",
        "version": VERSION,
        "shape": [base.rows, base.cols],
        "vector_dim": base.vector_dim,
        "valid_dims": np.asarray(base.valid_dims, dtype=np.int32).tolist(),
        "global_head_count": int(base.global_heads.shape[0]),
        "local_head_counts": [int(book.shape[0]) for book in base.local_heads],
        "fallback_trit_count": int(fallback_values.size),
        "eligible_count": int(eligible.size),
        "residual_count": int(residual_values.size),
        "residual_rice_k": int(rice_k),
        "selection_policy": str(selection_policy),
        "source_sha256": source_sha256,
        "reconstructed_sha256": reconstructed_sha256,
        "exact_source_reconstruction": reconstructed_sha256 == source_sha256,
        "sections": sections,
        "provenance": dict(provenance or {}),
    }
    header = json.dumps(
        metadata, sort_keys=True, separators=(",", ":"), ensure_ascii=True
    ).encode("ascii")
    prefix = PREFIX.pack(MAGIC, VERSION, 0, len(header))
    return prefix + header + b"".join(payloads)


def _stream_breakdown(
    metadata: Mapping[str, object], header_bytes: int, total_bytes: int
) -> dict[str, float]:
    rows, cols = (int(value) for value in metadata["shape"])
    sections = list(metadata["sections"])
    stored_payload_bits = float(
        sum(int(section["stored_bytes"]) * 8 for section in sections)
    )
    logical_payload_bits = float(
        sum(int(section["bit_length"]) for section in sections)
    )
    total_bits = float(total_bytes * 8)
    return {
        "prefix_bits": float(PREFIX.size * 8),
        "metadata_bits": float(header_bytes * 8),
        "payload_bits": stored_payload_bits,
        "logical_payload_bits": logical_payload_bits,
        "padding_bits": stored_payload_bits - logical_payload_bits,
        "total_file_bits": total_bits,
        "total_bpw": total_bits / float(rows * cols),
        **{
            f"{section['name']}_bits": float(int(section["stored_bytes"]) * 8)
            for section in sections
        },
    }


def decode_hybrid_stream(
    stream: bytes,
) -> tuple[np.ndarray, dict[str, object], dict[str, float]]:
    if len(stream) < PREFIX.size:
        raise ValueError("truncated hybrid stream")
    magic, version, flags, header_length = PREFIX.unpack_from(stream)
    if magic != MAGIC or version != VERSION or flags != 0:
        raise ValueError("unsupported hybrid stream prefix")
    header_start = PREFIX.size
    header_end = header_start + int(header_length)
    if header_end > len(stream):
        raise ValueError("truncated hybrid stream header")
    metadata = json.loads(stream[header_start:header_end].decode("ascii"))
    sections: dict[str, tuple[bytes, Mapping[str, object]]] = {}
    offset = header_end
    for descriptor in metadata["sections"]:
        size = int(descriptor["stored_bytes"])
        payload = stream[offset : offset + size]
        if len(payload) != size:
            raise ValueError("truncated hybrid stream section")
        if _sha256(payload) != descriptor["sha256"]:
            raise ValueError(f"section checksum mismatch: {descriptor['name']}")
        sections[str(descriptor["name"])] = (payload, descriptor)
        offset += size
    if offset != len(stream):
        raise ValueError("hybrid stream has trailing bytes")

    rows, cols = (int(value) for value in metadata["shape"])
    vector_dim = int(metadata["vector_dim"])
    valid_dims = np.asarray(metadata["valid_dims"], dtype=np.int32)
    groups = int(valid_dims.size)
    global_count = int(metadata["global_head_count"])
    local_counts = [int(value) for value in metadata["local_head_counts"]]
    global_payload, _ = sections["global_heads"]
    global_heads = unpack_ternary(
        global_payload, global_count * vector_dim
    ).reshape(global_count, vector_dim)
    local_payload, _ = sections["local_heads"]
    local_concat = unpack_ternary(
        local_payload, sum(local_counts) * vector_dim
    ).reshape(sum(local_counts), vector_dim)
    local_heads = []
    start = 0
    for count in local_counts:
        local_heads.append(local_concat[start : start + count].copy())
        start += count

    cluster_payload, cluster_desc = sections["group_clusters"]
    cluster_width = _index_width(len(local_counts))
    group_clusters = _unpack_fixed_width(
        cluster_payload,
        bit_length=int(cluster_desc["bit_length"]),
        count=groups,
        width=cluster_width,
    )
    route_payload, _ = sections["route_kind"]
    route_kind = unpack_radix(route_payload, rows * groups, 3).astype(
        np.int8
    ).reshape(rows, groups)
    route_index_payload, route_index_desc = sections["route_index"]
    route_index = _decode_route_indices(
        route_index_payload,
        bit_length=int(route_index_desc["bit_length"]),
        route_kind=route_kind,
        group_clusters=group_clusters,
        global_count=global_count,
        local_counts=local_counts,
    )
    fallback_payload, _ = sections["fallback"]
    fallback_values = unpack_ternary(
        fallback_payload, int(metadata["fallback_trit_count"])
    )
    fallback_blocks = np.zeros((rows, groups, vector_dim), dtype=np.int8)
    cursor = 0
    for row in range(rows):
        for group, width in enumerate(valid_dims):
            if int(route_kind[row, group]) == hierarchical_vq.ROUTE_FALLBACK:
                next_cursor = cursor + int(width)
                fallback_blocks[row, group, : int(width)] = fallback_values[
                    cursor:next_cursor
                ]
                cursor = next_cursor
    if cursor != fallback_values.size:
        raise ValueError("fallback payload was not consumed exactly")

    base = HybridBase(
        rows=rows,
        cols=cols,
        vector_dim=vector_dim,
        valid_dims=valid_dims,
        global_heads=global_heads,
        local_heads=tuple(local_heads),
        group_clusters=group_clusters,
        route_kind=route_kind,
        route_index=route_index,
        fallback_blocks=fallback_blocks,
    ).validated()
    reconstructed = base.reconstruct_matrix().astype(np.int16)
    residual_payload, residual_desc = sections["residual"]
    ordinals, residual_values = decode_sparse_residual(
        residual_payload,
        bit_length=int(residual_desc["bit_length"]),
        rice_k=int(metadata["residual_rice_k"]),
        count=int(metadata["residual_count"]),
        eligible_count=int(metadata["eligible_count"]),
    )
    eligible = base.eligible_flat_indices()
    if eligible.size != int(metadata["eligible_count"]):
        raise ValueError("eligible count does not match decoded routes")
    reconstructed.reshape(-1)[eligible[ordinals]] += residual_values.astype(
        np.int16
    )
    if not np.isin(reconstructed, (-1, 0, 1)).all():
        raise ValueError("decoded hybrid matrix is not ternary")
    result = reconstructed.astype(np.int8)
    result_hash = matrix_sha256(result)
    if result_hash != metadata["reconstructed_sha256"]:
        raise ValueError("decoded matrix checksum mismatch")
    exact = result_hash == metadata["source_sha256"]
    if exact != bool(metadata["exact_source_reconstruction"]):
        raise ValueError("exact-source flag is inconsistent")
    return result, metadata, _stream_breakdown(metadata, header_length, len(stream))


def encode_direct_ternary_stream(weights: np.ndarray, *, level: int = 9) -> bytes:
    source = vq_core.validate_ternary(weights, "weights")
    if source.ndim != 2:
        raise ValueError("direct ternary stream requires a rank-2 matrix")
    if level < 0 or level > 9:
        raise ValueError("zlib level must be in [0, 9]")
    packed = pack_ternary(source)
    payload = zlib.compress(packed, level)
    metadata = {
        "format": "direct_ternary_base3_zlib",
        "version": VERSION,
        "shape": list(source.shape),
        "trit_count": int(source.size),
        "packed_ternary_bytes": len(packed),
        "compression": "zlib",
        "compression_level": int(level),
        "source_sha256": matrix_sha256(source),
        "packed_sha256": _sha256(packed),
        "payload_sha256": _sha256(payload),
        "payload_bytes": len(payload),
    }
    header = json.dumps(
        metadata, sort_keys=True, separators=(",", ":"), ensure_ascii=True
    ).encode("ascii")
    return PREFIX.pack(DIRECT_MAGIC, VERSION, 0, len(header)) + header + payload


def decode_direct_ternary_stream(
    stream: bytes,
) -> tuple[np.ndarray, dict[str, object], dict[str, float]]:
    if len(stream) < PREFIX.size:
        raise ValueError("truncated direct ternary stream")
    magic, version, flags, header_length = PREFIX.unpack_from(stream)
    if magic != DIRECT_MAGIC or version != VERSION or flags != 0:
        raise ValueError("unsupported direct ternary stream prefix")
    header_start = PREFIX.size
    header_end = header_start + int(header_length)
    if header_end > len(stream):
        raise ValueError("truncated direct ternary stream header")
    metadata = json.loads(stream[header_start:header_end].decode("ascii"))
    payload = stream[header_end:]
    if len(payload) != int(metadata["payload_bytes"]):
        raise ValueError("direct ternary payload length mismatch")
    if _sha256(payload) != metadata["payload_sha256"]:
        raise ValueError("direct ternary payload checksum mismatch")
    try:
        packed = zlib.decompress(payload)
    except zlib.error as error:
        raise ValueError("invalid compressed ternary payload") from error
    if len(packed) != int(metadata["packed_ternary_bytes"]):
        raise ValueError("packed ternary length mismatch")
    if _sha256(packed) != metadata["packed_sha256"]:
        raise ValueError("packed ternary checksum mismatch")
    rows, cols = (int(value) for value in metadata["shape"])
    weights = unpack_ternary(packed, rows * cols).reshape(rows, cols)
    if matrix_sha256(weights) != metadata["source_sha256"]:
        raise ValueError("decoded direct ternary matrix checksum mismatch")
    total_bits = float(len(stream) * 8)
    breakdown = {
        "prefix_bits": float(PREFIX.size * 8),
        "metadata_bits": float(header_length * 8),
        "packed_ternary_bits": float(len(packed) * 8),
        "compressed_payload_bits": float(len(payload) * 8),
        "total_file_bits": total_bits,
        "total_bpw": total_bits / float(rows * cols),
    }
    return weights, metadata, breakdown


def output_nmse(
    reference_weights: np.ndarray,
    candidate_weights: np.ndarray,
    activations: np.ndarray,
) -> float:
    reference = np.asarray(reference_weights, dtype=np.float64)
    candidate = np.asarray(candidate_weights, dtype=np.float64)
    samples = np.asarray(activations, dtype=np.float64)
    if reference.ndim != 2 or candidate.shape != reference.shape:
        raise ValueError("weight matrices must have the same rank-2 shape")
    if samples.ndim != 2 or samples.shape[1] != reference.shape[1]:
        raise ValueError("activation shape does not match weight input width")
    y_reference = samples @ reference.T
    difference = samples @ (candidate - reference).T
    denominator = float(np.sum(np.square(y_reference)))
    numerator = float(np.sum(np.square(difference)))
    if denominator == 0.0:
        return 0.0 if numerator == 0.0 else math.inf
    return numerator / denominator


@dataclass(frozen=True)
class LowRankCorrection:
    correction: np.ndarray
    payload_bits: int
    rank: int
    factor_bits: int
    left_scale: float
    right_scale: float


def _quantize_symmetric(values: np.ndarray, bits: int) -> tuple[np.ndarray, float]:
    if bits < 2 or bits > 16:
        raise ValueError("factor_bits must be between 2 and 16")
    qmax = (1 << (bits - 1)) - 1
    maximum = float(np.max(np.abs(values))) if values.size else 0.0
    scale = maximum / qmax if maximum else 1.0
    quantized = np.clip(np.rint(values / scale), -qmax, qmax)
    return quantized.astype(np.int16), scale


def weighted_low_rank_correction(
    residual: np.ndarray,
    *,
    row_importance: np.ndarray,
    activation_second_moment: np.ndarray,
    rank: int,
    factor_bits: int = 8,
) -> LowRankCorrection:
    return weighted_low_rank_corrections(
        residual,
        row_importance=row_importance,
        activation_second_moment=activation_second_moment,
        ranks=[rank],
        factor_bits=factor_bits,
    )[0]


def weighted_low_rank_corrections(
    residual: np.ndarray,
    *,
    row_importance: np.ndarray,
    activation_second_moment: np.ndarray,
    ranks: Sequence[int],
    factor_bits: int = 8,
) -> list[LowRankCorrection]:
    """Return multiple quantized ranks from one weighted SVD."""
    errors = np.asarray(residual, dtype=np.float64)
    if errors.ndim != 2:
        raise ValueError("residual must be rank-2")
    rows, cols = errors.shape
    row_weight = np.asarray(row_importance, dtype=np.float64)
    col_weight = np.asarray(activation_second_moment, dtype=np.float64)
    if row_weight.shape != (rows,) or col_weight.shape != (cols,):
        raise ValueError("low-rank weighting shape mismatch")
    if not np.isfinite(row_weight).all() or not np.isfinite(col_weight).all():
        raise ValueError("low-rank weights must be finite")
    if np.any(row_weight < 0.0) or np.any(col_weight < 0.0):
        raise ValueError("low-rank weights must be non-negative")
    maximum_rank = min(rows, cols)
    requested = [int(rank) for rank in ranks]
    if not requested:
        return []
    if any(rank <= 0 or rank > maximum_rank for rank in requested):
        raise ValueError("rank is outside the matrix dimensions")
    sqrt_row = np.sqrt(np.maximum(row_weight, 1e-12))
    sqrt_col = np.sqrt(np.maximum(col_weight, 1e-12))
    weighted = sqrt_row[:, None] * errors * sqrt_col[None, :]
    u, singular, vt = np.linalg.svd(weighted, full_matrices=False)
    results = []
    for rank in requested:
        root = np.sqrt(singular[:rank])
        left = (u[:, :rank] * root[None, :]) / sqrt_row[:, None]
        right = (root[:, None] * vt[:rank]) / sqrt_col[None, :]
        q_left, left_scale = _quantize_symmetric(left, factor_bits)
        q_right, right_scale = _quantize_symmetric(right, factor_bits)
        correction = (
            q_left.astype(np.float64)
            * left_scale
        ) @ (q_right.astype(np.float64) * right_scale)
        payload_bits = rank * (rows + cols) * factor_bits + 64
        results.append(
            LowRankCorrection(
                correction=correction,
                payload_bits=int(payload_bits),
                rank=int(rank),
                factor_bits=int(factor_bits),
                left_scale=float(left_scale),
                right_scale=float(right_scale),
            )
        )
    return results


def passes_joint_gate(
    *,
    total_bpw: float,
    output_nmse_value: float,
    area_ratio: float,
    delay_ratio: float,
    rate_limit: float = 1.58,
    nmse_limit: float = 1e-3,
    area_limit: float = 1.0,
    delay_limit: float = 1.05,
) -> bool:
    values = (total_bpw, output_nmse_value, area_ratio, delay_ratio)
    return bool(
        all(math.isfinite(value) for value in values)
        and total_bpw < rate_limit
        and output_nmse_value < nmse_limit
        and area_ratio <= area_limit
        and delay_ratio <= delay_limit
    )


def _load_npz_metadata(data: np.lib.npyio.NpzFile) -> dict[str, object]:
    return json.loads(str(data["metadata_json"].item()))


def validate_calibration_only_signal(
    metadata: Mapping[str, object],
    *,
    calibration_samples: int,
) -> None:
    if str(metadata.get("row_importance_scope", "")) != "calibration_only":
        raise ValueError(
            "task-signal row importance is not marked calibration_only"
        )
    if int(metadata.get("importance_activation_samples", -1)) != calibration_samples:
        raise ValueError(
            "task-signal importance sample count must equal calibration_samples"
        )
    if not bool(metadata.get("sequence_disjoint_calibration", False)):
        raise ValueError(
            "task-signal calibration and evaluation sequences are not disjoint"
        )


def split_activation_samples(
    activations: np.ndarray,
    *,
    calibration_samples: int,
    selection_samples: int,
) -> tuple[np.ndarray, np.ndarray, np.ndarray]:
    values = np.asarray(activations)
    heldout_start = calibration_samples + selection_samples
    if calibration_samples <= 0 or selection_samples <= 0:
        raise ValueError("calibration and selection sample counts must be positive")
    if heldout_start >= values.shape[0]:
        raise ValueError(
            "calibration and selection samples must leave a non-empty held-out split"
        )
    return (
        values[:calibration_samples],
        values[calibration_samples:heldout_start],
        values[heldout_start:],
    )


def evaluate_hybrid_stream_on_heldout(
    *,
    weight_path: Path,
    signal_path: Path,
    stream_path: Path,
    calibration_samples: int,
    selection_samples: int,
) -> float:
    with np.load(weight_path, allow_pickle=False) as weight_data:
        weights = vq_core.validate_ternary(
            weight_data["weights"], "weights"
        ).copy()
    with np.load(signal_path, allow_pickle=False) as signal_data:
        activations = signal_data["activations"].astype(np.float64)
        signal_metadata = _load_npz_metadata(signal_data)
    validate_calibration_only_signal(
        signal_metadata, calibration_samples=calibration_samples
    )
    _, _, heldout = split_activation_samples(
        activations,
        calibration_samples=calibration_samples,
        selection_samples=selection_samples,
    )
    reconstructed, _, _ = decode_hybrid_stream(stream_path.read_bytes())
    if reconstructed.shape != weights.shape:
        raise ValueError("selected hybrid stream shape does not match weights")
    return output_nmse(weights, reconstructed, heldout)


def _write_csv(path: Path, rows: list[dict[str, object]]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    if not rows:
        raise ValueError("cannot write an empty result table")
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)


def run_artifact_experiment(
    *,
    weight_path: Path,
    hybrid_path: Path,
    signal_path: Path,
    output_dir: Path,
    residual_fractions: Sequence[float],
    low_ranks: Sequence[int],
    calibration_samples: int,
    selection_samples: int,
    factor_bits: int,
) -> dict[str, object]:
    with np.load(weight_path, allow_pickle=False) as weight_data:
        weights = vq_core.validate_ternary(weight_data["weights"], "weights").copy()
        row_indices = weight_data["row_indices"].astype(np.int32, copy=True)
        weight_metadata = _load_npz_metadata(weight_data)
    with np.load(signal_path, allow_pickle=False) as signal_data:
        activations = signal_data["activations"].astype(np.float64)
        all_importance = signal_data["row_importance"].astype(np.float64)
        signal_metadata = _load_npz_metadata(signal_data)
    calibration, selection, heldout = split_activation_samples(
        activations,
        calibration_samples=calibration_samples,
        selection_samples=selection_samples,
    )
    validate_calibration_only_signal(
        signal_metadata,
        calibration_samples=calibration_samples,
    )
    if weights.shape[1] != activations.shape[1]:
        raise ValueError("weight and activation input dimensions do not match")
    if np.any(row_indices < 0) or np.any(row_indices >= all_importance.size):
        raise ValueError("weight row selection does not match task signals")
    row_importance = all_importance[row_indices]

    vector_dim = None
    with np.load(hybrid_path, allow_pickle=False) as hybrid_data:
        hybrid_metadata = _load_npz_metadata(hybrid_data)
        vector_dim = int(hybrid_metadata["vector_dim"])
    blocks, layout = vq_core.blockify_rows(weights, vector_dim)
    plan, loaded_metadata = hierarchical_vq_experiment.load_hybrid_artifact(
        hybrid_path, original_blocks=blocks
    )
    if str(loaded_metadata["region_sha256_16"]) != str(
        weight_metadata["region_sha256_16"]
    ):
        raise ValueError("weight and hybrid region hashes do not match")
    base = hybrid_base_from_plan(plan, layout)
    base_matrix = base.reconstruct_matrix()
    residual = (weights.astype(np.int16) - base_matrix.astype(np.int16)).astype(
        np.int8
    )
    validate_residual(residual)
    error_count = int(np.count_nonzero(residual))
    source_hash = matrix_sha256(weights)
    output_dir.mkdir(parents=True, exist_ok=True)

    sparse_rows: list[dict[str, object]] = []
    codec_rows: list[dict[str, object]] = []
    streams_dir = output_dir / "streams"
    streams_dir.mkdir(parents=True, exist_ok=True)

    direct_stream = encode_direct_ternary_stream(weights)
    direct_reconstructed, direct_metadata, direct_breakdown = (
        decode_direct_ternary_stream(direct_stream)
    )
    if not np.array_equal(direct_reconstructed, weights):
        raise AssertionError("direct ternary codec did not round-trip")
    direct_path = streams_dir / "direct_ternary.sctrn"
    direct_path.write_bytes(direct_stream)
    _write_csv(
        output_dir / "direct_codec.csv",
        [
            {
                "method": "direct_base3_zlib",
                "stream": direct_path.as_posix(),
                "stream_bytes": len(direct_stream),
                **direct_breakdown,
                "source_sha256": direct_metadata["source_sha256"],
                "exact_source_reconstruction": True,
            }
        ],
    )
    for fraction in residual_fractions:
        if fraction < 0.0 or fraction > 1.0:
            raise ValueError("residual fractions must be in [0, 1]")
        count = min(error_count, int(math.ceil(fraction * weights.size)))
        selected = select_sensitive_residual(
            residual,
            row_importance=row_importance,
            calibration_activations=calibration,
            max_count=count,
        )
        policy = f"calibration_diag_top_{fraction:.8g}"
        stream = encode_hybrid_stream(
            base,
            selected,
            source_sha256=source_hash,
            selection_policy=policy,
            provenance={
                "weight_region_sha256_16": weight_metadata["region_sha256_16"],
                "hybrid_route_sha256_16": loaded_metadata["route_sha256_16"],
                "calibration_samples": calibration_samples,
                "selection_samples": int(selection.shape[0]),
                "heldout_samples": int(heldout.shape[0]),
            },
        )
        reconstructed, stream_metadata, breakdown = decode_hybrid_stream(stream)
        stream_name = f"hybrid_residual_{fraction:.8g}".replace(".", "p") + ".schvq"
        stream_path = streams_dir / stream_name
        stream_path.write_bytes(stream)
        wrapped = zlib.compress(stream, 9)
        if zlib.decompress(wrapped) != stream:
            raise AssertionError("zlib-wrapped hybrid stream did not round-trip")
        sparse_rows.append(
            {
                "method": "sensitive_sparse_residual",
                "residual_fraction_budget": fraction,
                "selected_count": int(selected.values.size),
                "source_error_count": error_count,
                "selected_fraction_of_weights": selected.values.size / weights.size,
                "selected_fraction_of_errors": (
                    selected.values.size / error_count if error_count else 1.0
                ),
                "calibration_output_nmse": output_nmse(
                    weights, reconstructed, calibration
                ),
                "selection_output_nmse": output_nmse(
                    weights, reconstructed, selection
                ),
                "heldout_output_nmse": "",
                "final_test_evaluated": False,
                "weight_exact_fraction": float(np.mean(weights == reconstructed)),
                "measured_total_bpw": breakdown["total_bpw"],
                "exact_source_reconstruction": bool(
                    stream_metadata["exact_source_reconstruction"]
                ),
                "stream": stream_path.as_posix(),
            }
        )
        codec_rows.append(
            {
                "residual_fraction_budget": fraction,
                "stream_bytes": len(stream),
                "zlib_wrapped_bytes": len(wrapped),
                "zlib_wrapped_bpw": len(wrapped) * 8 / weights.size,
                **breakdown,
                "roundtrip_matches_encoded_matrix": True,
                "exact_source_reconstruction": bool(
                    stream_metadata["exact_source_reconstruction"]
                ),
            }
        )

    act_second = np.mean(np.square(calibration), axis=0)
    low_rank_rows: list[dict[str, object]] = []
    low_rank_corrections = weighted_low_rank_corrections(
        residual.astype(np.float64),
        row_importance=row_importance,
        activation_second_moment=act_second,
        ranks=low_ranks,
        factor_bits=factor_bits,
    )
    for correction in low_rank_corrections:
        rank = correction.rank
        candidate = base_matrix.astype(np.float64) + correction.correction
        low_rank_rows.append(
            {
                "method": "weighted_low_rank",
                "rank": rank,
                "factor_bits": factor_bits,
                "correction_payload_bits": correction.payload_bits,
                "correction_bpw": correction.payload_bits / weights.size,
                "calibration_output_nmse": output_nmse(weights, candidate, calibration),
                "selection_output_nmse": output_nmse(weights, candidate, selection),
                "heldout_output_nmse": "",
                "final_test_evaluated": False,
            }
        )

    _write_csv(output_dir / "sparse_residual_sweep.csv", sparse_rows)
    _write_csv(output_dir / "codec_roundtrip.csv", codec_rows)
    if low_rank_rows:
        _write_csv(output_dir / "low_rank_ablation.csv", low_rank_rows)
    protocol = {
        "protocol_version": 2,
        "weight_artifact": str(weight_path),
        "weight_region_sha256_16": weight_metadata["region_sha256_16"],
        "weight_matrix_sha256": source_hash,
        "hybrid_artifact": str(hybrid_path),
        "hybrid_route_sha256_16": loaded_metadata["route_sha256_16"],
        "task_signal_artifact": str(signal_path),
        "task_signal_type": signal_metadata.get("signal_type", "unknown"),
        "activation_split": {
            "calibration": [0, calibration_samples],
            "selection": [
                calibration_samples,
                calibration_samples + selection_samples,
            ],
            "heldout": [
                calibration_samples + selection_samples,
                int(activations.shape[0]),
            ],
        },
        "selection_uses_heldout": False,
        "operating_point_selection_split": "selection",
        "heldout_evaluation_policy": "selected_operating_point_only",
        "residual_fractions": list(residual_fractions),
        "low_ranks": list(low_ranks),
        "factor_bits": factor_bits,
        "rate_baselines_bpw": {"project_raw": 1.58, "log2_trit": math.log2(3.0)},
        "quality_gate_nmse": 1e-3,
        "ppa_claimed": False,
    }
    (output_dir / "protocol.json").write_text(
        json.dumps(protocol, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    return {
        "weights": weights.shape,
        "error_count": error_count,
        "base_selection_output_nmse": output_nmse(
            weights, base_matrix, selection
        ),
        "base_heldout_output_nmse": output_nmse(weights, base_matrix, heldout),
        "best_sparse_selection_output_nmse": min(
            float(row["selection_output_nmse"]) for row in sparse_rows
        ),
        "minimum_measured_total_bpw": min(
            float(row["measured_total_bpw"]) for row in sparse_rows
        ),
        "direct_lossless_bpw": direct_breakdown["total_bpw"],
        "exact_streams": sum(
            bool(row["exact_source_reconstruction"]) for row in sparse_rows
        ),
    }


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--weights", type=Path, required=True)
    parser.add_argument("--hybrid-artifact", type=Path, required=True)
    parser.add_argument("--task-signals", type=Path, required=True)
    parser.add_argument(
        "--output-dir",
        type=Path,
        default=Path("results/synthesis_calibrated_vq_v3"),
    )
    parser.add_argument(
        "--residual-fractions",
        default="0,0.001,0.0025,0.005,0.0075,0.01,0.0125,1",
    )
    parser.add_argument("--low-ranks", default="1,2,4,8,16,32,64")
    parser.add_argument("--calibration-samples", type=int, default=256)
    parser.add_argument("--selection-samples", type=int, default=128)
    parser.add_argument("--factor-bits", type=int, default=8)
    return parser.parse_args()


def _parse_numbers(text: str, cast) -> list:
    return [cast(value.strip()) for value in text.split(",") if value.strip()]


def main() -> None:
    args = parse_args()
    summary = run_artifact_experiment(
        weight_path=args.weights,
        hybrid_path=args.hybrid_artifact,
        signal_path=args.task_signals,
        output_dir=args.output_dir,
        residual_fractions=_parse_numbers(args.residual_fractions, float),
        low_ranks=_parse_numbers(args.low_ranks, int),
        calibration_samples=args.calibration_samples,
        selection_samples=args.selection_samples,
        factor_bits=args.factor_bits,
    )
    print(json.dumps(summary, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
