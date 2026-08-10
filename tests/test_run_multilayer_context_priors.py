from __future__ import annotations

import csv
import json
import sys
import tempfile
import unittest
from pathlib import Path

import numpy as np


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import context_index_priors
import run_multilayer_context_priors as runner


class RunMultilayerContextPriorsTests(unittest.TestCase):
    def test_crop_runner_emits_complete_auditable_result(self) -> None:
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary)
            source_dir = root / "weights"
            source_dir.mkdir()
            for layer in (0, 1):
                for projection_index, projection in enumerate(("q_proj", "up_proj")):
                    rng = np.random.default_rng(100 + layer * 10 + projection_index)
                    weights = rng.integers(-1, 2, size=(32, 64), dtype=np.int8)
                    np.savez_compressed(
                        source_dir / f"layer{layer}_{projection}_rows32_test.npz",
                        weights=weights,
                        metadata_json=json.dumps(
                            {"fallback_used": False, "layer_index": layer}
                        ),
                    )
            protocol = {
                "protocol_version": 1,
                "representation_contract": {
                    "vector_dim": 16,
                    "subvector_dim": 4,
                    "requested_k": 4,
                    "distortion": "mse",
                    "entropy_lambda": 0.0,
                    "seed": 11,
                    "max_iterations": 4,
                    "max_train_blocks": 0,
                    "chunk_size": 128,
                },
                "context_candidates": {
                    "global": {},
                    "row_histogram": {"classes": 2},
                    "component_ar1": {},
                    "local_group_ar1": {},
                    "decision_tree": {"max_leaves": 2, "min_leaf_rows": 2},
                    "learned_hyperprior": {"classes": 2, "seed": 13},
                },
                "row_split": {"fit_fraction": 0.5, "seed": 17},
                "crop_stage": {
                    "source_glob": "weights/layer{layer}_{projection}_rows32_*.npz",
                    "development_layers": [0],
                    "confirmation_layers": [1],
                    "projections": ["q_proj", "up_proj"],
                },
                "permutation_contract": {
                    "candidate_methods": [
                        "row_histogram",
                        "decision_tree",
                        "learned_hyperprior",
                    ],
                    "seed_base": 1000,
                    "count": 3,
                },
                "crop_gate": {
                    "minimum_confirmation_aggregate_physical_gain_bpw": -10.0,
                    "minimum_positive_confirmation_endpoint_fraction": 0.0,
                    "require_positive_attention_aggregate": False,
                    "require_positive_ffn_aggregate": False,
                    "require_positive_each_confirmation_layer_aggregate": False,
                    "require_positive_confirmation_heldout_net_gain": False,
                    "require_familywise_permutation_p_at_most": 1.0,
                },
            }
            protocol_path = root / "protocol.json"
            protocol_path.write_text(json.dumps(protocol), encoding="utf-8")
            output = root / "output"
            self.assertEqual(
                runner.main(
                    [
                        "--repo-root",
                        str(root),
                        "--protocol",
                        str(protocol_path),
                        "--output-dir",
                        str(output),
                    ]
                ),
                0,
            )
            with (output / "context_prior_results.csv").open(
                newline="", encoding="utf-8"
            ) as handle:
                rows = list(csv.DictReader(handle))
            self.assertEqual(len(rows), 2 * 2 * 6)
            self.assertTrue(all(row["complete_stream_roundtrip"] == "True" for row in rows))
            with (output / "permutation_maxT.csv").open(
                newline="", encoding="utf-8"
            ) as handle:
                permutations = list(csv.DictReader(handle))
            self.assertEqual(len(permutations), 3)
            gate = json.loads((output / "crop_gate.json").read_text(encoding="utf-8"))
            self.assertEqual(gate["permutation_count"], 3)
            self.assertTrue(gate["combined_gate_pass"])
            self.assertEqual(
                gate["permutation_scheme"],
                "shared row permutation across candidates per endpoint",
            )
            streams = list((output / "streams").rglob("*.ctxpq"))
            self.assertEqual(len(streams), 2 * 2 * 6)
            for stream in streams:
                _, metadata, _, _ = context_index_priors.decode_context_pq_stream(
                    stream.read_bytes()
                )
                self.assertTrue(metadata["stream_checksum_verified"])
                self.assertTrue(metadata["reconstruction_checksum_verified"])
            self.assertTrue((output / "artifact_manifest.json").is_file())

    def test_split_row_permutation_is_shared_across_candidate_labels(self) -> None:
        fit_rows = np.asarray([0, 2, 4, 6], dtype=np.int64)
        heldout_rows = np.asarray([1, 3, 5, 7], dtype=np.int64)
        order = runner._split_row_permutation(8, fit_rows, heldout_rows, 123)
        first = np.arange(8, dtype=np.int32)
        second = first + 100
        np.testing.assert_array_equal(second[order] - first[order], 100)
        self.assertEqual(set(order[fit_rows]), set(fit_rows))
        self.assertEqual(set(order[heldout_rows]), set(heldout_rows))


if __name__ == "__main__":
    unittest.main()
