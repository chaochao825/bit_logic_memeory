#!/usr/bin/env python3
"""Train product ternary VQ baselines on extracted BitNet tensor regions."""

from __future__ import annotations

import argparse
import time
from pathlib import Path

import numpy as np

if __package__:
    from . import vq_core
    from . import vq_experiment
else:
    import vq_core
    import vq_experiment


def parse_spec(text: str) -> tuple[int, int, int]:
    # Format: total_dim:subvector_dim:K
    values = tuple(int(value) for value in text.split(":"))
    if len(values) != 3:
        raise argparse.ArgumentTypeError("product spec must be total_dim:subvector_dim:K")
    total_dim, subvector_dim, k = values
    if total_dim <= 0 or subvector_dim <= 0 or k <= 0 or total_dim % subvector_dim:
        raise argparse.ArgumentTypeError("invalid product VQ dimensions")
    return total_dim, subvector_dim, k


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser()
    parser.add_argument("--repo-root", type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument(
        "--weight-manifest", type=Path, default=Path("results/vq_weight_manifest.csv")
    )
    parser.add_argument(
        "--product-specs",
        nargs="+",
        type=parse_spec,
        default=[(16, 8, 16), (32, 16, 16), (32, 8, 8)],
    )
    parser.add_argument("--seed", type=int, default=20260716)
    parser.add_argument("--restarts", type=int, default=3)
    parser.add_argument("--max-iterations", type=int, default=20)
    parser.add_argument("--max-train-blocks", type=int, default=100_000)
    parser.add_argument("--max-tensors", type=int)
    parser.add_argument(
        "--artifact-dir", type=Path, default=Path("work/vq_models_product")
    )
    parser.add_argument(
        "--training-manifest",
        type=Path,
        default=Path("results/vq_product_training_manifest.csv"),
    )
    return parser


def main() -> int:
    args = build_parser().parse_args()
    if args.restarts <= 0:
        raise SystemExit("--restarts must be positive")
    repo_root = args.repo_root.resolve()
    manifest_path = args.weight_manifest if args.weight_manifest.is_absolute() else repo_root / args.weight_manifest
    artifact_dir = args.artifact_dir if args.artifact_dir.is_absolute() else repo_root / args.artifact_dir
    output_manifest = args.training_manifest if args.training_manifest.is_absolute() else repo_root / args.training_manifest
    rows = vq_experiment.read_csv(manifest_path)
    if args.max_tensors is not None:
        rows = rows[: args.max_tensors]
    artifact_dir.mkdir(parents=True, exist_ok=True)
    output_rows = []
    failures = []
    for row in rows:
        weight_path = vq_experiment.resolve_repo_path(row["artifact"], repo_root)
        matrix, _, weight_meta = vq_experiment.load_weight_artifact(weight_path)
        for total_dim, subvector_dim, requested_k in args.product_specs:
            started = time.time()
            blocks, layout = vq_core.blockify_rows(matrix, total_dim)
            flat, groups = vq_core.flatten_blocks(blocks)
            case_seed = (
                args.seed
                + int(weight_meta["layer_index"]) * 100_003
                + total_dim * 1009
                + subvector_dim * 101
                + requested_k * 17
            )
            try:
                fits = [
                    vq_core.fit_product_ternary_vq(
                        flat,
                        groups,
                        subvector_dim,
                        requested_k,
                        seed=case_seed + restart * 10_000_019,
                        max_iterations=args.max_iterations,
                        max_train_blocks=args.max_train_blocks,
                    )
                    for restart in range(args.restarts)
                ]
                fit = min(
                    fits, key=lambda candidate: float(candidate.block_error.mean())
                )
                provisional = {
                    **weight_meta,
                    "vector_dim": total_dim,
                    "requested_k": requested_k,
                    "vq_type": "product_mse",
                    "product_count": fit.product_count,
                    "product_subvector_dim": subvector_dim,
                    "seed": fit.seed,
                }
                artifact_path = (
                    artifact_dir / (vq_experiment.artifact_id(provisional) + ".npz")
                )
                metadata = vq_experiment.save_product_vq_artifact(
                    artifact_path,
                    fit,
                    layout,
                    vq_experiment.repo_relative(weight_path, repo_root),
                    weight_meta,
                    calibration_dataset="none_weight_mse",
                    calibration_hash="none",
                )
                output_rows.append(
                    {
                        "artifact_id": vq_experiment.artifact_id(metadata),
                        "artifact": vq_experiment.repo_relative(artifact_path, repo_root),
                        "model_checkpoint": metadata["model_checkpoint"],
                        "layer_index": metadata["layer_index"],
                        "projection": metadata["projection"],
                        "tensor_sha256_16": metadata["tensor_sha256_16"],
                        "vector_dim": total_dim,
                        "subvector_dim": subvector_dim,
                        "product_count": fit.product_count,
                        "requested_k": requested_k,
                        "active_ks": "|".join(str(value) for value in fit.active_ks),
                        "vq_type": "product_mse",
                        "seed": fit.seed,
                        "base_seed": case_seed,
                        "restarts": args.restarts,
                        "training_objective": float(
                            fit.block_error.mean() / total_dim
                        ),
                        "codebook_sha256_16": metadata["codebook_sha256_16"],
                        "index_sha256_16": metadata["index_sha256_16"],
                        "elapsed_seconds": time.time() - started,
                        "status": "PASS",
                    }
                )
            except Exception as exc:
                failures.append(
                    {
                        "artifact": row["artifact"],
                        "product_spec": f"{total_dim}:{subvector_dim}:{requested_k}",
                        "error": repr(exc),
                    }
                )
    vq_experiment.write_csv(output_manifest, output_rows)
    vq_experiment.write_json(
        output_manifest.with_suffix(".metadata.json"),
        {"case_count": len(output_rows), "failures": failures},
    )
    print(f"PRODUCT_VQ_ARTIFACTS={len(output_rows)}")
    return 0 if output_rows and not failures else 2


if __name__ == "__main__":
    raise SystemExit(main())
