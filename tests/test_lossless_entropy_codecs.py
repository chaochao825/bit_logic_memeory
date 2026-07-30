from __future__ import annotations

import hashlib
import struct
import sys
import unittest
from itertools import product
from pathlib import Path

import numpy as np


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import lossless_entropy_codecs as codecs


class LosslessEntropyCodecTests(unittest.TestCase):
    def setUp(self) -> None:
        self.weights = np.asarray(
            [
                [-1, 0, 1, 0, 1, -1, 0, 0, 1],
                [0, 0, 0, 0, 0, 0, 0, 0, 0],
                [1, -1, 1, -1, 1, -1, 1, -1, 1],
                [-1, -1, -1, 0, 0, 1, 1, 1, 1],
            ],
            dtype=np.int8,
        )

    def test_all_available_codecs_round_trip_and_account_exactly(self) -> None:
        for codec in codecs.available_codecs():
            with self.subTest(codec=codec):
                result = codecs.encode(self.weights, codec)
                decoded = codecs.decode(result.stream)
                np.testing.assert_array_equal(decoded, self.weights)
                accounting = result.accounting
                subtotal = sum(
                    int(accounting[key])
                    for key in (
                        "header_bits",
                        "checksum_bits",
                        "probability_model_bits",
                        "framing_bits",
                        "payload_bits",
                        "padding_bits",
                    )
                )
                self.assertEqual(subtotal, int(accounting["total_bits"]))
                self.assertEqual(len(result.stream) * 8, subtotal)

    def test_homogeneous_rows_cover_zero_bit_type_classes(self) -> None:
        weights = np.asarray(
            [[-1] * 17, [0] * 17, [1] * 17], dtype=np.int8
        )
        for codec in (
            "global_huffman",
            "global_arithmetic",
            "per_row_arithmetic",
            "per_row_enumerative",
            "global_rans",
            "per_row_rans",
            "row_cluster_rans_k2",
            "row_cluster_rans_k4",
            "zero_sign_arithmetic_o0",
            "zero_sign_arithmetic_o2",
        ):
            with self.subTest(codec=codec):
                np.testing.assert_array_equal(
                    codecs.decode(codecs.encode(weights, codec).stream), weights
                )

    def test_composition_rank_is_a_bijection(self) -> None:
        for total in range(9):
            observed = set()
            for neg in range(total + 1):
                for zero in range(total - neg + 1):
                    counts = (neg, zero, total - neg - zero)
                    rank = codecs.composition_rank(counts)
                    self.assertEqual(codecs.composition_unrank(rank, total), counts)
                    observed.add(rank)
            self.assertEqual(
                observed, set(range(codecs._composition_cardinality(total)))
            )

    def test_multiset_rank_is_a_bijection(self) -> None:
        for length in range(1, 7):
            grouped: dict[tuple[int, int, int], list[tuple[int, ...]]] = {}
            for sequence in product(range(3), repeat=length):
                counts = tuple(sequence.count(symbol) for symbol in range(3))
                grouped.setdefault(counts, []).append(sequence)
            for counts, sequences in grouped.items():
                ranks = set()
                for sequence in sequences:
                    rank = codecs.multiset_rank(sequence, counts)
                    ranks.add(rank)
                    self.assertEqual(
                        codecs.multiset_unrank(rank, counts), list(sequence)
                    )
                self.assertEqual(ranks, set(range(codecs.multinomial_count(counts))))

    def test_chain_rule_and_type_class_bounds(self) -> None:
        bounds = codecs.source_model_bounds(self.weights)
        self.assertAlmostEqual(
            float(bounds["zero_sign_entropy_sum_bpw"]),
            float(bounds["global_plugin_entropy_bpw"]),
            places=12,
        )
        self.assertAlmostEqual(
            float(bounds["zero_sign_chain_rule_error_bits"]), 0.0, places=10
        )
        self.assertLessEqual(
            float(bounds["per_row_type_class_bpw"]),
            float(bounds["per_row_plugin_entropy_bpw"]),
        )

    def test_truncation_and_corruption_are_detected_for_every_codec(self) -> None:
        for codec in codecs.available_codecs():
            with self.subTest(codec=codec, fault="truncate"):
                stream = codecs.encode(self.weights, codec).stream
                with self.assertRaises(ValueError):
                    codecs.decode(stream[:-1])
            corruption_positions = {
                0,
                12,
                codecs.HEADER_PREFIX.size - 1,
                codecs.HEADER_PREFIX.size,
                codecs.HEADER.size,
                (codecs.HEADER.size + len(stream) - 1) // 2,
                len(stream) - 1,
            }
            for position in sorted(corruption_positions):
                with self.subTest(codec=codec, fault="flip", position=position):
                    corrupted = bytearray(stream)
                    corrupted[position] ^= 0x01
                    with self.assertRaises(ValueError):
                        codecs.decode(bytes(corrupted))

    def test_model_cost_is_explicit_for_target_fitted_codecs(self) -> None:
        rows, cols = self.weights.shape
        row_model_bits = rows * codecs._ceil_log2(
            codecs._composition_cardinality(cols)
        )
        for codec in (
            "per_row_arithmetic",
            "per_row_enumerative",
            "per_row_rans",
        ):
            result = codecs.encode(self.weights, codec)
            self.assertEqual(
                int(result.accounting["probability_model_bits"]), row_model_bits
            )

    def test_row_cluster_rans_is_deterministic_and_transmits_assignments(self) -> None:
        for codec in (
            "row_cluster_rans_k2",
            "row_cluster_rans_k4",
            "row_cluster_rans_k8",
            "row_cluster_rans_k16",
        ):
            with self.subTest(codec=codec):
                first = codecs.encode(self.weights, codec)
                second = codecs.encode(self.weights, codec)
                self.assertEqual(first.stream, second.stream)
                np.testing.assert_array_equal(codecs.decode(first.stream), self.weights)
                self.assertGreater(int(first.accounting["probability_model_bits"]), 0)
                self.assertGreater(int(first.accounting["framing_bits"]), 0)

    def test_row_cluster_scalable_model_keeps_every_cluster_nonempty(self) -> None:
        rng = np.random.default_rng(20260731)
        weights = rng.choice(
            np.asarray([-1, 0, 1], dtype=np.int8),
            size=(256, 96),
            p=(0.2, 0.6, 0.2),
        )
        assignments, counts = codecs._cluster_row_histograms(weights, 16)
        self.assertEqual(len(counts), 16)
        self.assertEqual(np.unique(assignments).size, 16)
        np.testing.assert_array_equal(
            np.sum(np.asarray(counts), axis=0),
            np.asarray(codecs._ternary_counts(weights)),
        )

    def test_row_cluster_rejects_rehashed_nonzero_assignment_padding(self) -> None:
        weights = np.concatenate([self.weights, self.weights[:1]], axis=0)
        stream = bytearray(codecs.encode(weights, "row_cluster_rans_k4").stream)
        payload_offset = codecs.HEADER.size
        cluster_count, id_width, assignment_bytes = struct.unpack_from(
            "<BBI", stream, payload_offset
        )
        self.assertEqual(cluster_count, 4)
        self.assertEqual(id_width, 2)
        self.assertEqual(assignment_bytes, 2)
        assignment_end = payload_offset + 6 + assignment_bytes
        stream[assignment_end - 1] |= 0x01

        prefix = bytes(stream[: codecs.HEADER_PREFIX.size])
        payload = bytes(stream[codecs.HEADER.size :])
        stream[
            codecs.HEADER_PREFIX.size : codecs.HEADER.size
        ] = hashlib.sha256(prefix + payload).digest()
        with self.assertRaisesRegex(ValueError, "nonzero padding"):
            codecs.decode(bytes(stream))

    def test_rejects_nonternary_and_rank_one_inputs(self) -> None:
        with self.assertRaises(ValueError):
            codecs.encode(np.asarray([[2]], dtype=np.int8), "base3_raw")
        with self.assertRaises(ValueError):
            codecs.encode(np.asarray([-1, 0, 1], dtype=np.int8), "base3_raw")


if __name__ == "__main__":
    unittest.main()
