#!/usr/bin/env python3
"""Null-source controls, task metrics, and executable streams for VQ attribution."""

from __future__ import annotations

import hashlib
import itertools
import math
import struct
import zlib
from dataclasses import dataclass
from typing import Iterable, Mapping, Sequence

import numpy as np

if __package__:
    from . import synthesis_calibrated_hybrid as hybrid_codec
    from . import vq_core
else:
    import synthesis_calibrated_hybrid as hybrid_codec
    import vq_core


SOURCE_KINDS = (
    "real",
    "matched_marginal_iid",
    "per_row_shuffle",
    "zero_mask_sign_shuffle",
)

STREAM_MAGIC = b"VQATTR01"
STREAM_VERSION = 1
METHOD_DIRECT = 0
METHOD_SCALAR = 1
METHOD_VQ = 2
METHOD_PQ = 3
FLAG_EXACT_RESIDUAL = 1
STREAM_HEADER = struct.Struct("<8sBBBBIIHHIIIIIII32s")


@dataclass(frozen=True)
class QuantizedRepresentation:
    method: str
    layout: vq_core.BlockLayout
    codebooks: tuple[np.ndarray, ...]
    indices: np.ndarray

    def validated(self) -> "QuantizedRepresentation":
        if self.method not in {"scalar", "vq", "pq", "task_pq"}:
            raise ValueError(f"unsupported representation method {self.method!r}")
        if not self.codebooks:
            raise ValueError("a quantized representation needs at least one codebook")
        subvector_dim = self.layout.vector_dim // len(self.codebooks)
        if subvector_dim * len(self.codebooks) != self.layout.vector_dim:
            raise ValueError("product codebooks must evenly cover the vector width")
        for codebook in self.codebooks:
            values = vq_core.validate_ternary(codebook, "codebook")
            if values.ndim != 2 or values.shape[1] != subvector_dim:
                raise ValueError("codebook shape does not match representation")
            if values.shape[0] <= 0:
                raise ValueError("empty codebooks are not supported")
        expected_blocks = self.layout.rows * self.layout.group_count
        idx = np.asarray(self.indices, dtype=np.int32)
        if idx.shape != (expected_blocks, len(self.codebooks)):
            raise ValueError("index array shape does not match representation")
        for component, codebook in enumerate(self.codebooks):
            values = idx[:, component]
            if values.size and (
                int(values.min()) < 0 or int(values.max()) >= codebook.shape[0]
            ):
                raise ValueError("index references a codeword outside its codebook")
        return self


def matrix_digest(values: np.ndarray) -> bytes:
    array = np.ascontiguousarray(values)
    digest = hashlib.sha256()
    digest.update(array.dtype.str.encode("ascii"))
    digest.update(struct.pack("<I", array.ndim))
    digest.update(struct.pack(f"<{array.ndim}Q", *array.shape))
    digest.update(array.tobytes())
    return digest.digest()


def matrix_sha256_16(values: np.ndarray) -> str:
    return matrix_digest(values).hex()[:16]


def _entropy_from_counts(counts: np.ndarray) -> float:
    values = np.asarray(counts, dtype=np.float64)
    total = float(values.sum())
    if total <= 0.0:
        return 0.0
    probabilities = values[values > 0.0] / total
    return float(-np.sum(probabilities * np.log2(probabilities)))


def ternary_counts(values: np.ndarray) -> np.ndarray:
    source = vq_core.validate_ternary(values, "ternary source")
    return np.asarray(
        [np.count_nonzero(source == symbol) for symbol in (-1, 0, 1)],
        dtype=np.int64,
    )


def generate_source(
    reference: np.ndarray,
    kind: str,
    *,
    seed: int,
) -> np.ndarray:
    """Generate a finite-sample null while preserving declared statistics exactly."""
    source = vq_core.validate_ternary(reference, "reference weights")
    if source.ndim != 2:
        raise ValueError("source controls require a rank-2 matrix")
    if kind not in SOURCE_KINDS:
        raise ValueError(f"unknown source kind {kind!r}")
    if kind == "real":
        return source.copy()

    rng = np.random.default_rng(seed)
    if kind == "matched_marginal_iid":
        # This is the empirical-count-conditional iid null: exchangeable rather
        # than strictly independent, with an O(1/n) finite-population effect.
        return rng.permutation(source.reshape(-1)).reshape(source.shape)

    result = source.copy()
    if kind == "per_row_shuffle":
        for row in range(result.shape[0]):
            result[row] = rng.permutation(result[row])
        return result

    for row in range(result.shape[0]):
        positions = np.flatnonzero(result[row] != 0)
        result[row, positions] = rng.permutation(result[row, positions])
    return result


def _mutual_information(left: np.ndarray, right: np.ndarray, alphabet: int) -> float:
    a = np.asarray(left, dtype=np.int64).reshape(-1)
    b = np.asarray(right, dtype=np.int64).reshape(-1)
    if a.shape != b.shape or a.size == 0:
        return 0.0
    joint = np.bincount(a * alphabet + b, minlength=alphabet * alphabet).reshape(
        alphabet, alphabet
    )
    probabilities = joint.astype(np.float64) / float(joint.sum())
    p_left = probabilities.sum(axis=1)
    p_right = probabilities.sum(axis=0)
    expected = p_left[:, None] * p_right[None, :]
    mask = probabilities > 0.0
    return float(np.sum(probabilities[mask] * np.log2(probabilities[mask] / expected[mask])))


def _block_statistics(weights: np.ndarray, vector_dim: int) -> dict[str, float]:
    blocks, _ = vq_core.blockify_rows(weights, vector_dim)
    flat = np.ascontiguousarray(blocks.reshape(-1, vector_dim))
    _, counts = np.unique(flat, axis=0, return_counts=True)
    block_entropy = _entropy_from_counts(counts)
    pair_count = int(np.sum(counts * (counts - 1) // 2))
    total_pairs = flat.shape[0] * (flat.shape[0] - 1) // 2
    return {
        f"d{vector_dim}_unique_fraction": float(counts.size / max(1, flat.shape[0])),
        f"d{vector_dim}_plugin_entropy_bpw": float(block_entropy / vector_dim),
        f"d{vector_dim}_collision_probability": float(
            pair_count / total_pairs if total_pairs else 0.0
        ),
    }


def source_statistics(weights: np.ndarray) -> dict[str, float | int | str]:
    source = vq_core.validate_ternary(weights, "source")
    counts = ternary_counts(source)
    row_counts = np.stack(
        [np.count_nonzero(source == symbol, axis=1) for symbol in (-1, 0, 1)],
        axis=1,
    )
    row_entropies = np.asarray(
        [_entropy_from_counts(row) for row in row_counts], dtype=np.float64
    )
    trit_left = source[:, :-1].astype(np.int16) + 1
    trit_right = source[:, 1:].astype(np.int16) + 1
    zero_mask = source == 0
    packed = hybrid_codec.pack_ternary(source)
    result: dict[str, float | int | str] = {
        "source_sha256_16": matrix_sha256_16(source),
        "rows": int(source.shape[0]),
        "cols": int(source.shape[1]),
        "count_neg": int(counts[0]),
        "count_zero": int(counts[1]),
        "count_pos": int(counts[2]),
        "marginal_entropy_bpw": _entropy_from_counts(counts),
        "mean_row_entropy_bpw": float(row_entropies.mean()),
        "horizontal_trit_mi_bits": _mutual_information(trit_left, trit_right, 3),
        "horizontal_zero_mask_mi_bits": _mutual_information(
            zero_mask[:, :-1].astype(np.int8),
            zero_mask[:, 1:].astype(np.int8),
            2,
        ),
        "packed_base3_bpw": len(packed) * 8.0 / source.size,
        "packed_base3_zlib_bpw": len(zlib.compress(packed, 9)) * 8.0 / source.size,
    }
    for vector_dim in (4, 8, 16):
        result.update(_block_statistics(source, vector_dim))
    return result


def audit_source(
    reference: np.ndarray,
    candidate: np.ndarray,
    *,
    kind: str,
    seed: int,
) -> dict[str, float | int | bool | str]:
    real = vq_core.validate_ternary(reference, "reference")
    null = vq_core.validate_ternary(candidate, "candidate")
    if real.shape != null.shape:
        raise ValueError("source control changed matrix shape")
    real_rows = np.stack(
        [np.count_nonzero(real == symbol, axis=1) for symbol in (-1, 0, 1)], axis=1
    )
    null_rows = np.stack(
        [np.count_nonzero(null == symbol, axis=1) for symbol in (-1, 0, 1)], axis=1
    )
    row_l1 = np.sum(np.abs(real_rows - null_rows), axis=1)
    expected_row_histogram = kind in {
        "real",
        "per_row_shuffle",
        "zero_mask_sign_shuffle",
    }
    expected_zero_mask = kind in {"real", "zero_mask_sign_shuffle"}
    expected_identity = kind == "real"
    identity_match = bool(np.array_equal(real, null))
    global_match = bool(np.array_equal(ternary_counts(real), ternary_counts(null)))
    row_match = bool(np.array_equal(real_rows, null_rows))
    zero_match = bool(np.array_equal(real == 0, null == 0))
    invariant_pass = bool(
        global_match
        and (identity_match if expected_identity else True)
        and (row_match if expected_row_histogram else True)
        and (zero_match if expected_zero_mask else True)
    )
    return {
        "source_kind": kind,
        "source_seed": int(seed),
        "source_sha256_16": matrix_sha256_16(null),
        "global_histogram_exact": global_match,
        "identity_expected": expected_identity,
        "identity_exact": identity_match,
        "row_histogram_expected": expected_row_histogram,
        "row_histogram_exact": row_match,
        "zero_mask_expected": expected_zero_mask,
        "zero_mask_exact": zero_match,
        "mean_row_histogram_l1": float(row_l1.mean()),
        "max_row_histogram_l1": int(row_l1.max(initial=0)),
        "changed_fraction": float(np.mean(real != null)),
        "invariant_pass": invariant_pass,
    }


def representation_from_vq_fit(
    fit: vq_core.VQFit,
    layout: vq_core.BlockLayout,
    *,
    method: str = "vq",
) -> QuantizedRepresentation:
    indices = np.asarray(fit.indices, dtype=np.int32).reshape(-1, 1)
    return QuantizedRepresentation(
        method=method,
        layout=layout,
        codebooks=(fit.codebook.copy(),),
        indices=indices,
    ).validated()


def representation_from_product_fit(
    fit: vq_core.ProductVQFit,
    layout: vq_core.BlockLayout,
    *,
    method: str = "pq",
) -> QuantizedRepresentation:
    books = tuple(
        fit.codebooks[component, : int(active)].copy()
        for component, active in enumerate(fit.active_ks)
    )
    return QuantizedRepresentation(
        method=method,
        layout=layout,
        codebooks=books,
        indices=np.asarray(fit.indices, dtype=np.int32).reshape(
            -1, fit.product_count
        ),
    ).validated()


def scalar_representations(weights: np.ndarray) -> Iterable[tuple[str, QuantizedRepresentation]]:
    source = vq_core.validate_ternary(weights, "scalar source")
    _, layout = vq_core.blockify_rows(source, 1)
    source_digits = source.reshape(-1).astype(np.int16) + 1
    for mapping in itertools.product((-1, 0, 1), repeat=3):
        mapped = np.asarray(mapping, dtype=np.int8)[source_digits]
        codebook_values = np.unique(mapped)
        lookup = {int(value): index for index, value in enumerate(codebook_values)}
        indices = np.fromiter(
            (lookup[int(value)] for value in mapped),
            dtype=np.int32,
            count=mapped.size,
        ).reshape(-1, 1)
        representation = QuantizedRepresentation(
            method="scalar",
            layout=layout,
            codebooks=(codebook_values.reshape(-1, 1),),
            indices=indices,
        ).validated()
        name = "scalar_map_" + "_".join(f"{value:+d}" for value in mapping)
        yield name, representation


def reconstruct_representation(representation: QuantizedRepresentation) -> np.ndarray:
    rep = representation.validated()
    block_count = rep.indices.shape[0]
    components = []
    for component, codebook in enumerate(rep.codebooks):
        components.append(codebook[rep.indices[:, component]])
    flat = np.concatenate(components, axis=1)
    if flat.shape != (block_count, rep.layout.vector_dim):
        raise AssertionError("reconstructed vector width is inconsistent")
    blocks = flat.reshape(
        rep.layout.rows,
        rep.layout.group_count,
        rep.layout.vector_dim,
    )
    return vq_core.unblockify_rows(blocks, rep.layout)


def _method_id(method: str) -> int:
    if method == "scalar":
        return METHOD_SCALAR
    if method == "vq":
        return METHOD_VQ
    if method in {"pq", "task_pq"}:
        return METHOD_PQ
    raise ValueError(f"unsupported method {method!r}")


def _index_entropy_bits(indices: np.ndarray) -> float:
    idx = np.asarray(indices, dtype=np.int32)
    return float(sum(idx.shape[0] * vq_core.entropy_bits(idx[:, component]) for component in range(idx.shape[1])))


def encode_direct_stream(weights: np.ndarray) -> tuple[bytes, dict[str, float]]:
    source = vq_core.validate_ternary(weights, "direct source")
    if source.ndim != 2:
        raise ValueError("direct stream requires a rank-2 matrix")
    payload = hybrid_codec.pack_ternary(source)
    header = STREAM_HEADER.pack(
        STREAM_MAGIC,
        STREAM_VERSION,
        METHOD_DIRECT,
        0,
        0,
        source.shape[0],
        source.shape[1],
        1,
        1,
        0,
        source.size,
        0,
        0,
        0,
        0,
        0,
        matrix_digest(source),
    )
    stream = header + payload
    return stream, {
        "header_bits": float(len(header) * 8),
        "codebook_bits": 0.0,
        "fixed_index_bits": 0.0,
        "entropy_index_bits": 0.0,
        "residual_bits": 0.0,
        "payload_bits": float(len(payload) * 8),
        "stream_bits": float(len(stream) * 8),
        "stream_bpw": len(stream) * 8.0 / source.size,
        "zlib_stream_bpw": len(zlib.compress(stream, 9)) * 8.0 / source.size,
    }


def encode_representation_stream(
    representation: QuantizedRepresentation,
    source: np.ndarray,
    *,
    exact_residual: bool,
) -> tuple[bytes, dict[str, float]]:
    rep = representation.validated()
    original = vq_core.validate_ternary(source, "stream source")
    if original.shape != (rep.layout.rows, rep.layout.cols):
        raise ValueError("source shape does not match representation")
    reconstructed = reconstruct_representation(rep)
    codebook_values = np.concatenate(
        [codebook.reshape(-1) for codebook in rep.codebooks]
    )
    codebook_payload = hybrid_codec.pack_ternary(codebook_values)

    writer = hybrid_codec.BitWriter()
    widths = [
        0 if codebook.shape[0] <= 1 else int(math.ceil(math.log2(codebook.shape[0])))
        for codebook in rep.codebooks
    ]
    for block in range(rep.indices.shape[0]):
        for component, width in enumerate(widths):
            writer.write_bits(int(rep.indices[block, component]), width)
    index_payload = writer.finish()
    index_bits = int(writer.bit_length)

    residual_payload = b""
    residual_bits = 0
    residual_count = 0
    rice_k = 0
    flags = 0
    if exact_residual:
        residual = original.astype(np.int16) - reconstructed.astype(np.int16)
        positions = np.flatnonzero(residual.reshape(-1)).astype(np.int64)
        values = residual.reshape(-1)[positions].astype(np.int8)
        residual_payload, residual_bits, rice_k = hybrid_codec.encode_sparse_residual(
            positions,
            values,
            eligible_count=original.size,
        )
        residual_count = int(positions.size)
        flags |= FLAG_EXACT_RESIDUAL

    active_ks = np.asarray(
        [codebook.shape[0] for codebook in rep.codebooks], dtype=np.uint32
    )
    active_payload = struct.pack(f"<{active_ks.size}I", *active_ks.tolist())
    subvector_dim = rep.layout.vector_dim // len(rep.codebooks)
    header = STREAM_HEADER.pack(
        STREAM_MAGIC,
        STREAM_VERSION,
        _method_id(rep.method),
        flags,
        len(rep.codebooks),
        rep.layout.rows,
        rep.layout.cols,
        rep.layout.vector_dim,
        subvector_dim,
        rep.indices.shape[0],
        codebook_values.size,
        rep.indices.size,
        index_bits,
        residual_count,
        residual_bits,
        rice_k,
        matrix_digest(original),
    )
    stream = header + active_payload + codebook_payload + index_payload + residual_payload
    decoded, metadata = decode_representation_stream(stream)
    expected = original if exact_residual else reconstructed
    if not np.array_equal(decoded, expected):
        raise AssertionError("encoded representation did not round-trip")

    total_weights = float(original.size)
    header_bits = float((len(header) + len(active_payload)) * 8)
    codebook_bits = float(len(codebook_payload) * 8)
    residual_storage_bits = float(len(residual_payload) * 8)
    return stream, {
        "header_bits": header_bits,
        "codebook_bits": codebook_bits,
        "fixed_index_bits": float(index_bits),
        "entropy_index_bits": _index_entropy_bits(rep.indices),
        "residual_bits": float(residual_bits),
        "residual_storage_bits": residual_storage_bits,
        "residual_count": float(residual_count),
        "payload_bits": codebook_bits + len(index_payload) * 8.0 + residual_storage_bits,
        "stream_bits": float(len(stream) * 8),
        "stream_bpw": len(stream) * 8.0 / total_weights,
        "zlib_stream_bpw": len(zlib.compress(stream, 9)) * 8.0 / total_weights,
        "entropy_model_bpw": (
            header_bits + codebook_bits + _index_entropy_bits(rep.indices) + residual_bits
        )
        / total_weights,
        "exact_source_reconstruction": float(metadata["exact_source_reconstruction"]),
    }


def decode_representation_stream(
    stream: bytes,
) -> tuple[np.ndarray, dict[str, int | bool | str]]:
    if len(stream) < STREAM_HEADER.size:
        raise ValueError("truncated attribution stream")
    (
        magic,
        version,
        method_id,
        flags,
        product_count,
        rows,
        cols,
        vector_dim,
        subvector_dim,
        block_count,
        codebook_trit_count,
        index_count,
        index_bits,
        residual_count,
        residual_bits,
        rice_k,
        source_digest,
    ) = STREAM_HEADER.unpack_from(stream)
    if magic != STREAM_MAGIC or version != STREAM_VERSION:
        raise ValueError("unsupported attribution stream")
    offset = STREAM_HEADER.size

    if method_id == METHOD_DIRECT:
        if flags or product_count or index_count or index_bits or residual_count:
            raise ValueError("invalid direct attribution stream metadata")
        payload_size = (int(codebook_trit_count) + 4) // 5
        if len(stream) != offset + payload_size:
            raise ValueError("direct attribution stream length mismatch")
        result = hybrid_codec.unpack_ternary(stream[offset:], rows * cols).reshape(
            rows, cols
        )
        if matrix_digest(result) != source_digest:
            raise ValueError("direct attribution stream checksum mismatch")
        return result, {
            "method": "direct",
            "exact_source_reconstruction": True,
            "residual_count": 0,
        }

    if method_id not in {METHOD_SCALAR, METHOD_VQ, METHOD_PQ}:
        raise ValueError("unknown attribution stream method")
    if product_count <= 0 or vector_dim != product_count * subvector_dim:
        raise ValueError("invalid product geometry")
    expected_blocks = rows * ((cols + vector_dim - 1) // vector_dim)
    if block_count != expected_blocks or index_count != block_count * product_count:
        raise ValueError("invalid attribution stream index geometry")

    active_bytes = int(product_count) * 4
    if offset + active_bytes > len(stream):
        raise ValueError("truncated active codebook counts")
    active_ks = np.asarray(
        struct.unpack_from(f"<{product_count}I", stream, offset), dtype=np.int32
    )
    offset += active_bytes
    if np.any(active_ks <= 0):
        raise ValueError("invalid active codebook count")
    expected_trits = int(np.sum(active_ks)) * int(subvector_dim)
    if expected_trits != codebook_trit_count:
        raise ValueError("codebook trit count mismatch")
    codebook_bytes = (expected_trits + 4) // 5
    index_bytes = (int(index_bits) + 7) // 8
    residual_bytes = (int(residual_bits) + 7) // 8
    expected_length = offset + codebook_bytes + index_bytes + residual_bytes
    if len(stream) != expected_length:
        raise ValueError("attribution stream length mismatch")

    packed_codebooks = stream[offset : offset + codebook_bytes]
    offset += codebook_bytes
    trits = hybrid_codec.unpack_ternary(packed_codebooks, expected_trits)
    codebooks = []
    cursor = 0
    for active_k in active_ks:
        count = int(active_k) * int(subvector_dim)
        codebooks.append(trits[cursor : cursor + count].reshape(active_k, subvector_dim))
        cursor += count

    index_payload = stream[offset : offset + index_bytes]
    offset += index_bytes
    reader = hybrid_codec.BitReader(index_payload, int(index_bits))
    widths = [
        0 if active_k <= 1 else int(math.ceil(math.log2(int(active_k))))
        for active_k in active_ks
    ]
    indices = np.empty((block_count, product_count), dtype=np.int32)
    for block in range(block_count):
        for component, width in enumerate(widths):
            value = reader.read_bits(width)
            if value >= active_ks[component]:
                raise ValueError("attribution index references inactive codeword")
            indices[block, component] = value
    if reader.remaining:
        raise ValueError("attribution index stream has trailing bits")

    layout = vq_core.BlockLayout(
        rows=int(rows),
        cols=int(cols),
        vector_dim=int(vector_dim),
        group_count=(int(cols) + int(vector_dim) - 1) // int(vector_dim),
        padded_cols=((int(cols) + int(vector_dim) - 1) // int(vector_dim))
        * int(vector_dim),
        valid_dims=np.asarray(
            [
                min(int(vector_dim), int(cols) - group * int(vector_dim))
                for group in range((int(cols) + int(vector_dim) - 1) // int(vector_dim))
            ],
            dtype=np.int32,
        ),
    )
    method = (
        "scalar"
        if method_id == METHOD_SCALAR
        else "vq" if method_id == METHOD_VQ else "pq"
    )
    representation = QuantizedRepresentation(
        method=method,
        layout=layout,
        codebooks=tuple(codebooks),
        indices=indices,
    )
    result = reconstruct_representation(representation)
    exact = bool(flags & FLAG_EXACT_RESIDUAL)
    if flags & ~FLAG_EXACT_RESIDUAL:
        raise ValueError("unknown attribution stream flags")
    if exact:
        residual_payload = stream[offset:]
        positions, values = hybrid_codec.decode_sparse_residual(
            residual_payload,
            bit_length=int(residual_bits),
            rice_k=int(rice_k),
            count=int(residual_count),
            eligible_count=int(rows * cols),
        )
        corrected = result.astype(np.int16)
        corrected.reshape(-1)[positions] += values.astype(np.int16)
        if not np.isin(corrected, (-1, 0, 1)).all():
            raise ValueError("exact residual reconstructed non-ternary values")
        result = corrected.astype(np.int8)
        if matrix_digest(result) != source_digest:
            raise ValueError("exact attribution stream checksum mismatch")
    elif residual_count or residual_bits:
        raise ValueError("residual metadata present without exact flag")
    return result, {
        "method": method,
        "exact_source_reconstruction": exact,
        "residual_count": int(residual_count),
    }


def task_metrics(
    reference: np.ndarray,
    candidate: np.ndarray,
    activations: np.ndarray,
    *,
    row_importance: np.ndarray | None = None,
) -> dict[str, float]:
    weights = vq_core.validate_ternary(reference, "reference")
    reconstructed = vq_core.validate_ternary(candidate, "candidate")
    x = np.asarray(activations, dtype=np.float64)
    if reconstructed.shape != weights.shape:
        raise ValueError("candidate shape does not match reference")
    if x.ndim != 2 or x.shape[1] != weights.shape[1]:
        raise ValueError("activation shape does not match weights")
    error = reconstructed.astype(np.float64) - weights.astype(np.float64)
    y = x @ weights.astype(np.float64).T
    delta = x @ error.T
    unweighted_num = float(np.sum(delta * delta))
    unweighted_den = float(np.sum(y * y))
    if row_importance is None:
        importance = np.ones(weights.shape[0], dtype=np.float64)
    else:
        importance = np.asarray(row_importance, dtype=np.float64)
        if importance.shape != (weights.shape[0],):
            raise ValueError("row importance shape does not match weights")
        if np.any(importance < 0.0) or not np.isfinite(importance).all():
            raise ValueError("row importance must be finite and non-negative")
    weighted_num = float(np.sum((delta * delta) * importance[None, :]))
    weighted_den = float(np.sum((y * y) * importance[None, :]))
    return {
        "weight_hamming_distortion": float(np.mean(error != 0.0)),
        "weight_mse": float(np.mean(error * error)),
        "output_error_energy": unweighted_num,
        "output_reference_energy": unweighted_den,
        "output_nmse": unweighted_num / unweighted_den if unweighted_den else math.inf,
        "weighted_output_error_energy": weighted_num,
        "weighted_output_reference_energy": weighted_den,
        "weighted_output_nmse": weighted_num / weighted_den if weighted_den else math.inf,
    }


def uniform_ternary_hamming_rate(distortion: float) -> float:
    if distortion < 0.0 or distortion > 2.0 / 3.0:
        raise ValueError("uniform ternary Hamming distortion must be in [0, 2/3]")
    if distortion == 0.0:
        return math.log2(3.0)
    if distortion == 2.0 / 3.0:
        return 0.0
    binary_entropy = -distortion * math.log2(distortion) - (
        1.0 - distortion
    ) * math.log2(1.0 - distortion)
    return math.log2(3.0) - binary_entropy - distortion


def blahut_arimoto_curve(
    probabilities: Sequence[float],
    distortion_matrix: np.ndarray,
    *,
    betas: Sequence[float],
    tolerance: float = 1e-12,
    max_iterations: int = 10_000,
) -> list[dict[str, float]]:
    source = np.asarray(probabilities, dtype=np.float64)
    distortion = np.asarray(distortion_matrix, dtype=np.float64)
    if source.ndim != 1 or distortion.shape != (source.size, source.size):
        raise ValueError("invalid rate-distortion source geometry")
    if np.any(source < 0.0) or not np.isclose(source.sum(), 1.0):
        raise ValueError("source probabilities must sum to one")
    if np.any(distortion < 0.0):
        raise ValueError("distortion values must be non-negative")
    rows = []
    for beta in betas:
        if beta < 0.0:
            raise ValueError("beta values must be non-negative")
        reproduction = np.full(source.size, 1.0 / source.size, dtype=np.float64)
        conditional = np.empty_like(distortion)
        for _ in range(max_iterations):
            scaled = reproduction[None, :] * np.exp(-float(beta) * distortion)
            conditional = scaled / np.maximum(scaled.sum(axis=1, keepdims=True), 1e-300)
            updated = np.sum(source[:, None] * conditional, axis=0)
            if np.max(np.abs(updated - reproduction)) <= tolerance:
                reproduction = updated
                break
            reproduction = updated
        scaled = reproduction[None, :] * np.exp(-float(beta) * distortion)
        conditional = scaled / np.maximum(scaled.sum(axis=1, keepdims=True), 1e-300)
        average_distortion = float(
            np.sum(source[:, None] * conditional * distortion)
        )
        joint = source[:, None] * conditional
        expected = source[:, None] * reproduction[None, :]
        mask = joint > 0.0
        rate = float(np.sum(joint[mask] * np.log2(joint[mask] / expected[mask])))
        rows.append(
            {
                "beta": float(beta),
                "distortion": average_distortion,
                "rate_bpw": max(0.0, rate),
            }
        )
    entropy = _entropy_from_counts(source)
    rows.append({"beta": math.inf, "distortion": 0.0, "rate_bpw": entropy})
    unique: dict[tuple[float, float], dict[str, float]] = {}
    for row in rows:
        key = (round(row["distortion"], 14), round(row["rate_bpw"], 14))
        unique[key] = row
    return sorted(unique.values(), key=lambda row: (row["rate_bpw"], -row["distortion"]))


def select_under_rate(
    rows: Sequence[Mapping[str, object]],
    *,
    target_bpw: float,
    rate_key: str,
    distortion_key: str,
) -> Mapping[str, object] | None:
    eligible = [
        row
        for row in rows
        if float(row[rate_key]) <= target_bpw + 1e-12
        and math.isfinite(float(row[distortion_key]))
    ]
    if not eligible:
        return None
    return min(
        eligible,
        key=lambda row: (
            float(row[distortion_key]),
            -float(row[rate_key]),
            str(row.get("candidate_id", "")),
        ),
    )
