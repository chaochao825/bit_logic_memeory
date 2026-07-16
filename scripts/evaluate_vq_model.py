#!/usr/bin/env python3
"""Evaluate VQ weight reconstruction and layer-output error."""

from __future__ import annotations

import argparse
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
    parser.add_argument("--artifact-dirs", nargs="+", type=Path, default=[Path("work/vq_models")])
    parser.add_argument("--activation-dir", type=Path)
    parser.add_argument(
        "--activation-split",
        choices=["all", "first_half", "second_half"],
        default="second_half",
    )
    parser.add_argument("--proxy-activation-samples", type=int, default=64)
    parser.add_argument("--escape-fractions", nargs="+", type=float, default=[0.0, 0.01, 0.05, 0.10])
    parser.add_argument("--seed", type=int, default=20260716)
    parser.add_argument(
        "--output", type=Path, default=Path("results/vq_layer_output_error.csv")
    )
    return parser


def load_or_make_activations(
    repo_root: Path,
    activation_dir: Path | None,
    metadata: dict[str, object],
    cols: int,
    sample_count: int,
    seed: int,
    activation_split: str,
) -> tuple[np.ndarray, str, str]:
    if activation_dir is not None:
        directory = (
            activation_dir if activation_dir.is_absolute() else repo_root / activation_dir
        )
        path = directory / (
            f"layer{metadata['layer_index']}_{metadata['projection']}_activations.npz"
        )
        if path.exists():
            with np.load(path, allow_pickle=False) as data:
                activations = np.asarray(data["activations"], dtype=np.float64)
                dataset = (
                    str(data["dataset"].item()) if "dataset" in data else "unknown"
                )
            if activations.shape[1] != cols:
                raise ValueError(f"activation width mismatch in {path}")
            if activation_split == "first_half":
                activations = activations[: max(1, activations.shape[0] // 2)]
            elif activation_split == "second_half":
                activations = activations[activations.shape[0] // 2 :]
                if not activations.size:
                    raise ValueError(f"second-half activation split is empty in {path}")
            return (
                activations,
                f"{dataset}:split={activation_split}",
                vq_experiment.matrix_sha256_16(activations),
            )
    rng = np.random.default_rng(seed)
    activations = rng.standard_normal((sample_count, cols))
    return (
        activations,
        "deterministic_gaussian_proxy_not_model_calibration",
        vq_experiment.matrix_sha256_16(activations),
    )


def main() -> int:
    args = build_parser().parse_args()
    repo_root = args.repo_root.resolve()
    paths = []
    for directory in args.artifact_dirs:
        resolved = directory if directory.is_absolute() else repo_root / directory
        paths.extend(vq_experiment.iter_vq_artifacts(resolved))
    if not paths:
        raise SystemExit("no VQ artifacts found")
    output_rows = []
    for artifact_path in sorted(set(paths)):
        codebook, indices, block_error, metadata = vq_experiment.load_vq_artifact(
            artifact_path
        )
        active_ks = vq_experiment.load_active_ks(artifact_path, metadata)
        weight_path = vq_experiment.resolve_repo_path(
            str(metadata["weight_artifact"]), repo_root
        )
        matrix, _, weight_metadata = vq_experiment.load_weight_artifact(weight_path)
        if weight_metadata["region_sha256_16"] != metadata["region_sha256_16"]:
            raise ValueError(f"weight/VQ artifact hash mismatch for {artifact_path}")
        blocks, layout = vq_core.blockify_rows(matrix, int(metadata["vector_dim"]))
        activation_seed = (
            args.seed
            + int(metadata["layer_index"]) * 100_003
            + int(metadata["vector_dim"]) * 1009
        )
        activations, dataset, calibration_hash = load_or_make_activations(
            repo_root,
            args.activation_dir,
            metadata,
            matrix.shape[1],
            args.proxy_activation_samples,
            activation_seed,
            args.activation_split,
        )
        for fraction in args.escape_fractions:
            mask = vq_core.choose_escape_mask(block_error, fraction)
            if metadata["vq_type"] == "product_mse":
                reconstructed_blocks = vq_core.reconstruct_product_with_escape(
                    blocks, codebook, indices, active_ks, mask
                )
            else:
                reconstructed_blocks = vq_core.reconstruct_with_escape(
                    blocks, codebook, indices, mask
                )
            reconstructed = vq_core.unblockify_rows(reconstructed_blocks, layout)
            metrics = vq_core.reconstruction_metrics(
                matrix, reconstructed, activations=activations
            )
            if metadata["vq_type"] == "product_mse":
                rates = vq_core.product_rate_accounting(
                    indices,
                    codebook,
                    active_ks,
                    layout,
                    escape_mask=None if fraction == 0.0 else mask,
                )
            else:
                rates = vq_core.rate_accounting(
                    indices,
                    codebook,
                    layout,
                    escape_mask=None if fraction == 0.0 else mask,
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
                    "vector_dim": metadata["vector_dim"],
                    "requested_k": metadata["requested_k"],
                    "active_k": metadata["active_k"],
                    "vq_type": metadata["vq_type"],
                    "escape_fraction_requested": fraction,
                    "escape_fraction": rates["escape_fraction"],
                    "practical_bpw": rates["practical_bpw"],
                    "calibration_dataset": dataset,
                    "calibration_hash": calibration_hash,
                    "activation_samples": activations.shape[0],
                    **metrics,
                    "status": "PASS",
                }
            )
    output_path = args.output if args.output.is_absolute() else repo_root / args.output
    vq_experiment.write_csv(output_path, output_rows)
    print(f"OUTPUT_ERROR_ROWS={len(output_rows)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
