from __future__ import annotations

import sys
import unittest
from pathlib import Path

import numpy as np


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import context_index_priors as codec
import vq_attribution
import vq_core


class ContextIndexPriorsTests(unittest.TestCase):
    def _fixture(self) -> tuple[
        np.ndarray,
        vq_attribution.QuantizedRepresentation,
        np.ndarray,
        np.ndarray,
    ]:
        rows, cols = 32, 64
        weights = np.empty((rows, cols), dtype=np.int8)
        weights[: rows // 2] = np.tile(
            np.asarray([-1, 0, -1, 0], dtype=np.int8), (rows // 2, cols // 4)
        )
        weights[rows // 2 :] = np.tile(
            np.asarray([1, 0, 1, 0], dtype=np.int8), (rows // 2, cols // 4)
        )
        blocks, layout = vq_core.blockify_rows(weights, 16)
        flat, groups = vq_core.flatten_blocks(blocks)
        fit = vq_core.fit_product_ternary_vq(
            flat,
            groups,
            subvector_dim=4,
            k=4,
            seed=19,
            max_iterations=8,
            max_train_blocks=0,
        )
        representation = vq_attribution.representation_from_product_fit(fit, layout)
        fit_rows = np.arange(0, rows, 2, dtype=np.int64)
        heldout_rows = np.arange(1, rows, 2, dtype=np.int64)
        return weights, representation, fit_rows, heldout_rows

    def test_all_context_methods_round_trip_and_score(self) -> None:
        weights, representation, fit_rows, heldout_rows = self._fixture()
        active = tuple(book.shape[0] for book in representation.codebooks)
        for method in codec.METHOD_IDS:
            with self.subTest(method=method):
                partition = codec.fit_context_partition(
                    method,
                    weights=weights,
                    indices=representation.indices,
                    group_count=representation.layout.group_count,
                    active_ks=active,
                    fit_rows=fit_rows,
                    classes=4,
                    seed=23,
                    decision_tree_max_leaves=4,
                    decision_tree_min_leaf_rows=2,
                )
                stream, accounting = codec.encode_context_index_stream(
                    representation.indices,
                    rows=representation.layout.rows,
                    group_count=representation.layout.group_count,
                    active_ks=active,
                    method=method,
                    labels=partition.labels,
                )
                decoded, labels, metadata = codec.decode_context_index_stream(stream)
                np.testing.assert_array_equal(decoded, representation.indices)
                if partition.labels is None:
                    self.assertIsNone(labels)
                else:
                    np.testing.assert_array_equal(labels, partition.labels)
                self.assertTrue(accounting["roundtrip"])
                self.assertEqual(int(metadata["total_bits"]), len(stream) * 8)
                score = codec.score_heldout_context(
                    representation.indices,
                    rows=representation.layout.rows,
                    group_count=representation.layout.group_count,
                    active_ks=active,
                    method=method,
                    labels=partition.labels,
                    fit_rows=fit_rows,
                    heldout_rows=heldout_rows,
                )
                self.assertTrue(np.isfinite(score["heldout_net_gain_bpw"]))

    def test_complete_context_pq_round_trip(self) -> None:
        weights, representation, fit_rows, _ = self._fixture()
        active = tuple(book.shape[0] for book in representation.codebooks)
        partition = codec.fit_context_partition(
            "row_histogram",
            weights=weights,
            indices=representation.indices,
            group_count=representation.layout.group_count,
            active_ks=active,
            fit_rows=fit_rows,
            classes=2,
        )
        stream, reconstructed, accounting, canonical = (
            codec.encode_context_pq_stream(
                weights,
                representation,
                method="row_histogram",
                labels=partition.labels,
            )
        )
        decoded, metadata, decoded_representation, labels = (
            codec.decode_context_pq_stream(stream)
        )
        np.testing.assert_array_equal(decoded, reconstructed)
        np.testing.assert_array_equal(decoded_representation.indices, canonical.indices)
        np.testing.assert_array_equal(labels, partition.labels)
        self.assertEqual(int(accounting["total_bits"]), len(stream) * 8)
        self.assertEqual(int(metadata["total_bits"]), len(stream) * 8)
        self.assertTrue(metadata["stream_checksum_verified"])
        self.assertTrue(metadata["reconstruction_checksum_verified"])
        self.assertTrue(metadata["source_digest_embedded"])

        for cut in (0, codec.PQ_HEADER.size - 1, codec.PQ_HEADER.size, len(stream) - 1):
            with self.subTest(cut=cut), self.assertRaises(ValueError):
                codec.decode_context_pq_stream(stream[:cut])
        for position in (
            0,
            codec.PQ_HEADER.size // 2,
            codec.PQ_HEADER.size,
            len(stream) // 2,
            len(stream) - 1,
        ):
            corrupted = bytearray(stream)
            corrupted[position] ^= 1
            with self.subTest(position=position), self.assertRaises(ValueError):
                codec.decode_context_pq_stream(bytes(corrupted))

    def test_causal_contexts_capture_constructed_dependence(self) -> None:
        rows, groups, products = 32, 16, 4
        rng = np.random.default_rng(7)
        cube = np.empty((rows, groups, products), dtype=np.int32)
        cube[:, :, 0] = rng.integers(0, 4, size=(rows, groups))
        cube[:, :, 1] = cube[:, :, 0]
        cube[:, :, 2] = cube[:, :, 1]
        cube[:, 0, 3] = rng.integers(0, 4, size=rows)
        cube[:, :, 3] = cube[:, :1, 3]
        indices = cube.reshape(rows * groups, products)
        fit_rows = np.arange(0, rows, 2)
        heldout_rows = np.arange(1, rows, 2)
        component = codec.score_heldout_context(
            indices,
            rows=rows,
            group_count=groups,
            active_ks=(4, 4, 4, 4),
            method="component_ar1",
            fit_rows=fit_rows,
            heldout_rows=heldout_rows,
        )
        local = codec.score_heldout_context(
            indices,
            rows=rows,
            group_count=groups,
            active_ks=(4, 4, 4, 4),
            method="local_group_ar1",
            fit_rows=fit_rows,
            heldout_rows=heldout_rows,
        )
        self.assertGreater(component["heldout_net_gain_bits"], 0.0)
        self.assertGreater(local["heldout_net_gain_bits"], 0.0)


if __name__ == "__main__":
    unittest.main()
