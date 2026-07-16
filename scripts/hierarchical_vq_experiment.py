#!/usr/bin/env python3
"""Artifact I/O for hierarchical VQ and hardwired hybrid plans."""

from __future__ import annotations

import json
import time
from pathlib import Path
from typing import Mapping, Optional

import numpy as np

if __package__:
    from . import hierarchical_vq
    from . import vq_core
    from . import vq_experiment
else:
    import hierarchical_vq
    import vq_core
    import vq_experiment


ARTIFACT_VERSION = 2


def _pack_codebooks(
    codebooks: tuple[np.ndarray, ...],
    vector_dim: int,
) -> tuple[np.ndarray, np.ndarray]:
    active = np.asarray([book.shape[0] for book in codebooks], dtype=np.int32)
    maximum = int(active.max()) if active.size else 0
    packed = np.zeros((len(codebooks), maximum, vector_dim), dtype=np.int8)
    for index, codebook in enumerate(codebooks):
        packed[index, : codebook.shape[0]] = codebook
    return packed, active


def _unpack_codebooks(
    packed: np.ndarray,
    active: np.ndarray,
) -> tuple[np.ndarray, ...]:
    return tuple(
        packed[index, : int(count)].astype(np.int8, copy=True)
        for index, count in enumerate(active)
    )


def artifact_id(metadata: Mapping[str, object]) -> str:
    hamming = str(metadata["max_hamming_fraction"]).replace(".", "p")
    return vq_experiment.sanitize_id(
        f"layer{metadata['layer_index']}_{metadata['projection']}"
        f"_d{metadata['vector_dim']}_kg{metadata['global_k']}"
        f"_kl{metadata['local_k']}_q{metadata['cluster_count']}"
        f"_l{metadata['head_limit']}_h{hamming}"
        f"_{metadata['task_signal_type']}_s{metadata['seed']}"
    )


def save_hybrid_artifact(
    path: Path,
    fit: hierarchical_vq.HierarchicalVQFit,
    plan: hierarchical_vq.HardwiredHybridPlan,
    layout: vq_core.BlockLayout,
    *,
    weight_artifact: str,
    weight_metadata: Mapping[str, object],
    task_signal_artifact: str,
    task_signal_type: str,
    calibration_dataset: str,
    calibration_hash: str,
    head_limit: int,
    extra_metadata: Optional[Mapping[str, object]] = None,
) -> dict[str, object]:
    vector_dim = layout.vector_dim
    local_codebooks, local_active = _pack_codebooks(
        tuple(local.codebook for local in fit.local_fits),
        vector_dim,
    )
    local_heads, local_head_active = _pack_codebooks(
        plan.local_head_codebooks,
        vector_dim,
    )
    local_source_ids = np.full(local_head_active.shape + (int(local_head_active.max()) if local_head_active.size else 0,), -1, dtype=np.int32)
    for cluster, values in enumerate(plan.local_head_source_ids):
        local_source_ids[cluster, : values.size] = values
    metadata: dict[str, object] = {
        "artifact_version": ARTIFACT_VERSION,
        "generated_at": time.strftime("%Y-%m-%d %H:%M:%S"),
        "model_checkpoint": weight_metadata["model_checkpoint"],
        "model_id": weight_metadata["model_id"],
        "layer_index": int(weight_metadata["layer_index"]),
        "projection": weight_metadata["projection"],
        "tensor_key": weight_metadata["tensor_key"],
        "tensor_sha256_16": weight_metadata["tensor_sha256_16"],
        "region_sha256_16": weight_metadata["region_sha256_16"],
        "region_shape": weight_metadata["region_shape"],
        "row_selection": weight_metadata["row_selection"],
        "ternary_rule": weight_metadata["ternary_rule"],
        "ternary_scale": float(weight_metadata["ternary_scale"]),
        "weight_artifact": weight_artifact,
        "task_signal_artifact": task_signal_artifact,
        "task_signal_type": task_signal_type,
        "calibration_dataset": calibration_dataset,
        "calibration_hash": calibration_hash,
        "vector_dim": vector_dim,
        "group_count": layout.group_count,
        "global_k": int(fit.global_fit.requested_k),
        "global_active_k": int(fit.global_fit.active_k),
        "local_k": int(max(local.requested_k for local in fit.local_fits)),
        "local_active_ks": [int(value) for value in local_active],
        "cluster_count": len(fit.local_fits),
        "head_limit": int(head_limit),
        "head_entries": int(
            plan.global_head_codebook.shape[0] + local_head_active.sum()
        ),
        "global_head_entries": int(plan.global_head_codebook.shape[0]),
        "local_head_entries": int(local_head_active.sum()),
        "max_hamming_fraction": float(plan.max_hamming_fraction),
        "distortion_type": fit.distortion_type,
        "fit_objective": float(fit.objective),
        "seed": int(fit.seed),
        "global_codebook_sha256_16": vq_core.codebook_sha256_16(
            fit.global_fit.codebook
        ),
        "local_codebook_sha256_16": vq_core.codebook_sha256_16(
            local_codebooks
        ),
        "route_sha256_16": vq_experiment.matrix_sha256_16(plan.route_kind),
        "route_index_sha256_16": vq_experiment.matrix_sha256_16(
            plan.route_index
        ),
    }
    if extra_metadata:
        metadata.update(dict(extra_metadata))
    path.parent.mkdir(parents=True, exist_ok=True)
    np.savez_compressed(
        path,
        global_codebook=fit.global_fit.codebook,
        local_codebooks=local_codebooks,
        local_active_ks=local_active,
        group_clusters=fit.group_clusters,
        source_kind=fit.source_kind,
        source_index=fit.source_index,
        fit_block_error=fit.block_error,
        row_importance=fit.row_importance,
        global_head_codebook=plan.global_head_codebook,
        global_head_source_ids=plan.global_head_source_ids,
        local_head_codebooks=local_heads,
        local_head_active_ks=local_head_active,
        local_head_source_ids=local_source_ids,
        route_kind=plan.route_kind,
        route_index=plan.route_index,
        plan_block_error=plan.block_error,
        hamming_fraction=plan.hamming_fraction,
        selected_source_kind=plan.selected_source_kind,
        selected_source_cluster=plan.selected_source_cluster,
        selected_source_id=plan.selected_source_id,
        selected_frequency=plan.selected_frequency,
        selected_reuse_score=plan.selected_reuse_score,
        valid_dims=layout.valid_dims,
        metadata_json=np.asarray(json.dumps(metadata, sort_keys=True)),
    )
    return metadata


def load_hybrid_artifact(
    path: Path,
    *,
    original_blocks: Optional[np.ndarray] = None,
) -> tuple[hierarchical_vq.HardwiredHybridPlan, dict[str, object]]:
    with np.load(path, allow_pickle=False) as data:
        metadata = json.loads(str(data["metadata_json"].item()))
        global_codebook = data["global_codebook"].astype(np.int8, copy=False)
        local_codebooks = data["local_codebooks"].astype(np.int8, copy=False)
        local_active = data["local_active_ks"].astype(np.int32, copy=False)
        global_head = data["global_head_codebook"].astype(np.int8, copy=False)
        local_heads = data["local_head_codebooks"].astype(np.int8, copy=False)
        local_head_active = data["local_head_active_ks"].astype(
            np.int32, copy=False
        )
        local_source = data["local_head_source_ids"].astype(np.int32, copy=False)
        route_kind = data["route_kind"].astype(np.int8, copy=False)
        route_index = data["route_index"].astype(np.int32, copy=False)
        plan = hierarchical_vq.HardwiredHybridPlan(
            global_head_codebook=global_head.copy(),
            global_head_source_ids=data["global_head_source_ids"].astype(
                np.int32, copy=True
            ),
            local_head_codebooks=_unpack_codebooks(
                local_heads, local_head_active
            ),
            local_head_source_ids=tuple(
                local_source[index, : int(count)].copy()
                for index, count in enumerate(local_head_active)
            ),
            group_clusters=data["group_clusters"].astype(np.int32, copy=True),
            route_kind=route_kind.copy(),
            route_index=route_index.copy(),
            fallback_blocks=np.zeros(
                route_kind.shape + (global_codebook.shape[1],),
                dtype=np.int8,
            ),
            block_error=data["plan_block_error"].astype(np.float64, copy=True),
            hamming_fraction=data["hamming_fraction"].astype(
                np.float64, copy=True
            ),
            selected_source_kind=data["selected_source_kind"].astype(
                np.int8, copy=True
            ),
            selected_source_cluster=data["selected_source_cluster"].astype(
                np.int32, copy=True
            ),
            selected_source_id=data["selected_source_id"].astype(
                np.int32, copy=True
            ),
            selected_frequency=data["selected_frequency"].astype(
                np.int64, copy=True
            ),
            selected_reuse_score=data["selected_reuse_score"].astype(
                np.float64, copy=True
            ),
            max_hamming_fraction=float(metadata["max_hamming_fraction"]),
            distortion_type=str(metadata["distortion_type"]),
        )
    vq_core.validate_ternary(global_codebook, "global codebook")
    vq_core.validate_ternary(local_codebooks, "local codebooks")
    if (
        vq_core.codebook_sha256_16(global_codebook)
        != metadata["global_codebook_sha256_16"]
    ):
        raise ValueError(f"global codebook hash mismatch in {path}")
    if (
        vq_core.codebook_sha256_16(local_codebooks)
        != metadata["local_codebook_sha256_16"]
    ):
        raise ValueError(f"local codebook hash mismatch in {path}")
    if vq_experiment.matrix_sha256_16(route_kind) != metadata["route_sha256_16"]:
        raise ValueError(f"route hash mismatch in {path}")
    if (
        vq_experiment.matrix_sha256_16(route_index)
        != metadata["route_index_sha256_16"]
    ):
        raise ValueError(f"route index hash mismatch in {path}")
    if original_blocks is not None:
        original = vq_core.validate_ternary(
            original_blocks, "original_blocks"
        )
        if original.shape != plan.fallback_blocks.shape:
            raise ValueError("original block shape does not match artifact")
        plan.fallback_blocks = np.where(
            plan.route_kind[:, :, None] == hierarchical_vq.ROUTE_FALLBACK,
            original,
            0,
        ).astype(np.int8)
    return plan, metadata
