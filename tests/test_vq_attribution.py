from __future__ import annotations

import math
import sys
import unittest
from pathlib import Path

import numpy as np


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import vq_attribution as attribution
import vq_core


class VqAttributionTest(unittest.TestCase):
    def setUp(self) -> None:
        self.weights = np.asarray(
            [
                [-1, 0, 1, -1, 0, 1, 1, 0],
                [1, 1, 0, -1, -1, 0, 1, 0],
                [0, -1, 0, 1, 0, -1, 1, 1],
            ],
            dtype=np.int8,
        )

    def test_source_controls_preserve_declared_invariants(self) -> None:
        for kind in attribution.SOURCE_KINDS:
            candidate = attribution.generate_source(self.weights, kind, seed=19)
            audit = attribution.audit_source(
                self.weights,
                candidate,
                kind=kind,
                seed=19,
            )
            self.assertTrue(audit["invariant_pass"], kind)
            self.assertTrue(audit["global_histogram_exact"], kind)
        sign_shuffle = attribution.generate_source(
            self.weights, "zero_mask_sign_shuffle", seed=23
        )
        np.testing.assert_array_equal(sign_shuffle == 0, self.weights == 0)

    def test_real_source_audit_requires_exact_identity(self) -> None:
        changed = self.weights.copy()
        changed[0] = np.roll(changed[0], 1)
        audit = attribution.audit_source(
            self.weights,
            changed,
            kind="real",
            seed=19,
        )
        self.assertFalse(audit["identity_exact"])
        self.assertFalse(audit["invariant_pass"])

    def test_scalar_stream_approximate_and_exact_round_trip(self) -> None:
        name, representation = next(
            (name, rep)
            for name, rep in attribution.scalar_representations(self.weights)
            if name == "scalar_map_+0_+0_+0"
        )
        self.assertEqual(name, "scalar_map_+0_+0_+0")
        approximate, approx_rates = attribution.encode_representation_stream(
            representation,
            self.weights,
            exact_residual=False,
        )
        decoded, metadata = attribution.decode_representation_stream(approximate)
        np.testing.assert_array_equal(decoded, np.zeros_like(self.weights))
        self.assertFalse(metadata["exact_source_reconstruction"])
        self.assertGreater(approx_rates["stream_bpw"], 0.0)

        exact, exact_rates = attribution.encode_representation_stream(
            representation,
            self.weights,
            exact_residual=True,
        )
        decoded, metadata = attribution.decode_representation_stream(exact)
        np.testing.assert_array_equal(decoded, self.weights)
        self.assertTrue(metadata["exact_source_reconstruction"])
        self.assertGreater(exact_rates["residual_count"], 0.0)
        expected_stream_bits = (
            exact_rates["header_bits"]
            + exact_rates["codebook_bits"]
            + math.ceil(exact_rates["fixed_index_bits"] / 8.0) * 8.0
            + exact_rates["residual_storage_bits"]
        )
        self.assertEqual(exact_rates["stream_bits"], expected_stream_bits)

    def test_direct_stream_round_trip(self) -> None:
        stream, rates = attribution.encode_direct_stream(self.weights)
        decoded, metadata = attribution.decode_representation_stream(stream)
        np.testing.assert_array_equal(decoded, self.weights)
        self.assertTrue(metadata["exact_source_reconstruction"])
        self.assertGreater(rates["stream_bpw"], 0.0)

    def test_task_aware_product_vq_round_trip(self) -> None:
        blocks, layout = vq_core.blockify_rows(self.weights, 4)
        flat, groups = vq_core.flatten_blocks(blocks)
        covariance = np.repeat(np.eye(4)[None, :, :], layout.group_count, axis=0)
        row_weights = np.repeat(np.asarray([1.0, 2.0, 3.0]), layout.group_count)
        fit = vq_core.fit_product_ternary_vq(
            flat,
            groups,
            subvector_dim=2,
            k=3,
            distortion_type="activation_full",
            covariance=covariance,
            sample_weights=row_weights,
            seed=5,
            max_iterations=4,
            max_train_blocks=0,
        )
        self.assertEqual(fit.distortion_type, "activation_full")
        representation = attribution.representation_from_product_fit(
            fit,
            layout,
            method="task_pq",
        )
        stream, _ = attribution.encode_representation_stream(
            representation,
            self.weights,
            exact_residual=True,
        )
        decoded, _ = attribution.decode_representation_stream(stream)
        np.testing.assert_array_equal(decoded, self.weights)

    def test_uniform_ternary_rate_formula_matches_blahut_arimoto(self) -> None:
        probabilities = np.full(3, 1.0 / 3.0)
        hamming = np.ones((3, 3), dtype=np.float64) - np.eye(3)
        curve = attribution.blahut_arimoto_curve(
            probabilities,
            hamming,
            betas=[3.0],
        )
        point = min(curve, key=lambda row: abs(row["beta"] - 3.0))
        expected = attribution.uniform_ternary_hamming_rate(point["distortion"])
        self.assertAlmostEqual(point["rate_bpw"], expected, places=8)
        self.assertAlmostEqual(
            attribution.uniform_ternary_hamming_rate(0.0),
            math.log2(3.0),
        )


if __name__ == "__main__":
    unittest.main()
