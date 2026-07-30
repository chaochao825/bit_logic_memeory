from __future__ import annotations

import csv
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

import entropy_task_pq
import evaluate_entropy_task_pq_ppl as evaluate
import vq_attribution
import vq_core
import vq_experiment


class EvaluateEntropyTaskPqPplTests(unittest.TestCase):
    def test_parameter_embedding_preserves_trits_and_scale(self) -> None:
        ternary = np.asarray(
            [[-1, 0, 1, 1], [0, -1, 0, 1]], dtype=np.int8
        )
        values = evaluate.parameter_values_for_ternary(ternary, 0.125)
        observed, scale = evaluate.ternarize_parameter_values(values)
        np.testing.assert_array_equal(observed, ternary)
        self.assertAlmostEqual(scale, 0.125)

    def test_load_candidate_requires_and_verifies_full_projection(self) -> None:
        source = np.asarray(
            [[1, 0, -1, 1], [-1, 1, 0, 0]], dtype=np.int8
        )
        layout = vq_core.BlockLayout(
            rows=2,
            cols=4,
            vector_dim=4,
            group_count=1,
            padded_cols=4,
            valid_dims=np.asarray([4], dtype=np.int32),
        )
        representation = vq_attribution.QuantizedRepresentation(
            method="task_pq",
            layout=layout,
            codebooks=(
                np.asarray([[1, 0], [-1, 1]], dtype=np.int8),
                np.asarray([[-1, 1], [0, 0]], dtype=np.int8),
            ),
            indices=np.asarray([[0, 0], [1, 1]], dtype=np.int32),
        ).validated()
        stream, reconstructed, accounting, _ = (
            entropy_task_pq.encode_entropy_pq_stream(representation, source)
        )
        np.testing.assert_array_equal(reconstructed, source)

        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary)
            weight_dir = root / "weights"
            experiment_dir = root / "experiment"
            stream_dir = experiment_dir / "streams" / "q_proj"
            weight_dir.mkdir()
            stream_dir.mkdir(parents=True)
            tensor_hash = vq_experiment.matrix_sha256_16(source)
            metadata = {
                "projection": "q_proj",
                "layer_index": 0,
                "source_shape": list(source.shape),
                "region_shape": list(source.shape),
                "row_selection": "full_tensor",
                "tensor_sha256_16": tensor_hash,
                "ternary_scale": 0.125,
            }
            np.savez_compressed(
                weight_dir / f"layer0_q_proj_rows2_{tensor_hash}.npz",
                weights=source,
                row_indices=np.arange(2, dtype=np.int32),
                metadata_json=np.asarray(json.dumps(metadata)),
            )
            candidate_id = "taskpq_k2_lr0_c0"
            stream_path = stream_dir / f"{candidate_id}.etpq"
            stream_path.write_bytes(stream)
            with (experiment_dir / "candidate_results.csv").open(
                "w", newline="", encoding="utf-8"
            ) as handle:
                writer = csv.DictWriter(
                    handle,
                    fieldnames=(
                        "projection",
                        "candidate_id",
                        "requested_k",
                        "lambda_ratio",
                        "correction_count",
                        "rows",
                        "cols",
                        "weight_count",
                        "source_sha256",
                        "reconstruction_sha256",
                        "stream_sha256",
                        "total_bits",
                        "total_bytes",
                        "total_bpw",
                        "stream_path",
                    ),
                )
                writer.writeheader()
                writer.writerow(
                    {
                        "projection": "q_proj",
                        "candidate_id": candidate_id,
                        "requested_k": 2,
                        "lambda_ratio": 0,
                        "correction_count": 0,
                        "rows": source.shape[0],
                        "cols": source.shape[1],
                        "weight_count": source.size,
                        "source_sha256": vq_attribution.matrix_digest(source).hex(),
                        "reconstruction_sha256": vq_attribution.matrix_digest(
                            reconstructed
                        ).hex(),
                        "stream_sha256": hashlib.sha256(stream).hexdigest(),
                        "total_bits": accounting["total_bits"],
                        "total_bytes": len(stream),
                        "total_bpw": accounting["total_bpw"],
                        "stream_path": stream_path.relative_to(
                            experiment_dir
                        ).as_posix(),
                    }
                )
            candidate_results_path = experiment_dir / "candidate_results.csv"
            candidate_row = evaluate._read_csv(candidate_results_path)[0]
            selected_row = dict(candidate_row)
            selected_row.update(
                {
                    "selection_status": "SELECTED_ON_SELECTION_SPLIT",
                    "selection_kind": "rate_target",
                    "selection_target": 1.2,
                }
            )
            selected_results_path = experiment_dir / "selected_results.csv"
            with selected_results_path.open(
                "w", newline="", encoding="utf-8"
            ) as handle:
                writer = csv.DictWriter(handle, fieldnames=tuple(selected_row))
                writer.writeheader()
                writer.writerow(selected_row)
            protocol_path = experiment_dir / "protocol.json"
            protocol_path.write_text(
                json.dumps(
                    {
                        "row_scope": "full_projection",
                        "layer_index": 0,
                    }
                ),
                encoding="utf-8",
            )
            spec = {
                "candidate_id": candidate_id,
                "requested_k": 2,
                "lambda_ratio": 0,
                "correction_count": 0,
                "rows": source.shape[0],
                "cols": source.shape[1],
                "weight_count": source.size,
                "selection_status": "SELECTED_ON_SELECTION_SPLIT",
                "selection_kind": "rate_target",
                "selection_target": 1.2,
                "candidate_results_sha256": evaluate._sha256_file(
                    candidate_results_path
                ),
                "selected_results_sha256": evaluate._sha256_file(
                    selected_results_path
                ),
                "source_sha256": candidate_row["source_sha256"],
                "reconstruction_sha256": candidate_row[
                    "reconstruction_sha256"
                ],
                "stream_sha256": candidate_row["stream_sha256"],
                "total_bits": accounting["total_bits"],
                "total_bytes": len(stream),
                "total_bpw": accounting["total_bpw"],
            }
            loaded = evaluate.load_candidate(
                repo_root=root,
                weight_dir=weight_dir,
                experiment_dir=experiment_dir,
                layer_index=0,
                projection="q_proj",
                spec=spec,
            )
            np.testing.assert_array_equal(loaded.source, source)
            np.testing.assert_array_equal(loaded.reconstructed, source)

            mutations = {
                "candidate_id": "different_candidate",
                "requested_k": 3,
                "lambda_ratio": 0.25,
                "correction_count": 1,
                "rows": 3,
                "cols": 5,
                "weight_count": 9,
                "selection_status": "NOT_SELECTED",
                "selection_kind": "nmse_target",
                "selection_target": 0.5,
                "candidate_results_sha256": "0" * 64,
                "selected_results_sha256": "0" * 64,
                "source_sha256": "0" * 64,
                "reconstruction_sha256": "0" * 64,
                "stream_sha256": "0" * 64,
                "total_bits": int(accounting["total_bits"]) + 8,
                "total_bytes": len(stream) + 1,
                "total_bpw": float(accounting["total_bpw"]) + 0.01,
            }
            for field, value in mutations.items():
                with self.subTest(frozen_field=field):
                    mutated = dict(spec)
                    mutated[field] = value
                    with self.assertRaises(ValueError):
                        evaluate.load_candidate(
                            repo_root=root,
                            weight_dir=weight_dir,
                            experiment_dir=experiment_dir,
                            layer_index=0,
                            projection="q_proj",
                            spec=mutated,
                        )

            metadata["row_selection"] = "deterministic_uniform_random_rows"
            np.savez_compressed(
                loaded.weight_artifact,
                weights=source,
                row_indices=np.arange(2, dtype=np.int32),
                metadata_json=np.asarray(json.dumps(metadata)),
            )
            with self.assertRaisesRegex(ValueError, "full_tensor"):
                evaluate.load_candidate(
                    repo_root=root,
                    weight_dir=weight_dir,
                    experiment_dir=experiment_dir,
                    layer_index=0,
                    projection="q_proj",
                    spec=spec,
                )

            stream_path.write_bytes(stream[:-1] + bytes([stream[-1] ^ 1]))
            with self.assertRaisesRegex(ValueError, "stream_sha256"):
                evaluate.load_candidate(
                    repo_root=root,
                    weight_dir=weight_dir,
                    experiment_dir=experiment_dir,
                    layer_index=0,
                    projection="q_proj",
                    spec=spec,
                )


if __name__ == "__main__":
    unittest.main()
