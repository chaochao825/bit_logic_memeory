#!/usr/bin/env python3

from __future__ import annotations

import json
import sys
import tempfile
import unittest
from pathlib import Path
from unittest import mock

import numpy as np

ROOT = Path(__file__).resolve().parents[1]
SCRIPTS = ROOT / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import context_index_priors
import run_attention_adaptive_full as adaptive
import vq_attribution
import vq_core


class AttentionAdaptiveFullTest(unittest.TestCase):
    def test_ternarize_mean_abs(self) -> None:
        values = np.asarray(
            [[-2.0, -0.4, 0.0, 0.4, 2.0], [1.0, -1.0, 0.1, -0.1, 0.0]],
            dtype=np.float32,
        )
        ternary, scale = adaptive.ternarize_mean_abs(values)
        self.assertAlmostEqual(scale, 0.7, places=6)
        np.testing.assert_array_equal(
            ternary,
            np.asarray(
                [[-1, -1, 0, 1, 1], [1, -1, 0, 0, 0]], dtype=np.int8
            ),
        )
        self.assertEqual(set(np.unique(ternary).tolist()), {-1, 0, 1})

    def test_assign_frozen_product_codebooks_preserves_books(self) -> None:
        rng = np.random.default_rng(17)
        weights = rng.integers(-1, 2, size=(12, 32), dtype=np.int8)
        blocks, layout = vq_core.blockify_rows(weights, 16)
        flat, group_ids = vq_core.flatten_blocks(blocks)
        fit = vq_core.fit_product_ternary_vq(
            flat,
            group_ids,
            subvector_dim=4,
            k=4,
            seed=19,
            max_iterations=3,
            max_train_blocks=128,
            chunk_size=64,
        )
        reference = vq_attribution.representation_from_product_fit(fit, layout)
        control = vq_attribution.generate_source(
            weights, "per_row_shuffle", seed=23
        )
        assigned, metadata = adaptive.assign_frozen_product_codebooks(
            control, reference, chunk_size=64
        )
        self.assertEqual(assigned.indices.shape, reference.indices.shape)
        for observed, expected in zip(assigned.codebooks, reference.codebooks):
            np.testing.assert_array_equal(observed, expected)
        reconstructed = vq_attribution.reconstruct_representation(assigned)
        self.assertEqual(reconstructed.shape, control.shape)
        self.assertGreaterEqual(float(metadata["ternary_accuracy"]), 0.0)
        self.assertLessEqual(float(metadata["ternary_accuracy"]), 1.0)
        with tempfile.TemporaryDirectory() as temporary:
            _, accounting = adaptive._encode_stream(
                Path(temporary) / "control.ctxpq",
                control,
                assigned,
                method="global",
                labels=None,
            )
        self.assertTrue(accounting["canonical_codebook_provenance_pass"])

    def test_complete_streams_and_benchmark(self) -> None:
        rng = np.random.default_rng(29)
        weights = rng.integers(-1, 2, size=(16, 32), dtype=np.int8)
        blocks, layout = vq_core.blockify_rows(weights, 16)
        flat, group_ids = vq_core.flatten_blocks(blocks)
        fit = vq_core.fit_product_ternary_vq(
            flat,
            group_ids,
            subvector_dim=4,
            k=4,
            seed=31,
            max_iterations=3,
            max_train_blocks=128,
            chunk_size=64,
        )
        representation = vq_attribution.representation_from_product_fit(fit, layout)
        fit_rows, heldout_rows = adaptive._row_split(16, 0.5, 37)
        partition = context_index_priors.fit_context_partition(
            "row_histogram",
            weights=weights,
            indices=representation.indices,
            group_count=layout.group_count,
            active_ks=tuple(book.shape[0] for book in representation.codebooks),
            fit_rows=fit_rows,
            classes=4,
        )
        self.assertEqual(heldout_rows.size, 8)
        heldout_score = context_index_priors.score_heldout_context(
            representation.indices,
            rows=layout.rows,
            group_count=layout.group_count,
            active_ks=tuple(book.shape[0] for book in representation.codebooks),
            method="row_histogram",
            labels=partition.labels,
            fit_rows=fit_rows,
            heldout_rows=heldout_rows,
        )
        self.assertIn("heldout_net_gain_bits", heldout_score)
        self.assertIn("heldout_net_gain_bpw", heldout_score)
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary)
            global_path = root / "global.ctxpq"
            adaptive_path = root / "adaptive.ctxpq"
            global_stream, global_accounting = adaptive._encode_stream(
                global_path,
                weights,
                representation,
                method="global",
                labels=None,
            )
            row_stream, row_accounting = adaptive._encode_stream(
                adaptive_path,
                weights,
                representation,
                method="row_histogram",
                labels=partition.labels,
            )
            representation_path = root / "representation.npz"
            adaptive._save_representation(
                representation_path, representation, {"test_fixture": True}
            )
            saved_codebooks = adaptive._load_saved_codebooks(representation_path)
            reconstruction_digest, source_digest = adaptive._validate_cached_stream(
                global_path, global_accounting, saved_codebooks
            )
            benchmark = adaptive._benchmark_pair(
                global_path,
                global_stream,
                adaptive_path,
                row_stream,
                weight_count=weights.size,
                repetitions=2,
                warmups=0,
            )
        self.assertTrue(global_accounting["decoder_exact_reconstruction"])
        self.assertTrue(row_accounting["decoder_exact_reconstruction"])
        self.assertTrue(global_accounting["canonical_codebook_provenance_pass"])
        self.assertTrue(row_accounting["canonical_codebook_provenance_pass"])
        self.assertEqual(benchmark["weight_count"], weights.size)
        self.assertGreater(benchmark["global"]["median_decode_seconds"], 0.0)
        self.assertGreater(benchmark["adaptive"]["median_decode_seconds"], 0.0)
        self.assertEqual(
            benchmark["global"]["paired_decode_orders"],
            ["global->adaptive", "adaptive->global"],
        )
        self.assertEqual(
            reconstruction_digest, global_accounting["reconstruction_sha256"]
        )
        self.assertEqual(source_digest, global_accounting["source_sha256"])

    def test_checkpoint_index_metadata_without_loading_tensor(self) -> None:
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary)
            shard = root / "model-00001-of-00001.safetensors"
            shard.write_bytes(b"test shard placeholder")
            index = {
                "weight_map": {
                    "model.layers.0.self_attn.q_proj.weight": shard.name
                }
            }
            (root / "model.safetensors.index.json").write_text(
                json.dumps(index), encoding="utf-8"
            )
            reader = adaptive.CheckpointReader(root, "model.safetensors.index.json")
            metadata = reader.describe_tensor(
                "model.layers.0.self_attn.q_proj.weight"
            )
        self.assertEqual(metadata["shard_name"], shard.name)
        self.assertEqual(metadata["shard_size_bytes"], 22)

    def test_complete_cached_endpoint_validation_rejects_corruption(self) -> None:
        rng = np.random.default_rng(41)
        weights = rng.integers(-1, 2, size=(16, 32), dtype=np.int8)
        blocks, layout = vq_core.blockify_rows(weights, 16)
        flat, group_ids = vq_core.flatten_blocks(blocks)
        fit = vq_core.fit_product_ternary_vq(
            flat,
            group_ids,
            subvector_dim=4,
            k=4,
            seed=43,
            max_iterations=3,
            max_train_blocks=128,
            chunk_size=64,
        )
        representation = vq_attribution.representation_from_product_fit(fit, layout)
        fit_rows, _ = adaptive._row_split(weights.shape[0], 0.5, 47)
        partition = context_index_priors.fit_context_partition(
            "row_histogram",
            weights=weights,
            indices=representation.indices,
            group_count=layout.group_count,
            active_ks=tuple(book.shape[0] for book in representation.codebooks),
            fit_rows=fit_rows,
            classes=4,
        )
        tensor_name = "model.layers.0.self_attn.q_proj.weight"
        current_source = {
            "checkpoint_index_sha256": "fixture-index-sha256",
            "shard_name": "fixture.safetensors",
            "shard_size_bytes": 1234,
            "shard_mtime_ns": 5678,
            "tensor_name": tensor_name,
        }
        scale = float(np.mean(np.abs(weights), dtype=np.float64))
        recorded_source = {
            **current_source,
            "ternary_sha256": vq_attribution.matrix_digest(weights).hex(),
            "ternary_shape": list(weights.shape),
            "ternary_scale": scale,
        }
        protocol = {
            "source_contract": {
                "checkpoint_root": "unused",
                "checkpoint_index": "unused.json",
            },
            "endpoint_contract": {
                "tensor_templates": {"q_proj": tensor_name},
            },
        }

        class FixtureReader:
            def load_float32(self, requested: str):
                if requested != tensor_name:
                    raise AssertionError(requested)
                return weights.astype(np.float32), dict(current_source)

        with tempfile.TemporaryDirectory() as temporary:
            endpoint_dir = Path(temporary) / "endpoints" / "layer0_q_proj"
            streams_dir = endpoint_dir / "streams"
            (streams_dir / "controls").mkdir(parents=True)
            representation_path = endpoint_dir / "representation.npz"
            adaptive._save_representation(
                representation_path, representation, {"test_fixture": True}
            )
            global_path = streams_dir / "global.ctxpq"
            adaptive_path = streams_dir / "adaptive.ctxpq"
            _, global_accounting = adaptive._encode_stream(
                global_path,
                weights,
                representation,
                method="global",
                labels=None,
            )
            _, adaptive_accounting = adaptive._encode_stream(
                adaptive_path,
                weights,
                representation,
                method="row_histogram",
                labels=partition.labels,
            )
            adaptive._write_csv(endpoint_dir / "controls.csv", [])
            cached = {
                "endpoint": "layer0_q_proj",
                "dispatch_method": "row_histogram",
                "source": recorded_source,
                "representation_sha256": adaptive._sha256_file(
                    representation_path
                ),
                "global": global_accounting,
                "adaptive": adaptive_accounting,
                "control_count": 0,
            }
            with mock.patch.object(
                adaptive, "CheckpointReader", return_value=FixtureReader()
            ):
                adaptive._validate_cached_endpoint(
                    protocol=protocol,
                    endpoint_dir=endpoint_dir,
                    cached=cached,
                    checkpoint_override=None,
                    layer=0,
                    projection="q_proj",
                )
                corrupted = bytearray(adaptive_path.read_bytes())
                corrupted[-1] ^= 1
                adaptive_path.write_bytes(corrupted)
                with self.assertRaisesRegex(AssertionError, "digest changed"):
                    adaptive._validate_cached_endpoint(
                        protocol=protocol,
                        endpoint_dir=endpoint_dir,
                        cached=cached,
                        checkpoint_override=None,
                        layer=0,
                        projection="q_proj",
                    )


if __name__ == "__main__":
    unittest.main()
