#!/usr/bin/env python3
"""Train activation-covariance-aware ternary codebooks."""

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


def activation_path_for(
    activation_dir: Path, layer_index: int, projection: str
) -> Path:
    return activation_dir / f"layer{layer_index}_{projection}_activations.npz"


def load_activations(
    path: Path, expected_cols: int
) -> tuple[np.ndarray, str, str]:
    with np.load(path, allow_pickle=False) as data:
        activations = np.asarray(data["activations"], dtype=np.float64)
        dataset = str(data["dataset"].item()) if "dataset" in data else "unknown"
    if activations.ndim != 2 or activations.shape[1] != expected_cols:
        raise ValueError(
            f"{path} activations shape {activations.shape}, expected [samples,{expected_cols}]"
        )
    return activations, dataset, vq_experiment.matrix_sha256_16(activations)


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser()
    parser.add_argument("--repo-root", type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument(
        "--weight-manifest", type=Path, default=Path("results/vq_weight_manifest.csv")
    )
    parser.add_argument("--activation-dir", type=Path, required=True)
    parser.add_argument("--vector-dims", nargs="+", type=int, default=[16])
    parser.add_argument("--codebook-sizes", nargs="+", type=int, default=[32, 64])
    parser.add_argument(
        "--covariance-mode",
        choices=["activation_diag", "activation_full"],
        default="activation_diag",
    )
    parser.add_argument("--seed", type=int, default=20260716)
    parser.add_argument("--restarts", type=int, default=3)
    parser.add_argument("--calibration-fraction", type=float, default=0.5)
    parser.add_argument("--max-iterations", type=int, default=20)
    parser.add_argument("--max-train-blocks", type=int, default=100_000)
    parser.add_argument("--max-tensors", type=int)
    parser.add_argument(
        "--artifact-dir", type=Path, default=Path("work/vq_models_activation")
    )
    parser.add_argument(
        "--training-manifest",
        type=Path,
        default=Path("results/vq_activation_training_manifest.csv"),
    )
    return parser


def main() -> int:
    args = build_parser().parse_args()
    if args.restarts <= 0:
        raise SystemExit("--restarts must be positive")
    if not 0.0 < args.calibration_fraction <= 1.0:
        raise SystemExit("--calibration-fraction must be in (0, 1]")
    repo_root = args.repo_root.resolve()
    manifest_path = args.weight_manifest if args.weight_manifest.is_absolute() else repo_root / args.weight_manifest
    activation_dir = args.activation_dir if args.activation_dir.is_absolute() else repo_root / args.activation_dir
    artifact_dir = args.artifact_dir if args.artifact_dir.is_absolute() else repo_root / args.artifact_dir
    output_manifest = args.training_manifest if args.training_manifest.is_absolute() else repo_root / args.training_manifest
    rows = vq_experiment.read_csv(manifest_path)
    if args.max_tensors is not None:
        rows = rows[: args.max_tensors]
    output_rows = []
    failures = []
    artifact_dir.mkdir(parents=True, exist_ok=True)
    for row in rows:
        weight_path = vq_experiment.resolve_repo_path(row["artifact"], repo_root)
        matrix, _, weight_meta = vq_experiment.load_weight_artifact(weight_path)
        act_path = activation_path_for(
            activation_dir,
            int(weight_meta["layer_index"]),
            str(weight_meta["projection"]),
        )
        try:
            all_activations, dataset, _ = load_activations(
                act_path, matrix.shape[1]
            )
            calibration_count = max(
                1,
                int(all_activations.shape[0] * args.calibration_fraction),
            )
            activations = all_activations[:calibration_count]
            calibration_hash = vq_experiment.matrix_sha256_16(activations)
        except Exception as exc:
            failures.append({"artifact": row["artifact"], "error": repr(exc)})
            continue
        for vector_dim in args.vector_dims:
            blocks, layout = vq_core.blockify_rows(matrix, vector_dim)
            flat, groups = vq_core.flatten_blocks(blocks)
            if args.covariance_mode == "activation_diag":
                diag = vq_core.covariance_from_activations(
                    activations, vector_dim, diagonal_only=True
                )
                covariance = None
            else:
                diag = None
                covariance = vq_core.covariance_from_activations(
                    activations, vector_dim, diagonal_only=False
                )
            for requested_k in args.codebook_sizes:
                started = time.time()
                case_seed = (
                    args.seed
                    + int(weight_meta["layer_index"]) * 100_003
                    + vector_dim * 1009
                    + requested_k * 17
                    + 1
                )
                try:
                    restart_fits = [
                        vq_core.fit_ternary_vq(
                            flat,
                            groups,
                            requested_k,
                            distortion_type=args.covariance_mode,
                            covariance_diag=diag,
                            covariance=covariance,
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
                        **weight_meta,
                        "vector_dim": vector_dim,
                        "requested_k": requested_k,
                        "vq_type": args.covariance_mode,
                        "seed": fit.seed,
                    }
                    artifact_path = (
                        artifact_dir / (vq_experiment.artifact_id(provisional) + ".npz")
                    )
                    meta = vq_experiment.save_vq_artifact(
                        artifact_path,
                        fit,
                        layout,
                        vq_experiment.repo_relative(weight_path, repo_root),
                        weight_meta,
                        calibration_dataset=dataset,
                        calibration_hash=calibration_hash,
                        extra_metadata={
                            "activation_artifact": vq_experiment.repo_relative(
                                act_path, repo_root
                            ),
                            "activation_samples": int(activations.shape[0]),
                            "activation_total_samples": int(
                                all_activations.shape[0]
                            ),
                            "activation_split": "prefix_train",
                        },
                    )
                    output_rows.append(
                        {
                            "artifact_id": vq_experiment.artifact_id(meta),
                            "artifact": vq_experiment.repo_relative(artifact_path, repo_root),
                            "model_checkpoint": meta["model_checkpoint"],
                            "layer_index": meta["layer_index"],
                            "projection": meta["projection"],
                            "tensor_sha256_16": meta["tensor_sha256_16"],
                            "vector_dim": vector_dim,
                            "requested_k": requested_k,
                            "active_k": fit.active_k,
                            "vq_type": fit.distortion_type,
                            "seed": fit.seed,
                            "base_seed": case_seed,
                            "restarts": args.restarts,
                            "calibration_dataset": dataset,
                            "calibration_hash": calibration_hash,
                            "activation_samples": activations.shape[0],
                            "activation_total_samples": all_activations.shape[0],
                            "activation_split": "prefix_train",
                            "training_objective": float(fit.block_error.mean()),
                            "elapsed_seconds": time.time() - started,
                            "status": "PASS",
                        }
                    )
                except Exception as exc:
                    failures.append(
                        {
                            "artifact": row["artifact"],
                            "vector_dim": vector_dim,
                            "requested_k": requested_k,
                            "error": repr(exc),
                        }
                    )
    vq_experiment.write_csv(output_manifest, output_rows)
    vq_experiment.write_json(
        output_manifest.with_suffix(".metadata.json"),
        {"case_count": len(output_rows), "failures": failures},
    )
    print(f"ACTIVATION_AWARE_VQ_ARTIFACTS={len(output_rows)}")
    return 0 if output_rows and not failures else 2


if __name__ == "__main__":
    raise SystemExit(main())
