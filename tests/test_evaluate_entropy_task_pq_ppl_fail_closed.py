from __future__ import annotations

import hashlib
import json
import sys
import tempfile
import unittest
from pathlib import Path

import numpy as np


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import evaluate_entropy_task_pq_ppl as evaluate


def _sha256(payload: bytes) -> str:
    return hashlib.sha256(payload).hexdigest()


def _valid_config() -> dict[str, object]:
    model_files = [
        {"path": "model.bin", "size": 3, "sha256": _sha256(b"abc")}
    ]
    candidate = {
        "candidate_id": "candidate",
        "requested_k": 2,
        "lambda_ratio": 0.0,
        "correction_count": 0,
        "rows": 2,
        "cols": 4,
        "weight_count": 8,
        "selection_status": "SELECTED_ON_SELECTION_SPLIT",
        "selection_kind": "rate_target",
        "selection_target": 1.2,
        "candidate_results_sha256": "1" * 64,
        "selected_results_sha256": "2" * 64,
        "source_sha256": "4" * 64,
        "reconstruction_sha256": "5" * 64,
        "stream_sha256": "6" * 64,
        "total_bits": 80,
        "total_bytes": 10,
        "total_bpw": 10.0,
    }
    return {
        "protocol_version": 2,
        "selection_policy": "frozen_before_full_model_evaluation",
        "layer_index": 0,
        "model": {
            "checkpoint_name": "frozen-model",
            "dtype": "float32",
            "manifest_sha256": evaluate._checkpoint_manifest_sha256(
                model_files
            ),
            "files": model_files,
        },
        "candidates": {"q_proj": candidate},
        "evaluation": {
            "datasets": {
                "frozen": {
                    "file_sha256": "7" * 64,
                    "sequence_sha256": "8" * 64,
                }
            },
            "eval_sequences": 8,
            "sequence_length": 2048,
            "scenarios": [
                {
                    "name": "q_only",
                    "projections": ["q_proj"],
                    "max_relative_ppl_increase_pct": 1.0,
                }
            ],
        },
    }


class _FakeTensor:
    def __init__(self, values: list[int]) -> None:
        self.values = list(values)

    @property
    def data(self) -> "_FakeTensor":
        return self

    def detach(self) -> "_FakeTensor":
        return self

    def clone(self) -> "_FakeTensor":
        return _FakeTensor(self.values)

    def copy_(self, other: "_FakeTensor") -> None:
        self.values = list(other.values)


class _FakeModule:
    def __init__(self, values: list[int]) -> None:
        self.weight = _FakeTensor(values)


class EvaluateEntropyTaskPqFailClosedTests(unittest.TestCase):
    def test_checkpoint_manifest_verifies_name_size_and_sha(self) -> None:
        with tempfile.TemporaryDirectory() as temporary:
            model_dir = Path(temporary) / "frozen-model"
            model_dir.mkdir()
            model_file = model_dir / "model.bin"
            model_file.write_bytes(b"abc")
            files = [
                {
                    "path": "model.bin",
                    "size": 3,
                    "sha256": _sha256(b"abc"),
                }
            ]
            spec = {
                "checkpoint_name": "frozen-model",
                "manifest_sha256": evaluate._checkpoint_manifest_sha256(files),
                "files": files,
            }
            self.assertEqual(
                evaluate.verify_checkpoint_manifest(model_dir, spec),
                spec["manifest_sha256"],
            )

            model_file.write_bytes(b"abd")
            with self.assertRaisesRegex(ValueError, "SHA-256"):
                evaluate.verify_checkpoint_manifest(model_dir, spec)

            model_file.write_bytes(b"abcx")
            with self.assertRaisesRegex(ValueError, "size"):
                evaluate.verify_checkpoint_manifest(model_dir, spec)

            model_file.write_bytes(b"abc")
            with self.assertRaisesRegex(ValueError, "name mismatch"):
                evaluate.verify_checkpoint_manifest(
                    model_dir, {**spec, "checkpoint_name": "other-model"}
                )

    def test_config_requires_complete_frozen_identity(self) -> None:
        with tempfile.TemporaryDirectory() as temporary:
            path = Path(temporary) / "config.json"
            config = _valid_config()
            path.write_text(json.dumps(config), encoding="utf-8")
            loaded = evaluate._load_config(path)
            self.assertEqual(loaded["protocol_version"], 2)

            del config["candidates"]["q_proj"]["stream_sha256"]
            path.write_text(json.dumps(config), encoding="utf-8")
            with self.assertRaisesRegex(ValueError, "missing"):
                evaluate._load_config(path)

    def test_cli_assertions_reject_frozen_evaluation_drift(self) -> None:
        self.assertEqual(
            evaluate._frozen_int_override(None, 8, "eval_sequences"), 8
        )
        self.assertEqual(
            evaluate._frozen_int_override(8, 8, "eval_sequences"), 8
        )
        with self.assertRaisesRegex(ValueError, "differs from frozen"):
            evaluate._frozen_int_override(7, 8, "eval_sequences")
        self.assertEqual(
            evaluate._frozen_text_override(None, "float32", "model_dtype"),
            "float32",
        )
        with self.assertRaisesRegex(ValueError, "differs from frozen"):
            evaluate._frozen_text_override(
                "bfloat16", "float32", "model_dtype"
            )
        with self.assertRaisesRegex(ValueError, "dataset names"):
            evaluate._dataset_paths(
                [("different", "dataset.arrow")], {"frozen": {}}
            )

    def test_dataset_file_and_sequence_hashes_are_frozen(self) -> None:
        with tempfile.TemporaryDirectory() as temporary:
            path = Path(temporary) / "dataset.arrow"
            path.write_bytes(b"dataset")
            sequences = [np.asarray([1, 2, 3], dtype=np.int64)]
            spec = {
                "path_basename": path.name,
                "file_sha256": _sha256(b"dataset"),
                "sequence_sha256": evaluate._sequence_digest(sequences),
            }
            evaluate._verify_dataset_file("frozen", path, spec)
            evaluate._verify_dataset_sequences("frozen", sequences, spec)

            path.write_bytes(b"changed")
            with self.assertRaisesRegex(ValueError, "file SHA-256"):
                evaluate._verify_dataset_file("frozen", path, spec)
            with self.assertRaisesRegex(ValueError, "sequence SHA-256"):
                evaluate._verify_dataset_sequences(
                    "frozen",
                    [np.asarray([1, 2, 4], dtype=np.int64)],
                    spec,
                )

    def test_model_source_and_patched_trit_mismatches_fail(self) -> None:
        expected = np.asarray([[1, 0, -1]], dtype=np.int8)
        evaluate._verify_model_source(
            expected,
            expected,
            observed_scale=0.125,
            expected_scale=0.125,
            projection="q_proj",
        )
        with self.assertRaisesRegex(ValueError, "source"):
            evaluate._verify_model_source(
                -expected,
                expected,
                observed_scale=0.125,
                expected_scale=0.125,
                projection="q_proj",
            )
        with self.assertRaisesRegex(ValueError, "scale"):
            evaluate._verify_model_source(
                expected,
                expected,
                observed_scale=0.25,
                expected_scale=0.125,
                projection="q_proj",
            )
        with self.assertRaisesRegex(ValueError, "patched"):
            evaluate._require_ternary_match(
                -expected, expected, context="patched model for q_proj"
            )

    def test_scenario_weights_restore_on_success_and_exception(self) -> None:
        modules = {"q_proj": _FakeModule([1, 2, 3])}
        with evaluate._restoring_module_weights(modules, ("q_proj",)):
            modules["q_proj"].weight.data.copy_(_FakeTensor([9, 9, 9]))
        self.assertEqual(modules["q_proj"].weight.values, [1, 2, 3])

        with self.assertRaisesRegex(RuntimeError, "forced"):
            with evaluate._restoring_module_weights(modules, ("q_proj",)):
                modules["q_proj"].weight.data.copy_(_FakeTensor([8, 8, 8]))
                raise RuntimeError("forced")
        self.assertEqual(modules["q_proj"].weight.values, [1, 2, 3])


if __name__ == "__main__":
    unittest.main()
