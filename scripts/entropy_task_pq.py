#!/usr/bin/env python3
"""Executable entropy-coded task-PQ streams and sparse-correction selection."""

from __future__ import annotations

import hashlib
import math
import struct
from dataclasses import dataclass
from typing import Mapping, Sequence

import numpy as np

if __package__:
    from . import lossless_entropy_codecs
    from . import synthesis_calibrated_hybrid as hybrid_codec
    from . import vq_attribution
    from . import vq_core
else:
    import lossless_entropy_codecs
    import synthesis_calibrated_hybrid as hybrid_codec
    import vq_attribution
    import vq_core


MAGIC = b"ETPQV001"
VERSION = 1
FLAG_CORRECTION = 1
HEADER_PREFIX = struct.Struct("<8sBBHIIIIIIIQQB7x32s32s")
HEADER = struct.Struct("<8sBBHIIIIIIIQQB7x32s32s32s")


@dataclass(frozen=True)
class CorrectionRanking:
    flat_positions: np.ndarray
    values: np.ndarray
    calibration_benefits: np.ndarray
    estimated_bits_per_entry: float
    scores: np.ndarray

    def validated(self, eligible_count: int) -> "CorrectionRanking":
        positions = np.asarray(self.flat_positions, dtype=np.int64)
        values = np.asarray(self.values, dtype=np.int8)
        benefits = np.asarray(self.calibration_benefits, dtype=np.float64)
        scores = np.asarray(self.scores, dtype=np.float64)
        if positions.ndim != 1 or not (
            values.shape == benefits.shape == scores.shape == positions.shape
        ):
            raise ValueError("correction ranking arrays must be rank-1 peers")
        if positions.size and (
            positions.min() < 0
            or positions.max() >= int(eligible_count)
            or np.unique(positions).size != positions.size
        ):
            raise ValueError("correction ranking positions are invalid")
        if not np.isin(values, (-2, -1, 1, 2)).all():
            raise ValueError("correction ranking values are invalid")
        if not np.isfinite(benefits).all() or not np.isfinite(scores).all():
            raise ValueError("correction ranking metrics must be finite")
        if np.any(benefits <= 0.0) or self.estimated_bits_per_entry <= 0.0:
            raise ValueError("correction ranking must contain positive benefits/cost")
        return self


def _ceil_log2(cardinality: int) -> int:
    if cardinality <= 0:
        raise ValueError("cardinality must be positive")
    return 0 if cardinality == 1 else (cardinality - 1).bit_length()


def _bytes_for_bits(bit_count: int) -> int:
    return (int(bit_count) + 7) // 8


def weak_composition_cardinality(total: int, parts: int) -> int:
    if total < 0 or parts <= 0:
        raise ValueError("weak-composition geometry is invalid")
    return math.comb(total + parts - 1, parts - 1)


def _combination_lex_rank(values: Sequence[int], universe: int) -> int:
    combination = [int(value) for value in values]
    choose = len(combination)
    if any(
        value < 0
        or value >= universe
        or (index and value <= combination[index - 1])
        for index, value in enumerate(combination)
    ):
        raise ValueError("invalid combination")
    rank = 0
    previous = -1
    for index, selected in enumerate(combination):
        remaining = choose - index - 1
        for candidate in range(previous + 1, selected):
            rank += math.comb(universe - candidate - 1, remaining)
        previous = selected
    return rank


def _combination_lex_unrank(rank: int, universe: int, choose: int) -> list[int]:
    cardinality = math.comb(universe, choose)
    if rank < 0 or rank >= cardinality:
        raise ValueError("combination rank is outside the code space")
    result: list[int] = []
    previous = -1
    remainder = int(rank)
    for index in range(choose):
        remaining = choose - index - 1
        maximum = universe - remaining
        for candidate in range(previous + 1, maximum):
            count = math.comb(universe - candidate - 1, remaining)
            if remainder < count:
                result.append(candidate)
                previous = candidate
                break
            remainder -= count
        else:  # pragma: no cover - rank validation guards this.
            raise AssertionError("combination unrank failed")
    return result


def weak_composition_rank(counts: Sequence[int]) -> int:
    values = tuple(int(value) for value in counts)
    if not values or any(value < 0 for value in values):
        raise ValueError("weak-composition counts are invalid")
    if len(values) == 1:
        return 0
    bars = []
    cumulative = 0
    for index, value in enumerate(values[:-1]):
        cumulative += value
        bars.append(cumulative + index)
    return _combination_lex_rank(bars, sum(values) + len(values) - 1)


def weak_composition_unrank(rank: int, total: int, parts: int) -> tuple[int, ...]:
    cardinality = weak_composition_cardinality(total, parts)
    if rank < 0 or rank >= cardinality:
        raise ValueError("weak-composition rank is outside the code space")
    if parts == 1:
        return (int(total),)
    bars = _combination_lex_unrank(rank, total + parts - 1, parts - 1)
    counts = [bars[0]]
    counts.extend(bars[index] - bars[index - 1] - 1 for index in range(1, len(bars)))
    counts.append(total - sum(counts))
    return tuple(int(value) for value in counts)


def canonicalize_representation(
    representation: vq_attribution.QuantizedRepresentation,
) -> vq_attribution.QuantizedRepresentation:
    rep = representation.validated()
    indices = np.asarray(rep.indices, dtype=np.int32).copy()
    codebooks: list[np.ndarray] = []
    for component, codebook in enumerate(rep.codebooks):
        counts = np.bincount(indices[:, component], minlength=codebook.shape[0])
        active = np.flatnonzero(counts > 0)
        if active.size == 0:
            raise ValueError("PQ component has no active codeword")
        ordered = sorted(
            active.tolist(),
            key=lambda code_id: (
                -int(counts[code_id]),
                tuple(int(value) for value in codebook[code_id].tolist()),
                int(code_id),
            ),
        )
        remap = np.full(codebook.shape[0], -1, dtype=np.int32)
        remap[np.asarray(ordered, dtype=np.int32)] = np.arange(
            len(ordered), dtype=np.int32
        )
        indices[:, component] = remap[indices[:, component]]
        codebooks.append(np.asarray(codebook[ordered], dtype=np.int8))
    return vq_attribution.QuantizedRepresentation(
        method=rep.method,
        layout=rep.layout,
        codebooks=tuple(codebooks),
        indices=indices,
    ).validated()


def _encode_index_components(
    indices: np.ndarray,
    active_ks: Sequence[int],
) -> tuple[bytes, dict[str, float]]:
    idx = np.asarray(indices, dtype=np.int32)
    payload = bytearray()
    model_bits = 0
    model_storage_bits = 0
    rans_bits = 0
    ideal_bits = 0.0
    fixed_bits = 0
    for component, active_k in enumerate(active_ks):
        symbols = idx[:, component]
        counts = np.bincount(symbols, minlength=int(active_k)).astype(np.int64)
        if np.any(counts <= 0):
            raise ValueError("canonical PQ indices must use every codeword")
        cardinality = weak_composition_cardinality(symbols.size, int(active_k))
        rank_bits = _ceil_log2(cardinality)
        rank_bytes = _bytes_for_bits(rank_bits)
        rank = weak_composition_rank(counts.tolist())
        if rank_bytes:
            payload.extend(rank.to_bytes(rank_bytes, byteorder="big"))
        encoded = lossless_entropy_codecs.encode_static_rans(symbols, counts)
        payload.extend(struct.pack("<I", len(encoded)))
        payload.extend(encoded)
        model_bits += rank_bits
        model_storage_bits += rank_bytes * 8
        rans_bits += len(encoded) * 8
        ideal_bits += symbols.size * vq_core.entropy_bits(symbols)
        fixed_bits += symbols.size * _ceil_log2(int(active_k))
    return bytes(payload), {
        "index_model_bits": float(model_bits),
        "index_model_storage_bits": float(model_storage_bits),
        "index_model_padding_bits": float(model_storage_bits - model_bits),
        "index_framing_bits": float(idx.shape[1] * 32),
        "index_rans_bits": float(rans_bits),
        "ideal_index_bits": float(ideal_bits),
        "fixed_index_bits": float(fixed_bits),
    }


def _decode_index_components(
    payload: bytes,
    *,
    offset: int,
    block_count: int,
    active_ks: Sequence[int],
) -> tuple[np.ndarray, int, dict[str, float]]:
    indices = np.empty((block_count, len(active_ks)), dtype=np.int32)
    cursor = int(offset)
    model_bits = 0
    model_storage_bits = 0
    rans_bits = 0
    ideal_bits = 0.0
    fixed_bits = 0
    for component, active_k in enumerate(active_ks):
        cardinality = weak_composition_cardinality(block_count, int(active_k))
        rank_bits = _ceil_log2(cardinality)
        rank_bytes = _bytes_for_bits(rank_bits)
        if cursor + rank_bytes + 4 > len(payload):
            raise ValueError("truncated PQ index model")
        rank = int.from_bytes(payload[cursor : cursor + rank_bytes], "big")
        cursor += rank_bytes
        counts = weak_composition_unrank(rank, block_count, int(active_k))
        if any(value <= 0 for value in counts):
            raise ValueError("PQ index model contains an unused canonical codeword")
        byte_count = struct.unpack_from("<I", payload, cursor)[0]
        cursor += 4
        if cursor + byte_count > len(payload):
            raise ValueError("truncated PQ rANS index stream")
        indices[:, component] = lossless_entropy_codecs.decode_static_rans(
            payload[cursor : cursor + byte_count],
            counts,
            block_count,
        )
        cursor += byte_count
        model_bits += rank_bits
        model_storage_bits += rank_bytes * 8
        rans_bits += byte_count * 8
        ideal_bits += block_count * vq_core.entropy_bits(indices[:, component])
        fixed_bits += block_count * _ceil_log2(int(active_k))
    return indices, cursor, {
        "index_model_bits": float(model_bits),
        "index_model_storage_bits": float(model_storage_bits),
        "index_model_padding_bits": float(model_storage_bits - model_bits),
        "index_framing_bits": float(len(active_ks) * 32),
        "index_rans_bits": float(rans_bits),
        "ideal_index_bits": float(ideal_bits),
        "fixed_index_bits": float(fixed_bits),
    }


def encode_entropy_pq_stream(
    representation: vq_attribution.QuantizedRepresentation,
    source: np.ndarray,
    *,
    correction_positions: np.ndarray | Sequence[int] = (),
) -> tuple[
    bytes,
    np.ndarray,
    dict[str, float | int | str | bool],
    vq_attribution.QuantizedRepresentation,
]:
    original = vq_core.validate_ternary(source, "entropy-PQ source")
    canonical = canonicalize_representation(representation)
    if original.shape != (canonical.layout.rows, canonical.layout.cols):
        raise ValueError("source shape does not match the PQ representation")
    base = vq_attribution.reconstruct_representation(canonical)
    positions = np.asarray(correction_positions, dtype=np.int64).reshape(-1)
    if positions.size:
        positions = np.sort(positions, kind="stable")
        if (
            positions.min() < 0
            or positions.max() >= original.size
            or np.unique(positions).size != positions.size
        ):
            raise ValueError("sparse correction positions are invalid")
    residual = original.astype(np.int16) - base.astype(np.int16)
    values = residual.reshape(-1)[positions].astype(np.int8, copy=False)
    if positions.size and not np.isin(values, (-2, -1, 1, 2)).all():
        raise ValueError("sparse correction may target only mismatched weights")

    reconstructed = base.astype(np.int16)
    reconstructed.reshape(-1)[positions] += values.astype(np.int16)
    if not np.isin(reconstructed, (-1, 0, 1)).all():
        raise AssertionError("sparse correction produced non-ternary weights")
    reconstructed = reconstructed.astype(np.int8)

    active_ks = [int(codebook.shape[0]) for codebook in canonical.codebooks]
    active_payload = struct.pack(f"<{len(active_ks)}I", *active_ks)
    codebook_values = np.concatenate(
        [codebook.reshape(-1) for codebook in canonical.codebooks]
    )
    codebook_payload = hybrid_codec.pack_ternary(codebook_values)
    index_payload, index_accounting = _encode_index_components(
        canonical.indices, active_ks
    )
    correction_payload, correction_bits, rice_k = hybrid_codec.encode_sparse_residual(
        positions,
        values,
        eligible_count=original.size,
    )
    payload = active_payload + codebook_payload + index_payload + correction_payload
    flags = FLAG_CORRECTION if positions.size else 0
    prefix = HEADER_PREFIX.pack(
        MAGIC,
        VERSION,
        flags,
        len(active_ks),
        original.shape[0],
        original.shape[1],
        canonical.layout.vector_dim,
        canonical.layout.vector_dim // len(active_ks),
        canonical.indices.shape[0],
        codebook_values.size,
        positions.size,
        correction_bits,
        len(payload),
        rice_k,
        vq_attribution.matrix_digest(original),
        vq_attribution.matrix_digest(reconstructed),
    )
    stream_digest = hashlib.sha256(prefix + payload).digest()
    stream = prefix + stream_digest + payload
    decoded, metadata = decode_entropy_pq_stream(stream)
    if not np.array_equal(decoded, reconstructed):
        raise AssertionError("entropy-PQ stream did not round-trip")

    total_bits = len(stream) * 8
    codebook_bits = len(codebook_payload) * 8
    correction_storage_bits = len(correction_payload) * 8
    index_storage_bits = (
        index_accounting["index_model_storage_bits"]
        + index_accounting["index_framing_bits"]
        + index_accounting["index_rans_bits"]
    )
    accounted = (
        HEADER.size * 8
        + len(active_payload) * 8
        + codebook_bits
        + index_storage_bits
        + correction_storage_bits
    )
    if int(accounted) != total_bits:
        raise AssertionError("entropy-PQ physical accounting mismatch")
    weights = float(original.size)
    accounting: dict[str, float | int | str | bool] = {
        "format": "entropy_task_pq_v1",
        "rows": int(original.shape[0]),
        "cols": int(original.shape[1]),
        "weight_count": int(original.size),
        "header_bits": HEADER.size * 8,
        "active_k_bits": len(active_payload) * 8,
        "codebook_bits": codebook_bits,
        **index_accounting,
        "index_storage_bits": index_storage_bits,
        "correction_logical_bits": int(correction_bits),
        "correction_storage_bits": correction_storage_bits,
        "correction_padding_bits": correction_storage_bits - int(correction_bits),
        "correction_count": int(positions.size),
        "correction_rice_k": int(rice_k),
        "total_bits": total_bits,
        "total_bytes": len(stream),
        "total_bpw": total_bits / weights,
        "codebook_bpw": codebook_bits / weights,
        "index_bpw": index_storage_bits / weights,
        "correction_bpw": correction_storage_bits / weights,
        "ideal_index_bpw": float(index_accounting["ideal_index_bits"]) / weights,
        "source_sha256": vq_attribution.matrix_digest(original).hex(),
        "reconstruction_sha256": vq_attribution.matrix_digest(reconstructed).hex(),
        "stream_sha256": hashlib.sha256(stream).hexdigest(),
        "exact_source_reconstruction": bool(np.array_equal(reconstructed, original)),
        "active_ks": "|".join(str(value) for value in active_ks),
        "decoder_exact_reconstruction": bool(metadata["digest_verified"]),
    }
    return stream, reconstructed, accounting, canonical


def _decode_entropy_pq_stream_details(
    stream: bytes,
) -> tuple[
    np.ndarray,
    dict[str, float | int | str | bool],
    vq_attribution.QuantizedRepresentation,
]:
    if len(stream) < HEADER.size:
        raise ValueError("truncated entropy-PQ stream")
    unpacked = HEADER.unpack_from(stream)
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
        codebook_trit_count,
        correction_count,
        correction_bits,
        payload_bytes,
        rice_k,
        source_digest,
        reconstruction_digest,
        stream_digest,
    ) = unpacked
    if magic != MAGIC or version != VERSION or flags & ~FLAG_CORRECTION:
        raise ValueError("unsupported entropy-PQ stream")
    payload = stream[HEADER.size :]
    if len(payload) != payload_bytes:
        raise ValueError("entropy-PQ payload length mismatch")
    prefix = stream[: HEADER_PREFIX.size]
    if hashlib.sha256(prefix + payload).digest() != stream_digest:
        raise ValueError("entropy-PQ encoded-stream checksum mismatch")
    if product_count <= 0 or vector_dim != product_count * subvector_dim:
        raise ValueError("invalid entropy-PQ product geometry")
    expected_blocks = rows * ((cols + vector_dim - 1) // vector_dim)
    if block_count != expected_blocks:
        raise ValueError("invalid entropy-PQ block count")
    if bool(flags & FLAG_CORRECTION) != bool(correction_count):
        raise ValueError("entropy-PQ correction flag/count mismatch")
    if not correction_count and (correction_bits or rice_k):
        raise ValueError("empty entropy-PQ correction has nonempty metadata")

    active_bytes = int(product_count) * 4
    if len(payload) < active_bytes:
        raise ValueError("truncated entropy-PQ active codebook counts")
    active_ks = struct.unpack_from(f"<{product_count}I", payload, 0)
    if any(value <= 0 for value in active_ks):
        raise ValueError("entropy-PQ codebook count must be positive")
    expected_trits = sum(active_ks) * subvector_dim
    if expected_trits != codebook_trit_count:
        raise ValueError("entropy-PQ codebook trit count mismatch")
    codebook_bytes = (expected_trits + 4) // 5
    cursor = active_bytes
    if cursor + codebook_bytes > len(payload):
        raise ValueError("truncated entropy-PQ codebook")
    trits = hybrid_codec.unpack_ternary(
        payload[cursor : cursor + codebook_bytes], expected_trits
    )
    cursor += codebook_bytes
    codebooks: list[np.ndarray] = []
    trit_cursor = 0
    for active_k in active_ks:
        count = active_k * subvector_dim
        codebooks.append(
            trits[trit_cursor : trit_cursor + count].reshape(
                active_k, subvector_dim
            )
        )
        trit_cursor += count
    indices, cursor, index_accounting = _decode_index_components(
        payload,
        offset=cursor,
        block_count=block_count,
        active_ks=active_ks,
    )

    correction_bytes = _bytes_for_bits(correction_bits)
    if cursor + correction_bytes != len(payload):
        raise ValueError("entropy-PQ correction payload length mismatch")
    correction_payload = payload[cursor:]
    if correction_bits % 8 and correction_payload:
        used_mask = (1 << (correction_bits % 8)) - 1
        if correction_payload[-1] & ~used_mask:
            raise ValueError("entropy-PQ correction padding must be zero")
    valid_dims = np.full(
        (cols + vector_dim - 1) // vector_dim,
        vector_dim,
        dtype=np.int32,
    )
    valid_dims[-1] = cols - (valid_dims.size - 1) * vector_dim
    layout = vq_core.BlockLayout(
        rows=int(rows),
        cols=int(cols),
        vector_dim=int(vector_dim),
        group_count=int(valid_dims.size),
        padded_cols=int(valid_dims.size * vector_dim),
        valid_dims=valid_dims,
    )
    representation = vq_attribution.QuantizedRepresentation(
        method="task_pq",
        layout=layout,
        codebooks=tuple(codebooks),
        indices=indices,
    ).validated()
    reconstructed = vq_attribution.reconstruct_representation(representation)
    if correction_count:
        positions, values = hybrid_codec.decode_sparse_residual(
            correction_payload,
            bit_length=int(correction_bits),
            rice_k=int(rice_k),
            count=int(correction_count),
            eligible_count=int(rows * cols),
        )
        corrected = reconstructed.astype(np.int16)
        corrected.reshape(-1)[positions] += values.astype(np.int16)
        if not np.isin(corrected, (-1, 0, 1)).all():
            raise ValueError("entropy-PQ correction reconstructed non-ternary data")
        reconstructed = corrected.astype(np.int8)
    if vq_attribution.matrix_digest(reconstructed) != reconstruction_digest:
        raise ValueError("entropy-PQ reconstruction checksum mismatch")
    weights = int(rows * cols)
    codebook_bits = int(codebook_bytes * 8)
    index_storage_bits = int(
        index_accounting["index_model_storage_bits"]
        + index_accounting["index_framing_bits"]
        + index_accounting["index_rans_bits"]
    )
    correction_storage_bits = int(correction_bytes * 8)
    total_bits = int(len(stream) * 8)
    accounted = (
        HEADER.size * 8
        + active_bytes * 8
        + codebook_bits
        + index_storage_bits
        + correction_storage_bits
    )
    if accounted != total_bits:
        raise ValueError("entropy-PQ decoded physical accounting mismatch")
    metadata: dict[str, float | int | str | bool] = {
        "format": "entropy_task_pq_v1",
        "rows": int(rows),
        "cols": int(cols),
        "weight_count": weights,
        "product_count": int(product_count),
        "header_bits": HEADER.size * 8,
        "active_k_bits": active_bytes * 8,
        "codebook_bits": codebook_bits,
        **index_accounting,
        "index_storage_bits": index_storage_bits,
        "correction_logical_bits": int(correction_bits),
        "correction_storage_bits": correction_storage_bits,
        "correction_padding_bits": correction_storage_bits - int(correction_bits),
        "correction_count": int(correction_count),
        "correction_rice_k": int(rice_k),
        "total_bits": total_bits,
        "total_bytes": len(stream),
        "total_bpw": total_bits / weights,
        "codebook_bpw": codebook_bits / weights,
        "index_bpw": index_storage_bits / weights,
        "correction_bpw": correction_storage_bits / weights,
        "ideal_index_bpw": float(index_accounting["ideal_index_bits"]) / weights,
        "source_sha256": source_digest.hex(),
        "reconstruction_sha256": reconstruction_digest.hex(),
        "exact_source_reconstruction": bool(source_digest == reconstruction_digest),
        "active_ks": "|".join(str(value) for value in active_ks),
        "decoder_exact_reconstruction": True,
        "digest_verified": True,
    }
    return reconstructed, metadata, representation


def decode_entropy_pq_stream(
    stream: bytes,
) -> tuple[np.ndarray, dict[str, float | int | str | bool]]:
    reconstructed, metadata, _ = _decode_entropy_pq_stream_details(stream)
    return reconstructed, metadata


def decode_entropy_pq_representation(
    stream: bytes,
) -> tuple[
    vq_attribution.QuantizedRepresentation,
    dict[str, float | int | str | bool],
]:
    """Return the checksum-verified codebooks and indices stored in an ETPQ stream."""

    _, metadata, representation = _decode_entropy_pq_stream_details(stream)
    return representation, metadata


def _log2_binomial(total: int, selected: int) -> float:
    if selected < 0 or selected > total:
        raise ValueError("binomial geometry is invalid")
    return (
        math.lgamma(total + 1)
        - math.lgamma(selected + 1)
        - math.lgamma(total - selected + 1)
    ) / math.log(2.0)


def rank_task_corrections(
    source: np.ndarray,
    reconstructed: np.ndarray,
    calibration_activations: np.ndarray,
    *,
    row_importance: np.ndarray,
) -> CorrectionRanking:
    reference = vq_core.validate_ternary(source, "correction source")
    candidate = vq_core.validate_ternary(reconstructed, "correction candidate")
    activations = np.asarray(calibration_activations, dtype=np.float64)
    importance = np.asarray(row_importance, dtype=np.float64)
    if candidate.shape != reference.shape:
        raise ValueError("correction candidate shape does not match source")
    if activations.ndim != 2 or activations.shape[1] != reference.shape[1]:
        raise ValueError("calibration activations do not match source")
    if importance.shape != (reference.shape[0],):
        raise ValueError("row importance does not match source")
    if (
        activations.shape[0] <= 0
        or not np.isfinite(activations).all()
        or not np.isfinite(importance).all()
        or np.any(importance < 0.0)
    ):
        raise ValueError("calibration task weights must be finite and valid")

    error = candidate.astype(np.float64) - reference.astype(np.float64)
    correction = -error
    mismatch = correction != 0.0
    mismatch_count = int(np.count_nonzero(mismatch))
    if mismatch_count == 0:
        empty = np.zeros(0, dtype=np.float64)
        return CorrectionRanking(
            flat_positions=np.zeros(0, dtype=np.int64),
            values=np.zeros(0, dtype=np.int8),
            calibration_benefits=empty,
            estimated_bits_per_entry=1.0,
            scores=empty,
        )
    output_error = activations @ error.T
    cross = output_error.T @ activations
    column_energy = np.sum(np.square(activations), axis=0)
    benefits = importance[:, None] * (
        -2.0 * correction * cross
        - np.square(correction) * column_energy[None, :]
    )
    positions = np.flatnonzero(mismatch & (benefits > 0.0)).astype(np.int64)
    if positions.size == 0:
        empty = np.zeros(0, dtype=np.float64)
        return CorrectionRanking(
            flat_positions=np.zeros(0, dtype=np.int64),
            values=np.zeros(0, dtype=np.int8),
            calibration_benefits=empty,
            estimated_bits_per_entry=1.0,
            scores=empty,
        )
    support_bits = _log2_binomial(reference.size, mismatch_count) / mismatch_count
    estimated_bits = max(support_bits + 2.0, 1.0)
    flat_benefits = benefits.reshape(-1)[positions]
    values = correction.reshape(-1)[positions].astype(np.int8)
    scores = flat_benefits / estimated_bits
    order = np.lexsort((positions, -scores))
    return CorrectionRanking(
        flat_positions=positions[order],
        values=values[order],
        calibration_benefits=flat_benefits[order],
        estimated_bits_per_entry=float(estimated_bits),
        scores=scores[order],
    ).validated(reference.size)


def correction_prefix_metrics(
    source: np.ndarray,
    reconstructed: np.ndarray,
    correction_positions: np.ndarray | Sequence[int],
    prefix_counts: Sequence[int],
    activations: np.ndarray,
    *,
    row_importance: np.ndarray,
) -> dict[int, dict[str, float]]:
    reference = vq_core.validate_ternary(source, "prefix-metric source")
    candidate = vq_core.validate_ternary(
        reconstructed, "prefix-metric reconstruction"
    )
    positions = np.asarray(correction_positions, dtype=np.int64).reshape(-1)
    requested = sorted(set(int(value) for value in prefix_counts))
    x = np.asarray(activations, dtype=np.float64)
    importance = np.asarray(row_importance, dtype=np.float64)
    if candidate.shape != reference.shape:
        raise ValueError("prefix-metric candidate shape does not match source")
    if x.ndim != 2 or x.shape[1] != reference.shape[1]:
        raise ValueError("prefix-metric activations do not match source")
    if importance.shape != (reference.shape[0],):
        raise ValueError("prefix-metric row importance does not match source")
    if any(value < 0 or value > positions.size for value in requested):
        raise ValueError("prefix count is outside the correction ranking")
    if positions.size and (
        positions.min() < 0
        or positions.max() >= reference.size
        or np.unique(positions).size != positions.size
    ):
        raise ValueError("prefix-metric correction positions are invalid")

    error = candidate.astype(np.float64) - reference.astype(np.float64)
    flat_error = error.reshape(-1)
    if positions.size and np.any(flat_error[positions] == 0.0):
        raise ValueError("prefix correction targets an already-correct weight")
    delta = x @ error.T
    output_reference = x @ reference.astype(np.float64).T
    reference_energy = float(np.sum(output_reference * output_reference))
    weighted_reference_energy = float(
        np.sum((output_reference * output_reference) * importance[None, :])
    )
    squared_error = float(np.sum(error * error))
    mismatch_count = int(np.count_nonzero(error))
    results: dict[int, dict[str, float]] = {}

    def snapshot() -> dict[str, float]:
        output_error_energy = float(np.sum(delta * delta))
        weighted_error_energy = float(
            np.sum((delta * delta) * importance[None, :])
        )
        return {
            "weight_hamming_distortion": mismatch_count / reference.size,
            "weight_mse": squared_error / reference.size,
            "output_error_energy": output_error_energy,
            "output_reference_energy": reference_energy,
            "output_nmse": (
                output_error_energy / reference_energy
                if reference_energy
                else math.inf
            ),
            "weighted_output_error_energy": weighted_error_energy,
            "weighted_output_reference_energy": weighted_reference_energy,
            "weighted_output_nmse": (
                weighted_error_energy / weighted_reference_energy
                if weighted_reference_energy
                else math.inf
            ),
        }

    cursor = 0
    for target in requested:
        while cursor < target:
            position = int(positions[cursor])
            row = position // reference.shape[1]
            column = position % reference.shape[1]
            current_error = float(flat_error[position])
            correction = -current_error
            squared_error -= current_error * current_error
            mismatch_count -= 1
            flat_error[position] = 0.0
            delta[:, row] += x[:, column] * correction
            cursor += 1
        results[target] = snapshot()
    return results


def pareto_frontier(
    rows: Sequence[Mapping[str, object]],
    *,
    rate_key: str = "total_bpw",
    distortion_key: str = "selection_weighted_output_nmse",
) -> list[dict[str, object]]:
    candidates = sorted(
        (dict(row) for row in rows),
        key=lambda row: (float(row[rate_key]), float(row[distortion_key])),
    )
    frontier: list[dict[str, object]] = []
    best_distortion = math.inf
    for row in candidates:
        distortion = float(row[distortion_key])
        if distortion < best_distortion - 1e-15:
            frontier.append(row)
            best_distortion = distortion
    return frontier
