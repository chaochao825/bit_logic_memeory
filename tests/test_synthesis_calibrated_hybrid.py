from __future__ import annotations

import sys
import unittest
from pathlib import Path

import numpy as np


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import synthesis_calibrated_hybrid as sch


class SynthesisCalibratedHybridTest(unittest.TestCase):
    def _base(self) -> sch.HybridBase:
        fallback = np.zeros((2, 2, 2), dtype=np.int8)
        fallback[0, 1] = np.array([0, -1], dtype=np.int8)
        return sch.HybridBase(
            rows=2,
            cols=4,
            vector_dim=2,
            valid_dims=np.array([2, 2], dtype=np.int32),
            global_heads=np.array([[1, 0]], dtype=np.int8),
            local_heads=(np.array([[-1, 1]], dtype=np.int8),),
            group_clusters=np.array([0, 0], dtype=np.int32),
            route_kind=np.array([[1, 0], [2, 1]], dtype=np.int8),
            route_index=np.zeros((2, 2), dtype=np.int32),
            fallback_blocks=fallback,
        )

    def test_base_reconstruction_and_eligible_order(self) -> None:
        base = self._base()
        expected = np.array(
            [[1, 0, 0, -1], [-1, 1, 1, 0]], dtype=np.int8
        )
        np.testing.assert_array_equal(base.reconstruct_matrix(), expected)
        np.testing.assert_array_equal(
            base.eligible_flat_indices(), np.array([0, 1, 4, 5, 6, 7])
        )

    def test_sensitive_selection_uses_calibration_statistics(self) -> None:
        residual = np.array(
            [[-1, 1, 0], [1, 0, 0]], dtype=np.int8
        )
        calibration = np.array(
            [[1.0, 2.0, 0.0], [1.0, 2.0, 0.0]], dtype=np.float64
        )
        selected = sch.select_sensitive_residual(
            residual,
            row_importance=np.array([1.0, 20.0]),
            calibration_activations=calibration,
            max_count=2,
        )
        self.assertEqual(selected.flat_positions.tolist(), [3, 1])
        self.assertEqual(selected.values.tolist(), [1, 1])

    def test_sensitive_selection_has_deterministic_ties(self) -> None:
        residual = np.array([[1, -1, 1]], dtype=np.int8)
        selected = sch.select_sensitive_residual(
            residual,
            row_importance=np.ones(1),
            calibration_activations=np.ones((2, 3)),
            max_count=2,
        )
        self.assertEqual(selected.flat_positions.tolist(), [0, 1])

    def test_rice_residual_round_trip(self) -> None:
        ordinals = np.array([0, 1, 9, 35, 36, 101], dtype=np.int64)
        values = np.array([-2, -1, 1, 2, -1, 1], dtype=np.int8)
        payload, bit_length, rice_k = sch.encode_sparse_residual(
            ordinals, values, eligible_count=128
        )
        decoded_ordinals, decoded_values = sch.decode_sparse_residual(
            payload,
            bit_length=bit_length,
            rice_k=rice_k,
            count=len(ordinals),
            eligible_count=128,
        )
        np.testing.assert_array_equal(decoded_ordinals, ordinals)
        np.testing.assert_array_equal(decoded_values, values)

    def test_codec_exact_round_trip_and_complete_rate(self) -> None:
        base = self._base()
        source = base.reconstruct_matrix()
        source[0, 0] = 0
        source[1, 1] = 0
        source[1, 2] = -1
        residual = source.astype(np.int16) - base.reconstruct_matrix().astype(
            np.int16
        )
        selected = sch.sparse_residual_from_matrix(residual.astype(np.int8))
        encoded = sch.encode_hybrid_stream(
            base,
            selected,
            source_sha256=sch.matrix_sha256(source),
            selection_policy="unit_test_all_errors",
        )
        reconstructed, metadata, breakdown = sch.decode_hybrid_stream(encoded)
        np.testing.assert_array_equal(reconstructed, source)
        self.assertTrue(metadata["exact_source_reconstruction"])
        self.assertEqual(breakdown["total_file_bits"], len(encoded) * 8)
        self.assertAlmostEqual(
            breakdown["total_bpw"], len(encoded) * 8 / source.size
        )
        self.assertGreater(breakdown["metadata_bits"], 0)
        self.assertGreater(breakdown["padding_bits"], -1)

    def test_codec_partial_residual_is_explicitly_approximate(self) -> None:
        base = self._base()
        source = base.reconstruct_matrix()
        source[0, 0] = 0
        residual = source.astype(np.int16) - base.reconstruct_matrix().astype(
            np.int16
        )
        selected = sch.select_sensitive_residual(
            residual.astype(np.int8),
            row_importance=np.ones(2),
            calibration_activations=np.ones((2, 4)),
            max_count=0,
        )
        encoded = sch.encode_hybrid_stream(
            base,
            selected,
            source_sha256=sch.matrix_sha256(source),
            selection_policy="unit_test_none",
        )
        reconstructed, metadata, _ = sch.decode_hybrid_stream(encoded)
        np.testing.assert_array_equal(reconstructed, base.reconstruct_matrix())
        self.assertFalse(metadata["exact_source_reconstruction"])

    def test_direct_ternary_codec_is_complete_and_exact(self) -> None:
        weights = np.array(
            [[-1, 0, 1, 0, 0], [1, 1, 0, -1, 0]], dtype=np.int8
        )
        encoded = sch.encode_direct_ternary_stream(weights)
        reconstructed, metadata, breakdown = sch.decode_direct_ternary_stream(
            encoded
        )
        np.testing.assert_array_equal(reconstructed, weights)
        self.assertEqual(metadata["source_sha256"], sch.matrix_sha256(weights))
        self.assertEqual(breakdown["total_file_bits"], len(encoded) * 8)
        self.assertGreater(breakdown["packed_ternary_bits"], 0)

    def test_direct_ternary_codec_detects_corruption(self) -> None:
        encoded = bytearray(
            sch.encode_direct_ternary_stream(
                np.array([[1, 0, -1, 0, 1]], dtype=np.int8)
            )
        )
        encoded[-1] ^= 1
        with self.assertRaises(ValueError):
            sch.decode_direct_ternary_stream(bytes(encoded))

    def test_corrupt_stream_fails_checksum(self) -> None:
        base = self._base()
        encoded = bytearray(
            sch.encode_hybrid_stream(
                base,
                sch.SparseResidual.empty(base.rows, base.cols),
                source_sha256=sch.matrix_sha256(base.reconstruct_matrix()),
                selection_policy="unit_test",
            )
        )
        encoded[-1] ^= 1
        with self.assertRaises(ValueError):
            sch.decode_hybrid_stream(bytes(encoded))

    def test_output_nmse_is_zero_only_for_equal_outputs(self) -> None:
        weights = np.array([[1, 0], [0, -1]], dtype=np.int8)
        activations = np.array([[2.0, 3.0], [-1.0, 4.0]])
        self.assertEqual(sch.output_nmse(weights, weights, activations), 0.0)
        approximate = weights.copy()
        approximate[0, 0] = 0
        self.assertGreater(sch.output_nmse(weights, approximate, activations), 0.0)

    def test_weighted_low_rank_returns_costed_finite_correction(self) -> None:
        residual = np.array(
            [[1.0, 0.0, -1.0], [0.0, 1.0, 0.0]], dtype=np.float64
        )
        result = sch.weighted_low_rank_correction(
            residual,
            row_importance=np.array([2.0, 1.0]),
            activation_second_moment=np.array([1.0, 4.0, 1.0]),
            rank=1,
            factor_bits=8,
        )
        self.assertEqual(result.correction.shape, residual.shape)
        self.assertTrue(np.isfinite(result.correction).all())
        self.assertEqual(result.payload_bits, (2 + 3) * 8 + 64)

    def test_weighted_low_rank_sweep_matches_single_rank_results(self) -> None:
        residual = np.array(
            [[1.0, 0.0, -1.0], [0.0, 1.0, 1.0]], dtype=np.float64
        )
        kwargs = {
            "row_importance": np.array([2.0, 1.0]),
            "activation_second_moment": np.array([1.0, 3.0, 2.0]),
            "factor_bits": 8,
        }
        swept = sch.weighted_low_rank_corrections(
            residual, ranks=[1, 2], **kwargs
        )
        singles = [
            sch.weighted_low_rank_correction(residual, rank=rank, **kwargs)
            for rank in (1, 2)
        ]
        self.assertEqual([result.rank for result in swept], [1, 2])
        for current, expected in zip(swept, singles):
            np.testing.assert_allclose(current.correction, expected.correction)
            self.assertEqual(current.payload_bits, expected.payload_bits)

    def test_joint_gate_requires_same_candidate_to_pass_every_constraint(self) -> None:
        self.assertTrue(
            sch.passes_joint_gate(
                total_bpw=1.55,
                output_nmse_value=9e-4,
                area_ratio=0.99,
                delay_ratio=1.0,
            )
        )
        self.assertFalse(
            sch.passes_joint_gate(
                total_bpw=1.55,
                output_nmse_value=9e-4,
                area_ratio=1.01,
                delay_ratio=1.0,
            )
        )

    def test_strict_signal_validation_rejects_legacy_importance(self) -> None:
        with self.assertRaisesRegex(ValueError, "calibration_only"):
            sch.validate_calibration_only_signal(
                {"signal_type": "lm_loss_gradient_fisher_diag"},
                calibration_samples=256,
            )

    def test_three_way_sample_split(self) -> None:
        values = np.arange(512 * 2).reshape(512, 2)
        calibration, selection, heldout = sch.split_activation_samples(
            values, calibration_samples=256, selection_samples=128
        )
        self.assertEqual(calibration.shape, (256, 2))
        self.assertEqual(selection.shape, (128, 2))
        self.assertEqual(heldout.shape, (128, 2))


if __name__ == "__main__":
    unittest.main()
