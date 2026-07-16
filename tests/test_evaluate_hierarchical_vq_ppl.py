from __future__ import annotations

import json
import sys
import tempfile
import unittest
from pathlib import Path

import numpy as np


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import evaluate_hierarchical_vq_ppl as evaluate
import hierarchical_vq as hvq
import hierarchical_vq_experiment as hvq_exp
import vq_core
import vq_experiment


class EvaluateHierarchicalVqPplTest(unittest.TestCase):
    def test_full_tensor_artifact_reconstructs_with_exact_fallback(self) -> None:
        matrix = np.array(
            [[1, 0, -1, 1], [-1, 1, 0, 0]], dtype=np.int8
        )
        blocks, layout = vq_core.blockify_rows(matrix, 2)
        fit = hvq.fit_hierarchical_ternary_vq(
            blocks,
            global_k=2,
            local_k=1,
            cluster_count=1,
            distortion_type="mse",
            row_importance=np.ones(matrix.shape[0]),
            seed=7,
            max_iterations=4,
        )
        plan = hvq.build_hardwired_hybrid_plan(
            blocks,
            fit,
            head_limit=1,
            max_hamming_fraction=0.0,
            valid_dims=layout.valid_dims,
        )
        tensor_hash = vq_experiment.matrix_sha256_16(matrix)
        metadata = {
            "model_checkpoint": "external://models/test",
            "model_id": "test",
            "layer_index": 0,
            "projection": "q_proj",
            "tensor_key": "layer.0.q_proj.weight",
            "tensor_sha256_16": tensor_hash,
            "region_sha256_16": tensor_hash,
            "region_shape": list(matrix.shape),
            "row_selection": "full_tensor",
            "ternary_rule": "test",
            "ternary_scale": 1.0,
        }
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            weight_path = root / "work" / "weight.npz"
            weight_path.parent.mkdir(parents=True)
            np.savez_compressed(
                weight_path,
                weights=matrix,
                row_indices=np.arange(matrix.shape[0], dtype=np.int32),
                metadata_json=np.asarray(json.dumps(metadata)),
            )
            artifact_path = root / "work" / "hybrid.npz"
            hvq_exp.save_hybrid_artifact(
                artifact_path,
                fit,
                plan,
                layout,
                weight_artifact="work/weight.npz",
                weight_metadata=metadata,
                task_signal_artifact="work/signal.npz",
                task_signal_type="unit_test",
                calibration_dataset="synthetic",
                calibration_hash="1" * 16,
                head_limit=1,
            )
            reconstructed, loaded, rates = evaluate.reconstruct_matrix(
                artifact_path, root
            )
        np.testing.assert_array_equal(reconstructed, matrix)
        self.assertEqual(loaded["row_selection"], "full_tensor")
        self.assertAlmostEqual(
            rates["hardwired_fraction"] + rates["fallback_fraction"],
            1.0,
        )


if __name__ == "__main__":
    unittest.main()
