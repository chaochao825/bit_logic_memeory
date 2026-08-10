#!/usr/bin/env python3
"""Executable global and row-conditioned rANS streams for PQ/VQ indices."""

from __future__ import annotations

import hashlib
import struct
from typing import Sequence

import numpy as np

if __package__:
    from . import entropy_task_pq
    from . import lossless_entropy_codecs
    from . import vq_attribution
    from . import vq_core
else:
    import entropy_task_pq
    import lossless_entropy_codecs
    import vq_attribution
    import vq_core


MAGIC = b"RCPIDX01"
VERSION = 1
HEADER_PREFIX = struct.Struct("<8sBBHIIIIQ32s")
HEADER = struct.Struct("<8sBBHIIIIQ32s32s")
INTEGRATED_ETPQ_MAGIC = b"RCETPQ01"
INTEGRATED_INDEX_HEADER = struct.Struct("<BBI")
INTEGRATED_CLASS_HEADER_BITS = INTEGRATED_INDEX_HEADER.size * 8


def _ceil_log2(cardinality: int) -> int:
    if cardinality <= 0:
        raise ValueError("cardinality must be positive")
    return 0 if cardinality == 1 else (cardinality - 1).bit_length()


def _bytes_for_bits(bit_count: int) -> int:
    return (int(bit_count) + 7) // 8


def _pack_fixed_width(values: np.ndarray, width: int) -> tuple[bytes, int]:
    items = np.asarray(values, dtype=np.int64).reshape(-1)
    if width < 0:
        raise ValueError("fixed-width field cannot have negative width")
    limit = 1 << width if width else 1
    if items.size and (items.min() < 0 or items.max() >= limit):
        raise ValueError("value does not fit the fixed-width field")
    logical_bits = int(items.size) * int(width)
    payload = bytearray(_bytes_for_bits(logical_bits))
    for item_index, raw_value in enumerate(items.tolist()):
        value = int(raw_value)
        for source_bit in range(width):
            bit = (value >> (width - source_bit - 1)) & 1
            bit_index = item_index * width + source_bit
            payload[bit_index // 8] |= bit << (7 - bit_index % 8)
    return bytes(payload), len(payload) * 8 - logical_bits


def _unpack_fixed_width(payload: bytes, count: int, width: int) -> np.ndarray:
    logical_bits = int(count) * int(width)
    if len(payload) != _bytes_for_bits(logical_bits):
        raise ValueError("fixed-width payload length mismatch")
    padding = len(payload) * 8 - logical_bits
    if padding and payload[-1] & ((1 << padding) - 1):
        raise ValueError("fixed-width payload has nonzero padding")
    result = np.zeros(int(count), dtype=np.int32)
    for item_index in range(int(count)):
        value = 0
        for target_bit in range(int(width)):
            bit_index = item_index * int(width) + target_bit
            bit = (payload[bit_index // 8] >> (7 - bit_index % 8)) & 1
            value = (value << 1) | bit
        result[item_index] = value
    return result


def _index_digest(indices: np.ndarray) -> bytes:
    values = np.ascontiguousarray(np.asarray(indices, dtype=np.int32))
    return hashlib.sha256(values.tobytes()).digest()


def _validate_geometry(
    indices: np.ndarray,
    *,
    rows: int,
    group_count: int,
    active_ks: Sequence[int],
    assignments: np.ndarray,
) -> tuple[np.ndarray, tuple[int, ...], np.ndarray, int]:
    idx = np.asarray(indices, dtype=np.int32)
    active = tuple(int(value) for value in active_ks)
    labels = np.asarray(assignments, dtype=np.int32).reshape(-1)
    if rows <= 0 or group_count <= 0:
        raise ValueError("row-conditioned index geometry must be nonempty")
    if not active or len(active) > np.iinfo(np.uint16).max:
        raise ValueError("active codebook list is invalid")
    if any(value <= 0 for value in active):
        raise ValueError("active codebook sizes must be positive")
    if idx.shape != (int(rows) * int(group_count), len(active)):
        raise ValueError("index matrix does not match row/group geometry")
    if labels.shape != (int(rows),) or labels.size == 0 or labels.min() < 0:
        raise ValueError("class assignments must contain one nonnegative ID per row")
    class_count = int(labels.max()) + 1
    if class_count > 255:
        raise ValueError("row-class count must be at most 255")
    if not np.array_equal(np.unique(labels), np.arange(class_count)):
        raise ValueError("row-class IDs must be dense and every class must be nonempty")
    for component, active_k in enumerate(active):
        values = idx[:, component]
        if values.min() < 0 or values.max() >= active_k:
            raise ValueError("PQ index is outside its active codebook")
    return idx, active, labels, class_count


def row_histogram_classes(
    weights: np.ndarray, requested_classes: int
) -> tuple[np.ndarray, tuple[tuple[int, int, int], ...]]:
    """Return deterministic row classes fitted only from ternary row histograms."""

    source = vq_core.validate_ternary(weights, "row-class source")
    if source.ndim != 2:
        raise ValueError("row-class source must be a matrix")
    assignments, aggregate_counts = lossless_entropy_codecs._cluster_row_histograms(
        source, requested_classes
    )
    return assignments.astype(np.int32), aggregate_counts


def assign_row_histogram_classes(
    weights: np.ndarray,
    aggregate_counts: Sequence[Sequence[int]],
) -> np.ndarray:
    """Assign ternary rows to frozen smoothed-histogram class models."""

    source = vq_core.validate_ternary(weights, "row-class assignment source")
    if source.ndim != 2:
        raise ValueError("row-class assignment source must be a matrix")
    aggregate = np.asarray(aggregate_counts, dtype=np.int64)
    if (
        aggregate.ndim != 2
        or aggregate.shape[0] <= 0
        or aggregate.shape[1] != 3
        or np.any(aggregate < 0)
        or np.any(aggregate.sum(axis=1) <= 0)
    ):
        raise ValueError("row-class aggregate counts must be nonempty K-by-3 counts")
    symbols = source.astype(np.int16, copy=False) + 1
    histograms = np.column_stack(
        [np.count_nonzero(symbols == symbol, axis=1) for symbol in range(3)]
    ).astype(np.int64, copy=False)
    alpha = 0.5
    probabilities = (aggregate.astype(np.float64) + alpha) / (
        aggregate.sum(axis=1, keepdims=True) + 3.0 * alpha
    )
    return np.argmin(-(histograms @ np.log2(probabilities).T), axis=1).astype(
        np.int32
    )


def fit_assign_row_histogram_classes(
    weights: np.ndarray,
    requested_classes: int,
    fit_rows: np.ndarray | Sequence[int],
) -> tuple[np.ndarray, tuple[tuple[int, int, int], ...]]:
    """Fit row classes on a row subset and assign every row with frozen models."""

    source = vq_core.validate_ternary(weights, "row-class source")
    row_ids = np.asarray(fit_rows, dtype=np.int64).reshape(-1)
    if source.ndim != 2 or row_ids.size == 0:
        raise ValueError("row-class fit requires a matrix and nonempty fit rows")
    if (
        row_ids.min() < 0
        or row_ids.max() >= source.shape[0]
        or np.unique(row_ids).size != row_ids.size
    ):
        raise ValueError("row-class fit rows are invalid")
    fit_assignments, aggregate = row_histogram_classes(
        source[row_ids], requested_classes
    )
    assignments = assign_row_histogram_classes(source, aggregate)
    assignments[row_ids] = fit_assignments
    if not np.array_equal(np.unique(assignments), np.arange(len(aggregate))):
        raise AssertionError("fitted row classes must remain dense on the full matrix")
    return assignments, aggregate


def heldout_index_cross_entropy(
    indices: np.ndarray,
    *,
    rows: int,
    group_count: int,
    active_ks: Sequence[int],
    assignments: np.ndarray,
    fit_rows: np.ndarray | Sequence[int],
    heldout_rows: np.ndarray | Sequence[int],
    alpha: float = 0.5,
) -> dict[str, float]:
    """Score global and conditional index priors on rows excluded from fitting."""

    idx, active, labels, class_count = _validate_geometry(
        indices,
        rows=rows,
        group_count=group_count,
        active_ks=active_ks,
        assignments=assignments,
    )
    fit = np.asarray(fit_rows, dtype=np.int64).reshape(-1)
    heldout = np.asarray(heldout_rows, dtype=np.int64).reshape(-1)
    if fit.size == 0 or heldout.size == 0 or alpha <= 0.0:
        raise ValueError("held-out scoring needs nonempty splits and positive alpha")
    if (
        fit.min() < 0
        or heldout.min() < 0
        or fit.max() >= rows
        or heldout.max() >= rows
        or np.intersect1d(fit, heldout).size
        or np.unique(np.concatenate((fit, heldout))).size != rows
    ):
        raise ValueError("fit and held-out rows must partition every row exactly once")
    cube = idx.reshape(rows, group_count, len(active))
    global_bits = 0.0
    conditional_bits = 0.0
    for component, active_k in enumerate(active):
        train_symbols = cube[fit, :, component].reshape(-1)
        eval_symbols = cube[heldout, :, component].reshape(-1)
        global_counts = np.bincount(train_symbols, minlength=active_k).astype(
            np.float64
        )
        global_probabilities = (global_counts + alpha) / (
            global_counts.sum() + alpha * active_k
        )
        global_bits -= float(np.log2(global_probabilities[eval_symbols]).sum())
        for class_id in range(class_count):
            class_train = cube[fit[labels[fit] == class_id], :, component].reshape(
                -1
            )
            class_eval = cube[
                heldout[labels[heldout] == class_id], :, component
            ].reshape(-1)
            if class_eval.size == 0:
                continue
            class_counts = np.bincount(
                class_train, minlength=active_k
            ).astype(np.float64)
            probabilities = (class_counts + alpha) / (
                class_counts.sum() + alpha * active_k
            )
            conditional_bits -= float(np.log2(probabilities[class_eval]).sum())
    heldout_blocks = int(heldout.size) * int(group_count)
    return {
        "heldout_global_cross_entropy_bits": global_bits,
        "heldout_conditional_cross_entropy_bits": conditional_bits,
        "heldout_index_gain_bits": global_bits - conditional_bits,
        "heldout_index_gain_bits_per_block": (global_bits - conditional_bits)
        / heldout_blocks,
    }


def permute_class_assignments(assignments: np.ndarray, seed: int) -> np.ndarray:
    labels = np.asarray(assignments, dtype=np.int32).reshape(-1)
    if labels.size == 0:
        raise ValueError("cannot permute empty row-class assignments")
    return np.random.default_rng(seed).permutation(labels)


def _information_accounting(
    indices: np.ndarray,
    assignments: np.ndarray,
) -> dict[str, float | str]:
    idx = np.asarray(indices, dtype=np.int32)
    labels = np.asarray(assignments, dtype=np.int32)
    class_count = int(labels.max()) + 1
    rows = labels.size
    group_count = idx.shape[0] // rows
    cube = idx.reshape(rows, group_count, idx.shape[1])
    global_bits = 0.0
    conditional_bits = 0.0
    component_mi: list[float] = []
    for component in range(idx.shape[1]):
        global_component = idx.shape[0] * vq_core.entropy_bits(idx[:, component])
        conditional_component = 0.0
        for class_id in range(class_count):
            symbols = cube[labels == class_id, :, component].reshape(-1)
            conditional_component += symbols.size * vq_core.entropy_bits(symbols)
        global_bits += global_component
        conditional_bits += conditional_component
        component_mi.append((global_component - conditional_component) / idx.shape[0])
    return {
        "ideal_global_index_bits": global_bits,
        "ideal_conditional_index_bits": conditional_bits,
        "index_mutual_information_bits": global_bits - conditional_bits,
        "index_mutual_information_bits_per_block": (global_bits - conditional_bits)
        / idx.shape[0],
        "component_mutual_information_bits_per_block": "|".join(
            f"{value:.12g}" for value in component_mi
        ),
    }


def _build_accounting(
    *,
    indices: np.ndarray,
    active_ks: Sequence[int],
    assignments: np.ndarray,
    assignment_padding_bits: int,
    model_bits: int,
    model_storage_bits: int,
    rans_bits: int,
    total_bits: int,
) -> dict[str, float | int | str | bool]:
    labels = np.asarray(assignments, dtype=np.int32)
    class_count = int(labels.max()) + 1
    id_width = _ceil_log2(class_count)
    assignment_logical_bits = int(labels.size) * id_width
    assignment_storage_bits = assignment_logical_bits + int(assignment_padding_bits)
    framing_bits = len(tuple(active_ks)) * class_count * 32
    class_header_bits = 0 if class_count == 1 else INTEGRATED_CLASS_HEADER_BITS
    integrated_index_bits = (
        class_header_bits
        + assignment_storage_bits
        + int(model_storage_bits)
        + framing_bits
        + int(rans_bits)
    )
    standalone_subtotal = (
        HEADER.size * 8
        + len(tuple(active_ks)) * 32
        + assignment_storage_bits
        + int(model_storage_bits)
        + framing_bits
        + int(rans_bits)
    )
    if standalone_subtotal != int(total_bits):
        raise ValueError("row-conditioned index physical accounting mismatch")
    result: dict[str, float | int | str | bool] = {
        "format": "row_conditioned_index_prior_v1",
        "rows": int(labels.size),
        "group_count": int(np.asarray(indices).shape[0] // labels.size),
        "block_count": int(np.asarray(indices).shape[0]),
        "product_count": len(tuple(active_ks)),
        "class_count": class_count,
        "class_id_width": id_width,
        "standalone_header_bits": HEADER.size * 8,
        "active_k_bits": len(tuple(active_ks)) * 32,
        "integrated_class_header_bits": class_header_bits,
        "class_assignment_logical_bits": assignment_logical_bits,
        "class_assignment_storage_bits": assignment_storage_bits,
        "class_assignment_padding_bits": int(assignment_padding_bits),
        "index_model_bits": int(model_bits),
        "index_model_storage_bits": int(model_storage_bits),
        "index_model_padding_bits": int(model_storage_bits) - int(model_bits),
        "index_framing_bits": framing_bits,
        "index_rans_bits": int(rans_bits),
        "integrated_index_bits": integrated_index_bits,
        "standalone_total_bits": int(total_bits),
        "standalone_total_bytes": int(total_bits) // 8,
        "active_ks": "|".join(str(value) for value in active_ks),
        "class_sizes": "|".join(
            str(value)
            for value in np.bincount(labels, minlength=class_count).tolist()
        ),
        "index_roundtrip": True,
    }
    result.update(_information_accounting(indices, labels))
    return result


def _encode_index_body(
    indices: np.ndarray,
    *,
    rows: int,
    group_count: int,
    active_ks: Sequence[int],
    assignments: np.ndarray,
) -> tuple[bytes, int, int, int, int]:
    idx = np.asarray(indices, dtype=np.int32)
    active = tuple(int(value) for value in active_ks)
    labels = np.asarray(assignments, dtype=np.int32)
    class_count = int(labels.max()) + 1
    id_width = _ceil_log2(class_count)
    assignment_payload, assignment_padding = _pack_fixed_width(labels, id_width)
    body = bytearray(assignment_payload)
    cube = idx.reshape(rows, group_count, len(active))
    model_bits = 0
    model_storage_bits = 0
    rans_bits = 0
    for component, active_k in enumerate(active):
        for class_id in range(class_count):
            symbols = cube[labels == class_id, :, component].reshape(-1)
            counts = np.bincount(symbols, minlength=active_k).astype(np.int64)
            cardinality = entropy_task_pq.weak_composition_cardinality(
                symbols.size, active_k
            )
            rank_bits = _ceil_log2(cardinality)
            rank_bytes = _bytes_for_bits(rank_bits)
            rank = entropy_task_pq.weak_composition_rank(counts.tolist())
            if rank_bytes:
                body.extend(rank.to_bytes(rank_bytes, byteorder="big"))
            encoded = lossless_entropy_codecs.encode_static_rans(symbols, counts)
            body.extend(struct.pack("<I", len(encoded)))
            body.extend(encoded)
            model_bits += rank_bits
            model_storage_bits += rank_bytes * 8
            rans_bits += len(encoded) * 8
    return (
        bytes(body),
        assignment_padding,
        model_bits,
        model_storage_bits,
        rans_bits,
    )


def _decode_index_body(
    body: bytes,
    *,
    rows: int,
    group_count: int,
    active_ks: Sequence[int],
    class_count: int,
    id_width: int,
) -> tuple[np.ndarray, np.ndarray, int, int, int, int]:
    active = tuple(int(value) for value in active_ks)
    if (
        rows <= 0
        or group_count <= 0
        or not active
        or any(value <= 0 for value in active)
        or class_count <= 0
        or class_count > rows
        or id_width != _ceil_log2(class_count)
    ):
        raise ValueError("invalid conditional index body geometry")
    assignment_bytes = _bytes_for_bits(int(rows) * int(id_width))
    if assignment_bytes > len(body):
        raise ValueError("truncated row-class assignments")
    assignments = _unpack_fixed_width(body[:assignment_bytes], rows, id_width)
    cursor = assignment_bytes
    if assignments.size and assignments.max() >= class_count:
        raise ValueError("row-class assignment is out of range")
    class_sizes = np.bincount(assignments, minlength=class_count)
    if np.any(class_sizes == 0):
        raise ValueError("row-conditioned index model has an empty class")

    indices = np.empty((int(rows) * int(group_count), len(active)), dtype=np.int32)
    cube = indices.reshape(int(rows), int(group_count), len(active))
    model_bits = 0
    model_storage_bits = 0
    rans_bits = 0
    for component, active_k in enumerate(active):
        for class_id in range(int(class_count)):
            symbol_count = int(class_sizes[class_id]) * int(group_count)
            cardinality = entropy_task_pq.weak_composition_cardinality(
                symbol_count, int(active_k)
            )
            rank_bits = _ceil_log2(cardinality)
            rank_bytes = _bytes_for_bits(rank_bits)
            if cursor + rank_bytes + 4 > len(body):
                raise ValueError("truncated conditional index model")
            rank = int.from_bytes(body[cursor : cursor + rank_bytes], "big")
            cursor += rank_bytes
            counts = entropy_task_pq.weak_composition_unrank(
                rank, symbol_count, int(active_k)
            )
            byte_count = struct.unpack_from("<I", body, cursor)[0]
            cursor += 4
            if cursor + byte_count > len(body):
                raise ValueError("truncated conditional rANS stream")
            symbols = lossless_entropy_codecs.decode_static_rans(
                body[cursor : cursor + byte_count], counts, symbol_count
            )
            cursor += byte_count
            cube[assignments == class_id, :, component] = symbols.reshape(
                int(class_sizes[class_id]), int(group_count)
            )
            model_bits += rank_bits
            model_storage_bits += rank_bytes * 8
            rans_bits += byte_count * 8
    if cursor != len(body):
        raise ValueError("row-conditioned index payload has trailing bytes")
    assignment_padding = assignment_bytes * 8 - int(rows) * int(id_width)
    return (
        indices,
        assignments,
        assignment_padding,
        model_bits,
        model_storage_bits,
        rans_bits,
    )


def encode_index_prior_stream(
    indices: np.ndarray,
    *,
    rows: int,
    group_count: int,
    active_ks: Sequence[int],
    assignments: np.ndarray,
) -> tuple[bytes, dict[str, float | int | str | bool]]:
    """Encode fixed PQ/VQ indices with a transmitted row-class conditional prior."""

    idx, active, labels, class_count = _validate_geometry(
        indices,
        rows=rows,
        group_count=group_count,
        active_ks=active_ks,
        assignments=assignments,
    )
    id_width = _ceil_log2(class_count)
    body, assignment_padding, model_bits, model_storage_bits, rans_bits = (
        _encode_index_body(
            idx,
            rows=rows,
            group_count=group_count,
            active_ks=active,
            assignments=labels,
        )
    )
    payload = struct.pack(f"<{len(active)}I", *active) + body

    prefix = HEADER_PREFIX.pack(
        MAGIC,
        VERSION,
        0,
        len(active),
        int(rows),
        int(group_count),
        class_count,
        id_width,
        len(payload),
        _index_digest(idx),
    )
    stream = prefix + hashlib.sha256(prefix + payload).digest() + payload
    accounting = _build_accounting(
        indices=idx,
        active_ks=active,
        assignments=labels,
        assignment_padding_bits=assignment_padding,
        model_bits=model_bits,
        model_storage_bits=model_storage_bits,
        rans_bits=rans_bits,
        total_bits=len(stream) * 8,
    )
    decoded_indices, decoded_assignments, decoded_accounting = decode_index_prior_stream(
        stream
    )
    if not np.array_equal(decoded_indices, idx) or not np.array_equal(
        decoded_assignments, labels
    ):
        raise AssertionError("row-conditioned index stream did not round-trip")
    if decoded_accounting != accounting:
        raise AssertionError("row-conditioned index accounting changed after decode")
    return stream, accounting


def decode_index_prior_stream(
    stream: bytes,
) -> tuple[np.ndarray, np.ndarray, dict[str, float | int | str | bool]]:
    if len(stream) < HEADER.size:
        raise ValueError("truncated row-conditioned index stream")
    (
        magic,
        version,
        flags,
        product_count,
        rows,
        group_count,
        class_count,
        id_width,
        payload_bytes,
        expected_index_digest,
        expected_stream_digest,
    ) = HEADER.unpack_from(stream)
    if magic != MAGIC or version != VERSION or flags != 0:
        raise ValueError("unsupported row-conditioned index stream")
    if (
        product_count <= 0
        or rows <= 0
        or group_count <= 0
        or class_count <= 0
        or class_count > rows
        or id_width != _ceil_log2(class_count)
    ):
        raise ValueError("invalid row-conditioned index geometry")
    payload = stream[HEADER.size :]
    if len(payload) != payload_bytes:
        raise ValueError("row-conditioned index payload length mismatch")
    prefix = stream[: HEADER_PREFIX.size]
    if hashlib.sha256(prefix + payload).digest() != expected_stream_digest:
        raise ValueError("row-conditioned index checksum mismatch")

    active_bytes = int(product_count) * 4
    if len(payload) < active_bytes:
        raise ValueError("truncated active codebook sizes")
    active = struct.unpack_from(f"<{product_count}I", payload, 0)
    if any(value <= 0 for value in active):
        raise ValueError("active codebook size must be positive")
    (
        indices,
        assignments,
        assignment_padding,
        model_bits,
        model_storage_bits,
        rans_bits,
    ) = _decode_index_body(
        payload[active_bytes:],
        rows=int(rows),
        group_count=int(group_count),
        active_ks=active,
        class_count=int(class_count),
        id_width=int(id_width),
    )
    if _index_digest(indices) != expected_index_digest:
        raise ValueError("row-conditioned index reconstruction checksum mismatch")
    accounting = _build_accounting(
        indices=indices,
        active_ks=active,
        assignments=assignments,
        assignment_padding_bits=assignment_padding,
        model_bits=model_bits,
        model_storage_bits=model_storage_bits,
        rans_bits=rans_bits,
        total_bits=len(stream) * 8,
    )
    return indices, assignments, accounting


def _split_original_etpq_stream(
    stream: bytes,
) -> tuple[
    tuple[object, ...],
    bytes,
    bytes,
    tuple[int, ...],
    dict[str, float | int | str | bool],
    vq_attribution.QuantizedRepresentation,
]:
    if len(stream) < entropy_task_pq.HEADER.size:
        raise ValueError("truncated source ETPQ stream")
    fields = entropy_task_pq.HEADER.unpack_from(stream)
    if fields[0] != entropy_task_pq.MAGIC or fields[1] != entropy_task_pq.VERSION:
        raise ValueError("row-conditioned ETPQ conversion requires ETPQV001")
    representation, metadata = entropy_task_pq.decode_entropy_pq_representation(stream)
    product_count = int(fields[3])
    block_count = int(fields[8])
    codebook_values = int(fields[9])
    payload = stream[entropy_task_pq.HEADER.size :]
    active_bytes = product_count * 4
    # Ternary codebooks use five base-3 digits per byte.
    codebook_bytes = (codebook_values + 4) // 5
    section_end = active_bytes + codebook_bytes
    if section_end > len(payload):
        raise ValueError("truncated ETPQ active-codebook section")
    active = struct.unpack_from(f"<{product_count}I", payload, 0)
    _, index_end, index_accounting = entropy_task_pq._decode_index_components(
        payload,
        offset=section_end,
        block_count=block_count,
        active_ks=active,
    )
    original_index_bits = (index_end - section_end) * 8
    if original_index_bits != int(metadata["index_storage_bits"]):
        raise ValueError("source ETPQ index boundary disagrees with its accounting")
    if int(index_accounting["index_model_storage_bits"]) + int(
        index_accounting["index_framing_bits"]
    ) + int(index_accounting["index_rans_bits"]) != original_index_bits:
        raise ValueError("source ETPQ index section has inconsistent subaccounting")
    return (
        fields,
        payload[:section_end],
        payload[index_end:],
        tuple(int(value) for value in active),
        metadata,
        representation,
    )


def encode_row_conditioned_etpq_stream(
    original_etpq_stream: bytes,
    assignments: np.ndarray,
) -> tuple[bytes, np.ndarray, dict[str, float | int | str | bool]]:
    """Replace an ETPQV001 index section with an executable conditional index."""

    (
        fields,
        active_codebook_payload,
        correction_payload,
        active,
        original_metadata,
        representation,
    ) = _split_original_etpq_stream(original_etpq_stream)
    labels = np.asarray(assignments, dtype=np.int32).reshape(-1)
    _, prior_accounting = encode_index_prior_stream(
        representation.indices,
        rows=representation.layout.rows,
        group_count=representation.layout.group_count,
        active_ks=active,
        assignments=labels,
    )
    class_count = int(labels.max()) + 1
    if class_count <= 1:
        raise ValueError("integrated row-conditioned ETPQ requires at least two classes")
    id_width = _ceil_log2(class_count)
    body, _, _, _, _ = _encode_index_body(
        representation.indices,
        rows=representation.layout.rows,
        group_count=representation.layout.group_count,
        active_ks=active,
        assignments=labels,
    )
    integrated_index = INTEGRATED_INDEX_HEADER.pack(
        class_count, id_width, len(body)
    ) + body
    if len(integrated_index) * 8 != int(prior_accounting["integrated_index_bits"]):
        raise AssertionError("integrated conditional index accounting is not byte exact")
    payload = active_codebook_payload + integrated_index + correction_payload
    (
        _,
        _,
        flags,
        product_count,
        rows,
        cols,
        vector_dim,
        subvector_dim,
        block_count,
        codebook_values,
        correction_count,
        correction_bits,
        _,
        rice_k,
        source_digest,
        reconstruction_digest,
        _,
    ) = fields
    prefix = entropy_task_pq.HEADER_PREFIX.pack(
        INTEGRATED_ETPQ_MAGIC,
        VERSION,
        flags,
        product_count,
        rows,
        cols,
        vector_dim,
        subvector_dim,
        block_count,
        codebook_values,
        correction_count,
        correction_bits,
        len(payload),
        rice_k,
        source_digest,
        reconstruction_digest,
    )
    stream = prefix + hashlib.sha256(prefix + payload).digest() + payload
    reconstructed, decoded_metadata, decoded_representation, decoded_labels = (
        decode_row_conditioned_etpq_stream(stream)
    )
    original_reconstructed, _ = entropy_task_pq.decode_entropy_pq_stream(
        original_etpq_stream
    )
    if (
        not np.array_equal(reconstructed, original_reconstructed)
        or not np.array_equal(decoded_representation.indices, representation.indices)
        or not np.array_equal(decoded_labels, labels)
    ):
        raise AssertionError("integrated row-conditioned ETPQ did not round-trip")
    expected_total_bits = (
        int(original_metadata["total_bits"])
        - int(original_metadata["index_storage_bits"])
        + int(prior_accounting["integrated_index_bits"])
    )
    if len(stream) * 8 != expected_total_bits:
        raise AssertionError("integrated ETPQ replacement accounting mismatch")
    accounting: dict[str, float | int | str | bool] = {
        **prior_accounting,
        "format": "row_conditioned_entropy_task_pq_v1",
        "original_etpq_total_bits": int(original_metadata["total_bits"]),
        "original_index_bits": int(original_metadata["index_storage_bits"]),
        "replacement_index_bits": int(prior_accounting["integrated_index_bits"]),
        "total_bits": len(stream) * 8,
        "total_bytes": len(stream),
        "total_bpw": len(stream) * 8 / int(original_metadata["weight_count"]),
        "physical_gain_bits": int(original_metadata["total_bits"])
        - len(stream) * 8,
        "physical_gain_bpw": (
            int(original_metadata["total_bits"]) - len(stream) * 8
        )
        / int(original_metadata["weight_count"]),
        "source_sha256": original_metadata["source_sha256"],
        "reconstruction_sha256": original_metadata["reconstruction_sha256"],
        "original_stream_sha256": hashlib.sha256(original_etpq_stream).hexdigest(),
        "stream_sha256": hashlib.sha256(stream).hexdigest(),
        "decoder_exact_reconstruction": bool(
            decoded_metadata["decoder_exact_reconstruction"]
        ),
    }
    return stream, reconstructed, accounting


def decode_row_conditioned_etpq_stream(
    stream: bytes,
) -> tuple[
    np.ndarray,
    dict[str, float | int | str | bool],
    vq_attribution.QuantizedRepresentation,
    np.ndarray,
]:
    if len(stream) < entropy_task_pq.HEADER.size:
        raise ValueError("truncated integrated row-conditioned ETPQ stream")
    fields = entropy_task_pq.HEADER.unpack_from(stream)
    (
        magic,
        version,
        flags,
        product_count,
        rows,
        cols,
        vector_dim,
        subvector_dim,
        block_count,
        codebook_values,
        correction_count,
        correction_bits,
        payload_bytes,
        rice_k,
        source_digest,
        reconstruction_digest,
        expected_stream_digest,
    ) = fields
    if magic != INTEGRATED_ETPQ_MAGIC or version != VERSION:
        raise ValueError("unsupported integrated row-conditioned ETPQ stream")
    payload = stream[entropy_task_pq.HEADER.size :]
    if len(payload) != payload_bytes:
        raise ValueError("integrated row-conditioned ETPQ payload length mismatch")
    prefix = stream[: entropy_task_pq.HEADER_PREFIX.size]
    if hashlib.sha256(prefix + payload).digest() != expected_stream_digest:
        raise ValueError("integrated row-conditioned ETPQ checksum mismatch")
    active_bytes = int(product_count) * 4
    codebook_bytes = (int(codebook_values) + 4) // 5
    section_end = active_bytes + codebook_bytes
    if section_end + INTEGRATED_INDEX_HEADER.size > len(payload):
        raise ValueError("truncated integrated conditional index section")
    active = struct.unpack_from(f"<{product_count}I", payload, 0)
    class_count, id_width, body_bytes = INTEGRATED_INDEX_HEADER.unpack_from(
        payload, section_end
    )
    body_start = section_end + INTEGRATED_INDEX_HEADER.size
    body_end = body_start + int(body_bytes)
    if body_end > len(payload):
        raise ValueError("truncated integrated conditional index body")
    (
        indices,
        assignments,
        assignment_padding,
        model_bits,
        model_storage_bits,
        rans_bits,
    ) = _decode_index_body(
        payload[body_start:body_end],
        rows=int(rows),
        group_count=int(block_count) // int(rows),
        active_ks=active,
        class_count=int(class_count),
        id_width=int(id_width),
    )
    if indices.shape[0] != int(block_count):
        raise ValueError("integrated conditional indices have the wrong block count")
    global_index_payload, global_index_accounting = (
        entropy_task_pq._encode_index_components(indices, active)
    )
    original_payload = (
        payload[:section_end] + global_index_payload + payload[body_end:]
    )
    original_prefix = entropy_task_pq.HEADER_PREFIX.pack(
        entropy_task_pq.MAGIC,
        entropy_task_pq.VERSION,
        flags,
        product_count,
        rows,
        cols,
        vector_dim,
        subvector_dim,
        block_count,
        codebook_values,
        correction_count,
        correction_bits,
        len(original_payload),
        rice_k,
        source_digest,
        reconstruction_digest,
    )
    original_stream = (
        original_prefix
        + hashlib.sha256(original_prefix + original_payload).digest()
        + original_payload
    )
    reconstructed, original_metadata, representation = (
        entropy_task_pq._decode_entropy_pq_stream_details(original_stream)
    )
    replacement_index_bits = (
        INTEGRATED_INDEX_HEADER.size + int(body_bytes)
    ) * 8
    assignment_storage_bits = (
        _bytes_for_bits(int(rows) * int(id_width)) * 8
    )
    expected_index_bits = (
        INTEGRATED_CLASS_HEADER_BITS
        + assignment_storage_bits
        + int(model_storage_bits)
        + int(product_count) * int(class_count) * 32
        + int(rans_bits)
    )
    if replacement_index_bits != expected_index_bits:
        raise ValueError("decoded integrated index accounting mismatch")
    original_index_bits = int(global_index_accounting["index_model_storage_bits"])
    original_index_bits += int(global_index_accounting["index_framing_bits"])
    original_index_bits += int(global_index_accounting["index_rans_bits"])
    expected_total_bits = (
        int(original_metadata["total_bits"])
        - original_index_bits
        + replacement_index_bits
    )
    if len(stream) * 8 != expected_total_bits:
        raise ValueError("decoded integrated ETPQ total accounting mismatch")
    metadata: dict[str, float | int | str | bool] = {
        **original_metadata,
        "format": "row_conditioned_entropy_task_pq_v1",
        "class_count": int(class_count),
        "class_id_width": int(id_width),
        "class_assignment_storage_bits": assignment_storage_bits,
        "class_assignment_padding_bits": int(assignment_padding),
        "index_model_bits": int(model_bits),
        "index_model_storage_bits": int(model_storage_bits),
        "index_framing_bits": int(product_count) * int(class_count) * 32,
        "index_rans_bits": int(rans_bits),
        "original_index_bits": original_index_bits,
        "replacement_index_bits": replacement_index_bits,
        "total_bits": len(stream) * 8,
        "total_bytes": len(stream),
        "total_bpw": len(stream) * 8 / int(original_metadata["weight_count"]),
        "physical_gain_bits": int(original_metadata["total_bits"])
        - len(stream) * 8,
        "physical_gain_bpw": (
            int(original_metadata["total_bits"]) - len(stream) * 8
        )
        / int(original_metadata["weight_count"]),
        "stream_sha256": hashlib.sha256(stream).hexdigest(),
        "decoder_exact_reconstruction": True,
        "digest_verified": True,
    }
    return reconstructed, metadata, representation, assignments
