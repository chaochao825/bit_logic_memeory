from __future__ import annotations

import math
import sys
import unittest
from pathlib import Path

import numpy as np


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import vq_core as vq


class VqCoreTest(unittest.TestCase):
    def test_block_round_trip_with_padding(self) -> None:
        w = np.array(
            [[-1, 0, 1, 1, 0], [1, -1, 0, 0, 1]],
            dtype=np.int8,
        )
        blocks, layout = vq.blockify_rows(w, 3)
        self.assertEqual(blocks.shape, (2, 2, 3))
        self.assertEqual(layout.valid_dims.tolist(), [3, 2])
        np.testing.assert_array_equal(vq.unblockify_rows(blocks, layout), w)

    def test_vq_exact_when_codebook_covers_unique_blocks(self) -> None:
        w = np.array(
            [
                [1, 0, -1, 1, 0, -1],
                [-1, 0, 1, -1, 0, 1],
                [1, 0, -1, -1, 0, 1],
            ],
            dtype=np.int8,
        )
        blocks, layout = vq.blockify_rows(w, 3)
        flat, groups = vq.flatten_blocks(blocks)
        unique_count = np.unique(flat, axis=0).shape[0]
        fit = vq.fit_ternary_vq(
            flat,
            groups,
            unique_count,
            seed=7,
            max_iterations=20,
            max_train_blocks=0,
        )
        reconstructed = vq.reconstruct_blocks(
            fit.codebook, fit.indices, blocks.shape
        )
        np.testing.assert_array_equal(reconstructed, blocks)
        self.assertEqual(float(fit.block_error.max()), 0.0)

    def test_activation_full_assignment_uses_covariance(self) -> None:
        blocks = np.array([[1, 0]], dtype=np.int8)
        codebook = np.array([[0, 0], [1, 1]], dtype=np.int8)
        groups = np.array([0], dtype=np.int32)
        covariance = np.array([[[0.01, 0.0], [0.0, 10.0]]])
        mse_idx, _ = vq.assign_codewords(blocks, codebook, groups)
        weighted_idx, _ = vq.assign_codewords(
            blocks,
            codebook,
            groups,
            distortion_type="activation_full",
            covariance=covariance,
        )
        self.assertEqual(int(mse_idx[0]), 0)
        self.assertEqual(int(weighted_idx[0]), 0)

        covariance = np.array([[[10.0, 0.0], [0.0, 0.01]]])
        weighted_idx, _ = vq.assign_codewords(
            blocks,
            codebook,
            groups,
            distortion_type="activation_full",
            covariance=covariance,
        )
        self.assertEqual(int(weighted_idx[0]), 1)

    def test_rate_accounting_local_palette(self) -> None:
        w = np.zeros((4, 8), dtype=np.int8)
        _, layout = vq.blockify_rows(w, 4)
        codebook = np.array(
            [[0, 0, 0, 0], [1, 1, 1, 1], [-1, -1, -1, -1]],
            dtype=np.int8,
        )
        indices = np.array([[0, 1], [0, 1], [0, 2], [0, 2]], dtype=np.int32)
        rates = vq.rate_accounting(indices, codebook, layout)
        self.assertEqual(rates["global_index_width_bits"], 2.0)
        self.assertAlmostEqual(rates["global_index_entropy_bits"], 1.5)
        self.assertEqual(rates["local_index_bits"], 4.0)
        self.assertEqual(rates["palette_map_bits"], 6.0)
        self.assertEqual(rates["escape_bitmap_bits"], 0.0)
        self.assertGreater(rates["practical_bpw"], rates["local_palette_bpw_formula"])

    def test_escape_accounting_and_exact_reconstruction(self) -> None:
        w = np.array(
            [[[1, 0], [-1, 1]], [[0, 0], [1, -1]]],
            dtype=np.int8,
        )
        codebook = np.array([[0, 0]], dtype=np.int8)
        indices = np.zeros(4, dtype=np.int32)
        errors = np.sum(w.reshape(4, 2).astype(np.float64) ** 2, axis=1)
        mask = vq.choose_escape_mask(errors, 0.5)
        reconstructed = vq.reconstruct_with_escape(w, codebook, indices, mask)
        self.assertTrue(np.array_equal(reconstructed.reshape(4, 2)[mask], w.reshape(4, 2)[mask]))
        layout = vq.BlockLayout(2, 4, 2, 2, 4, np.array([2, 2]))
        rates = vq.rate_accounting(
            indices.reshape(2, 2), codebook, layout, escape_mask=mask
        )
        self.assertEqual(rates["escape_bitmap_bits"], 4.0)
        self.assertAlmostEqual(rates["escape_fraction"], 0.5)
        self.assertAlmostEqual(rates["raw_escape_bits"], 4 * math.log2(3.0))

    def test_output_metrics(self) -> None:
        w = np.array([[1, -1], [0, 1]], dtype=np.int8)
        x = np.array([[2.0, 3.0], [-1.0, 4.0]])
        exact = vq.reconstruction_metrics(w, w.copy(), activations=x)
        self.assertEqual(exact["weight_mse"], 0.0)
        self.assertEqual(exact["output_nmse"], 0.0)
        self.assertAlmostEqual(exact["output_cosine"], 1.0)

    def test_covariance_shapes(self) -> None:
        x = np.arange(15, dtype=np.float64).reshape(3, 5)
        full = vq.covariance_from_activations(x, 3)
        diag = vq.covariance_from_activations(x, 3, diagonal_only=True)
        self.assertEqual(full.shape, (2, 3, 3))
        self.assertEqual(diag.shape, (2, 3))
        self.assertTrue(np.all(np.linalg.eigvalsh(full) > 0.0))

    def test_product_vq_reconstruction_and_rate(self) -> None:
        w = np.array(
            [
                [1, 0, -1, 1, 1, 0, -1, 1],
                [-1, 1, 0, 0, -1, 1, 0, 0],
            ],
            dtype=np.int8,
        )
        blocks, layout = vq.blockify_rows(w, 8)
        flat, groups = vq.flatten_blocks(blocks)
        fit = vq.fit_product_ternary_vq(
            flat,
            groups,
            subvector_dim=4,
            k=4,
            seed=19,
            max_train_blocks=0,
        )
        reconstructed = vq.reconstruct_product_blocks(
            fit.codebooks,
            fit.indices,
            fit.active_ks,
            blocks.shape,
        )
        np.testing.assert_array_equal(reconstructed, blocks)
        rates = vq.product_rate_accounting(
            fit.indices.reshape(2, 1, 2),
            fit.codebooks,
            fit.active_ks,
            layout,
        )
        self.assertEqual(rates["product_count"], 2.0)
        self.assertGreater(rates["fixed_bpw"], 0.0)


if __name__ == "__main__":
    unittest.main()
