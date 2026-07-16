#!/usr/bin/env python3
"""Analyze fixed, entropy, local-palette, and escape rates for VQ artifacts."""

from __future__ import annotations

import argparse
import math
from pathlib import Path
from typing import Mapping

import numpy as np

if __package__:
    from . import vq_core
    from . import vq_experiment
else:
    import vq_core
    import vq_experiment


def index_stream_statistics(
    indices: np.ndarray,
    metadata: Mapping[str, object],
    active_ks: np.ndarray,
) -> dict[str, object]:
    """Summarize independent index streams without mixing product components."""
    idx = np.asarray(indices, dtype=np.int32)
    active = np.asarray(active_ks, dtype=np.int32).reshape(-1)
    if active.size == 0 or np.any(active <= 0):
        raise ValueError("active_ks must contain positive codebook sizes")

    product_count = (
        int(metadata["product_count"])
        if metadata.get("vq_type") == "product_mse"
        else 1
    )
    if active.size != product_count:
        raise ValueError("active_ks does not match the number of index streams")
    streams = idx.reshape(-1, product_count)

    entropy_sum = 0.0
    width_sum = 0
    used_sum = 0
    dead_sum = 0
    positive_counts: list[int] = []
    for component, active_k in enumerate(active.tolist()):
        values = streams[:, component]
        if values.size and (values.min() < 0 or values.max() >= active_k):
            raise ValueError("index stream references an inactive codeword")
        counts = np.bincount(values, minlength=active_k)
        used = int(np.count_nonzero(counts))
        entropy_sum += vq_core.entropy_bits(values)
        width_sum += 0 if active_k <= 1 else int(math.ceil(math.log2(active_k)))
        used_sum += used
        dead_sum += active_k - used
        positive_counts.extend(int(value) for value in counts[counts > 0])

    return {
        "index_count": int(idx.size),
        "index_stream_count": product_count,
        "global_index_entropy_bits": entropy_sum,
        "global_index_width_bits": width_sum,
        "used_codewords": used_sum,
        "dead_codewords": dead_sum,
        "min_usage": min(positive_counts) if positive_counts else 0,
        "max_usage": max(positive_counts) if positive_counts else 0,
    }


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser()
    parser.add_argument("--repo-root", type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument("--artifact-dirs", nargs="+", type=Path, default=[Path("work/vq_models")])
    parser.add_argument("--escape-fractions", nargs="+", type=float, default=[0.0, 0.01, 0.05, 0.10])
    parser.add_argument(
        "--rate-output", type=Path, default=Path("results/vq_rate_distortion.csv")
    )
    parser.add_argument(
        "--entropy-output", type=Path, default=Path("results/vq_index_entropy.csv")
    )
    parser.add_argument(
        "--palette-output", type=Path, default=Path("results/vq_local_palette.csv")
    )
    return parser


def main() -> int:
    args = build_parser().parse_args()
    repo_root = args.repo_root.resolve()
    artifact_paths = []
    for directory in args.artifact_dirs:
        resolved = directory if directory.is_absolute() else repo_root / directory
        artifact_paths.extend(vq_experiment.iter_vq_artifacts(resolved))
    if not artifact_paths:
        raise SystemExit("no VQ artifacts found")

    rate_rows = []
    entropy_rows = []
    palette_rows = []
    for artifact_path in sorted(set(artifact_paths)):
        codebook, indices, block_error, metadata = vq_experiment.load_vq_artifact(
            artifact_path
        )
        layout = vq_experiment.make_layout(metadata)
        active_ks = vq_experiment.load_active_ks(artifact_path, metadata)
        base = {
            "artifact_id": vq_experiment.artifact_id(metadata),
            "artifact": vq_experiment.repo_relative(artifact_path, repo_root),
            "model_checkpoint": metadata["model_checkpoint"],
            "model_id": metadata["model_id"],
            "layer_index": metadata["layer_index"],
            "projection": metadata["projection"],
            "tensor_sha256_16": metadata["tensor_sha256_16"],
            "region_sha256_16": metadata["region_sha256_16"],
            "region_shape": "x".join(str(value) for value in metadata["region_shape"]),
            "vector_dim": metadata["vector_dim"],
            "requested_k": metadata["requested_k"],
            "active_k": metadata["active_k"],
            "vq_type": metadata["vq_type"],
            "seed": metadata["seed"],
            "calibration_dataset": metadata["calibration_dataset"],
            "calibration_hash": metadata["calibration_hash"],
            "codebook_sha256_16": metadata["codebook_sha256_16"],
            "index_sha256_16": metadata["index_sha256_16"],
        }
        stream_stats = index_stream_statistics(indices, metadata, active_ks)
        entropy_rows.append(
            {
                **base,
                **stream_stats,
            }
        )
        for fraction in args.escape_fractions:
            mask = (
                None
                if fraction == 0.0
                else vq_core.choose_escape_mask(block_error, fraction)
            )
            if metadata["vq_type"] == "product_mse":
                rates = vq_core.product_rate_accounting(
                    indices,
                    codebook,
                    active_ks,
                    layout,
                    escape_mask=mask,
                )
            else:
                rates = vq_core.rate_accounting(
                    indices, codebook, layout, escape_mask=mask
                )
            rate_rows.append(
                {
                    **base,
                    "escape_fraction_requested": fraction,
                    **rates,
                    "raw_ternary_bpw": vq_core.LOG2_TRIT,
                    "below_1_58": rates["practical_bpw"] < 1.58,
                    "below_1_2": rates["practical_bpw"] < 1.2,
                }
            )
            palette_rows.append(
                {
                    **base,
                    "escape_fraction_requested": fraction,
                    "escape_fraction": rates["escape_fraction"],
                    "avg_local_palette": rates["avg_local_palette"],
                    "median_local_palette": rates["median_local_palette"],
                    "max_local_palette": rates["max_local_palette"],
                    "local_index_bits": rates["local_index_bits"],
                    "palette_map_bits": rates["palette_map_bits"],
                    "local_palette_bpw_formula": rates[
                        "local_palette_bpw_formula"
                    ],
                    "practical_bpw": rates["practical_bpw"],
                }
            )
    vq_experiment.write_csv(
        args.rate_output if args.rate_output.is_absolute() else repo_root / args.rate_output,
        rate_rows,
    )
    vq_experiment.write_csv(
        args.entropy_output if args.entropy_output.is_absolute() else repo_root / args.entropy_output,
        entropy_rows,
    )
    vq_experiment.write_csv(
        args.palette_output if args.palette_output.is_absolute() else repo_root / args.palette_output,
        palette_rows,
    )
    print(f"RATE_ROWS={len(rate_rows)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
