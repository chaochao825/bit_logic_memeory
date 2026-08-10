#!/usr/bin/env python3
"""Train task-weighted hierarchical VQ and exact-fallback hardware plans."""

from __future__ import annotations

import argparse
import json
import math
import time
from pathlib import Path

import numpy as np

if __package__:
    from . import hierarchical_vq
    from . import hierarchical_vq_experiment
    from . import vq_core
    from . import vq_experiment
else:
    import hierarchical_vq
    import hierarchical_vq_experiment
    import vq_core
    import vq_experiment


def task_signal_path_for(
    directory: Path,
    layer_index: int,
    projection: str,
) -> Path:
    return directory / f"layer{layer_index}_{projection}_task_signals.npz"


def activation_path_for(
    directory: Path,
    layer_index: int,
    projection: str,
) -> Path:
    return directory / f"layer{layer_index}_{projection}_activations.npz"


def load_calibration(
    *,
    task_signal_dir: Path | None,
    activation_dir: Path | None,
    layer_index: int,
    projection: str,
    expected_rows: int,
    expected_cols: int,
    row_indices: np.ndarray,
) -> tuple[np.ndarray, np.ndarray, str, str, Path, dict[str, object]]:
    metadata: dict[str, object] = {}
    if task_signal_dir is not None:
        path = task_signal_path_for(task_signal_dir, layer_index, projection)
        if path.is_file():
            with np.load(path, allow_pickle=False) as data:
                activations = np.asarray(data["activations"], dtype=np.float64)
                importance = np.asarray(
                    data["row_importance"], dtype=np.float64
                )
                metadata = json.loads(str(data["metadata_json"].item()))
            signal_type = str(metadata["signal_type"])
            dataset = str(metadata["dataset"])
        else:
            path = Path()
            activations = np.empty((0, expected_cols))
            importance = np.empty(0)
            signal_type = ""
            dataset = ""
    else:
        path = Path()
        activations = np.empty((0, expected_cols))
        importance = np.empty(0)
        signal_type = ""
        dataset = ""
    if activations.size == 0:
        if activation_dir is None:
            raise FileNotFoundError(
                f"no task signals for layer {layer_index} {projection}"
            )
        path = activation_path_for(activation_dir, layer_index, projection)
        with np.load(path, allow_pickle=False) as data:
            activations = np.asarray(data["activations"], dtype=np.float64)
            dataset = (
                str(data["dataset"].item())
                if "dataset" in data
                else "unknown"
            )
        importance = np.ones(expected_rows, dtype=np.float64)
        signal_type = "activation_only_fallback"
        metadata = {
            "signal_type": signal_type,
            "dataset": dataset,
            "row_importance_scope": "uniform",
        }
    if activations.ndim != 2 or activations.shape[1] != expected_cols:
        raise ValueError(
            f"calibration activation shape {activations.shape}, "
            f"expected [samples,{expected_cols}]"
        )
    selected_rows = np.asarray(row_indices, dtype=np.int32)
    if selected_rows.shape != (expected_rows,):
        raise ValueError("row_indices must identify every stored weight row")
    if importance.shape != (expected_rows,):
        if (
            importance.ndim != 1
            or selected_rows.size == 0
            or int(selected_rows.min()) < 0
            or int(selected_rows.max()) >= importance.size
        ):
            raise ValueError(
                f"row importance shape {importance.shape} cannot cover "
                f"stored rows {selected_rows.shape}"
            )
        importance = importance[selected_rows]
    return activations, importance, signal_type, dataset, path, metadata


def validate_calibration_only_importance(
    metadata: dict[str, object],
    *,
    calibration_samples: int,
    selection_samples: int,
    heldout_samples: int,
) -> None:
    scope = str(metadata.get("row_importance_scope", ""))
    if scope == "uniform":
        return
    if scope != "calibration_only":
        raise ValueError(
            "task-signal row importance is not marked calibration_only"
        )
    importance_samples = int(metadata.get("importance_activation_samples", -1))
    if importance_samples != calibration_samples:
        raise ValueError(
            "task-signal importance sample count must equal the calibration split"
        )
    if not bool(metadata.get("sequence_disjoint_calibration", False)):
        raise ValueError(
            "task-signal calibration and evaluation sequences are not disjoint"
        )
    if not bool(
        metadata.get("sequence_disjoint_calibration_selection_heldout", False)
    ):
        raise ValueError(
            "task-signal calibration, selection, and heldout sequences are not disjoint"
        )
    if int(metadata.get("selection_activation_samples", -1)) != selection_samples:
        raise ValueError("task-signal selection sample count does not match the split")
    if int(metadata.get("heldout_activation_samples", -1)) != heldout_samples:
        raise ValueError("task-signal heldout sample count does not match the split")
    expected_split = {
        "calibration": [0, calibration_samples],
        "selection": [
            calibration_samples,
            calibration_samples + selection_samples,
        ],
        "heldout": [
            calibration_samples + selection_samples,
            calibration_samples + selection_samples + heldout_samples,
        ],
    }
    if metadata.get("activation_split") != expected_split:
        raise ValueError("task-signal activation split does not match strict boundaries")


def split_activation_sets(
    activations: np.ndarray,
    *,
    calibration_fraction: float,
    selection_fraction: float,
) -> tuple[np.ndarray, np.ndarray, np.ndarray]:
    values = np.asarray(activations)
    if values.ndim != 2 or values.shape[0] < 3:
        raise ValueError("activations must contain at least three samples")
    if not 0.0 < calibration_fraction < 1.0:
        raise ValueError("calibration_fraction must be in (0, 1)")
    if not 0.0 < selection_fraction < 1.0:
        raise ValueError("selection_fraction must be in (0, 1)")
    if calibration_fraction + selection_fraction >= 1.0:
        raise ValueError("calibration and selection fractions must sum below 1")
    calibration_end = int(values.shape[0] * calibration_fraction)
    selection_end = calibration_end + int(values.shape[0] * selection_fraction)
    if calibration_end <= 0 or selection_end <= calibration_end:
        raise ValueError("calibration and selection splits must be non-empty")
    if selection_end >= values.shape[0]:
        raise ValueError("held-out split must be non-empty")
    return (
        values[:calibration_end],
        values[calibration_end:selection_end],
        values[selection_end:],
    )


def apply_row_importance_mode(
    importance: np.ndarray,
    signal_type: str,
    mode: str,
) -> tuple[np.ndarray, str]:
    values = np.asarray(importance, dtype=np.float64)
    if mode == "task":
        return values, signal_type
    if mode == "uniform":
        return np.ones_like(values), "activation_only_matched"
    raise ValueError(f"unsupported row importance mode {mode}")


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser()
    parser.add_argument("--repo-root", type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument(
        "--weight-manifest",
        type=Path,
        default=Path("results/vq_weight_manifest.csv"),
    )
    parser.add_argument("--task-signal-dir", type=Path)
    parser.add_argument("--activation-dir", type=Path)
    parser.add_argument(
        "--row-importance-mode",
        choices=["task", "uniform"],
        default="task",
        help=(
            "Use task-signal row weights or replace them with uniform weights "
            "while preserving the same activation samples."
        ),
    )
    parser.add_argument("--vector-dims", nargs="+", type=int, default=[8, 16])
    parser.add_argument("--global-codebook-sizes", nargs="+", type=int, default=[16, 32])
    parser.add_argument("--local-codebook-sizes", nargs="+", type=int, default=[4, 8])
    parser.add_argument("--cluster-counts", nargs="+", type=int, default=[2, 4])
    parser.add_argument("--head-limits", nargs="+", type=int, default=[8, 16, 32])
    parser.add_argument("--max-hamming-fractions", nargs="+", type=float, default=[0.0, 0.125])
    parser.add_argument(
        "--covariance-mode",
        choices=["activation_diag", "activation_full"],
        default="activation_diag",
    )
    parser.add_argument("--seed", type=int, default=20260717)
    parser.add_argument("--restarts", type=int, default=2)
    parser.add_argument("--calibration-fraction", type=float, default=0.5)
    parser.add_argument("--selection-fraction", type=float, default=0.25)
    parser.add_argument(
        "--require-calibration-only-importance",
        action=argparse.BooleanOptionalAction,
        default=False,
        help="Reject legacy task signals whose row importance saw evaluation data.",
    )
    parser.add_argument("--max-iterations", type=int, default=20)
    parser.add_argument("--max-train-blocks", type=int, default=100_000)
    parser.add_argument("--max-tensors", type=int)
    parser.add_argument("--lambda-rate", type=float, default=0.02)
    parser.add_argument("--lambda-head", type=float, default=0.01)
    parser.add_argument("--lambda-fallback", type=float, default=0.05)
    parser.add_argument(
        "--artifact-dir",
        type=Path,
        default=Path("work/hierarchical_vq_v2/models"),
    )
    parser.add_argument(
        "--training-manifest",
        type=Path,
        default=Path("results/hierarchical_vq_v2.csv"),
    )
    return parser


def main() -> int:
    args = build_parser().parse_args()
    if args.restarts <= 0:
        raise SystemExit("--restarts must be positive")
    if not 0.0 < args.calibration_fraction < 1.0:
        raise SystemExit("--calibration-fraction must be in (0, 1)")
    if not 0.0 < args.selection_fraction < 1.0:
        raise SystemExit("--selection-fraction must be in (0, 1)")
    if args.calibration_fraction + args.selection_fraction >= 1.0:
        raise SystemExit("calibration and selection fractions must sum below 1")
    repo_root = args.repo_root.resolve()

    def resolve(path: Path | None) -> Path | None:
        if path is None:
            return None
        return path if path.is_absolute() else repo_root / path

    manifest_path = resolve(args.weight_manifest)
    task_signal_dir = resolve(args.task_signal_dir)
    activation_dir = resolve(args.activation_dir)
    artifact_dir = resolve(args.artifact_dir)
    output_manifest = resolve(args.training_manifest)
    assert manifest_path is not None
    assert artifact_dir is not None
    assert output_manifest is not None
    rows = vq_experiment.read_csv(manifest_path)
    if args.max_tensors is not None:
        rows = rows[: args.max_tensors]
    output_rows = []
    failures = []
    artifact_dir.mkdir(parents=True, exist_ok=True)

    for manifest_row in rows:
        weight_path = vq_experiment.resolve_repo_path(
            manifest_row["artifact"], repo_root
        )
        matrix, row_indices, weight_meta = vq_experiment.load_weight_artifact(
            weight_path
        )
        layer_index = int(weight_meta["layer_index"])
        projection = str(weight_meta["projection"])
        try:
            (
                all_activations,
                row_importance,
                signal_type,
                dataset,
                signal_path,
                signal_metadata,
            ) = load_calibration(
                    task_signal_dir=task_signal_dir,
                    activation_dir=activation_dir,
                    layer_index=layer_index,
                    projection=projection,
                    expected_rows=matrix.shape[0],
                    expected_cols=matrix.shape[1],
                    row_indices=row_indices,
                )
            row_importance, signal_type = apply_row_importance_mode(
                row_importance,
                signal_type,
                args.row_importance_mode,
            )
            calibration, selection, heldout = split_activation_sets(
                all_activations,
                calibration_fraction=args.calibration_fraction,
                selection_fraction=args.selection_fraction,
            )
            if args.require_calibration_only_importance:
                validate_calibration_only_importance(
                    signal_metadata,
                    calibration_samples=calibration.shape[0],
                    selection_samples=selection.shape[0],
                    heldout_samples=heldout.shape[0],
                )
            calibration_hash = vq_experiment.matrix_sha256_16(calibration)
        except Exception as exc:
            failures.append(
                {"artifact": manifest_row["artifact"], "error": repr(exc)}
            )
            continue

        for vector_dim in args.vector_dims:
            blocks, layout = vq_core.blockify_rows(matrix, vector_dim)
            if args.covariance_mode == "activation_diag":
                covariance_diag = vq_core.covariance_from_activations(
                    calibration,
                    vector_dim,
                    diagonal_only=True,
                )
                covariance = None
            else:
                covariance_diag = None
                covariance = vq_core.covariance_from_activations(
                    calibration,
                    vector_dim,
                    diagonal_only=False,
                )
            for global_k in args.global_codebook_sizes:
                for local_k in args.local_codebook_sizes:
                    for cluster_count in args.cluster_counts:
                        started = time.time()
                        case_seed = (
                            args.seed
                            + layer_index * 100_003
                            + vector_dim * 1009
                            + global_k * 101
                            + local_k * 17
                            + cluster_count
                        )
                        try:
                            fits = [
                                hierarchical_vq.fit_hierarchical_ternary_vq(
                                    blocks,
                                    global_k=global_k,
                                    local_k=local_k,
                                    cluster_count=cluster_count,
                                    distortion_type=args.covariance_mode,
                                    covariance_diag=covariance_diag,
                                    covariance=covariance,
                                    row_importance=row_importance,
                                    seed=case_seed + restart * 1_000_003,
                                    max_iterations=args.max_iterations,
                                    max_train_blocks=args.max_train_blocks,
                                )
                                for restart in range(args.restarts)
                            ]
                            fit = min(fits, key=lambda value: value.objective)
                            for head_limit in args.head_limits:
                                for max_hamming in args.max_hamming_fractions:
                                    plan = hierarchical_vq.build_hardwired_hybrid_plan(
                                        blocks,
                                        fit,
                                        head_limit=head_limit,
                                        max_hamming_fraction=max_hamming,
                                        valid_dims=layout.valid_dims,
                                        covariance_diag=covariance_diag,
                                        covariance=covariance,
                                    )
                                    reconstructed_blocks = (
                                        hierarchical_vq.reconstruct_hybrid_blocks(
                                            blocks, plan
                                        )
                                    )
                                    reconstructed = vq_core.unblockify_rows(
                                        reconstructed_blocks, layout
                                    )
                                    selection_metrics = vq_core.reconstruction_metrics(
                                        matrix,
                                        reconstructed,
                                        activations=selection,
                                    )
                                    heldout_metrics = vq_core.reconstruction_metrics(
                                        matrix,
                                        reconstructed,
                                        activations=heldout,
                                    )
                                    rates = hierarchical_vq.hybrid_rate_accounting(
                                        plan, layout
                                    )
                                    proxy = hierarchical_vq.hybrid_gate_proxy(
                                        blocks,
                                        plan,
                                        valid_dims=layout.valid_dims,
                                    )
                                    joint_score = (
                                        selection_metrics["output_nmse"]
                                        + args.lambda_rate
                                        * rates["description_bpw"]
                                        + args.lambda_head
                                        * rates["head_entries"]
                                        / max(1.0, layout.rows * layout.group_count)
                                        + args.lambda_fallback
                                        * rates["fallback_fraction"]
                                    )
                                    provisional = {
                                        **weight_meta,
                                        "vector_dim": vector_dim,
                                        "global_k": global_k,
                                        "local_k": local_k,
                                        "cluster_count": cluster_count,
                                        "head_limit": head_limit,
                                        "max_hamming_fraction": max_hamming,
                                        "task_signal_type": signal_type,
                                        "seed": fit.seed,
                                    }
                                    artifact_path = artifact_dir / (
                                        hierarchical_vq_experiment.artifact_id(
                                            provisional
                                        )
                                        + ".npz"
                                    )
                                    metadata = (
                                        hierarchical_vq_experiment.save_hybrid_artifact(
                                            artifact_path,
                                            fit,
                                            plan,
                                            layout,
                                            weight_artifact=vq_experiment.repo_relative(
                                                weight_path, repo_root
                                            ),
                                            weight_metadata=weight_meta,
                                            task_signal_artifact=vq_experiment.repo_relative(
                                                signal_path, repo_root
                                            ),
                                            task_signal_type=signal_type,
                                            calibration_dataset=dataset,
                                            calibration_hash=calibration_hash,
                                            head_limit=head_limit,
                                            extra_metadata={
                                                "selection_activation_samples": int(
                                                    selection.shape[0]
                                                ),
                                                "heldout_activation_samples": int(
                                                    heldout.shape[0]
                                                ),
                                                "selection_output_nmse": selection_metrics[
                                                    "output_nmse"
                                                ],
                                                "heldout_output_nmse": heldout_metrics[
                                                    "output_nmse"
                                                ],
                                                "output_nmse": heldout_metrics[
                                                    "output_nmse"
                                                ],
                                                "joint_score_split": "selection",
                                                "weight_exact_fraction": heldout_metrics[
                                                    "weight_exact_fraction"
                                                ],
                                                "description_bpw": rates[
                                                    "description_bpw"
                                                ],
                                                "hardwired_fraction": rates[
                                                    "hardwired_fraction"
                                                ],
                                                "joint_score": joint_score,
                                            },
                                        )
                                    )
                                    output_rows.append(
                                        {
                                            "artifact_id": hierarchical_vq_experiment.artifact_id(
                                                metadata
                                            ),
                                            "artifact": vq_experiment.repo_relative(
                                                artifact_path, repo_root
                                            ),
                                            "model_checkpoint": metadata[
                                                "model_checkpoint"
                                            ],
                                            "layer_index": layer_index,
                                            "projection": projection,
                                            "vector_dim": vector_dim,
                                            "global_k": global_k,
                                            "global_active_k": metadata[
                                                "global_active_k"
                                            ],
                                            "local_k": local_k,
                                            "local_active_ks": json.dumps(
                                                metadata["local_active_ks"]
                                            ),
                                            "cluster_count": cluster_count,
                                            "head_limit": head_limit,
                                            "head_entries": rates["head_entries"],
                                            "max_hamming_fraction": max_hamming,
                                            "task_signal_type": signal_type,
                                            "distortion_type": fit.distortion_type,
                                            "fit_objective": fit.objective,
                                            "weight_exact_fraction": heldout_metrics[
                                                "weight_exact_fraction"
                                            ],
                                            "weight_mse": heldout_metrics["weight_mse"],
                                            "selection_output_nmse": selection_metrics[
                                                "output_nmse"
                                            ],
                                            "heldout_output_nmse": heldout_metrics[
                                                "output_nmse"
                                            ],
                                            "output_nmse": heldout_metrics["output_nmse"],
                                            "output_cosine": heldout_metrics[
                                                "output_cosine"
                                            ],
                                            "hardwired_fraction": rates[
                                                "hardwired_fraction"
                                            ],
                                            "fallback_fraction": rates[
                                                "fallback_fraction"
                                            ],
                                            "description_bpw": rates[
                                                "description_bpw"
                                            ],
                                            "head_payload_bits": rates[
                                                "head_payload_bits"
                                            ],
                                            "route_mode_bits": rates[
                                                "route_mode_bits"
                                            ],
                                            "route_index_bits": rates[
                                                "route_index_bits"
                                            ],
                                            "fallback_payload_bits": rates[
                                                "fallback_payload_bits"
                                            ],
                                            "direct_nonzero_terms": proxy[
                                                "direct_nonzero_terms"
                                            ],
                                            "hybrid_proxy_terms": proxy[
                                                "hybrid_proxy_terms"
                                            ],
                                            "term_reduction": proxy[
                                                "term_reduction"
                                            ],
                                            "joint_score": joint_score,
                                            "calibration_samples": calibration.shape[
                                                0
                                            ],
                                            "selection_samples": selection.shape[0],
                                            "heldout_samples": heldout.shape[0],
                                            "seed": fit.seed,
                                            "restarts": args.restarts,
                                            "elapsed_seconds": time.time()
                                            - started,
                                            "status": (
                                                "PASS"
                                                if math.isfinite(joint_score)
                                                else "FAIL"
                                            ),
                                        }
                                    )
                        except Exception as exc:
                            failures.append(
                                {
                                    "artifact": manifest_row["artifact"],
                                    "vector_dim": vector_dim,
                                    "global_k": global_k,
                                    "local_k": local_k,
                                    "cluster_count": cluster_count,
                                    "error": repr(exc),
                                }
                            )
    vq_experiment.write_csv(output_manifest, output_rows)
    vq_experiment.write_json(
        output_manifest.with_suffix(".metadata.json"),
        {
            "case_count": len(output_rows),
            "failure_count": len(failures),
            "failures": failures,
            "joint_score": {
                "lambda_rate": args.lambda_rate,
                "lambda_head": args.lambda_head,
                "lambda_fallback": args.lambda_fallback,
                "selection_split": "selection",
            },
            "activation_split": {
                "calibration_fraction": args.calibration_fraction,
                "selection_fraction": args.selection_fraction,
                "heldout_fraction": (
                    1.0 - args.calibration_fraction - args.selection_fraction
                ),
                "selection_uses_heldout": False,
            },
            "claim_boundary": (
                "task-aware means LM-loss-gradient row weighting; "
                "this is not end-to-end QAT"
            ),
        },
    )
    print(f"HIERARCHICAL_VQ_CASES={len(output_rows)}")
    return 0 if output_rows and not failures else 2


if __name__ == "__main__":
    raise SystemExit(main())
