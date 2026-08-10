#!/usr/bin/env python3
"""Executable contextual entropy models for fixed ternary PQ indices."""

from __future__ import annotations

import hashlib
import math
import struct
from dataclasses import dataclass
from typing import Mapping, Sequence

import numpy as np

if __package__:
    from . import entropy_task_pq
    from . import lossless_entropy_codecs
    from . import row_conditioned_index_prior
    from . import synthesis_calibrated_hybrid as hybrid_codec
    from . import vq_attribution
    from . import vq_core
else:
    import entropy_task_pq
    import lossless_entropy_codecs
    import row_conditioned_index_prior
    import synthesis_calibrated_hybrid as hybrid_codec
    import vq_attribution
    import vq_core


INDEX_MAGIC = b"CTXIDX01"
INDEX_VERSION = 1
INDEX_HEADER_PREFIX = struct.Struct("<8sBBHIIHHIIQQ32s")
INDEX_HEADER = struct.Struct("<8sBBHIIHHIIQQ32s32s")

PQ_MAGIC = b"CTXPQ001"
PQ_VERSION = 1
PQ_HEADER_PREFIX = struct.Struct("<8sBBHIIHHH2xIIQQ32s32s")
PQ_HEADER = struct.Struct("<8sBBHIIHHH2xIIQQ32s32s32s")

METHOD_IDS = {
    "global": 0,
    "row_histogram": 1,
    "component_ar1": 2,
    "local_group_ar1": 3,
    "decision_tree": 4,
    "learned_hyperprior": 5,
}
ID_METHODS = {value: key for key, value in METHOD_IDS.items()}
SIDE_METHODS = {"row_histogram", "decision_tree", "learned_hyperprior"}


@dataclass(frozen=True)
class ContextPartition:
    method: str
    labels: np.ndarray | None
    metadata: Mapping[str, object]


def _index_digest(
    indices: np.ndarray, rows: int, group_count: int, active_ks: Sequence[int]
) -> bytes:
    idx = np.ascontiguousarray(np.asarray(indices, dtype="<i4"))
    active = np.ascontiguousarray(np.asarray(active_ks, dtype="<u4"))
    digest = hashlib.sha256()
    digest.update(struct.pack("<III", int(rows), int(group_count), idx.shape[1]))
    digest.update(active.tobytes())
    digest.update(idx.tobytes())
    return digest.digest()


def _validate_geometry(
    indices: np.ndarray,
    *,
    rows: int,
    group_count: int,
    active_ks: Sequence[int],
    method: str,
    labels: np.ndarray | None,
) -> tuple[np.ndarray, tuple[int, ...], np.ndarray | None, int]:
    if method not in METHOD_IDS:
        raise ValueError(f"unsupported context method {method!r}")
    idx = np.asarray(indices, dtype=np.int32)
    active = tuple(int(value) for value in active_ks)
    if rows <= 0 or group_count <= 0 or not active:
        raise ValueError("context index geometry must be nonempty")
    if idx.shape != (int(rows) * int(group_count), len(active)):
        raise ValueError("context index matrix does not match its geometry")
    for component, active_k in enumerate(active):
        values = idx[:, component]
        if active_k <= 0 or active_k > lossless_entropy_codecs.RANS_TOTAL:
            raise ValueError("active codebook size is outside the rANS alphabet")
        if values.size and (values.min() < 0 or values.max() >= active_k):
            raise ValueError("PQ index is outside its active codebook")
    if method in SIDE_METHODS:
        if labels is None:
            raise ValueError(f"{method} requires one transmitted row label")
        side = np.asarray(labels, dtype=np.int32).reshape(-1)
        if side.shape != (int(rows),) or side.size == 0 or side.min() < 0:
            raise ValueError("side labels must contain one nonnegative ID per row")
        side_classes = int(side.max()) + 1
        if side_classes > 255 or not np.array_equal(
            np.unique(side), np.arange(side_classes)
        ):
            raise ValueError("side labels must be dense, nonempty, and at most 255")
        return idx, active, side, side_classes
    if labels is not None:
        raise ValueError(f"{method} does not accept transmitted row labels")
    return idx, active, None, 0


def _model_components(
    method: str, active_ks: Sequence[int], side_classes: int
) -> tuple[int, ...]:
    active = tuple(int(value) for value in active_ks)
    if method == "global":
        return tuple(range(len(active)))
    if method in SIDE_METHODS:
        return tuple(
            component
            for component in range(len(active))
            for _ in range(int(side_classes))
        )
    if method == "component_ar1":
        result = [0]
        for component in range(1, len(active)):
            result.extend([component] * active[component - 1])
        return tuple(result)
    if method == "local_group_ar1":
        return tuple(
            component
            for component, active_k in enumerate(active)
            for _ in range(active_k + 1)
        )
    raise ValueError(f"unsupported context method {method!r}")


def _model_offsets(
    method: str, active_ks: Sequence[int], side_classes: int
) -> tuple[int, ...]:
    active = tuple(int(value) for value in active_ks)
    counts: list[int]
    if method == "global":
        counts = [1] * len(active)
    elif method in SIDE_METHODS:
        counts = [int(side_classes)] * len(active)
    elif method == "component_ar1":
        counts = [1] + [active[index - 1] for index in range(1, len(active))]
    elif method == "local_group_ar1":
        counts = [value + 1 for value in active]
    else:
        raise ValueError(f"unsupported context method {method!r}")
    offsets = [0]
    for count in counts[:-1]:
        offsets.append(offsets[-1] + count)
    return tuple(offsets)


def context_ids(
    indices: np.ndarray,
    *,
    rows: int,
    group_count: int,
    active_ks: Sequence[int],
    method: str,
    labels: np.ndarray | None = None,
) -> np.ndarray:
    idx, active, side, side_classes = _validate_geometry(
        indices,
        rows=rows,
        group_count=group_count,
        active_ks=active_ks,
        method=method,
        labels=labels,
    )
    cube = idx.reshape(int(rows), int(group_count), len(active))
    contexts = np.empty_like(cube, dtype=np.int32)
    offsets = _model_offsets(method, active, side_classes)
    if method == "global":
        for component, offset in enumerate(offsets):
            contexts[:, :, component] = offset
    elif method in SIDE_METHODS:
        assert side is not None
        for component, offset in enumerate(offsets):
            contexts[:, :, component] = offset + side[:, None]
    elif method == "component_ar1":
        contexts[:, :, 0] = offsets[0]
        for component in range(1, len(active)):
            contexts[:, :, component] = offsets[component] + cube[:, :, component - 1]
    elif method == "local_group_ar1":
        for component, offset in enumerate(offsets):
            contexts[:, 0, component] = offset + active[component]
            contexts[:, 1:, component] = offset + cube[:, :-1, component]
    return contexts.reshape(-1)


def _normalized_frequency_tables(
    symbols: np.ndarray,
    contexts: np.ndarray,
    model_components: Sequence[int],
    active_ks: Sequence[int],
) -> tuple[tuple[int, ...], ...]:
    result: list[tuple[int, ...]] = []
    for model_id, component in enumerate(model_components):
        active_k = int(active_ks[component])
        selected = symbols[contexts == model_id]
        counts = np.bincount(selected, minlength=active_k).astype(np.int64)
        if int(counts.sum()) == 0:
            counts[:] = 1
        result.append(lossless_entropy_codecs._normalize_rans_counts(counts))
    return tuple(result)


def _serialize_tables(tables: Sequence[Sequence[int]]) -> bytes:
    payload = bytearray()
    for table in tables:
        values = np.asarray(tuple(int(value) for value in table), dtype="<u2")
        if int(values.astype(np.int64).sum()) != lossless_entropy_codecs.RANS_TOTAL:
            raise ValueError("context frequency table has the wrong normalization")
        payload.extend(values.tobytes())
    return bytes(payload)


def _parse_tables(
    payload: bytes,
    model_components: Sequence[int],
    active_ks: Sequence[int],
) -> tuple[tuple[int, ...], ...]:
    cursor = 0
    tables: list[tuple[int, ...]] = []
    for component in model_components:
        byte_count = int(active_ks[component]) * 2
        if cursor + byte_count > len(payload):
            raise ValueError("truncated context frequency tables")
        table = tuple(
            int(value)
            for value in np.frombuffer(
                payload[cursor : cursor + byte_count], dtype="<u2"
            )
        )
        cursor += byte_count
        if sum(table) != lossless_entropy_codecs.RANS_TOTAL:
            raise ValueError("decoded context frequency table is not normalized")
        tables.append(table)
    if cursor != len(payload):
        raise ValueError("context frequency table payload has trailing bytes")
    return tuple(tables)


def _encode_contextual_rans(
    symbols: np.ndarray,
    contexts: np.ndarray,
    tables: Sequence[Sequence[int]],
) -> bytes:
    values = np.asarray(symbols, dtype=np.int32).reshape(-1)
    models = np.asarray(contexts, dtype=np.int32).reshape(-1)
    if values.shape != models.shape:
        raise ValueError("contextual rANS symbols and contexts differ in length")
    starts = [np.cumsum([0] + list(table[:-1])).tolist() for table in tables]
    state = lossless_entropy_codecs.RANS_L
    emitted = bytearray()
    for position in range(values.size - 1, -1, -1):
        model = int(models[position])
        symbol = int(values[position])
        frequency = int(tables[model][symbol])
        if frequency <= 0:
            raise ValueError("contextual rANS symbol has zero frequency")
        maximum = (
            (lossless_entropy_codecs.RANS_L >> lossless_entropy_codecs.RANS_SCALE_BITS)
            << 8
        ) * frequency
        while state >= maximum:
            emitted.append(state & 0xFF)
            state >>= 8
        state = (
            (state // frequency) << lossless_entropy_codecs.RANS_SCALE_BITS
        ) + (state % frequency) + int(starts[model][symbol])
    return struct.pack("<I", state) + bytes(reversed(emitted))


def _decode_contextual_rans(
    payload: bytes,
    *,
    rows: int,
    group_count: int,
    active_ks: Sequence[int],
    method: str,
    labels: np.ndarray | None,
    tables: Sequence[Sequence[int]],
) -> np.ndarray:
    if len(payload) < 4:
        raise ValueError("truncated contextual rANS stream")
    active = tuple(int(value) for value in active_ks)
    side_classes = 0 if labels is None else int(np.max(labels)) + 1
    offsets = _model_offsets(method, active, side_classes)
    starts = [np.cumsum([0] + list(table[:-1])).tolist() for table in tables]
    decode_tables = np.empty(
        (len(tables), lossless_entropy_codecs.RANS_TOTAL), dtype=np.int16
    )
    for model, table in enumerate(tables):
        for symbol, (start, frequency) in enumerate(zip(starts[model], table)):
            if frequency:
                decode_tables[model, start : start + frequency] = symbol
    state = struct.unpack_from("<I", payload, 0)[0]
    cursor = 4
    cube = np.empty((int(rows), int(group_count), len(active)), dtype=np.int32)
    side = None if labels is None else np.asarray(labels, dtype=np.int32)
    for row in range(int(rows)):
        for group in range(int(group_count)):
            for component in range(len(active)):
                if method == "global":
                    model = offsets[component]
                elif method in SIDE_METHODS:
                    assert side is not None
                    model = offsets[component] + int(side[row])
                elif method == "component_ar1":
                    model = offsets[component]
                    if component:
                        model += int(cube[row, group, component - 1])
                elif method == "local_group_ar1":
                    model = offsets[component]
                    model += (
                        active[component]
                        if group == 0
                        else int(cube[row, group - 1, component])
                    )
                else:  # pragma: no cover - validated by caller.
                    raise AssertionError("unreachable context method")
                slot = state & lossless_entropy_codecs.RANS_MASK
                symbol = int(decode_tables[model, slot])
                if symbol >= active[component]:
                    raise ValueError("contextual rANS decoded an inactive codeword")
                cube[row, group, component] = symbol
                frequency = int(tables[model][symbol])
                state = frequency * (
                    state >> lossless_entropy_codecs.RANS_SCALE_BITS
                ) + slot - int(starts[model][symbol])
                while state < lossless_entropy_codecs.RANS_L:
                    if cursor >= len(payload):
                        raise ValueError("truncated contextual rANS renormalization bytes")
                    state = (state << 8) | payload[cursor]
                    cursor += 1
    if cursor != len(payload):
        raise ValueError("contextual rANS stream has trailing bytes")
    return cube.reshape(int(rows) * int(group_count), len(active))


def encode_context_index_stream(
    indices: np.ndarray,
    *,
    rows: int,
    group_count: int,
    active_ks: Sequence[int],
    method: str,
    labels: np.ndarray | None = None,
    verify: bool = True,
) -> tuple[bytes, dict[str, object]]:
    idx, active, side, side_classes = _validate_geometry(
        indices,
        rows=rows,
        group_count=group_count,
        active_ks=active_ks,
        method=method,
        labels=labels,
    )
    symbols = idx.reshape(-1)
    contexts = context_ids(
        idx,
        rows=rows,
        group_count=group_count,
        active_ks=active,
        method=method,
        labels=side,
    )
    model_components = _model_components(method, active, side_classes)
    tables = _normalized_frequency_tables(
        symbols, contexts, model_components, active
    )
    side_table: tuple[int, ...] | None = None
    side_payload = b""
    if side is not None:
        side_counts = np.bincount(side, minlength=side_classes).astype(np.int64)
        side_table = lossless_entropy_codecs._normalize_rans_counts(side_counts)
        side_payload = lossless_entropy_codecs._rans_encode(side.tolist(), side_table)
    model_payload = (
        b"" if side_table is None else np.asarray(side_table, dtype="<u2").tobytes()
    ) + _serialize_tables(tables)
    index_payload = _encode_contextual_rans(symbols, contexts, tables)
    active_payload = np.asarray(active, dtype="<u4").tobytes()
    digest = _index_digest(idx, rows, group_count, active)
    prefix = INDEX_HEADER_PREFIX.pack(
        INDEX_MAGIC,
        INDEX_VERSION,
        METHOD_IDS[method],
        0,
        int(rows),
        int(group_count),
        len(active),
        int(side_classes),
        len(active_payload),
        len(model_payload),
        len(side_payload),
        len(index_payload),
        digest,
    )
    payload = active_payload + model_payload + side_payload + index_payload
    stream = prefix + hashlib.sha256(prefix + payload).digest() + payload
    accounting: dict[str, object] = {
        "format": "context_index_prior_v1",
        "method": method,
        "rows": int(rows),
        "group_count": int(group_count),
        "block_count": int(rows) * int(group_count),
        "product_count": len(active),
        "side_class_count": int(side_classes),
        "header_bits": INDEX_HEADER.size * 8,
        "active_k_bits": len(active_payload) * 8,
        "side_model_bits": 0 if side_table is None else len(side_table) * 16,
        "context_model_bits": len(_serialize_tables(tables)) * 8,
        "side_rans_bits": len(side_payload) * 8,
        "index_rans_bits": len(index_payload) * 8,
        "total_bits": len(stream) * 8,
        "total_bytes": len(stream),
        "model_count": len(tables),
        "active_ks": "|".join(str(value) for value in active),
        "index_sha256": digest.hex(),
        "stream_sha256": hashlib.sha256(stream).hexdigest(),
        "roundtrip": False,
    }
    if verify:
        decoded, decoded_labels, decoded_metadata = decode_context_index_stream(stream)
        if not np.array_equal(decoded, idx) or (
            side is not None and not np.array_equal(decoded_labels, side)
        ):
            raise AssertionError("context index stream did not round-trip")
        if int(decoded_metadata["total_bits"]) != len(stream) * 8:
            raise AssertionError("context index decoded accounting changed")
        accounting["roundtrip"] = True
    return stream, accounting


def decode_context_index_stream(
    stream: bytes,
) -> tuple[np.ndarray, np.ndarray | None, dict[str, object]]:
    if len(stream) < INDEX_HEADER.size:
        raise ValueError("truncated context index stream")
    (
        magic,
        version,
        method_id,
        flags,
        rows,
        group_count,
        product_count,
        side_classes,
        active_bytes,
        model_bytes,
        side_bytes,
        index_bytes,
        expected_index_digest,
        expected_stream_digest,
    ) = INDEX_HEADER.unpack_from(stream)
    if magic != INDEX_MAGIC or version != INDEX_VERSION or flags != 0:
        raise ValueError("unsupported context index stream")
    method = ID_METHODS.get(int(method_id))
    if method is None or (method in SIDE_METHODS) != (int(side_classes) > 0):
        raise ValueError("context method and side-label geometry disagree")
    if active_bytes != int(product_count) * 4:
        raise ValueError("context active-K payload has the wrong size")
    payload = stream[INDEX_HEADER.size :]
    expected_payload = int(active_bytes + model_bytes + side_bytes + index_bytes)
    if len(payload) != expected_payload:
        raise ValueError("context index payload length mismatch")
    prefix = stream[: INDEX_HEADER_PREFIX.size]
    if hashlib.sha256(prefix + payload).digest() != expected_stream_digest:
        raise ValueError("context index stream checksum mismatch")
    cursor = 0
    active = tuple(
        int(value)
        for value in np.frombuffer(payload[:active_bytes], dtype="<u4")
    )
    cursor += int(active_bytes)
    side_model_bytes = int(side_classes) * 2
    if side_model_bytes > int(model_bytes):
        raise ValueError("truncated side-label frequency model")
    side_table: tuple[int, ...] | None = None
    if side_classes:
        side_table = tuple(
            int(value)
            for value in np.frombuffer(
                payload[cursor : cursor + side_model_bytes], dtype="<u2"
            )
        )
        if sum(side_table) != lossless_entropy_codecs.RANS_TOTAL:
            raise ValueError("side-label frequency model is not normalized")
    cursor += side_model_bytes
    model_components = _model_components(method, active, int(side_classes))
    context_model_bytes = int(model_bytes) - side_model_bytes
    tables = _parse_tables(
        payload[cursor : cursor + context_model_bytes], model_components, active
    )
    cursor += context_model_bytes
    labels: np.ndarray | None = None
    if side_table is not None:
        decoded = lossless_entropy_codecs._rans_decode(
            payload[cursor : cursor + int(side_bytes)], side_table, int(rows)
        )
        labels = np.asarray(decoded, dtype=np.int32)
        if labels.size and labels.max() >= int(side_classes):
            raise ValueError("decoded side label is outside its alphabet")
    cursor += int(side_bytes)
    indices = _decode_contextual_rans(
        payload[cursor : cursor + int(index_bytes)],
        rows=int(rows),
        group_count=int(group_count),
        active_ks=active,
        method=method,
        labels=labels,
        tables=tables,
    )
    if _index_digest(indices, int(rows), int(group_count), active) != expected_index_digest:
        raise ValueError("context index reconstruction checksum mismatch")
    metadata: dict[str, object] = {
        "format": "context_index_prior_v1",
        "method": method,
        "rows": int(rows),
        "group_count": int(group_count),
        "block_count": int(rows) * int(group_count),
        "product_count": int(product_count),
        "side_class_count": int(side_classes),
        "header_bits": INDEX_HEADER.size * 8,
        "active_k_bits": int(active_bytes) * 8,
        "side_model_bits": side_model_bytes * 8,
        "context_model_bits": context_model_bytes * 8,
        "side_rans_bits": int(side_bytes) * 8,
        "index_rans_bits": int(index_bytes) * 8,
        "total_bits": len(stream) * 8,
        "total_bytes": len(stream),
        "model_count": len(tables),
        "active_ks": "|".join(str(value) for value in active),
        "index_sha256": expected_index_digest.hex(),
        "stream_sha256": hashlib.sha256(stream).hexdigest(),
        "roundtrip": True,
    }
    return indices, labels, metadata


def score_heldout_context(
    indices: np.ndarray,
    *,
    rows: int,
    group_count: int,
    active_ks: Sequence[int],
    method: str,
    fit_rows: Sequence[int] | np.ndarray,
    heldout_rows: Sequence[int] | np.ndarray,
    labels: np.ndarray | None = None,
    alpha: float = 0.5,
) -> dict[str, float]:
    idx, active, side, side_classes = _validate_geometry(
        indices,
        rows=rows,
        group_count=group_count,
        active_ks=active_ks,
        method=method,
        labels=labels,
    )
    fit = np.asarray(fit_rows, dtype=np.int64).reshape(-1)
    heldout = np.asarray(heldout_rows, dtype=np.int64).reshape(-1)
    if (
        fit.size == 0
        or heldout.size == 0
        or alpha <= 0
        or np.intersect1d(fit, heldout).size
        or np.unique(np.concatenate((fit, heldout))).size != int(rows)
    ):
        raise ValueError("fit and held-out rows must partition all rows")
    if fit.min() < 0 or heldout.min() < 0 or fit.max() >= rows or heldout.max() >= rows:
        raise ValueError("held-out row split is outside the matrix")
    cube = idx.reshape(int(rows), int(group_count), len(active))
    if method in SIDE_METHODS:
        assert side is not None
        return score_side_partition_heldout(
            idx,
            rows=rows,
            group_count=group_count,
            active_ks=active,
            labels=side,
            fit_rows=fit,
            heldout_rows=heldout,
            alpha=alpha,
        )
    global_bits = 0.0
    for component, active_k in enumerate(active):
        train = cube[fit, :, component].reshape(-1)
        evaluate = cube[heldout, :, component].reshape(-1)
        counts = np.bincount(train, minlength=active_k).astype(np.float64)
        probabilities = (counts + alpha) / (counts.sum() + alpha * active_k)
        global_bits -= float(np.log2(probabilities[evaluate]).sum())
    contexts = context_ids(
        idx,
        rows=rows,
        group_count=group_count,
        active_ks=active,
        method=method,
        labels=side,
    ).reshape(int(rows), int(group_count), len(active))
    model_components = _model_components(method, active, side_classes)
    conditional_bits = 0.0
    for model, component in enumerate(model_components):
        train_mask = contexts[fit, :, component] == model
        eval_mask = contexts[heldout, :, component] == model
        train = cube[fit, :, component][train_mask]
        evaluate = cube[heldout, :, component][eval_mask]
        if evaluate.size == 0:
            continue
        active_k = active[component]
        counts = np.bincount(train, minlength=active_k).astype(np.float64)
        probabilities = (counts + alpha) / (counts.sum() + alpha * active_k)
        conditional_bits -= float(np.log2(probabilities[evaluate]).sum())
    side_bits = 0.0
    if side is not None:
        counts = np.bincount(side[fit], minlength=side_classes).astype(np.float64)
        probabilities = (counts + alpha) / (counts.sum() + alpha * side_classes)
        side_bits = -float(np.log2(probabilities[side[heldout]]).sum())
    heldout_weight_count = int(heldout.size) * int(group_count) * 16
    return {
        "heldout_global_index_bits": global_bits,
        "heldout_conditional_index_bits": conditional_bits,
        "heldout_side_bits": side_bits,
        "heldout_conditional_total_bits": conditional_bits + side_bits,
        "heldout_net_gain_bits": global_bits - conditional_bits - side_bits,
        "heldout_net_gain_bpw": (
            global_bits - conditional_bits - side_bits
        )
        / heldout_weight_count,
        "heldout_weight_count": float(heldout_weight_count),
    }


def score_side_partition_heldout(
    indices: np.ndarray,
    *,
    rows: int,
    group_count: int,
    active_ks: Sequence[int],
    labels: np.ndarray,
    fit_rows: Sequence[int] | np.ndarray,
    heldout_rows: Sequence[int] | np.ndarray,
    alpha: float = 0.5,
    row_counts: np.ndarray | None = None,
) -> dict[str, float]:
    """Fast held-out score for a transmitted row partition."""

    idx = np.asarray(indices, dtype=np.int32)
    active = tuple(int(value) for value in active_ks)
    side = np.asarray(labels, dtype=np.int32).reshape(-1)
    fit = np.asarray(fit_rows, dtype=np.int64).reshape(-1)
    heldout = np.asarray(heldout_rows, dtype=np.int64).reshape(-1)
    if (
        idx.shape != (int(rows) * int(group_count), len(active))
        or side.shape != (int(rows),)
        or side.size == 0
        or side.min() < 0
        or alpha <= 0
        or fit.size == 0
        or heldout.size == 0
        or np.intersect1d(fit, heldout).size
        or np.unique(np.concatenate((fit, heldout))).size != int(rows)
    ):
        raise ValueError("invalid side-partition held-out geometry")
    class_count = int(side.max()) + 1
    if not np.array_equal(np.unique(side), np.arange(class_count)):
        raise ValueError("side-partition labels must be dense and nonempty")
    prepared_counts = (
        _row_index_counts(idx, int(rows), int(group_count), active)
        if row_counts is None
        else np.asarray(row_counts, dtype=np.int64)
    )
    if prepared_counts.shape != (int(rows), len(active), max(active)):
        raise ValueError("precomputed row-index counts have the wrong shape")
    global_bits = 0.0
    conditional_bits = 0.0
    for component, active_k in enumerate(active):
        train_counts = prepared_counts[fit, component, :active_k].sum(axis=0).astype(
            np.float64
        )
        eval_counts = prepared_counts[
            heldout, component, :active_k
        ].sum(axis=0).astype(np.float64)
        probabilities = (train_counts + alpha) / (
            train_counts.sum() + alpha * active_k
        )
        global_bits -= float(np.sum(eval_counts * np.log2(probabilities)))
        for class_id in range(class_count):
            class_fit = fit[side[fit] == class_id]
            class_heldout = heldout[side[heldout] == class_id]
            if class_heldout.size == 0:
                continue
            class_train_counts = prepared_counts[
                class_fit, component, :active_k
            ].sum(axis=0).astype(np.float64)
            class_eval_counts = prepared_counts[
                class_heldout, component, :active_k
            ].sum(axis=0).astype(np.float64)
            class_probabilities = (class_train_counts + alpha) / (
                class_train_counts.sum() + alpha * active_k
            )
            conditional_bits -= float(
                np.sum(class_eval_counts * np.log2(class_probabilities))
            )
    label_train = np.bincount(side[fit], minlength=class_count).astype(np.float64)
    label_eval = np.bincount(side[heldout], minlength=class_count).astype(np.float64)
    label_probabilities = (label_train + alpha) / (
        label_train.sum() + alpha * class_count
    )
    side_bits = -float(np.sum(label_eval * np.log2(label_probabilities)))
    heldout_weight_count = int(heldout.size) * int(group_count) * 16
    gain = global_bits - conditional_bits - side_bits
    return {
        "heldout_global_index_bits": global_bits,
        "heldout_conditional_index_bits": conditional_bits,
        "heldout_side_bits": side_bits,
        "heldout_conditional_total_bits": conditional_bits + side_bits,
        "heldout_net_gain_bits": gain,
        "heldout_net_gain_bpw": gain / heldout_weight_count,
        "heldout_weight_count": float(heldout_weight_count),
    }


def _row_index_counts(
    indices: np.ndarray, rows: int, group_count: int, active_ks: Sequence[int]
) -> np.ndarray:
    active = tuple(int(value) for value in active_ks)
    maximum = max(active)
    cube = np.asarray(indices, dtype=np.int32).reshape(rows, group_count, len(active))
    counts = np.zeros((rows, len(active), maximum), dtype=np.int64)
    for row in range(rows):
        for component, active_k in enumerate(active):
            counts[row, component, :active_k] = np.bincount(
                cube[row, :, component], minlength=active_k
            )
    return counts


def prepare_row_index_counts(
    indices: np.ndarray, rows: int, group_count: int, active_ks: Sequence[int]
) -> np.ndarray:
    """Precompute per-row component histograms for repeated permutation scores."""

    return _row_index_counts(indices, rows, group_count, active_ks)


def _entropy_cost(row_counts: np.ndarray, row_ids: np.ndarray) -> float:
    aggregate = row_counts[row_ids].sum(axis=0)
    result = 0.0
    for counts in aggregate:
        positive = counts[counts > 0].astype(np.float64)
        if positive.size:
            total = float(positive.sum())
            result += total * math.log2(total) - float(
                np.sum(positive * np.log2(positive))
            )
    return result


def _row_histogram_features(weights: np.ndarray) -> np.ndarray:
    source = vq_core.validate_ternary(weights, "context partition source")
    counts = np.column_stack(
        [np.count_nonzero(source == symbol, axis=1) for symbol in (-1, 0, 1)]
    ).astype(np.float64)
    return counts / source.shape[1]


def fit_decision_tree_partition(
    weights: np.ndarray,
    indices: np.ndarray,
    *,
    group_count: int,
    active_ks: Sequence[int],
    fit_rows: Sequence[int] | np.ndarray,
    max_leaves: int = 16,
    min_leaf_rows: int = 8,
    max_thresholds: int = 32,
) -> ContextPartition:
    source = vq_core.validate_ternary(weights, "decision-tree source")
    rows = source.shape[0]
    fit = np.asarray(fit_rows, dtype=np.int64).reshape(-1)
    if max_leaves < 2 or min_leaf_rows < 1 or fit.size < 2 * min_leaf_rows:
        raise ValueError("decision-tree partition geometry is invalid")
    features = _row_histogram_features(source)
    row_counts = _row_index_counts(indices, rows, group_count, active_ks)
    nodes: list[dict[str, object]] = [{"rows": fit.copy(), "leaf": True}]
    leaves = [0]
    while len(leaves) < int(max_leaves):
        best: tuple[float, int, int, float, np.ndarray, np.ndarray] | None = None
        for node_id in leaves:
            node_rows = np.asarray(nodes[node_id]["rows"], dtype=np.int64)
            if node_rows.size < 2 * min_leaf_rows:
                continue
            parent_cost = _entropy_cost(row_counts, node_rows)
            for feature in range(features.shape[1]):
                values = np.unique(features[node_rows, feature])
                if values.size < 2:
                    continue
                thresholds = (values[:-1] + values[1:]) * 0.5
                if thresholds.size > max_thresholds:
                    positions = np.linspace(
                        0, thresholds.size - 1, max_thresholds, dtype=np.int64
                    )
                    thresholds = thresholds[np.unique(positions)]
                for threshold in thresholds:
                    mask = features[node_rows, feature] <= threshold
                    left = node_rows[mask]
                    right = node_rows[~mask]
                    if left.size < min_leaf_rows or right.size < min_leaf_rows:
                        continue
                    gain = parent_cost - _entropy_cost(
                        row_counts, left
                    ) - _entropy_cost(row_counts, right)
                    candidate = (
                        float(gain),
                        int(node_id),
                        int(feature),
                        float(threshold),
                        left,
                        right,
                    )
                    if best is None or candidate[:4] > best[:4]:
                        best = candidate
        if best is None or best[0] <= 1e-9:
            break
        _, node_id, feature, threshold, left_rows, right_rows = best
        left_id = len(nodes)
        right_id = left_id + 1
        nodes[node_id] = {
            "leaf": False,
            "feature": feature,
            "threshold": threshold,
            "left": left_id,
            "right": right_id,
        }
        nodes.extend(
            [
                {"rows": left_rows, "leaf": True},
                {"rows": right_rows, "leaf": True},
            ]
        )
        leaves.remove(node_id)
        leaves.extend((left_id, right_id))
    leaf_map = {node_id: label for label, node_id in enumerate(sorted(leaves))}
    labels = np.empty(rows, dtype=np.int32)
    for row in range(rows):
        node_id = 0
        while not bool(nodes[node_id]["leaf"]):
            node = nodes[node_id]
            node_id = int(
                node["left"]
                if features[row, int(node["feature"])] <= float(node["threshold"])
                else node["right"]
            )
        labels[row] = leaf_map[node_id]
    serial_nodes = []
    for node_id, node in enumerate(nodes):
        if bool(node["leaf"]):
            serial_nodes.append(
                {"node": node_id, "leaf": True, "label": leaf_map[node_id]}
            )
        else:
            serial_nodes.append({"node": node_id, **node})
    return ContextPartition(
        method="decision_tree",
        labels=labels,
        metadata={
            "feature_order": "p_neg|p_zero|p_pos",
            "max_leaves": int(max_leaves),
            "actual_leaves": len(leaves),
            "min_leaf_rows": int(min_leaf_rows),
            "nodes": serial_nodes,
        },
    )


def fit_learned_hyperprior_partition(
    indices: np.ndarray,
    *,
    rows: int,
    group_count: int,
    active_ks: Sequence[int],
    fit_rows: Sequence[int] | np.ndarray,
    classes: int = 16,
    seed: int = 2026080201,
    max_iterations: int = 50,
) -> ContextPartition:
    fit = np.asarray(fit_rows, dtype=np.int64).reshape(-1)
    if classes < 2 or classes > fit.size:
        raise ValueError("learned hyperprior class count is invalid")
    row_counts = _row_index_counts(indices, rows, group_count, active_ks)
    features = np.concatenate(
        [
            row_counts[:, component, : int(active_k)] / float(group_count)
            for component, active_k in enumerate(active_ks)
        ],
        axis=1,
    )
    train = features[fit]
    rng = np.random.default_rng(seed)
    centers = [train[int(rng.integers(train.shape[0]))].copy()]
    while len(centers) < int(classes):
        distances = np.min(
            np.stack(
                [np.sum((train - center) ** 2, axis=1) for center in centers],
                axis=1,
            ),
            axis=1,
        )
        centers.append(train[int(np.argmax(distances))].copy())
    center_array = np.stack(centers)
    iterations = 0
    for iterations in range(1, int(max_iterations) + 1):
        distance = np.sum(
            (train[:, None, :] - center_array[None, :, :]) ** 2, axis=2
        )
        assignments = np.argmin(distance, axis=1)
        updated = center_array.copy()
        minimum_distance = distance[np.arange(train.shape[0]), assignments]
        for class_id in range(int(classes)):
            selected = train[assignments == class_id]
            if selected.size:
                updated[class_id] = selected.mean(axis=0)
            else:
                updated[class_id] = train[int(np.argmax(minimum_distance))]
        if np.array_equal(updated, center_array):
            break
        center_array = updated
    all_distance = np.sum(
        (features[:, None, :] - center_array[None, :, :]) ** 2, axis=2
    )
    labels = np.argmin(all_distance, axis=1).astype(np.int32)
    used = np.unique(labels[fit])
    remap = np.full(int(classes), -1, dtype=np.int32)
    remap[used] = np.arange(used.size, dtype=np.int32)
    labels = remap[labels]
    if np.any(labels < 0):
        nearest_used = np.argmin(all_distance[:, used], axis=1)
        labels = nearest_used.astype(np.int32)
    return ContextPartition(
        method="learned_hyperprior",
        labels=labels,
        metadata={
            "feature": "per-row per-component PQ-index histogram",
            "requested_classes": int(classes),
            "actual_classes": int(np.unique(labels).size),
            "seed": int(seed),
            "iterations": int(iterations),
            "training": "deterministic k-means on fit rows",
        },
    )


def fit_context_partition(
    method: str,
    *,
    weights: np.ndarray,
    indices: np.ndarray,
    group_count: int,
    active_ks: Sequence[int],
    fit_rows: Sequence[int] | np.ndarray,
    classes: int = 16,
    seed: int = 2026080201,
    decision_tree_max_leaves: int = 16,
    decision_tree_min_leaf_rows: int = 8,
) -> ContextPartition:
    if method == "row_histogram":
        labels, aggregate = row_conditioned_index_prior.fit_assign_row_histogram_classes(
            weights, classes, np.asarray(fit_rows, dtype=np.int64)
        )
        return ContextPartition(
            method=method,
            labels=labels,
            metadata={
                "classes": int(np.unique(labels).size),
                "aggregate_ternary_counts": [list(value) for value in aggregate],
            },
        )
    if method == "decision_tree":
        return fit_decision_tree_partition(
            weights,
            indices,
            group_count=group_count,
            active_ks=active_ks,
            fit_rows=fit_rows,
            max_leaves=decision_tree_max_leaves,
            min_leaf_rows=decision_tree_min_leaf_rows,
        )
    if method == "learned_hyperprior":
        return fit_learned_hyperprior_partition(
            indices,
            rows=weights.shape[0],
            group_count=group_count,
            active_ks=active_ks,
            fit_rows=fit_rows,
            classes=classes,
            seed=seed,
        )
    if method in {"global", "component_ar1", "local_group_ar1"}:
        return ContextPartition(method=method, labels=None, metadata={})
    raise ValueError(f"unsupported context partition method {method!r}")


def encode_context_pq_stream(
    source_weights: np.ndarray,
    representation: vq_attribution.QuantizedRepresentation,
    *,
    method: str,
    labels: np.ndarray | None = None,
    verify: bool = True,
) -> tuple[bytes, np.ndarray, dict[str, object], vq_attribution.QuantizedRepresentation]:
    source = vq_core.validate_ternary(source_weights, "context-PQ source")
    canonical = entropy_task_pq.canonicalize_representation(representation)
    layout = canonical.layout
    if source.shape != (layout.rows, layout.cols) or layout.padded_cols != layout.cols:
        raise ValueError("context-PQ v1 requires an unpadded source matching the layout")
    active = tuple(book.shape[0] for book in canonical.codebooks)
    index_stream, index_accounting = encode_context_index_stream(
        canonical.indices,
        rows=layout.rows,
        group_count=layout.group_count,
        active_ks=active,
        method=method,
        labels=labels,
        verify=verify,
    )
    flat_codebooks = np.concatenate(
        [np.asarray(book, dtype=np.int8).reshape(-1) for book in canonical.codebooks]
    )
    codebook_payload = hybrid_codec.pack_ternary(flat_codebooks)
    active_payload = np.asarray(active, dtype="<u4").tobytes()
    reconstructed = vq_attribution.reconstruct_representation(canonical)
    source_digest = vq_attribution.matrix_digest(source)
    reconstruction_digest = vq_attribution.matrix_digest(reconstructed)
    prefix = PQ_HEADER_PREFIX.pack(
        PQ_MAGIC,
        PQ_VERSION,
        0,
        0,
        layout.rows,
        layout.cols,
        layout.vector_dim,
        canonical.codebooks[0].shape[1],
        len(canonical.codebooks),
        layout.group_count,
        int(flat_codebooks.size),
        len(codebook_payload),
        len(index_stream),
        source_digest,
        reconstruction_digest,
    )
    payload = active_payload + codebook_payload + index_stream
    stream = prefix + hashlib.sha256(prefix + payload).digest() + payload
    accounting: dict[str, object] = {
        "format": "context_pq_v1",
        "method": method,
        "rows": layout.rows,
        "cols": layout.cols,
        "weight_count": int(source.size),
        "header_bits": PQ_HEADER.size * 8,
        "active_k_bits": len(active_payload) * 8,
        "codebook_bits": len(codebook_payload) * 8,
        "context_index_bits": len(index_stream) * 8,
        "index_header_bits": index_accounting["header_bits"],
        "index_active_k_bits": index_accounting["active_k_bits"],
        "side_model_bits": index_accounting["side_model_bits"],
        "context_model_bits": index_accounting["context_model_bits"],
        "side_rans_bits": index_accounting["side_rans_bits"],
        "index_rans_bits": index_accounting["index_rans_bits"],
        "context_model_count": index_accounting["model_count"],
        "total_bits": len(stream) * 8,
        "total_bytes": len(stream),
        "total_bpw": len(stream) * 8 / source.size,
        "source_sha256": source_digest.hex(),
        "reconstruction_sha256": reconstruction_digest.hex(),
        "stream_sha256": hashlib.sha256(stream).hexdigest(),
        "index_stream_sha256": index_accounting["stream_sha256"],
        "decoder_exact_reconstruction": False,
    }
    if verify:
        decoded, decoded_metadata, decoded_representation, decoded_labels = (
            decode_context_pq_stream(stream)
        )
        if (
            not np.array_equal(decoded, reconstructed)
            or not np.array_equal(decoded_representation.indices, canonical.indices)
            or any(
                not np.array_equal(left, right)
                for left, right in zip(decoded_representation.codebooks, canonical.codebooks)
            )
            or (labels is not None and not np.array_equal(decoded_labels, labels))
        ):
            raise AssertionError("complete context-PQ stream did not round-trip")
        if int(decoded_metadata["total_bits"]) != len(stream) * 8:
            raise AssertionError("complete context-PQ accounting changed after decode")
        accounting["decoder_exact_reconstruction"] = True
    return stream, reconstructed, accounting, canonical


def decode_context_pq_stream(
    stream: bytes,
) -> tuple[
    np.ndarray,
    dict[str, object],
    vq_attribution.QuantizedRepresentation,
    np.ndarray | None,
]:
    if len(stream) < PQ_HEADER.size:
        raise ValueError("truncated context-PQ stream")
    (
        magic,
        version,
        flags,
        reserved,
        rows,
        cols,
        vector_dim,
        subvector_dim,
        product_count,
        group_count,
        codebook_values,
        codebook_bytes,
        index_bytes,
        source_digest,
        reconstruction_digest,
        expected_stream_digest,
    ) = PQ_HEADER.unpack_from(stream)
    if magic != PQ_MAGIC or version != PQ_VERSION or flags != 0 or reserved != 0:
        raise ValueError("unsupported context-PQ stream")
    if (
        rows <= 0
        or cols <= 0
        or vector_dim <= 0
        or subvector_dim <= 0
        or product_count <= 0
        or vector_dim != product_count * subvector_dim
        or cols != group_count * vector_dim
    ):
        raise ValueError("invalid context-PQ geometry")
    active_bytes = int(product_count) * 4
    payload = stream[PQ_HEADER.size :]
    if len(payload) != active_bytes + int(codebook_bytes) + int(index_bytes):
        raise ValueError("context-PQ payload length mismatch")
    prefix = stream[: PQ_HEADER_PREFIX.size]
    if hashlib.sha256(prefix + payload).digest() != expected_stream_digest:
        raise ValueError("context-PQ stream checksum mismatch")
    active = tuple(
        int(value)
        for value in np.frombuffer(payload[:active_bytes], dtype="<u4")
    )
    if sum(value * int(subvector_dim) for value in active) != int(codebook_values):
        raise ValueError("context-PQ active codebooks disagree with value count")
    codebook_start = active_bytes
    codebook_end = codebook_start + int(codebook_bytes)
    values = hybrid_codec.unpack_ternary(
        payload[codebook_start:codebook_end], int(codebook_values)
    )
    codebooks: list[np.ndarray] = []
    cursor = 0
    for active_k in active:
        count = active_k * int(subvector_dim)
        codebooks.append(
            values[cursor : cursor + count]
            .reshape(active_k, int(subvector_dim))
            .astype(np.int8, copy=True)
        )
        cursor += count
    indices, labels, index_metadata = decode_context_index_stream(
        payload[codebook_end:]
    )
    layout = vq_core.BlockLayout(
        rows=int(rows),
        cols=int(cols),
        vector_dim=int(vector_dim),
        group_count=int(group_count),
        padded_cols=int(cols),
        valid_dims=np.full(int(group_count), int(vector_dim), dtype=np.int32),
    )
    representation = vq_attribution.QuantizedRepresentation(
        method="pq",
        layout=layout,
        codebooks=tuple(codebooks),
        indices=indices,
    ).validated()
    reconstructed = vq_attribution.reconstruct_representation(representation)
    if vq_attribution.matrix_digest(reconstructed) != reconstruction_digest:
        raise ValueError("context-PQ reconstruction checksum mismatch")
    metadata: dict[str, object] = {
        "format": "context_pq_v1",
        "method": index_metadata["method"],
        "rows": int(rows),
        "cols": int(cols),
        "weight_count": int(rows) * int(cols),
        "header_bits": PQ_HEADER.size * 8,
        "active_k_bits": active_bytes * 8,
        "codebook_bits": int(codebook_bytes) * 8,
        "context_index_bits": int(index_bytes) * 8,
        "total_bits": len(stream) * 8,
        "total_bytes": len(stream),
        "total_bpw": len(stream) * 8 / (int(rows) * int(cols)),
        "source_sha256": source_digest.hex(),
        "reconstruction_sha256": reconstruction_digest.hex(),
        "stream_sha256": hashlib.sha256(stream).hexdigest(),
        "decoder_exact_reconstruction": True,
        "stream_checksum_verified": True,
        "reconstruction_checksum_verified": True,
        "source_digest_embedded": True,
    }
    return reconstructed, metadata, representation, labels
