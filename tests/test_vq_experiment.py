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

import vq_core
import vq_experiment


class VqExperimentTest(unittest.TestCase):
    def test_artifact_round_trip_and_hash_validation(self) -> None:
        matrix = np.array(
            [[1, 0, -1, 1], [-1, 0, 1, -1]],
            dtype=np.int8,
        )
        blocks, layout = vq_core.blockify_rows(matrix, 2)
        flat, groups = vq_core.flatten_blocks(blocks)
        fit = vq_core.fit_ternary_vq(
            flat,
            groups,
            k=3,
            seed=11,
            max_train_blocks=0,
        )
        weight_metadata = {
            "model_checkpoint": "external://model",
            "model_id": "synthetic",
            "layer_index": 0,
            "projection": "q_proj",
            "tensor_key": "layer.0.q_proj.weight",
            "tensor_sha256_16": vq_experiment.matrix_sha256_16(matrix),
            "region_sha256_16": vq_experiment.matrix_sha256_16(matrix),
            "source_shape": [2, 4],
            "region_shape": [2, 4],
            "row_selection": "full_tensor",
            "ternary_rule": "already_ternary",
            "ternary_scale": 1.0,
        }
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "artifact.npz"
            metadata = vq_experiment.save_vq_artifact(
                path,
                fit,
                layout,
                "work/weights.npz",
                weight_metadata,
                calibration_dataset="none_weight_mse",
                calibration_hash="none",
            )
            codebook, indices, errors, loaded = vq_experiment.load_vq_artifact(path)
            np.testing.assert_array_equal(codebook, fit.codebook)
            np.testing.assert_array_equal(
                indices.reshape(-1), fit.indices.reshape(-1)
            )
            np.testing.assert_allclose(errors.reshape(-1), fit.block_error)
            self.assertEqual(loaded["codebook_sha256_16"], metadata["codebook_sha256_16"])
            self.assertEqual(vq_experiment.make_layout(loaded).cols, 4)

    def test_weight_artifact_loader_rejects_nonternary(self) -> None:
        metadata = {
            "region_sha256_16": "irrelevant",
        }
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "weights.npz"
            np.savez_compressed(
                path,
                weights=np.array([[2]], dtype=np.int8),
                row_indices=np.array([0], dtype=np.int32),
                metadata_json=np.asarray(json.dumps(metadata)),
            )
            with self.assertRaises(ValueError):
                vq_experiment.load_weight_artifact(path)


if __name__ == "__main__":
    unittest.main()
