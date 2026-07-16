#!/usr/bin/env python3
"""Extract reproducible ternary BitNet tensor regions for VQ experiments."""

from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path
from typing import Sequence

import numpy as np

if __package__:
    from . import run_entropy_reuse_analysis as weights
    from . import vq_experiment
else:
    import run_entropy_reuse_analysis as weights
    import vq_experiment


def select_rows(row_count: int, limit: int, seed: int) -> np.ndarray:
    if limit <= 0 or limit >= row_count:
        return np.arange(row_count, dtype=np.int32)
    rng = np.random.default_rng(seed)
    return np.sort(rng.choice(row_count, size=limit, replace=False)).astype(np.int32)


def public_model_uri(path: str | Path) -> str:
    return f"external://models/{Path(path).name}"


def public_argv(argv: Sequence[str], model_roots: Sequence[str]) -> list[str]:
    private_roots = {str(Path(root)) for root in model_roots}
    return [
        public_model_uri(value) if value in private_roots else value
        for value in argv
    ]


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser()
    parser.add_argument("--repo-root", type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument("--model-roots", nargs="+", required=True)
    parser.add_argument("--layer-indices", nargs="+", type=int, default=[0, 10, 20, 23])
    parser.add_argument(
        "--projections",
        nargs="+",
        choices=weights.PROJECTIONS,
        default=list(weights.PROJECTIONS),
    )
    parser.add_argument("--row-limit", type=int, default=256)
    parser.add_argument("--max-tensors", type=int)
    parser.add_argument("--seed", type=int, default=20260716)
    parser.add_argument("--output-dir", type=Path, default=Path("work/vq_blocks"))
    parser.add_argument(
        "--manifest", type=Path, default=Path("results/vq_weight_manifest.csv")
    )
    return parser


def main() -> int:
    args = build_parser().parse_args()
    repo_root = args.repo_root.resolve()
    output_dir = args.output_dir if args.output_dir.is_absolute() else repo_root / args.output_dir
    manifest_path = args.manifest if args.manifest.is_absolute() else repo_root / args.manifest
    refs = weights.discover_tensors(
        args.model_roots, args.layer_indices, args.projections
    )
    if args.max_tensors is not None:
        refs = refs[: args.max_tensors]
    if not refs:
        raise SystemExit("no matching model tensors were discovered")

    output_dir.mkdir(parents=True, exist_ok=True)
    rows = []
    failures = []
    for ref_index, ref in enumerate(refs):
        started = time.time()
        try:
            matrix, scale, ternary_rule = weights.load_tensor(ref)
            tensor_hash = vq_experiment.matrix_sha256_16(matrix)
            row_seed = weights.stable_seed(args.seed, ref.name, "vq_rows")
            row_indices = select_rows(matrix.shape[0], args.row_limit, row_seed)
            region = matrix[row_indices, :].copy()
            region_hash = vq_experiment.matrix_sha256_16(region)
            artifact_name = (
                f"layer{ref.layer_index}_{ref.projection}"
                f"_rows{region.shape[0]}_{region_hash}.npz"
            )
            artifact_path = output_dir / artifact_name
            metadata = {
                "artifact_version": vq_experiment.ARTIFACT_VERSION,
                "generated_at": time.strftime("%Y-%m-%d %H:%M:%S"),
                "model_checkpoint": public_model_uri(ref.file_path.parent),
                "model_id": ref.model_id,
                "layer_index": ref.layer_index,
                "projection": ref.projection,
                "tensor_key": ref.key,
                "tensor_sha256_16": tensor_hash,
                "region_sha256_16": region_hash,
                "source_shape": list(ref.shape),
                "region_shape": list(region.shape),
                "row_selection": (
                    "full_tensor" if row_indices.size == matrix.shape[0]
                    else "deterministic_uniform_random_rows"
                ),
                "row_seed": int(row_seed),
                "source_kind": ref.source_kind,
                "source_dtype": ref.dtype,
                "ternary_rule": ternary_rule,
                "ternary_scale": float(scale),
                "fallback_used": False,
            }
            np.savez_compressed(
                artifact_path,
                weights=region,
                row_indices=row_indices,
                metadata_json=np.asarray(json.dumps(metadata, sort_keys=True)),
            )
            values, counts = np.unique(region, return_counts=True)
            count_map = {int(value): int(count) for value, count in zip(values, counts)}
            rows.append(
                {
                    **metadata,
                    "source_shape": "x".join(str(value) for value in ref.shape),
                    "region_shape": "x".join(str(value) for value in region.shape),
                    "artifact": vq_experiment.repo_relative(artifact_path, repo_root),
                    "count_neg": count_map.get(-1, 0),
                    "count_zero": count_map.get(0, 0),
                    "count_pos": count_map.get(1, 0),
                    "zero_ratio": float(np.mean(region == 0)),
                    "elapsed_seconds": time.time() - started,
                }
            )
            print(
                f"[{ref_index + 1}/{len(refs)}] {ref.name} "
                f"region={region.shape} hash={region_hash}",
                flush=True,
            )
        except Exception as exc:
            failures.append({"tensor": ref.name, "error": repr(exc)})
            print(f"FAILED {ref.name}: {exc}", file=sys.stderr, flush=True)

    vq_experiment.write_csv(manifest_path, rows)
    vq_experiment.write_json(
        manifest_path.with_suffix(".metadata.json"),
        {
            "argv": public_argv(sys.argv, args.model_roots),
            "tensor_count": len(rows),
            "failures": failures,
            "fallback_used": False,
            "seed": args.seed,
            "row_limit": args.row_limit,
        },
    )
    print(f"WEIGHT_ARTIFACTS={len(rows)}")
    return 0 if rows and not failures else 2


if __name__ == "__main__":
    raise SystemExit(main())
