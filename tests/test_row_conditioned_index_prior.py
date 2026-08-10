from __future__ import annotations

import hashlib
import sys
import unittest
from pathlib import Path

import numpy as np


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import entropy_task_pq
import row_conditioned_index_prior as codec
import vq_attribution
import vq_core


class RowConditionedIndexPriorTests(unittest.TestCase):
    def test_conditional_stream_round_trip_and_physical_gain(self) -> None:
        rows = 128
        group_count = 32
        assignments = np.repeat(np.arange(2, dtype=np.int32), rows // 2)
        cube = np.empty((rows, group_count, 2), dtype=np.int32)
        cube[:, :, 0] = assignments[:, None]
        cube[:, :, 1] = 1 - assignments[:, None]
        indices = cube.reshape(rows * group_count, 2)

        global_stream, global_accounting = codec.encode_index_prior_stream(
            indices,
            rows=rows,
            group_count=group_count,
            active_ks=(2, 2),
            assignments=np.zeros(rows, dtype=np.int32),
        )
        conditional_stream, conditional_accounting = codec.encode_index_prior_stream(
            indices,
            rows=rows,
            group_count=group_count,
            active_ks=(2, 2),
            assignments=assignments,
        )
        decoded_indices, decoded_assignments, decoded_accounting = (
            codec.decode_index_prior_stream(conditional_stream)
        )

        np.testing.assert_array_equal(decoded_indices, indices)
        np.testing.assert_array_equal(decoded_assignments, assignments)
        self.assertEqual(decoded_accounting, conditional_accounting)
        self.assertEqual(
            int(conditional_accounting["standalone_total_bits"]),
            len(conditional_stream) * 8,
        )
        self.assertEqual(
            int(global_accounting["standalone_total_bits"]), len(global_stream) * 8
        )
        self.assertLess(
            int(conditional_accounting["integrated_index_bits"]),
            int(global_accounting["integrated_index_bits"]),
        )
        self.assertGreater(
            float(conditional_accounting["index_mutual_information_bits"]), 0.0
        )

    def _etpq_fixture(
        self,
    ) -> tuple[
        bytes,
        dict[str, float | int | str | bool],
        vq_attribution.QuantizedRepresentation,
    ]:
        weights = np.asarray(
            [
                [1, 0, -1, 1, 0, 1, -1, 0],
                [-1, 1, 0, 0, 1, -1, 0, 1],
                [0, 0, 1, -1, -1, 0, 1, 1],
                [1, -1, 0, 1, -1, 1, 0, 0],
            ],
            dtype=np.int8,
        )
        blocks, layout = vq_core.blockify_rows(weights, 4)
        flat, groups = vq_core.flatten_blocks(blocks)
        fit = vq_core.fit_product_ternary_vq(
            flat,
            groups,
            subvector_dim=2,
            k=2,
            seed=29,
            max_iterations=8,
            max_train_blocks=0,
        )
        representation = vq_attribution.representation_from_product_fit(
            fit, layout, method="task_pq"
        )
        stream, _, accounting, _ = entropy_task_pq.encode_entropy_pq_stream(
            representation, weights
        )
        canonical, _ = entropy_task_pq.decode_entropy_pq_representation(stream)
        return stream, accounting, canonical

    def test_global_replacement_matches_etpq_index_accounting(self) -> None:
        _, etpq_accounting, representation = self._etpq_fixture()
        _, accounting = codec.encode_index_prior_stream(
            representation.indices,
            rows=representation.layout.rows,
            group_count=representation.layout.group_count,
            active_ks=tuple(book.shape[0] for book in representation.codebooks),
            assignments=np.zeros(representation.layout.rows, dtype=np.int32),
        )
        self.assertEqual(
            int(accounting["integrated_index_bits"]),
            int(etpq_accounting["index_storage_bits"]),
        )
        self.assertEqual(
            int(accounting["integrated_index_bits"]),
            int(accounting["index_model_storage_bits"])
            + int(accounting["index_framing_bits"])
            + int(accounting["index_rans_bits"]),
        )

    def test_integrated_etpq_round_trip_is_byte_exact_in_accounting(self) -> None:
        etpq_stream, etpq_accounting, representation = self._etpq_fixture()
        assignments = np.asarray([0, 0, 1, 1], dtype=np.int32)
        stream, reconstructed, accounting = (
            codec.encode_row_conditioned_etpq_stream(etpq_stream, assignments)
        )
        decoded, metadata, decoded_representation, decoded_assignments = (
            codec.decode_row_conditioned_etpq_stream(stream)
        )
        np.testing.assert_array_equal(decoded, reconstructed)
        np.testing.assert_array_equal(decoded_assignments, assignments)
        np.testing.assert_array_equal(
            decoded_representation.indices, representation.indices
        )
        self.assertEqual(int(accounting["total_bits"]), len(stream) * 8)
        self.assertEqual(int(metadata["total_bits"]), len(stream) * 8)
        self.assertEqual(
            int(accounting["total_bits"]),
            int(etpq_accounting["total_bits"])
            - int(etpq_accounting["index_storage_bits"])
            + int(accounting["replacement_index_bits"]),
        )
        corrupted = bytearray(stream)
        corrupted[-1] ^= 1
        with self.assertRaisesRegex(ValueError, "checksum"):
            codec.decode_row_conditioned_etpq_stream(bytes(corrupted))

        fields = list(entropy_task_pq.HEADER.unpack_from(stream))
        payload = bytearray(stream[entropy_task_pq.HEADER.size :])
        product_count = int(fields[3])
        codebook_values = int(fields[9])
        integrated_header = product_count * 4 + (codebook_values + 4) // 5
        payload[integrated_header] = 0
        prefix = entropy_task_pq.HEADER_PREFIX.pack(*fields[:-1])
        rehashed = prefix + hashlib.sha256(prefix + payload).digest() + payload
        with self.assertRaisesRegex(ValueError, "geometry"):
            codec.decode_row_conditioned_etpq_stream(rehashed)

    def test_row_classes_and_permutation_are_deterministic_and_size_preserving(
        self,
    ) -> None:
        weights = np.vstack(
            [
                np.tile(np.asarray([-1, -1, 0, 0], dtype=np.int8), (8, 4)),
                np.tile(np.asarray([0, 0, 1, 1], dtype=np.int8), (8, 4)),
            ]
        )
        first, counts = codec.row_histogram_classes(weights, 2)
        second, second_counts = codec.row_histogram_classes(weights, 2)
        np.testing.assert_array_equal(first, second)
        self.assertEqual(counts, second_counts)
        np.testing.assert_array_equal(np.unique(first), np.arange(2))

        shuffled = codec.permute_class_assignments(first, 20260801)
        np.testing.assert_array_equal(
            np.bincount(shuffled), np.bincount(first)
        )
        np.testing.assert_array_equal(
            codec.permute_class_assignments(first, 20260801), shuffled
        )

    def test_fit_only_classes_and_heldout_index_score(self) -> None:
        rows = 32
        group_count = 8
        weights = np.vstack(
            [
                np.tile(np.asarray([-1, -1, 0, 0], dtype=np.int8), (16, 4)),
                np.tile(np.asarray([0, 0, 1, 1], dtype=np.int8), (16, 4)),
            ]
        )
        fit_rows = np.concatenate((np.arange(8), np.arange(16, 24)))
        heldout_rows = np.setdiff1d(np.arange(rows), fit_rows)
        assignments, aggregate = codec.fit_assign_row_histogram_classes(
            weights, 2, fit_rows
        )
        self.assertEqual(len(aggregate), 2)
        cube = np.empty((rows, group_count, 1), dtype=np.int32)
        cube[:, :, 0] = assignments[:, None]
        score = codec.heldout_index_cross_entropy(
            cube.reshape(rows * group_count, 1),
            rows=rows,
            group_count=group_count,
            active_ks=(2,),
            assignments=assignments,
            fit_rows=fit_rows,
            heldout_rows=heldout_rows,
        )
        self.assertGreater(score["heldout_index_gain_bits"], 0.0)

    def test_corruption_and_truncation_are_rejected(self) -> None:
        _, _, representation = self._etpq_fixture()
        stream, _ = codec.encode_index_prior_stream(
            representation.indices,
            rows=representation.layout.rows,
            group_count=representation.layout.group_count,
            active_ks=tuple(book.shape[0] for book in representation.codebooks),
            assignments=np.zeros(representation.layout.rows, dtype=np.int32),
        )
        corrupted = bytearray(stream)
        corrupted[-1] ^= 1
        with self.assertRaisesRegex(ValueError, "checksum"):
            codec.decode_index_prior_stream(bytes(corrupted))
        with self.assertRaisesRegex(ValueError, "truncated|length"):
            codec.decode_index_prior_stream(stream[:-1])

        fields = list(codec.HEADER.unpack_from(stream))
        fields[6] = 0
        payload = stream[codec.HEADER.size :]
        prefix = codec.HEADER_PREFIX.pack(*fields[:-1])
        rehashed = prefix + hashlib.sha256(prefix + payload).digest() + payload
        with self.assertRaisesRegex(ValueError, "geometry"):
            codec.decode_index_prior_stream(rehashed)


if __name__ == "__main__":
    unittest.main()
