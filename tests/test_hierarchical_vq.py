from __future__ import annotations

import math
import sys
import tempfile
import unittest
from pathlib import Path

import numpy as np


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import hierarchical_vq as hvq
import hierarchical_vq_experiment as hvq_exp
import train_hierarchical_vq as train_hvq
import vq_core


class HierarchicalVqTest(unittest.TestCase):
    def test_sample_weight_changes_single_codeword_fit(self) -> None:
        blocks = np.array([[1], [1], [-1]], dtype=np.int8)
        groups = np.zeros(3, dtype=np.int32)
        unweighted = vq_core.fit_ternary_vq(
            blocks,
            groups,
            1,
            seed=3,
            max_train_blocks=0,
        )
        weighted = vq_core.fit_ternary_vq(
            blocks,
            groups,
            1,
            sample_weights=np.array([1.0, 1.0, 10.0]),
            seed=3,
            max_train_blocks=0,
        )
        self.assertEqual(int(unweighted.codebook[0, 0]), 0)
        self.assertEqual(int(weighted.codebook[0, 0]), -1)

    def test_group_clustering_is_deterministic_and_canonical(self) -> None:
        features = np.array(
            [[0.0, 0.0], [0.1, 0.0], [5.0, 5.0], [5.1, 5.0]]
        )
        first, _ = hvq.cluster_groups(features, 2, seed=7)
        second, _ = hvq.cluster_groups(features, 2, seed=7)
        np.testing.assert_array_equal(first, second)
        self.assertEqual(first.tolist(), [0, 0, 1, 1])

    def _fit(self) -> tuple[np.ndarray, vq_core.BlockLayout, hvq.HierarchicalVQFit]:
        weights = np.array(
            [
                [1, 0, -1, 1, 1, 0, -1, 1],
                [1, 0, -1, 1, 0, 1, 0, -1],
                [-1, 0, 1, -1, 1, 0, -1, 1],
                [0, 1, 0, -1, 0, 1, 0, -1],
            ],
            dtype=np.int8,
        )
        blocks, layout = vq_core.blockify_rows(weights, 4)
        covariance_diag = np.array(
            [[4.0, 2.0, 1.0, 1.0], [1.0, 1.0, 3.0, 2.0]]
        )
        fit = hvq.fit_hierarchical_ternary_vq(
            blocks,
            global_k=2,
            local_k=2,
            cluster_count=2,
            distortion_type="activation_diag",
            covariance_diag=covariance_diag,
            row_importance=np.array([4.0, 1.0, 2.0, 1.0]),
            seed=11,
            max_train_blocks=0,
        )
        return blocks, layout, fit

    def test_hierarchy_shapes_and_reconstruction(self) -> None:
        blocks, _, fit = self._fit()
        reconstructed = hvq.reconstruct_hierarchical_blocks(fit)
        self.assertEqual(reconstructed.shape, blocks.shape)
        self.assertEqual(fit.group_clusters.shape, (blocks.shape[1],))
        self.assertTrue(
            np.isin(fit.source_kind, [hvq.ROUTE_GLOBAL, hvq.ROUTE_LOCAL]).all()
        )
        self.assertTrue(math.isfinite(fit.objective))

    def test_zero_hamming_head_plus_fallback_is_bit_exact(self) -> None:
        blocks, layout, fit = self._fit()
        plan = hvq.build_hardwired_hybrid_plan(
            blocks,
            fit,
            head_limit=2,
            max_hamming_fraction=0.0,
            valid_dims=layout.valid_dims,
            covariance_diag=np.array(
                [[4.0, 2.0, 1.0, 1.0], [1.0, 1.0, 3.0, 2.0]]
            ),
        )
        reconstructed = hvq.reconstruct_hybrid_blocks(blocks, plan)
        np.testing.assert_array_equal(reconstructed, blocks)
        self.assertTrue(np.any(plan.route_kind == hvq.ROUTE_FALLBACK))
        self.assertTrue(
            np.all(plan.fallback_blocks[plan.route_kind != hvq.ROUTE_FALLBACK] == 0)
        )

    def test_rate_and_gate_proxy_report_explicit_boundaries(self) -> None:
        blocks, layout, fit = self._fit()
        plan = hvq.build_hardwired_hybrid_plan(
            blocks,
            fit,
            head_limit=3,
            max_hamming_fraction=0.25,
            valid_dims=layout.valid_dims,
            covariance_diag=np.array(
                [[4.0, 2.0, 1.0, 1.0], [1.0, 1.0, 3.0, 2.0]]
            ),
        )
        rates = hvq.hybrid_rate_accounting(plan, layout)
        proxy = hvq.hybrid_gate_proxy(
            blocks,
            plan,
            valid_dims=layout.valid_dims,
        )
        self.assertEqual(rates["runtime_weight_memory_bits"], 0.0)
        self.assertGreater(rates["description_bpw"], 0.0)
        self.assertAlmostEqual(
            rates["hardwired_fraction"] + rates["fallback_fraction"],
            1.0,
        )
        self.assertEqual(proxy["is_synthesis_ppa"], 0.0)
        self.assertGreaterEqual(proxy["direct_nonzero_terms"], 1.0)

    def test_invalid_sample_weights_are_rejected(self) -> None:
        blocks = np.array([[1], [-1]], dtype=np.int8)
        groups = np.zeros(2, dtype=np.int32)
        with self.assertRaises(ValueError):
            vq_core.fit_ternary_vq(
                blocks,
                groups,
                1,
                sample_weights=np.array([1.0, -1.0]),
            )

    def test_zero_weight_only_cluster_preserves_its_codeword(self) -> None:
        blocks = np.array([[1], [-1]], dtype=np.int8)
        groups = np.zeros(2, dtype=np.int32)
        fit = vq_core.fit_ternary_vq(
            blocks,
            groups,
            2,
            sample_weights=np.array([1.0, 0.0]),
            seed=3,
            max_train_blocks=0,
        )
        self.assertEqual(fit.codebook.shape, (2, 1))
        self.assertTrue(np.isfinite(fit.block_error).all())

    def test_hybrid_artifact_round_trip_preserves_routes(self) -> None:
        blocks, layout, fit = self._fit()
        plan = hvq.build_hardwired_hybrid_plan(
            blocks,
            fit,
            head_limit=3,
            max_hamming_fraction=0.0,
            valid_dims=layout.valid_dims,
            covariance_diag=np.array(
                [[4.0, 2.0, 1.0, 1.0], [1.0, 1.0, 3.0, 2.0]]
            ),
        )
        metadata = {
            "model_checkpoint": "external://models/test",
            "model_id": "test",
            "layer_index": 0,
            "projection": "q_proj",
            "tensor_key": "layer.0.q_proj.weight",
            "tensor_sha256_16": "0" * 16,
            "region_sha256_16": "1" * 16,
            "region_shape": [layout.rows, layout.cols],
            "row_selection": "full_tensor",
            "ternary_rule": "test",
            "ternary_scale": 1.0,
        }
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "artifact.npz"
            hvq_exp.save_hybrid_artifact(
                path,
                fit,
                plan,
                layout,
                weight_artifact="work/test_weight.npz",
                weight_metadata=metadata,
                task_signal_artifact="work/test_signal.npz",
                task_signal_type="unit_test",
                calibration_dataset="synthetic",
                calibration_hash="2" * 16,
                head_limit=3,
            )
            loaded, loaded_metadata = hvq_exp.load_hybrid_artifact(
                path,
                original_blocks=blocks,
            )
        np.testing.assert_array_equal(loaded.route_kind, plan.route_kind)
        np.testing.assert_array_equal(loaded.route_index, plan.route_index)
        np.testing.assert_array_equal(
            hvq.reconstruct_hybrid_blocks(blocks, loaded),
            blocks,
        )
        self.assertEqual(loaded_metadata["task_signal_type"], "unit_test")

    def test_task_importance_follows_weight_row_selection(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            signal_dir = Path(directory)
            metadata = {
                "signal_type": "lm_loss_gradient_fisher_diag",
                "dataset": "synthetic",
            }
            np.savez_compressed(
                signal_dir / "layer0_q_proj_task_signals.npz",
                activations=np.ones((4, 3), dtype=np.float16),
                row_importance=np.arange(1, 9, dtype=np.float64),
                metadata_json=np.asarray(
                    __import__("json").dumps(metadata)
                ),
            )
            _, importance, signal_type, _, _ = train_hvq.load_calibration(
                task_signal_dir=signal_dir,
                activation_dir=None,
                layer_index=0,
                projection="q_proj",
                expected_rows=3,
                expected_cols=3,
                row_indices=np.array([6, 2, 4], dtype=np.int32),
            )
        np.testing.assert_array_equal(importance, np.array([7.0, 3.0, 5.0]))
        self.assertEqual(signal_type, "lm_loss_gradient_fisher_diag")

    def test_uniform_importance_keeps_task_signal_activations_matched(self) -> None:
        importance, signal_type = train_hvq.apply_row_importance_mode(
            np.array([1.0, 4.0, 2.0]),
            "lm_loss_gradient_fisher_diag",
            "uniform",
        )
        np.testing.assert_array_equal(importance, np.ones(3))
        self.assertEqual(signal_type, "activation_only_matched")


if __name__ == "__main__":
    unittest.main()
