from __future__ import annotations

import itertools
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

    def test_entropy_rate_cost_can_change_assignment(self) -> None:
        blocks = np.asarray([[-1]], dtype=np.int8)
        codebook = np.asarray([[-1], [1]], dtype=np.int8)
        groups = np.zeros(1, dtype=np.int32)
        indices, errors = vq.assign_codewords(
            blocks,
            codebook,
            groups,
            rate_costs=np.asarray([10.0, 0.0]),
            entropy_lambda=1.0,
        )
        self.assertEqual(int(indices[0]), 1)
        self.assertEqual(float(errors[0]), 4.0)
        with self.assertRaises(ValueError):
            vq.assign_codewords(
                blocks,
                codebook,
                groups,
                entropy_lambda=1.0,
            )

    def test_entropy_constrained_vq_trades_distortion_for_index_rate(self) -> None:
        blocks = np.concatenate(
            [
                np.zeros((90, 2), dtype=np.int8),
                -np.ones((5, 2), dtype=np.int8),
                np.ones((5, 2), dtype=np.int8),
            ],
            axis=0,
        )
        groups = np.zeros(blocks.shape[0], dtype=np.int32)
        unconstrained = vq.fit_ternary_vq(
            blocks,
            groups,
            3,
            seed=7,
            max_iterations=20,
            max_train_blocks=0,
        )
        constrained = vq.fit_ternary_vq(
            blocks,
            groups,
            3,
            entropy_lambda=0.5,
            seed=7,
            max_iterations=20,
            max_train_blocks=0,
        )
        self.assertEqual(unconstrained.active_k, 3)
        self.assertEqual(constrained.active_k, 1)
        self.assertLess(
            vq.entropy_bits(constrained.indices),
            vq.entropy_bits(unconstrained.indices),
        )
        self.assertGreater(
            float(np.mean(constrained.block_error)),
            float(np.mean(unconstrained.block_error)),
        )
        self.assertEqual(len(constrained.objective_history), 3)
        self.assertEqual(
            len(constrained.objective_history),
            len(constrained.distortion_history),
        )
        self.assertEqual(
            len(constrained.objective_history),
            len(constrained.index_rate_history),
        )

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

    def test_full_covariance_centroid_is_exact_in_small_subspace(self) -> None:
        samples = np.asarray(
            [
                [-1, 0, 1, 1],
                [0, 1, -1, 0],
                [1, -1, 0, -1],
                [1, 1, 1, -1],
                [-1, -1, 0, 1],
            ],
            dtype=np.int8,
        )
        groups = np.asarray([0, 1, 0, 1, 0], dtype=np.int32)
        covariance = np.asarray(
            [
                [
                    [4.0, 0.7, 0.2, -0.1],
                    [0.7, 3.0, -0.4, 0.3],
                    [0.2, -0.4, 2.0, 0.5],
                    [-0.1, 0.3, 0.5, 5.0],
                ],
                [
                    [2.0, -0.2, 0.6, 0.1],
                    [-0.2, 6.0, 0.2, -0.3],
                    [0.6, 0.2, 4.0, 0.8],
                    [0.1, -0.3, 0.8, 3.0],
                ],
            ],
            dtype=np.float64,
        )
        sample_weights = np.asarray([1.0, 2.0, 0.5, 3.0, 1.5])
        indices = np.zeros(samples.shape[0], dtype=np.int32)
        updated = vq._update_activation_full(
            samples,
            groups,
            indices,
            np.asarray([[1, 0, 0, 0]], dtype=np.int8),
            covariance,
            sample_weights,
        )

        sigmas = covariance[groups] * sample_weights[:, None, None]
        a_matrix = sigmas.sum(axis=0)
        b_vector = np.einsum("nij,nj->i", sigmas, samples.astype(np.float64))
        vectors = np.asarray(
            list(itertools.product((-1, 0, 1), repeat=4)),
            dtype=np.float64,
        )
        objectives = (
            np.einsum("ni,ij,nj->n", vectors, a_matrix, vectors)
            - 2.0 * (vectors @ b_vector)
        )
        expected = vectors[int(np.argmin(objectives))].astype(np.int8)
        np.testing.assert_array_equal(updated[0], expected)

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

    def test_product_vq_slices_full_covariance_per_subspace(self) -> None:
        blocks = np.asarray(
            [
                [-1, 0, 1, 1],
                [0, 1, -1, 0],
                [1, -1, 0, -1],
                [1, 1, 1, -1],
                [-1, -1, 0, 1],
                [0, 0, -1, 1],
            ],
            dtype=np.int8,
        )
        groups = np.asarray([0, 1, 0, 1, 0, 1], dtype=np.int32)
        covariance = np.asarray(
            [
                [
                    [9.0, 1.5, 0.7, 0.2],
                    [1.5, 3.0, 0.1, 0.4],
                    [0.7, 0.1, 2.0, -0.8],
                    [0.2, 0.4, -0.8, 7.0],
                ],
                [
                    [4.0, -0.5, 0.3, 0.6],
                    [-0.5, 8.0, 0.2, 0.1],
                    [0.3, 0.2, 6.0, 1.2],
                    [0.6, 0.1, 1.2, 1.5],
                ],
            ],
            dtype=np.float64,
        )
        sample_weights = np.asarray([1.0, 2.0, 3.0, 1.5, 0.5, 4.0])
        seed = 31
        product = vq.fit_product_ternary_vq(
            blocks,
            groups,
            subvector_dim=2,
            k=3,
            distortion_type="activation_full",
            covariance=covariance,
            sample_weights=sample_weights,
            seed=seed,
            max_iterations=5,
            max_train_blocks=0,
        )
        for component, fit in enumerate(product.component_fits):
            start = component * 2
            end = start + 2
            expected = vq.fit_ternary_vq(
                blocks[:, start:end],
                groups,
                3,
                distortion_type="activation_full",
                covariance=covariance[:, start:end, start:end],
                sample_weights=sample_weights,
                seed=seed + component * 1_000_003,
                max_iterations=5,
                max_train_blocks=0,
            )
            np.testing.assert_array_equal(fit.codebook, expected.codebook)
            np.testing.assert_array_equal(fit.indices, expected.indices)
            np.testing.assert_allclose(fit.block_error, expected.block_error)


if __name__ == "__main__":
    unittest.main()
