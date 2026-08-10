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

import entropy_task_pq  # noqa: E402
import merge_row_conditioned_index_prior as merger  # noqa: E402
import run_row_conditioned_index_prior as runner  # noqa: E402
import vq_attribution  # noqa: E402
import vq_core  # noqa: E402


class RunRowConditionedIndexPriorTests(unittest.TestCase):
    def test_crop_end_to_end(self) -> None:
        rows = 16
        weights = np.vstack(
            [
                np.tile(np.asarray([-1, 0, -1, 0], dtype=np.int8), (8, 4)),
                np.tile(np.asarray([1, 0, 1, 0], dtype=np.int8), (8, 4)),
            ]
        )
        blocks, layout = vq_core.blockify_rows(weights, 4)
        flat, groups = vq_core.flatten_blocks(blocks)
        fit = vq_core.fit_product_ternary_vq(
            flat,
            groups,
            subvector_dim=2,
            k=2,
            seed=31,
            max_iterations=8,
            max_train_blocks=0,
        )
        representation = vq_attribution.representation_from_product_fit(
            fit, layout, method="task_pq"
        )
        etpq_stream, _, _, _ = entropy_task_pq.encode_entropy_pq_stream(
            representation, weights
        )

        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary)
            etpq_dir = root / "etpq" / "streams" / "q_proj"
            weight_dir = root / "weights"
            output_dir = root / "output"
            etpq_dir.mkdir(parents=True)
            weight_dir.mkdir()
            (etpq_dir / "candidate.etpq").write_bytes(etpq_stream)
            np.savez_compressed(
                weight_dir / "layer0_q_proj_rows16_test.npz", weights=weights
            )
            protocol = {
                "protocol_version": 1,
                "row_class_contract": {
                    "fit_fraction": 0.5,
                    "split_seed": 7,
                    "smoothing_alpha": 0.5,
                    "class_counts": [1, 2, 4],
                    "primary_class_count": 2,
                    "integrated_class_header_bits": 48,
                },
                "null_contract": {
                    "class_counts": [2],
                    "seed_base": 100,
                    "seed_count": 2,
                },
                "decision_contract": {
                    "minimum_complete_physical_gain_bpw": 0.01
                },
                "scopes": {
                    "crop": {
                        "etpq_root": "etpq",
                        "weight_dir": "weights",
                        "rows": rows,
                        "candidates": {"q_proj": "candidate"},
                    }
                },
            }
            protocol_path = root / "protocol.json"
            protocol_path.write_text(json.dumps(protocol), encoding="utf-8")
            self.assertEqual(
                runner.main(
                    [
                        "--repo-root",
                        str(root),
                        "--protocol",
                        str(protocol_path),
                        "--scope",
                        "crop",
                        "--output-dir",
                        str(output_dir),
                        "--projections",
                        "q_proj",
                    ]
                ),
                0,
            )
            with (output_dir / "row_conditioned_index_results.csv").open(
                newline="", encoding="utf-8"
            ) as handle:
                rows_out = list(csv.DictReader(handle))
            self.assertEqual(len(rows_out), 5)
            global_row = next(row for row in rows_out if row["source_kind"] == "global")
            self.assertEqual(global_row["index_gain_bits"], "0")
            self.assertTrue(all(row["index_roundtrip"] == "True" for row in rows_out))
            self.assertTrue(
                all(
                    int(row["index_stream_bytes"]) * 8
                    == int(row["index_stream_accounted_bits"])
                    and len(row["index_stream_sha256"]) == 64
                    and len(row["original_etpq_sha256"]) == 64
                    for row in rows_out
                )
            )
            null_rows = [
                row for row in rows_out if row["source_kind"] == "permuted_label_null"
            ]
            self.assertTrue(all(not row["index_stream_path"] for row in null_rows))
            self.assertTrue(all(row["index_stream_sha256"] for row in null_rows))
            integrated_rows = [
                row for row in rows_out if row["source_kind"] == "row_conditioned"
            ]
            self.assertTrue(
                all(row["integrated_etpq_roundtrip"] == "True" for row in integrated_rows)
            )
            for row in integrated_rows:
                path = output_dir / row["integrated_etpq_stream_path"]
                decoded, _, _, _ = (
                    runner.row_conditioned_index_prior.decode_row_conditioned_etpq_stream(
                        path.read_bytes()
                    )
                )
                self.assertEqual(decoded.shape, weights.shape)
                self.assertEqual(
                    int(row["integrated_etpq_total_bits"]), path.stat().st_size * 8
                )
            aggregate = json.loads(
                (output_dir / "aggregate_primary.json").read_text(encoding="utf-8")
            )
            self.assertEqual(aggregate["verdict"], "EXPLORATORY_ONLY")
            self.assertEqual(aggregate["minimum_resolvable_empirical_p"], 1.0 / 3.0)
            self.assertTrue(
                (output_dir / "ROW_CONDITIONED_INDEX_PRIOR_REPORT.md").is_file()
            )
            self.assertTrue((output_dir / "artifact_manifest.json").is_file())

            merged_dir = root / "merged"
            protocol["scopes"]["crop"]["candidates"] = {"q_proj": "candidate"}
            protocol_path.write_text(json.dumps(protocol), encoding="utf-8")
            (output_dir / "protocol.json").write_text(
                json.dumps(protocol), encoding="utf-8"
            )
            artifacts = []
            for path in sorted(output_dir.rglob("*")):
                if path.is_file() and path.name != "artifact_manifest.json":
                    artifacts.append(
                        {
                            "path": path.relative_to(output_dir).as_posix(),
                            "bytes": path.stat().st_size,
                            "sha256": runner._sha256(path),
                        }
                    )
            (output_dir / "artifact_manifest.json").write_text(
                json.dumps(artifacts), encoding="utf-8"
            )
            self.assertEqual(
                merger.main(
                    [
                        "--repo-root",
                        str(root),
                        "--input-dir",
                        str(output_dir),
                        "--output-dir",
                        str(merged_dir),
                        "--protocol",
                        str(protocol_path),
                        "--scope",
                        "crop",
                    ]
                ),
                0,
            )
            self.assertTrue((merged_dir / "merge_sources.json").is_file())


if __name__ == "__main__":
    unittest.main()
