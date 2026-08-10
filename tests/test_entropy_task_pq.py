from __future__ import annotations

import hashlib
import sys
import unittest
from itertools import product
from pathlib import Path

import numpy as np


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import entropy_task_pq as codec
import vq_attribution
import vq_core


class EntropyTaskPqTests(unittest.TestCase):
    def test_weak_composition_rank_is_a_bijection(self) -> None:
        for total in range(7):
            for parts in range(1, 5):
                observed = set()
                for values in product(range(total + 1), repeat=parts):
                    if sum(values) != total:
                        continue
                    rank = codec.weak_composition_rank(values)
                    self.assertEqual(
                        codec.weak_composition_unrank(rank, total, parts),
                        values,
                    )
                    observed.add(rank)
                self.assertEqual(
                    observed,
                    set(range(codec.weak_composition_cardinality(total, parts))),
                )

    def _representation(self) -> tuple[np.ndarray, vq_attribution.QuantizedRepresentation]:
        weights = np.asarray(
            [
                [1, 0, -1, 1, 0, 1, -1, 0],
                [-1, 1, 0, 0, 1, -1, 0, 1],
                [0, 0, 1, -1, -1, 0, 1, 1],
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
            seed=23,
            max_iterations=8,
            max_train_blocks=0,
        )
        representation = vq_attribution.representation_from_product_fit(
            fit, layout, method="task_pq"
        )
        return weights, representation

    def test_entropy_pq_stream_round_trip_and_exact_sparse_correction(self) -> None:
        weights, representation = self._representation()
        stream, reconstructed, accounting, canonical = codec.encode_entropy_pq_stream(
            representation, weights
        )
        decoded, metadata = codec.decode_entropy_pq_stream(stream)
        decoded_representation, representation_metadata = (
            codec.decode_entropy_pq_representation(stream)
        )
        np.testing.assert_array_equal(decoded, reconstructed)
        np.testing.assert_array_equal(decoded_representation.indices, canonical.indices)
        for decoded_book, canonical_book in zip(
            decoded_representation.codebooks, canonical.codebooks
        ):
            np.testing.assert_array_equal(decoded_book, canonical_book)
        np.testing.assert_array_equal(
            vq_attribution.reconstruct_representation(decoded_representation),
            vq_attribution.reconstruct_representation(canonical),
        )
        self.assertTrue(metadata["digest_verified"])
        self.assertEqual(representation_metadata, metadata)
        self.assertEqual(int(accounting["total_bits"]), len(stream) * 8)
        self.assertEqual(int(accounting["rows"]), weights.shape[0])
        self.assertEqual(int(accounting["cols"]), weights.shape[1])
        self.assertEqual(int(accounting["weight_count"]), weights.size)
        self.assertEqual(
            int(accounting["total_bits"]),
            int(accounting["header_bits"])
            + int(accounting["active_k_bits"])
            + int(accounting["codebook_bits"])
            + int(accounting["index_storage_bits"])
            + int(accounting["correction_storage_bits"]),
        )
        self.assertLessEqual(
            float(accounting["ideal_index_bits"]),
            float(accounting["fixed_index_bits"]),
        )
        self.assertEqual(canonical.indices.shape, representation.indices.shape)

        positions = np.flatnonzero(weights.reshape(-1) != reconstructed.reshape(-1))
        exact_stream, exact, exact_accounting, _ = codec.encode_entropy_pq_stream(
            representation,
            weights,
            correction_positions=positions,
        )
        np.testing.assert_array_equal(exact, weights)
        np.testing.assert_array_equal(
            codec.decode_entropy_pq_stream(exact_stream)[0], weights
        )
        self.assertTrue(exact_accounting["exact_source_reconstruction"])

        corrupted = bytearray(stream)
        corrupted[-1] ^= 1
        with self.assertRaises(ValueError):
            codec.decode_entropy_pq_stream(bytes(corrupted))

    def test_correction_padding_is_canonical_after_rehash(self) -> None:
        weights, representation = self._representation()
        _, reconstructed, _, _ = codec.encode_entropy_pq_stream(
            representation, weights
        )
        mismatches = np.flatnonzero(
            weights.reshape(-1) != reconstructed.reshape(-1)
        )
        selected_stream = None
        logical_bits = 0
        for count in range(1, mismatches.size + 1):
            stream, _, accounting, _ = codec.encode_entropy_pq_stream(
                representation,
                weights,
                correction_positions=mismatches[:count],
            )
            if int(accounting["correction_padding_bits"]) > 0:
                selected_stream = stream
                logical_bits = int(accounting["correction_logical_bits"])
                break
        self.assertIsNotNone(selected_stream)
        assert selected_stream is not None
        mutated = bytearray(selected_stream)
        mutated[-1] |= 1 << (logical_bits % 8)
        prefix = bytes(mutated[: codec.HEADER_PREFIX.size])
        payload = bytes(mutated[codec.HEADER.size :])
        mutated[codec.HEADER_PREFIX.size : codec.HEADER.size] = hashlib.sha256(
            prefix + payload
        ).digest()
        with self.assertRaisesRegex(ValueError, "padding must be zero"):
            codec.decode_entropy_pq_stream(bytes(mutated))

    def test_canonicalization_removes_unused_codewords(self) -> None:
        weights, representation = self._representation()
        unused = tuple(
            np.concatenate(
                [book, np.zeros((1, book.shape[1]), dtype=np.int8)], axis=0
            )
            for book in representation.codebooks
        )
        expanded = vq_attribution.QuantizedRepresentation(
            method="task_pq",
            layout=representation.layout,
            codebooks=unused,
            indices=representation.indices.copy(),
        )
        canonical = codec.canonicalize_representation(expanded)
        self.assertTrue(
            all(
                canonical.codebooks[index].shape[0]
                <= representation.codebooks[index].shape[0]
                for index in range(len(canonical.codebooks))
            )
        )
        np.testing.assert_array_equal(
            vq_attribution.reconstruct_representation(canonical),
            vq_attribution.reconstruct_representation(representation),
        )
        codec.encode_entropy_pq_stream(canonical, weights)

    def test_task_correction_benefit_matches_direct_energy_delta(self) -> None:
        source = np.asarray([[1, -1, 1]], dtype=np.int8)
        reconstructed = np.asarray([[0, 0, 0]], dtype=np.int8)
        activations = np.asarray(
            [[1.0, 2.0, -1.0], [0.5, -3.0, 2.0], [2.0, 1.0, 1.5]],
            dtype=np.float64,
        )
        ranking = codec.rank_task_corrections(
            source,
            reconstructed,
            activations,
            row_importance=np.ones(1),
        )
        base_error = activations @ (reconstructed - source).astype(np.float64).T
        by_position = dict(
            zip(ranking.flat_positions.tolist(), ranking.calibration_benefits.tolist())
        )
        for position, benefit in by_position.items():
            corrected = reconstructed.copy()
            corrected.reshape(-1)[position] = source.reshape(-1)[position]
            new_error = activations @ (corrected - source).astype(np.float64).T
            expected = float(np.sum(base_error * base_error) - np.sum(new_error * new_error))
            self.assertAlmostEqual(benefit, expected, places=10)

        prefix = codec.correction_prefix_metrics(
            source,
            reconstructed,
            ranking.flat_positions,
            [0, 1, ranking.flat_positions.size],
            activations,
            row_importance=np.ones(1),
        )
        for count, metrics in prefix.items():
            corrected = reconstructed.copy()
            positions = ranking.flat_positions[:count]
            corrected.reshape(-1)[positions] = source.reshape(-1)[positions]
            expected = vq_attribution.task_metrics(
                source,
                corrected,
                activations,
                row_importance=np.ones(1),
            )
            for key, value in expected.items():
                self.assertAlmostEqual(metrics[key], value, places=12)

    def test_pareto_frontier_discards_dominated_points(self) -> None:
        rows = [
            {"id": "a", "total_bpw": 0.5, "selection_weighted_output_nmse": 0.4},
            {"id": "b", "total_bpw": 0.6, "selection_weighted_output_nmse": 0.5},
            {"id": "c", "total_bpw": 0.7, "selection_weighted_output_nmse": 0.2},
        ]
        self.assertEqual(
            [row["id"] for row in codec.pareto_frontier(rows)],
            ["a", "c"],
        )


if __name__ == "__main__":
    unittest.main()
