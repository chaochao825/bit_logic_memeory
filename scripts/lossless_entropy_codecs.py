#!/usr/bin/env python3
"""Bit-exact lossless entropy codecs and source-model bounds for ternary weights.

The module deliberately separates the probability model from the entropy
engine.  Every executable codec emits a self-contained stream with shape,
codec identity, payload length, and a SHA-256 digest of the decoded matrix.
"""

from __future__ import annotations

import bz2
import hashlib
import heapq
import lzma
import math
import struct
import zlib
from dataclasses import dataclass
from typing import Callable, Iterable, Mapping, Sequence

import numpy as np

if __package__:
    from . import synthesis_calibrated_hybrid as hybrid_codec
    from . import vq_core
else:
    import synthesis_calibrated_hybrid as hybrid_codec
    import vq_core


try:  # Optional engineering baseline; the core codecs have no extra dependency.
    import zstandard as _zstandard
except ImportError:  # pragma: no cover - availability is environment dependent.
    _zstandard = None


MAGIC = b"BLMEC002"
VERSION = 2
HEADER_PREFIX = struct.Struct("<8sBBHIIQ32s")
HEADER = struct.Struct("<8sBBHIIQ32s32s")
HEADER_BITS = (HEADER.size - 64) * 8
CHECKSUM_BITS = 64 * 8

CODEC_IDS = {
    "base3_raw": 1,
    "base3_zlib": 2,
    "base3_bz2": 3,
    "base3_lzma": 4,
    "base3_zstd": 5,
    "global_huffman": 10,
    "global_arithmetic": 11,
    "per_row_arithmetic": 12,
    "per_row_enumerative": 13,
    "global_rans": 14,
    "per_row_rans": 15,
    "row_cluster_rans_k2": 16,
    "row_cluster_rans_k4": 17,
    "row_cluster_rans_k8": 18,
    "row_cluster_rans_k16": 19,
    "zero_sign_arithmetic_o0": 20,
    "zero_sign_arithmetic_o1": 21,
    "zero_sign_arithmetic_o2": 22,
}
ID_TO_CODEC = {value: key for key, value in CODEC_IDS.items()}

DEFAULT_CODECS = (
    "base3_raw",
    "base3_zlib",
    "base3_bz2",
    "base3_lzma",
    "base3_zstd",
    "global_huffman",
    "global_arithmetic",
    "per_row_arithmetic",
    "per_row_enumerative",
    "global_rans",
    "per_row_rans",
    "row_cluster_rans_k2",
    "row_cluster_rans_k4",
    "row_cluster_rans_k8",
    "row_cluster_rans_k16",
    "zero_sign_arithmetic_o0",
    "zero_sign_arithmetic_o1",
    "zero_sign_arithmetic_o2",
)

ARITHMETIC_STATE_BITS = 48
ARITHMETIC_TOP = (1 << ARITHMETIC_STATE_BITS) - 1
ARITHMETIC_FIRST_QUARTER = (ARITHMETIC_TOP + 1) // 4
ARITHMETIC_HALF = 2 * ARITHMETIC_FIRST_QUARTER
ARITHMETIC_THIRD_QUARTER = 3 * ARITHMETIC_FIRST_QUARTER
ARITHMETIC_MAX_TOTAL = ARITHMETIC_FIRST_QUARTER

RANS_SCALE_BITS = 12
RANS_TOTAL = 1 << RANS_SCALE_BITS
RANS_MASK = RANS_TOTAL - 1
RANS_L = 1 << 23


@dataclass(frozen=True)
class CodecResult:
    codec: str
    stream: bytes
    accounting: Mapping[str, float | int | str]


class _BitWriter:
    def __init__(self) -> None:
        self._bytes = bytearray()
        self._current = 0
        self._used = 0
        self.bit_count = 0

    def write_bit(self, bit: int) -> None:
        value = int(bit)
        if value not in (0, 1):
            raise ValueError("a bit must be zero or one")
        self._current = (self._current << 1) | value
        self._used += 1
        self.bit_count += 1
        if self._used == 8:
            self._bytes.append(self._current)
            self._current = 0
            self._used = 0

    def finish(self) -> bytes:
        if self._used:
            self._bytes.append(self._current << (8 - self._used))
            self._current = 0
            self._used = 0
        return bytes(self._bytes)


class _BitReader:
    def __init__(self, payload: bytes, bit_count: int) -> None:
        if bit_count < 0 or bit_count > len(payload) * 8:
            raise ValueError("invalid bit payload length")
        self._payload = payload
        self.bit_count = int(bit_count)
        self.position = 0

    def read_bit(self, *, zero_fill: bool = False) -> int:
        if self.position >= self.bit_count:
            if zero_fill:
                return 0
            raise ValueError("truncated bit payload")
        byte = self._payload[self.position // 8]
        bit = (byte >> (7 - self.position % 8)) & 1
        self.position += 1
        return bit


def _validate_matrix(values: np.ndarray) -> np.ndarray:
    source = vq_core.validate_ternary(values, "ternary weights")
    if source.ndim != 2:
        raise ValueError("lossless ternary codecs require a rank-2 matrix")
    if source.shape[0] <= 0 or source.shape[1] <= 0:
        raise ValueError("empty matrices are not supported")
    return np.ascontiguousarray(source, dtype=np.int8)


def _matrix_digest(values: np.ndarray) -> bytes:
    source = np.ascontiguousarray(values, dtype=np.int8)
    digest = hashlib.sha256()
    digest.update(source.dtype.str.encode("ascii"))
    digest.update(struct.pack("<I", source.ndim))
    digest.update(struct.pack(f"<{source.ndim}Q", *source.shape))
    digest.update(source.tobytes())
    return digest.digest()


def _ceil_log2(cardinality: int) -> int:
    if cardinality <= 0:
        raise ValueError("cardinality must be positive")
    return 0 if cardinality == 1 else (cardinality - 1).bit_length()


def _bytes_for_bits(bit_count: int) -> int:
    return (int(bit_count) + 7) // 8


def _int_to_fixed(value: int, width_bytes: int) -> bytes:
    if value < 0 or value >= (1 << (8 * width_bytes)):
        raise ValueError("integer does not fit fixed-width field")
    return int(value).to_bytes(width_bytes, byteorder="big")


def _ternary_counts(values: np.ndarray) -> tuple[int, int, int]:
    source = np.asarray(values)
    return tuple(int(np.count_nonzero(source == symbol)) for symbol in (-1, 0, 1))


def _composition_cardinality(total: int) -> int:
    return math.comb(int(total) + 2, 2)


def composition_rank(counts: Sequence[int]) -> int:
    if len(counts) != 3:
        raise ValueError("ternary composition needs three counts")
    a, b, c = (int(value) for value in counts)
    if min(a, b, c) < 0:
        raise ValueError("composition counts cannot be negative")
    total = a + b + c
    return a * (total + 1) - a * (a - 1) // 2 + b


def composition_unrank(rank: int, total: int) -> tuple[int, int, int]:
    value = int(rank)
    n = int(total)
    if value < 0 or value >= _composition_cardinality(n):
        raise ValueError("composition rank is outside its type space")
    low, high = 0, n
    while low <= high:
        middle = (low + high) // 2
        start = middle * (n + 1) - middle * (middle - 1) // 2
        next_start = (
            (middle + 1) * (n + 1) - (middle + 1) * middle // 2
            if middle < n
            else _composition_cardinality(n)
        )
        if value < start:
            high = middle - 1
        elif value >= next_start:
            low = middle + 1
        else:
            b = value - start
            return middle, b, n - middle - b
    raise AssertionError("composition unrank search failed")


def multinomial_count(counts: Sequence[int]) -> int:
    values = [int(value) for value in counts]
    if any(value < 0 for value in values):
        raise ValueError("multinomial counts cannot be negative")
    remaining = sum(values)
    result = 1
    for value in values[:-1]:
        result *= math.comb(remaining, value)
        remaining -= value
    return result


def multiset_rank(symbols: Sequence[int], counts: Sequence[int]) -> int:
    remaining_counts = [int(value) for value in counts]
    sequence = [int(symbol) for symbol in symbols]
    if sum(remaining_counts) != len(sequence):
        raise ValueError("symbol count and sequence length disagree")
    total_ways = multinomial_count(remaining_counts)
    remaining = len(sequence)
    rank = 0
    for symbol in sequence:
        if symbol < 0 or symbol >= len(remaining_counts):
            raise ValueError("symbol is outside the declared alphabet")
        if remaining_counts[symbol] <= 0:
            raise ValueError("sequence does not match declared counts")
        for candidate in range(symbol):
            if remaining_counts[candidate] > 0:
                rank += total_ways * remaining_counts[candidate] // remaining
        total_ways = total_ways * remaining_counts[symbol] // remaining
        remaining_counts[symbol] -= 1
        remaining -= 1
    if any(remaining_counts):
        raise ValueError("sequence does not consume declared counts")
    return rank


def multiset_unrank(rank: int, counts: Sequence[int]) -> list[int]:
    remaining_counts = [int(value) for value in counts]
    total_ways = multinomial_count(remaining_counts)
    value = int(rank)
    if value < 0 or value >= total_ways:
        raise ValueError("multiset rank is outside its type class")
    remaining = sum(remaining_counts)
    result: list[int] = []
    while remaining:
        for symbol, count in enumerate(remaining_counts):
            if count <= 0:
                continue
            group = total_ways * count // remaining
            if value < group:
                result.append(symbol)
                total_ways = group
                remaining_counts[symbol] -= 1
                remaining -= 1
                break
            value -= group
        else:  # pragma: no cover - defensive invariant.
            raise AssertionError("multiset unrank failed to choose a symbol")
    return result


def _arithmetic_encode_static(
    symbols: Iterable[int], frequencies: Sequence[int]
) -> tuple[bytes, int]:
    freq = [int(value) for value in frequencies]
    if any(value < 0 for value in freq) or sum(freq) <= 0:
        raise ValueError("invalid arithmetic frequencies")
    total = sum(freq)
    if total >= ARITHMETIC_MAX_TOTAL:
        raise ValueError("arithmetic frequency total exceeds precision")
    cumulative = [0]
    for value in freq:
        cumulative.append(cumulative[-1] + value)
    writer = _BitWriter()
    low, high, pending = 0, ARITHMETIC_TOP, 0

    def emit(bit: int) -> None:
        nonlocal pending
        writer.write_bit(bit)
        while pending:
            writer.write_bit(1 - bit)
            pending -= 1

    for raw_symbol in symbols:
        symbol = int(raw_symbol)
        if symbol < 0 or symbol >= len(freq) or freq[symbol] <= 0:
            raise ValueError("arithmetic symbol has zero or missing frequency")
        span = high - low + 1
        high = low + span * cumulative[symbol + 1] // total - 1
        low = low + span * cumulative[symbol] // total
        while True:
            if high < ARITHMETIC_HALF:
                emit(0)
            elif low >= ARITHMETIC_HALF:
                emit(1)
                low -= ARITHMETIC_HALF
                high -= ARITHMETIC_HALF
            elif low >= ARITHMETIC_FIRST_QUARTER and high < ARITHMETIC_THIRD_QUARTER:
                pending += 1
                low -= ARITHMETIC_FIRST_QUARTER
                high -= ARITHMETIC_FIRST_QUARTER
            else:
                break
            low <<= 1
            high = (high << 1) + 1

    pending += 1
    emit(0 if low < ARITHMETIC_FIRST_QUARTER else 1)
    return writer.finish(), writer.bit_count


def _arithmetic_decode_static(
    payload: bytes,
    bit_count: int,
    frequencies: Sequence[int],
    symbol_count: int,
) -> list[int]:
    freq = [int(value) for value in frequencies]
    total = sum(freq)
    if total <= 0 or total >= ARITHMETIC_MAX_TOTAL:
        raise ValueError("invalid arithmetic frequencies")
    cumulative = [0]
    for value in freq:
        cumulative.append(cumulative[-1] + value)
    reader = _BitReader(payload, bit_count)
    low, high, code = 0, ARITHMETIC_TOP, 0
    for _ in range(ARITHMETIC_STATE_BITS):
        code = (code << 1) | reader.read_bit(zero_fill=True)
    result: list[int] = []
    for _ in range(int(symbol_count)):
        span = high - low + 1
        scaled = ((code - low + 1) * total - 1) // span
        symbol = next(
            (
                index
                for index in range(len(freq))
                if cumulative[index] <= scaled < cumulative[index + 1]
            ),
            None,
        )
        if symbol is None or freq[symbol] <= 0:
            raise ValueError("invalid arithmetic payload")
        result.append(symbol)
        high = low + span * cumulative[symbol + 1] // total - 1
        low = low + span * cumulative[symbol] // total
        while True:
            if high < ARITHMETIC_HALF:
                pass
            elif low >= ARITHMETIC_HALF:
                code -= ARITHMETIC_HALF
                low -= ARITHMETIC_HALF
                high -= ARITHMETIC_HALF
            elif low >= ARITHMETIC_FIRST_QUARTER and high < ARITHMETIC_THIRD_QUARTER:
                code -= ARITHMETIC_FIRST_QUARTER
                low -= ARITHMETIC_FIRST_QUARTER
                high -= ARITHMETIC_FIRST_QUARTER
            else:
                break
            low <<= 1
            high = (high << 1) + 1
            code = (code << 1) | reader.read_bit(zero_fill=True)
    return result


def _context_index(history: int, order: int) -> int:
    return 0 if order == 0 else history & ((1 << order) - 1)


def _adaptive_binary_encode(bits: Sequence[int], order: int) -> tuple[bytes, int]:
    if order not in (0, 1, 2):
        raise ValueError("supported adaptive binary orders are 0, 1, and 2")
    observations = np.zeros((1 << order, 2), dtype=np.int64)
    writer = _BitWriter()
    low, high, pending, history = 0, ARITHMETIC_TOP, 0, 0

    def emit(bit: int) -> None:
        nonlocal pending
        writer.write_bit(bit)
        while pending:
            writer.write_bit(1 - bit)
            pending -= 1

    for raw_symbol in bits:
        symbol = int(raw_symbol)
        if symbol not in (0, 1):
            raise ValueError("adaptive binary source is not binary")
        context = _context_index(history, order)
        frequencies = 2 * observations[context] + 1
        total = int(frequencies.sum())
        lower = int(frequencies[0]) if symbol else 0
        upper = lower + int(frequencies[symbol])
        span = high - low + 1
        high = low + span * upper // total - 1
        low = low + span * lower // total
        while True:
            if high < ARITHMETIC_HALF:
                emit(0)
            elif low >= ARITHMETIC_HALF:
                emit(1)
                low -= ARITHMETIC_HALF
                high -= ARITHMETIC_HALF
            elif low >= ARITHMETIC_FIRST_QUARTER and high < ARITHMETIC_THIRD_QUARTER:
                pending += 1
                low -= ARITHMETIC_FIRST_QUARTER
                high -= ARITHMETIC_FIRST_QUARTER
            else:
                break
            low <<= 1
            high = (high << 1) + 1
        observations[context, symbol] += 1
        history = ((history << 1) | symbol) & 0b11

    pending += 1
    emit(0 if low < ARITHMETIC_FIRST_QUARTER else 1)
    return writer.finish(), writer.bit_count


def _adaptive_binary_decode(
    payload: bytes, bit_count: int, symbol_count: int, order: int
) -> list[int]:
    if order not in (0, 1, 2):
        raise ValueError("supported adaptive binary orders are 0, 1, and 2")
    observations = np.zeros((1 << order, 2), dtype=np.int64)
    reader = _BitReader(payload, bit_count)
    low, high, code, history = 0, ARITHMETIC_TOP, 0, 0
    for _ in range(ARITHMETIC_STATE_BITS):
        code = (code << 1) | reader.read_bit(zero_fill=True)
    result: list[int] = []
    for _ in range(int(symbol_count)):
        context = _context_index(history, order)
        frequencies = 2 * observations[context] + 1
        total = int(frequencies.sum())
        span = high - low + 1
        scaled = ((code - low + 1) * total - 1) // span
        split = int(frequencies[0])
        symbol = 0 if scaled < split else 1
        lower = 0 if symbol == 0 else split
        upper = lower + int(frequencies[symbol])
        result.append(symbol)
        high = low + span * upper // total - 1
        low = low + span * lower // total
        while True:
            if high < ARITHMETIC_HALF:
                pass
            elif low >= ARITHMETIC_HALF:
                code -= ARITHMETIC_HALF
                low -= ARITHMETIC_HALF
                high -= ARITHMETIC_HALF
            elif low >= ARITHMETIC_FIRST_QUARTER and high < ARITHMETIC_THIRD_QUARTER:
                code -= ARITHMETIC_FIRST_QUARTER
                low -= ARITHMETIC_FIRST_QUARTER
                high -= ARITHMETIC_FIRST_QUARTER
            else:
                break
            low <<= 1
            high = (high << 1) + 1
            code = (code << 1) | reader.read_bit(zero_fill=True)
        observations[context, symbol] += 1
        history = ((history << 1) | symbol) & 0b11
    return result


def _huffman_codes(frequencies: Sequence[int]) -> dict[int, tuple[int, ...]]:
    heap: list[tuple[int, int, object]] = []
    serial = 0
    for symbol, frequency in enumerate(frequencies):
        if int(frequency) > 0:
            heap.append((int(frequency), serial, symbol))
            serial += 1
    if not heap:
        raise ValueError("empty Huffman alphabet")
    if len(heap) == 1:
        return {int(heap[0][2]): ()}
    heapq.heapify(heap)
    while len(heap) > 1:
        left = heapq.heappop(heap)
        right = heapq.heappop(heap)
        node = (left[2], right[2])
        heapq.heappush(heap, (left[0] + right[0], serial, node))
        serial += 1
    codes: dict[int, tuple[int, ...]] = {}

    def walk(node: object, prefix: tuple[int, ...]) -> None:
        if isinstance(node, int):
            codes[node] = prefix
            return
        left, right = node  # type: ignore[misc]
        walk(left, prefix + (0,))
        walk(right, prefix + (1,))

    walk(heap[0][2], ())
    return codes


def _normalize_rans_counts(counts: Sequence[int]) -> tuple[int, ...]:
    source = np.asarray(counts, dtype=np.int64)
    if source.ndim != 1 or np.any(source < 0) or int(source.sum()) <= 0:
        raise ValueError("invalid rANS source counts")
    active = np.flatnonzero(source > 0)
    result = np.zeros_like(source)
    if active.size == 1:
        result[active[0]] = RANS_TOTAL
        return tuple(int(value) for value in result)
    raw = source.astype(np.float64) * RANS_TOTAL / float(source.sum())
    result[active] = np.maximum(1, np.floor(raw[active]).astype(np.int64))
    difference = RANS_TOTAL - int(result.sum())
    if difference > 0:
        order = sorted(active.tolist(), key=lambda i: (raw[i] - result[i], source[i], -i), reverse=True)
        for offset in range(difference):
            result[order[offset % len(order)]] += 1
    elif difference < 0:
        order = sorted(active.tolist(), key=lambda i: (raw[i] - result[i], source[i], -i))
        needed = -difference
        cursor = 0
        while needed:
            index = order[cursor % len(order)]
            if result[index] > 1:
                result[index] -= 1
                needed -= 1
            cursor += 1
    if int(result.sum()) != RANS_TOTAL or np.any(result[active] <= 0):
        raise AssertionError("rANS normalization invariant failed")
    return tuple(int(value) for value in result)


def _rans_encode(symbols: Sequence[int], frequencies: Sequence[int]) -> bytes:
    freq = [int(value) for value in frequencies]
    if sum(freq) != RANS_TOTAL:
        raise ValueError("rANS frequencies must sum to the normalization total")
    starts = np.cumsum([0] + freq[:-1]).tolist()
    state = RANS_L
    emitted = bytearray()
    for raw_symbol in reversed(symbols):
        symbol = int(raw_symbol)
        frequency = freq[symbol]
        if frequency <= 0:
            raise ValueError("rANS symbol has zero frequency")
        maximum = ((RANS_L >> RANS_SCALE_BITS) << 8) * frequency
        while state >= maximum:
            emitted.append(state & 0xFF)
            state >>= 8
        state = ((state // frequency) << RANS_SCALE_BITS) + (state % frequency) + starts[symbol]
    return struct.pack("<I", state) + bytes(reversed(emitted))


def _rans_decode(
    payload: bytes, frequencies: Sequence[int], symbol_count: int
) -> list[int]:
    if len(payload) < 4:
        raise ValueError("truncated rANS stream")
    freq = [int(value) for value in frequencies]
    if sum(freq) != RANS_TOTAL:
        raise ValueError("rANS frequencies must sum to the normalization total")
    starts = np.cumsum([0] + freq[:-1]).tolist()
    table = np.empty(RANS_TOTAL, dtype=np.int16)
    for symbol, (start, frequency) in enumerate(zip(starts, freq)):
        if frequency:
            table[start : start + frequency] = symbol
    state = struct.unpack_from("<I", payload, 0)[0]
    offset = 4
    result: list[int] = []
    for _ in range(int(symbol_count)):
        slot = state & RANS_MASK
        symbol = int(table[slot])
        result.append(symbol)
        state = freq[symbol] * (state >> RANS_SCALE_BITS) + slot - starts[symbol]
        while state < RANS_L:
            if offset >= len(payload):
                raise ValueError("truncated rANS renormalization bytes")
            state = (state << 8) | payload[offset]
            offset += 1
    if offset != len(payload):
        raise ValueError("rANS stream has trailing bytes")
    return result


def encode_static_rans(
    symbols: Sequence[int], counts: Sequence[int]
) -> bytes:
    """Encode an integer-alphabet sequence with a transmitted static model."""

    source_counts = np.asarray(counts, dtype=np.int64)
    values = np.asarray(symbols, dtype=np.int64).reshape(-1)
    if source_counts.ndim != 1 or source_counts.size <= 0:
        raise ValueError("static rANS counts must be a nonempty vector")
    if source_counts.size > np.iinfo(np.int16).max:
        raise ValueError("static rANS alphabet exceeds the reference decoder table")
    if values.size and (values.min() < 0 or values.max() >= source_counts.size):
        raise ValueError("static rANS symbol is outside the model alphabet")
    observed = np.bincount(values, minlength=source_counts.size)
    if not np.array_equal(observed, source_counts):
        raise ValueError("static rANS counts do not match the symbol sequence")
    return _rans_encode(values.tolist(), _normalize_rans_counts(source_counts))


def decode_static_rans(
    payload: bytes,
    counts: Sequence[int],
    symbol_count: int,
) -> np.ndarray:
    source_counts = np.asarray(counts, dtype=np.int64)
    if source_counts.ndim != 1 or source_counts.size <= 0:
        raise ValueError("static rANS counts must be a nonempty vector")
    if int(source_counts.sum()) != int(symbol_count):
        raise ValueError("static rANS counts do not match the declared symbol count")
    decoded = _rans_decode(
        payload,
        _normalize_rans_counts(source_counts),
        int(symbol_count),
    )
    return np.asarray(decoded, dtype=np.int32)


def _row_cluster_count(codec: str) -> int:
    prefix = "row_cluster_rans_k"
    if not codec.startswith(prefix):
        raise ValueError(f"not a row-cluster rANS codec: {codec!r}")
    cluster_count = int(codec[len(prefix) :])
    if cluster_count <= 0 or cluster_count > 255:
        raise ValueError("row-cluster count must be in [1, 255]")
    return cluster_count


def _plugin_code_length(counts: Sequence[int]) -> float:
    values = np.asarray(counts, dtype=np.int64)
    total = int(values.sum())
    if total <= 0:
        raise ValueError("plugin code length requires nonempty counts")
    active = values[values > 0].astype(np.float64)
    return float(np.sum(active * (math.log2(total) - np.log2(active))))


def _cluster_row_histograms(
    source: np.ndarray, requested_clusters: int
) -> tuple[np.ndarray, tuple[tuple[int, int, int], ...]]:
    """Cluster row histograms with deterministic smoothed cross-entropy Lloyd steps."""

    rows = int(source.shape[0])
    target = min(int(requested_clusters), rows)
    if target <= 0:
        raise ValueError("requested cluster count must be positive")
    symbols = source.astype(np.int16, copy=False) + 1
    histograms = np.column_stack(
        [np.count_nonzero(symbols == symbol, axis=1) for symbol in range(3)]
    ).astype(np.int64, copy=False)
    normalized = histograms.astype(np.float64) / float(source.shape[1])

    # Deterministic farthest-point initialization spreads models across the
    # observed row-distribution simplex without an RNG or an R^2 pair table.
    global_mean = normalized.mean(axis=0)
    first_distance = np.sum((normalized - global_mean) ** 2, axis=1)
    center_rows = [int(np.argmax(first_distance))]
    min_distance = np.sum(
        (normalized - normalized[center_rows[0]]) ** 2, axis=1
    )
    for _ in range(1, target):
        next_row = int(np.argmax(min_distance))
        if next_row in center_rows:
            next_row = next(
                index for index in range(rows) if index not in center_rows
            )
        center_rows.append(next_row)
        distance = np.sum((normalized - normalized[next_row]) ** 2, axis=1)
        min_distance = np.minimum(min_distance, distance)

    aggregate = histograms[np.asarray(center_rows, dtype=np.int64)].copy()
    assignments = np.full(rows, 255, dtype=np.uint8)
    alpha = 0.5
    for _ in range(64):
        probabilities = (aggregate.astype(np.float64) + alpha) / (
            aggregate.sum(axis=1, keepdims=True) + 3.0 * alpha
        )
        costs = -(histograms @ np.log2(probabilities).T)
        updated = np.argmin(costs, axis=1).astype(np.uint8)

        cluster_sizes = np.bincount(updated, minlength=target)
        for empty_cluster in np.flatnonzero(cluster_sizes == 0):
            assigned_cost = costs[np.arange(rows), updated]
            eligible = cluster_sizes[updated] > 1
            if not np.any(eligible):  # pragma: no cover - rows >= target.
                raise AssertionError("cannot repair an empty row cluster")
            steal_scores = np.where(eligible, assigned_cost, -math.inf)
            stolen_row = int(np.argmax(steal_scores))
            old_cluster = int(updated[stolen_row])
            updated[stolen_row] = int(empty_cluster)
            cluster_sizes[old_cluster] -= 1
            cluster_sizes[empty_cluster] += 1

        new_aggregate = np.zeros((target, 3), dtype=np.int64)
        np.add.at(new_aggregate, updated, histograms)
        if np.array_equal(updated, assignments):
            aggregate = new_aggregate
            break
        assignments = updated
        aggregate = new_aggregate
    else:  # pragma: no cover - bounded deterministic fallback is still valid.
        assignments = updated

    # Canonical cluster IDs make ties reproducible across NumPy implementations.
    first_members = np.asarray(
        [int(np.flatnonzero(assignments == index)[0]) for index in range(target)]
    )
    order = np.argsort(first_members, kind="stable")
    inverse = np.empty(target, dtype=np.uint8)
    inverse[order] = np.arange(target, dtype=np.uint8)
    assignments = inverse[assignments]
    aggregate = aggregate[order]
    return assignments, tuple(
        tuple(int(value) for value in counts) for counts in aggregate
    )


def _pack_fixed_width(values: Sequence[int], width: int) -> tuple[bytes, int]:
    if width < 0:
        raise ValueError("fixed-width field cannot have negative width")
    writer = _BitWriter()
    limit = 1 << width if width else 1
    for raw_value in values:
        value = int(raw_value)
        if value < 0 or value >= limit:
            raise ValueError("value does not fit fixed-width field")
        for shift in range(width - 1, -1, -1):
            writer.write_bit((value >> shift) & 1)
    payload = writer.finish()
    return payload, len(payload) * 8 - writer.bit_count


def _unpack_fixed_width(
    payload: bytes, value_count: int, width: int
) -> list[int]:
    bit_count = int(value_count) * int(width)
    if len(payload) != _bytes_for_bits(bit_count):
        raise ValueError("fixed-width payload length mismatch")
    padding_bits = len(payload) * 8 - bit_count
    if padding_bits and payload[-1] & ((1 << padding_bits) - 1):
        raise ValueError("fixed-width payload has nonzero padding bits")
    reader = _BitReader(payload, bit_count)
    result: list[int] = []
    for _ in range(int(value_count)):
        value = 0
        for _ in range(int(width)):
            value = (value << 1) | reader.read_bit()
        result.append(value)
    return result


def _build_container(codec: str, source: np.ndarray, payload: bytes) -> bytes:
    prefix = HEADER_PREFIX.pack(
        MAGIC,
        VERSION,
        CODEC_IDS[codec],
        0,
        int(source.shape[0]),
        int(source.shape[1]),
        len(payload),
        _matrix_digest(source),
    )
    stream_digest = hashlib.sha256(prefix + payload).digest()
    return prefix + stream_digest + payload


def _parse_container(stream: bytes) -> tuple[str, int, int, bytes, bytes]:
    if len(stream) < HEADER.size:
        raise ValueError("truncated lossless ternary stream")
    (
        magic,
        version,
        codec_id,
        flags,
        rows,
        cols,
        payload_bytes,
        source_digest,
        stream_digest,
    ) = HEADER.unpack_from(stream)
    if magic != MAGIC or version != VERSION or flags != 0:
        raise ValueError("unsupported lossless ternary stream header")
    codec = ID_TO_CODEC.get(codec_id)
    if codec is None:
        raise ValueError("unknown lossless ternary codec id")
    payload = stream[HEADER.size :]
    if len(payload) != payload_bytes:
        raise ValueError("lossless ternary payload length mismatch")
    prefix = stream[: HEADER_PREFIX.size]
    if hashlib.sha256(prefix + payload).digest() != stream_digest:
        raise ValueError("lossless ternary encoded-stream checksum mismatch")
    return codec, int(rows), int(cols), source_digest, payload


def _accounting(
    codec: str,
    source: np.ndarray,
    stream: bytes,
    *,
    model_bits: int = 0,
    framing_bits: int = 0,
    payload_bits: int,
    padding_bits: int = 0,
) -> dict[str, float | int | str]:
    total_bits = len(stream) * 8
    accounted = (
        HEADER_BITS
        + CHECKSUM_BITS
        + int(model_bits)
        + int(framing_bits)
        + int(payload_bits)
        + int(padding_bits)
    )
    if accounted != total_bits:
        raise AssertionError(
            f"codec accounting mismatch for {codec}: {accounted} != {total_bits}"
        )
    return {
        "codec": codec,
        "rows": int(source.shape[0]),
        "cols": int(source.shape[1]),
        "weight_count": int(source.size),
        "header_bits": HEADER_BITS,
        "checksum_bits": CHECKSUM_BITS,
        "probability_model_bits": int(model_bits),
        "framing_bits": int(framing_bits),
        "payload_bits": int(payload_bits),
        "padding_bits": int(padding_bits),
        "total_bits": int(total_bits),
        "total_bytes": len(stream),
        "total_bpw": float(total_bits / source.size),
    }


def _encode_base3(source: np.ndarray, codec: str) -> CodecResult:
    packed = hybrid_codec.pack_ternary(source)
    compressors: dict[str, Callable[[bytes], bytes]] = {
        "base3_raw": lambda data: data,
        "base3_zlib": lambda data: zlib.compress(data, 9),
        "base3_bz2": lambda data: bz2.compress(data, compresslevel=9),
        "base3_lzma": lambda data: lzma.compress(data, preset=9),
    }
    if codec == "base3_zstd":
        if _zstandard is None:
            raise RuntimeError("base3_zstd requires the optional zstandard package")
        payload = _zstandard.ZstdCompressor(level=19).compress(packed)
    else:
        payload = compressors[codec](packed)
    stream = _build_container(codec, source, payload)
    return CodecResult(
        codec,
        stream,
        _accounting(codec, source, stream, payload_bits=len(payload) * 8),
    )


def _decode_base3(codec: str, payload: bytes, count: int) -> np.ndarray:
    if codec == "base3_raw":
        packed = payload
    elif codec == "base3_zlib":
        packed = zlib.decompress(payload)
    elif codec == "base3_bz2":
        packed = bz2.decompress(payload)
    elif codec == "base3_lzma":
        packed = lzma.decompress(payload)
    elif codec == "base3_zstd":
        if _zstandard is None:
            raise RuntimeError("base3_zstd requires the optional zstandard package")
        packed = _zstandard.ZstdDecompressor().decompress(payload)
    else:  # pragma: no cover - dispatch guards this.
        raise ValueError("unsupported base-3 codec")
    return hybrid_codec.unpack_ternary(packed, count).astype(np.int8, copy=False)


def _count_field_shape(total: int) -> tuple[int, int, int]:
    bits = _ceil_log2(_composition_cardinality(total))
    byte_count = _bytes_for_bits(bits)
    return bits, byte_count, byte_count * 8 - bits


def _encode_global_huffman(source: np.ndarray) -> CodecResult:
    symbols = (source.reshape(-1).astype(np.int16) + 1).tolist()
    counts = _ternary_counts(source)
    count_bits, count_bytes, count_padding = _count_field_shape(source.size)
    codes = _huffman_codes(counts)
    writer = _BitWriter()
    for symbol in symbols:
        for bit in codes[symbol]:
            writer.write_bit(bit)
    encoded = writer.finish()
    payload = (
        _int_to_fixed(composition_rank(counts), count_bytes)
        + struct.pack("<Q", writer.bit_count)
        + encoded
    )
    stream = _build_container("global_huffman", source, payload)
    padding = count_padding + len(encoded) * 8 - writer.bit_count
    accounting = _accounting(
        "global_huffman",
        source,
        stream,
        model_bits=count_bits,
        framing_bits=64,
        payload_bits=writer.bit_count,
        padding_bits=padding,
    )
    return CodecResult("global_huffman", stream, accounting)


def _decode_global_huffman(payload: bytes, count: int) -> np.ndarray:
    _, count_bytes, _ = _count_field_shape(count)
    if len(payload) < count_bytes + 8:
        raise ValueError("truncated global Huffman payload")
    rank = int.from_bytes(payload[:count_bytes], "big")
    counts = composition_unrank(rank, count)
    bit_count = struct.unpack_from("<Q", payload, count_bytes)[0]
    encoded = payload[count_bytes + 8 :]
    reader = _BitReader(encoded, bit_count)
    codes = _huffman_codes(counts)
    if len(codes) == 1:
        symbol = next(iter(codes))
        return np.full(count, symbol - 1, dtype=np.int8)
    lookup = {code: symbol for symbol, code in codes.items()}
    result: list[int] = []
    prefix: tuple[int, ...] = ()
    while len(result) < count:
        prefix += (reader.read_bit(),)
        if prefix in lookup:
            result.append(lookup[prefix] - 1)
            prefix = ()
    if reader.position != bit_count or prefix:
        raise ValueError("Huffman payload has trailing or partial code")
    return np.asarray(result, dtype=np.int8)


def _encode_global_arithmetic(source: np.ndarray) -> CodecResult:
    symbols = (source.reshape(-1).astype(np.int16) + 1).tolist()
    counts = _ternary_counts(source)
    count_bits, count_bytes, count_padding = _count_field_shape(source.size)
    encoded, bit_count = _arithmetic_encode_static(symbols, counts)
    payload = (
        _int_to_fixed(composition_rank(counts), count_bytes)
        + struct.pack("<Q", bit_count)
        + encoded
    )
    stream = _build_container("global_arithmetic", source, payload)
    accounting = _accounting(
        "global_arithmetic",
        source,
        stream,
        model_bits=count_bits,
        framing_bits=64,
        payload_bits=bit_count,
        padding_bits=count_padding + len(encoded) * 8 - bit_count,
    )
    return CodecResult("global_arithmetic", stream, accounting)


def _decode_global_arithmetic(payload: bytes, count: int) -> np.ndarray:
    _, count_bytes, _ = _count_field_shape(count)
    if len(payload) < count_bytes + 8:
        raise ValueError("truncated global arithmetic payload")
    rank = int.from_bytes(payload[:count_bytes], "big")
    counts = composition_unrank(rank, count)
    bit_count = struct.unpack_from("<Q", payload, count_bytes)[0]
    encoded = payload[count_bytes + 8 :]
    symbols = _arithmetic_decode_static(encoded, bit_count, counts, count)
    return np.asarray(symbols, dtype=np.int16).astype(np.int8) - 1


def _encode_per_row_arithmetic(source: np.ndarray) -> CodecResult:
    count_bits, count_bytes, count_padding = _count_field_shape(source.shape[1])
    payload = bytearray()
    encoded_bits = 0
    encoded_padding = 0
    for row in source:
        counts = _ternary_counts(row)
        symbols = (row.astype(np.int16) + 1).tolist()
        encoded, bit_count = _arithmetic_encode_static(symbols, counts)
        payload.extend(_int_to_fixed(composition_rank(counts), count_bytes))
        payload.extend(struct.pack("<I", bit_count))
        payload.extend(encoded)
        encoded_bits += bit_count
        encoded_padding += len(encoded) * 8 - bit_count
    stream = _build_container("per_row_arithmetic", source, bytes(payload))
    accounting = _accounting(
        "per_row_arithmetic",
        source,
        stream,
        model_bits=source.shape[0] * count_bits,
        framing_bits=source.shape[0] * 32,
        payload_bits=encoded_bits,
        padding_bits=source.shape[0] * count_padding + encoded_padding,
    )
    return CodecResult("per_row_arithmetic", stream, accounting)


def _decode_per_row_arithmetic(payload: bytes, rows: int, cols: int) -> np.ndarray:
    _, count_bytes, _ = _count_field_shape(cols)
    offset = 0
    result = np.empty((rows, cols), dtype=np.int8)
    for row_index in range(rows):
        if offset + count_bytes + 4 > len(payload):
            raise ValueError("truncated per-row arithmetic record")
        rank = int.from_bytes(payload[offset : offset + count_bytes], "big")
        offset += count_bytes
        counts = composition_unrank(rank, cols)
        bit_count = struct.unpack_from("<I", payload, offset)[0]
        offset += 4
        byte_count = _bytes_for_bits(bit_count)
        if offset + byte_count > len(payload):
            raise ValueError("truncated per-row arithmetic code")
        symbols = _arithmetic_decode_static(
            payload[offset : offset + byte_count], bit_count, counts, cols
        )
        offset += byte_count
        result[row_index] = np.asarray(symbols, dtype=np.int16) - 1
    if offset != len(payload):
        raise ValueError("per-row arithmetic payload has trailing bytes")
    return result


def _encode_per_row_enumerative(source: np.ndarray) -> CodecResult:
    count_bits, count_bytes, count_padding = _count_field_shape(source.shape[1])
    payload = bytearray()
    rank_bits = 0
    rank_padding = 0
    for row in source:
        counts = _ternary_counts(row)
        symbols = (row.astype(np.int16) + 1).tolist()
        sequence_count = multinomial_count(counts)
        sequence_bits = _ceil_log2(sequence_count)
        sequence_bytes = _bytes_for_bits(sequence_bits)
        rank = multiset_rank(symbols, counts)
        payload.extend(_int_to_fixed(composition_rank(counts), count_bytes))
        payload.extend(_int_to_fixed(rank, sequence_bytes))
        rank_bits += sequence_bits
        rank_padding += sequence_bytes * 8 - sequence_bits
    stream = _build_container("per_row_enumerative", source, bytes(payload))
    accounting = _accounting(
        "per_row_enumerative",
        source,
        stream,
        model_bits=source.shape[0] * count_bits,
        payload_bits=rank_bits,
        padding_bits=source.shape[0] * count_padding + rank_padding,
    )
    return CodecResult("per_row_enumerative", stream, accounting)


def _decode_per_row_enumerative(payload: bytes, rows: int, cols: int) -> np.ndarray:
    _, count_bytes, _ = _count_field_shape(cols)
    offset = 0
    result = np.empty((rows, cols), dtype=np.int8)
    for row_index in range(rows):
        if offset + count_bytes > len(payload):
            raise ValueError("truncated per-row enumerative model")
        rank = int.from_bytes(payload[offset : offset + count_bytes], "big")
        offset += count_bytes
        counts = composition_unrank(rank, cols)
        sequence_bits = _ceil_log2(multinomial_count(counts))
        sequence_bytes = _bytes_for_bits(sequence_bits)
        if offset + sequence_bytes > len(payload):
            raise ValueError("truncated per-row enumerative rank")
        sequence_rank = int.from_bytes(payload[offset : offset + sequence_bytes], "big")
        offset += sequence_bytes
        symbols = multiset_unrank(sequence_rank, counts)
        result[row_index] = np.asarray(symbols, dtype=np.int16) - 1
    if offset != len(payload):
        raise ValueError("per-row enumerative payload has trailing bytes")
    return result


def _encode_global_rans(source: np.ndarray) -> CodecResult:
    symbols = (source.reshape(-1).astype(np.int16) + 1).tolist()
    counts = _ternary_counts(source)
    count_bits, count_bytes, count_padding = _count_field_shape(source.size)
    encoded = _rans_encode(symbols, _normalize_rans_counts(counts))
    payload = _int_to_fixed(composition_rank(counts), count_bytes) + encoded
    stream = _build_container("global_rans", source, payload)
    accounting = _accounting(
        "global_rans",
        source,
        stream,
        model_bits=count_bits,
        payload_bits=len(encoded) * 8,
        padding_bits=count_padding,
    )
    return CodecResult("global_rans", stream, accounting)


def _decode_global_rans(payload: bytes, count: int) -> np.ndarray:
    _, count_bytes, _ = _count_field_shape(count)
    if len(payload) < count_bytes + 4:
        raise ValueError("truncated global rANS payload")
    rank = int.from_bytes(payload[:count_bytes], "big")
    counts = composition_unrank(rank, count)
    symbols = _rans_decode(
        payload[count_bytes:], _normalize_rans_counts(counts), count
    )
    return np.asarray(symbols, dtype=np.int16).astype(np.int8) - 1


def _encode_per_row_rans(source: np.ndarray) -> CodecResult:
    count_bits, count_bytes, count_padding = _count_field_shape(source.shape[1])
    payload = bytearray()
    code_bits = 0
    for row in source:
        counts = _ternary_counts(row)
        symbols = (row.astype(np.int16) + 1).tolist()
        encoded = _rans_encode(symbols, _normalize_rans_counts(counts))
        payload.extend(_int_to_fixed(composition_rank(counts), count_bytes))
        payload.extend(struct.pack("<I", len(encoded)))
        payload.extend(encoded)
        code_bits += len(encoded) * 8
    stream = _build_container("per_row_rans", source, bytes(payload))
    accounting = _accounting(
        "per_row_rans",
        source,
        stream,
        model_bits=source.shape[0] * count_bits,
        framing_bits=source.shape[0] * 32,
        payload_bits=code_bits,
        padding_bits=source.shape[0] * count_padding,
    )
    return CodecResult("per_row_rans", stream, accounting)


def _decode_per_row_rans(payload: bytes, rows: int, cols: int) -> np.ndarray:
    _, count_bytes, _ = _count_field_shape(cols)
    offset = 0
    result = np.empty((rows, cols), dtype=np.int8)
    for row_index in range(rows):
        if offset + count_bytes + 4 > len(payload):
            raise ValueError("truncated per-row rANS record")
        rank = int.from_bytes(payload[offset : offset + count_bytes], "big")
        offset += count_bytes
        counts = composition_unrank(rank, cols)
        byte_count = struct.unpack_from("<I", payload, offset)[0]
        offset += 4
        if offset + byte_count > len(payload):
            raise ValueError("truncated per-row rANS code")
        symbols = _rans_decode(
            payload[offset : offset + byte_count],
            _normalize_rans_counts(counts),
            cols,
        )
        offset += byte_count
        result[row_index] = np.asarray(symbols, dtype=np.int16) - 1
    if offset != len(payload):
        raise ValueError("per-row rANS payload has trailing bytes")
    return result


def _encode_row_cluster_rans(source: np.ndarray, codec: str) -> CodecResult:
    requested_clusters = _row_cluster_count(codec)
    assignments, aggregate_counts = _cluster_row_histograms(
        source, requested_clusters
    )
    cluster_count = len(aggregate_counts)
    id_width = _ceil_log2(cluster_count)
    assignment_payload, assignment_padding = _pack_fixed_width(
        assignments.tolist(), id_width
    )

    payload = bytearray(
        struct.pack("<BBI", cluster_count, id_width, len(assignment_payload))
    )
    payload.extend(assignment_payload)
    model_bits = 0
    model_padding = 0
    frequencies: list[tuple[int, ...]] = []
    for counts in aggregate_counts:
        count_bits, count_bytes, count_padding = _count_field_shape(sum(counts))
        payload.extend(_int_to_fixed(composition_rank(counts), count_bytes))
        model_bits += count_bits
        model_padding += count_padding
        frequencies.append(_normalize_rans_counts(counts))

    code_bits = 0
    for row_index, row in enumerate(source):
        symbols = (row.astype(np.int16) + 1).tolist()
        encoded = _rans_encode(symbols, frequencies[int(assignments[row_index])])
        payload.extend(struct.pack("<I", len(encoded)))
        payload.extend(encoded)
        code_bits += len(encoded) * 8

    stream = _build_container(codec, source, bytes(payload))
    accounting = _accounting(
        codec,
        source,
        stream,
        model_bits=model_bits,
        framing_bits=48 + source.shape[0] * id_width + source.shape[0] * 32,
        payload_bits=code_bits,
        padding_bits=model_padding + assignment_padding,
    )
    return CodecResult(codec, stream, accounting)


def _decode_row_cluster_rans(
    payload: bytes, rows: int, cols: int, codec: str
) -> np.ndarray:
    if len(payload) < 6:
        raise ValueError("truncated row-cluster rANS header")
    cluster_count, id_width, assignment_bytes = struct.unpack_from("<BBI", payload, 0)
    expected_clusters = min(_row_cluster_count(codec), rows)
    if cluster_count != expected_clusters or id_width != _ceil_log2(cluster_count):
        raise ValueError("row-cluster rANS model header mismatch")
    expected_assignment_bytes = _bytes_for_bits(rows * id_width)
    if assignment_bytes != expected_assignment_bytes:
        raise ValueError("row-cluster assignment length mismatch")
    offset = 6
    if offset + assignment_bytes > len(payload):
        raise ValueError("truncated row-cluster assignments")
    assignments = _unpack_fixed_width(
        payload[offset : offset + assignment_bytes], rows, id_width
    )
    offset += assignment_bytes
    if any(value >= cluster_count for value in assignments):
        raise ValueError("row-cluster assignment is out of range")
    cluster_sizes = np.bincount(assignments, minlength=cluster_count)
    if np.any(cluster_sizes == 0):
        raise ValueError("row-cluster model contains an empty cluster")

    frequencies: list[tuple[int, ...]] = []
    for cluster_index in range(cluster_count):
        symbol_count = int(cluster_sizes[cluster_index]) * cols
        _, count_bytes, _ = _count_field_shape(symbol_count)
        if offset + count_bytes > len(payload):
            raise ValueError("truncated row-cluster frequency model")
        rank = int.from_bytes(payload[offset : offset + count_bytes], "big")
        offset += count_bytes
        counts = composition_unrank(rank, symbol_count)
        frequencies.append(_normalize_rans_counts(counts))

    result = np.empty((rows, cols), dtype=np.int8)
    for row_index, cluster_index in enumerate(assignments):
        if offset + 4 > len(payload):
            raise ValueError("truncated row-cluster rANS row header")
        byte_count = struct.unpack_from("<I", payload, offset)[0]
        offset += 4
        if offset + byte_count > len(payload):
            raise ValueError("truncated row-cluster rANS row stream")
        symbols = _rans_decode(
            payload[offset : offset + byte_count],
            frequencies[cluster_index],
            cols,
        )
        offset += byte_count
        result[row_index] = np.asarray(symbols, dtype=np.int16) - 1
    if offset != len(payload):
        raise ValueError("row-cluster rANS payload has trailing bytes")
    return result


def _zero_sign_order(codec: str) -> int:
    return int(codec.rsplit("o", 1)[1])


def _encode_zero_sign(source: np.ndarray, codec: str) -> CodecResult:
    order = _zero_sign_order(codec)
    payload = bytearray()
    code_bits = 0
    padding_bits = 0
    for row in source:
        nonzero = (row != 0).astype(np.int8).tolist()
        sign = (row[row != 0] > 0).astype(np.int8).tolist()
        mask_payload, mask_bits = _adaptive_binary_encode(nonzero, order)
        sign_payload, sign_bits = _adaptive_binary_encode(sign, order)
        payload.extend(struct.pack("<II", mask_bits, sign_bits))
        payload.extend(mask_payload)
        payload.extend(sign_payload)
        code_bits += mask_bits + sign_bits
        padding_bits += (
            len(mask_payload) * 8
            - mask_bits
            + len(sign_payload) * 8
            - sign_bits
        )
    stream = _build_container(codec, source, bytes(payload))
    accounting = _accounting(
        codec,
        source,
        stream,
        framing_bits=source.shape[0] * 64,
        payload_bits=code_bits,
        padding_bits=padding_bits,
    )
    return CodecResult(codec, stream, accounting)


def _decode_zero_sign(
    payload: bytes, rows: int, cols: int, codec: str
) -> np.ndarray:
    order = _zero_sign_order(codec)
    offset = 0
    result = np.empty((rows, cols), dtype=np.int8)
    for row_index in range(rows):
        if offset + 8 > len(payload):
            raise ValueError("truncated zero/sign arithmetic record")
        mask_bits, sign_bits = struct.unpack_from("<II", payload, offset)
        offset += 8
        mask_bytes = _bytes_for_bits(mask_bits)
        if offset + mask_bytes > len(payload):
            raise ValueError("truncated zero-mask arithmetic code")
        mask = _adaptive_binary_decode(
            payload[offset : offset + mask_bytes], mask_bits, cols, order
        )
        offset += mask_bytes
        nonzero_count = int(sum(mask))
        sign_bytes = _bytes_for_bits(sign_bits)
        if offset + sign_bytes > len(payload):
            raise ValueError("truncated sign arithmetic code")
        signs = _adaptive_binary_decode(
            payload[offset : offset + sign_bytes], sign_bits, nonzero_count, order
        )
        offset += sign_bytes
        sign_offset = 0
        row = np.zeros(cols, dtype=np.int8)
        for column, active in enumerate(mask):
            if active:
                row[column] = 1 if signs[sign_offset] else -1
                sign_offset += 1
        result[row_index] = row
    if offset != len(payload):
        raise ValueError("zero/sign arithmetic payload has trailing bytes")
    return result


def available_codecs() -> tuple[str, ...]:
    return tuple(
        codec
        for codec in DEFAULT_CODECS
        if codec != "base3_zstd" or _zstandard is not None
    )


def implementation_versions() -> dict[str, str]:
    return {
        "container": f"BLMEC-v{VERSION}",
        "rans": f"reference-byte-rans-scale-{RANS_SCALE_BITS}",
        "row_cluster_model": "deterministic-smoothed-cross-entropy-lloyd-v2",
        "zlib_runtime": zlib.ZLIB_RUNTIME_VERSION,
        "zlib_build": zlib.ZLIB_VERSION,
        "bz2": "python-stdlib",
        "lzma": "python-stdlib",
        "zstandard": (
            str(_zstandard.__version__) if _zstandard is not None else "unavailable"
        ),
    }


def encode(weights: np.ndarray, codec: str) -> CodecResult:
    source = _validate_matrix(weights)
    if codec not in CODEC_IDS:
        raise ValueError(f"unknown lossless ternary codec {codec!r}")
    if codec.startswith("base3_"):
        return _encode_base3(source, codec)
    if codec == "global_huffman":
        return _encode_global_huffman(source)
    if codec == "global_arithmetic":
        return _encode_global_arithmetic(source)
    if codec == "per_row_arithmetic":
        return _encode_per_row_arithmetic(source)
    if codec == "per_row_enumerative":
        return _encode_per_row_enumerative(source)
    if codec == "global_rans":
        return _encode_global_rans(source)
    if codec == "per_row_rans":
        return _encode_per_row_rans(source)
    if codec.startswith("row_cluster_rans_k"):
        return _encode_row_cluster_rans(source, codec)
    if codec.startswith("zero_sign_arithmetic_o"):
        return _encode_zero_sign(source, codec)
    raise AssertionError("unreachable codec dispatch")


def decode(stream: bytes) -> np.ndarray:
    codec, rows, cols, expected_digest, payload = _parse_container(stream)
    count = rows * cols
    if codec.startswith("base3_"):
        flat = _decode_base3(codec, payload, count)
        result = flat.reshape(rows, cols)
    elif codec == "global_huffman":
        result = _decode_global_huffman(payload, count).reshape(rows, cols)
    elif codec == "global_arithmetic":
        result = _decode_global_arithmetic(payload, count).reshape(rows, cols)
    elif codec == "per_row_arithmetic":
        result = _decode_per_row_arithmetic(payload, rows, cols)
    elif codec == "per_row_enumerative":
        result = _decode_per_row_enumerative(payload, rows, cols)
    elif codec == "global_rans":
        result = _decode_global_rans(payload, count).reshape(rows, cols)
    elif codec == "per_row_rans":
        result = _decode_per_row_rans(payload, rows, cols)
    elif codec.startswith("row_cluster_rans_k"):
        result = _decode_row_cluster_rans(payload, rows, cols, codec)
    elif codec.startswith("zero_sign_arithmetic_o"):
        result = _decode_zero_sign(payload, rows, cols, codec)
    else:  # pragma: no cover - container parser guards this.
        raise AssertionError("unreachable codec dispatch")
    checked = _validate_matrix(result)
    if _matrix_digest(checked) != expected_digest:
        raise ValueError("decoded ternary matrix checksum mismatch")
    return checked


def _entropy_from_counts(counts: Sequence[int]) -> float:
    values = np.asarray(counts, dtype=np.float64)
    total = float(values.sum())
    if total <= 0.0:
        return 0.0
    probabilities = values[values > 0.0] / total
    return float(-np.sum(probabilities * np.log2(probabilities)))


def _log2_multinomial(counts: Sequence[int]) -> float:
    values = [int(value) for value in counts]
    total = sum(values)
    return float(
        (math.lgamma(total + 1) - sum(math.lgamma(value + 1) for value in values))
        / math.log(2.0)
    )


def _kt_length(counts: Sequence[int], alpha: float = 0.5) -> float:
    values = [int(value) for value in counts]
    alphabet = len(values)
    total = sum(values)
    natural_log_probability = (
        math.lgamma(alphabet * alpha)
        - math.lgamma(total + alphabet * alpha)
        + sum(
            math.lgamma(value + alpha) - math.lgamma(alpha) for value in values
        )
    )
    return float(-natural_log_probability / math.log(2.0))


def _context_counts(sequence: Sequence[int], alphabet: int, order: int) -> list[list[int]]:
    if order < 0:
        raise ValueError("context order cannot be negative")
    counts: dict[tuple[int, ...], list[int]] = {}
    history = [alphabet] * order
    for raw_symbol in sequence:
        symbol = int(raw_symbol)
        context = tuple(history)
        bucket = counts.setdefault(context, [0] * alphabet)
        bucket[symbol] += 1
        if order:
            history = history[1:] + [symbol]
    return list(counts.values())


def _context_code_lengths(
    rows: np.ndarray, alphabet: int, orders: Sequence[int]
) -> tuple[dict[int, float], dict[int, float]]:
    kt = {int(order): 0.0 for order in orders}
    mle = {int(order): 0.0 for order in orders}
    for row in rows:
        sequence = np.asarray(row, dtype=np.int16).reshape(-1).tolist()
        for order in orders:
            for counts in _context_counts(sequence, alphabet, int(order)):
                kt[int(order)] += _kt_length(counts)
                mle[int(order)] += sum(counts) * _entropy_from_counts(counts)
    return kt, mle


def source_model_bounds(weights: np.ndarray) -> dict[str, float | int | str]:
    source = _validate_matrix(weights)
    rows, cols = source.shape
    total = source.size
    global_counts = _ternary_counts(source)
    row_counts = [_ternary_counts(row) for row in source]
    global_entropy_bits = total * _entropy_from_counts(global_counts)
    row_entropy_bits = sum(cols * _entropy_from_counts(counts) for counts in row_counts)
    global_type_bits = _log2_multinomial(global_counts)
    row_type_bits = sum(_log2_multinomial(counts) for counts in row_counts)
    row_count_bits = rows * _ceil_log2(_composition_cardinality(cols))

    ternary_rows = source.astype(np.int16) + 1
    ternary_kt, ternary_mle = _context_code_lengths(ternary_rows, 3, (0, 1, 2))

    mask_rows = (source != 0).astype(np.int8)
    mask_kt, mask_mle = _context_code_lengths(mask_rows, 2, (0, 1, 2))
    sign_kt = {order: 0.0 for order in (0, 1, 2)}
    sign_mle = {order: 0.0 for order in (0, 1, 2)}
    for row in source:
        signs = (row[row != 0] > 0).astype(np.int8).reshape(1, -1)
        local_kt, local_mle = _context_code_lengths(signs, 2, (0, 1, 2))
        for order in (0, 1, 2):
            sign_kt[order] += local_kt[order]
            sign_mle[order] += local_mle[order]

    count_zero = global_counts[1]
    nonzero = total - count_zero
    sign_counts = (global_counts[0], global_counts[2])
    zero_mask_entropy_bits = total * _entropy_from_counts((count_zero, nonzero))
    sign_entropy_bits = nonzero * _entropy_from_counts(sign_counts)
    decomposition_error = zero_mask_entropy_bits + sign_entropy_bits - global_entropy_bits

    result: dict[str, float | int | str] = {
        "rows": rows,
        "cols": cols,
        "weight_count": total,
        "count_neg": global_counts[0],
        "count_zero": global_counts[1],
        "count_pos": global_counts[2],
        "raw_log2_3_bpw": math.log2(3.0),
        "base3_pack_bpw": len(hybrid_codec.pack_ternary(source)) * 8.0 / total,
        "global_plugin_entropy_bpw": global_entropy_bits / total,
        "per_row_plugin_entropy_bpw": row_entropy_bits / total,
        "global_type_class_bpw": global_type_bits / total,
        "per_row_type_class_bpw": row_type_bits / total,
        "per_row_count_model_bpw": row_count_bits / total,
        "per_row_enumerative_bound_bpw": (row_type_bits + row_count_bits) / total,
        "zero_mask_entropy_bpw": zero_mask_entropy_bits / total,
        "nonzero_sign_entropy_bpw": sign_entropy_bits / total,
        "zero_sign_entropy_sum_bpw": (zero_mask_entropy_bits + sign_entropy_bits) / total,
        "zero_sign_chain_rule_error_bits": decomposition_error,
    }
    for order in (0, 1, 2):
        result[f"ternary_context_o{order}_mle_bpw"] = ternary_mle[order] / total
        result[f"ternary_context_o{order}_kt_bpw"] = ternary_kt[order] / total
        result[f"zero_sign_context_o{order}_mle_bpw"] = (
            mask_mle[order] + sign_mle[order]
        ) / total
        result[f"zero_sign_context_o{order}_kt_bpw"] = (
            mask_kt[order] + sign_kt[order]
        ) / total
    return result
