#!/usr/bin/env python3
"""Train weight-MSE ternary codebooks for extracted BitNet tensor regions."""

from __future__ import annotations

import argparse
import json
import time
from pathlib import Path

import numpy as np

if __package__:
    from . import vq_core
    from . import vq_experiment
else:
    import vq_core
    import vq_experiment


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser()
    parser.add_argument("--repo-root", type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument(
        "--weight-manifest", type=Path, default=Path("results/vq_weight_manifest.csv")
    )
    parser.add_argument("--vector-dims", nargs="+", type=int, default=[8, 16, 32])
    parser.add_argument("--codebook-sizes", nargs="+", type=int, default=[16, 32, 64])
    parser.add_argument("--seed", type=int, default=20260716)
    parser.add_argument("--restarts", type=int, default=3)
    parser.add_argument("--max-iterations", type=int, default=20)
    parser.add_argument("--max-train-blocks", type=int, default=100_000)
    parser.add_argument("--max-tensors", type=int)
    parser.add_argument("--artifact-dir", type=Path, default=Path("work/vq_models"))
    parser.add_argument(
        "--training-manifest", type=Path, default=Path("results/vq_training_manifest.csv")
    )
    return parser


def main() -> int:
    args = build_parser().parse_args()
    if args.restarts <= 0:
        raise SystemExit("--restarts must be positive")
    repo_root = args.repo_root.resolve()
    manifest_path = (
        args.weight_manifest
        if args.weight_manifest.is_absolute()
        else repo_root / args.weight_manifest
    )
    artifact_dir = (
        args.artifact_dir if args.artifact_dir.is_absolute() else repo_root / args.artifact_dir
    )
    output_manifest = (
        args.training_manifest
        if args.training_manifest.is_absolute()
        else repo_root / args.training_manifest
    )
    weight_rows = vq_experiment.read_csv(manifest_path)
    if args.max_tensors is not None:
        weight_rows = weight_rows[: args.max_tensors]
    if not weight_rows:
        raise SystemExit(f"weight manifest is empty: {manifest_path}")

    artifact_dir.mkdir(parents=True, exist_ok=True)
    output_rows = []
    failures = []
    total = len(weight_rows) * len(args.vector_dims) * len(args.codebook_sizes)
    case_index = 0
    for weight_row in weight_rows:
        weight_path = vq_experiment.resolve_repo_path(weight_row["artifact"], repo_root)
        matrix, _, weight_metadata = vq_experiment.load_weight_artifact(weight_path)
        for vector_dim in args.vector_dims:
            blocks, layout = vq_core.blockify_rows(matrix, vector_dim)
            flat, group_ids = vq_core.flatten_blocks(blocks)
            for requested_k in args.codebook_sizes:
                case_index += 1
                started = time.time()
                case_seed = int(
                    args.seed
                    + int(weight_metadata["layer_index"]) * 100_003
                    + vector_dim * 1009
                    + requested_k * 17
                )
                try:
                    restart_fits = [
                        vq_core.fit_ternary_vq(
                            flat,
                            group_ids,
                            requested_k,
                            seed=case_seed + restart * 1_000_003,
                            max_iterations=args.max_iterations,
                            max_train_blocks=args.max_train_blocks,
                        )
                        for restart in range(args.restarts)
                    ]
                    fit = min(
                        restart_fits,
                        key=lambda candidate: float(candidate.block_error.mean()),
                    )
                    provisional = {
                        **weight_metadata,
                        "vector_dim": vector_dim,
                        "requested_k": requested_k,
                        "vq_type": "mse",
                        "seed": fit.seed,
                    }
                    name = vq_experiment.artifact_id(provisional) + ".npz"
                    artifact_path = artifact_dir / name
                    metadata = vq_experiment.save_vq_artifact(
                        artifact_path,
                        fit,
                        layout,
                        vq_experiment.repo_relative(weight_path, repo_root),
                        weight_metadata,
                        calibration_dataset="none_weight_mse",
                        calibration_hash="none",
                    )
                    output_rows.append(
                        {
                            "artifact_id": vq_experiment.artifact_id(metadata),
                            "artifact": vq_experiment.repo_relative(artifact_path, repo_root),
                            "model_checkpoint": metadata["model_checkpoint"],
                            "model_id": metadata["model_id"],
                            "layer_index": metadata["layer_index"],
                            "projection": metadata["projection"],
                            "tensor_sha256_16": metadata["tensor_sha256_16"],
                            "region_sha256_16": metadata["region_sha256_16"],
                            "region_shape": "x".join(
                                str(value) for value in metadata["region_shape"]
                            ),
                            "vector_dim": vector_dim,
                            "requested_k": requested_k,
                            "active_k": fit.active_k,
                            "vq_type": fit.distortion_type,
                            "seed": fit.seed,
                            "base_seed": case_seed,
                            "restarts": args.restarts,
                            "iterations": fit.iterations,
                            "converged": fit.converged,
                            "training_objective": float(fit.block_error.mean() / vector_dim),
                            "dead_codewords": requested_k - fit.active_k,
                            "codebook_sha256_16": metadata["codebook_sha256_16"],
                            "index_sha256_16": metadata["index_sha256_16"],
                            "calibration_dataset": metadata["calibration_dataset"],
                            "elapsed_seconds": time.time() - started,
                            "status": "PASS",
                        }
                    )
                    print(
                        f"[{case_index}/{total}] layer={metadata['layer_index']} "
                        f"{metadata['projection']} d={vector_dim} K={requested_k} "
                        f"active={fit.active_k} objective={fit.block_error.mean()/vector_dim:.6g}",
                        flush=True,
                    )
                except Exception as exc:
                    failures.append(
                        {
                            "weight_artifact": weight_row["artifact"],
                            "vector_dim": vector_dim,
                            "requested_k": requested_k,
                            "error": repr(exc),
                        }
                    )
                    print(
                        f"FAILED {weight_row['artifact']} d={vector_dim} "
                        f"K={requested_k}: {exc}",
                        flush=True,
                    )
    vq_experiment.write_csv(output_manifest, output_rows)
    vq_experiment.write_json(
        output_manifest.with_suffix(".metadata.json"),
        {
            "config": vars(args) | {
                "repo_root": str(repo_root),
                "weight_manifest": str(manifest_path),
                "artifact_dir": str(artifact_dir),
                "training_manifest": str(output_manifest),
            },
            "case_count": len(output_rows),
            "failures": failures,
        },
    )
    print(f"VQ_ARTIFACTS={len(output_rows)}")
    return 0 if output_rows and not failures else 2


if __name__ == "__main__":
    raise SystemExit(main())
