#!/usr/bin/env python3
"""Task-weighted hierarchical ternary VQ with exact direct fallback."""

from __future__ import annotations

import math
from dataclasses import dataclass
from typing import Dict, Optional, Sequence, Tuple

import numpy as np

if __package__:
    from . import vq_core
else:
    import vq_core


ROUTE_FALLBACK = 0
ROUTE_GLOBAL = 1
ROUTE_LOCAL = 2


@dataclass
class HierarchicalVQFit:
    global_fit: vq_core.VQFit
    local_fits: tuple[vq_core.VQFit, ...]
    group_clusters: np.ndarray
    source_kind: np.ndarray
    source_index: np.ndarray
    block_error: np.ndarray
    row_importance: np.ndarray
    distortion_type: str
    objective: float
    seed: int


@dataclass
class HardwiredHybridPlan:
    global_head_codebook: np.ndarray
    global_head_source_ids: np.ndarray
    local_head_codebooks: tuple[np.ndarray, ...]
    local_head_source_ids: tuple[np.ndarray, ...]
    group_clusters: np.ndarray
    route_kind: np.ndarray
    route_index: np.ndarray
    fallback_blocks: np.ndarray
    block_error: np.ndarray
    hamming_fraction: np.ndarray
    selected_source_kind: np.ndarray
    selected_source_cluster: np.ndarray
    selected_source_id: np.ndarray
    selected_frequency: np.ndarray
    selected_reuse_score: np.ndarray
    max_hamming_fraction: float
    distortion_type: str


def _normalized_row_importance(
    row_importance: Optional[np.ndarray],
    rows: int,
) -> np.ndarray:
    if row_importance is None:
        return np.ones(rows, dtype=np.float64)
    values = np.asarray(row_importance, dtype=np.float64)
    if values.shape != (rows,):
        raise ValueError(f"row_importance must have shape {(rows,)}")
    if not np.isfinite(values).all() or np.any(values < 0.0):
        raise ValueError("row_importance must be finite and non-negative")
    mean = float(values.mean())
    if mean <= 0.0:
        raise ValueError("row_importance must have positive mean")
    return np.maximum(values / mean, 1e-8)


def _group_features(
    blocks: np.ndarray,
    covariance_diag: Optional[np.ndarray],
    covariance: Optional[np.ndarray],
) -> np.ndarray:
    rows, groups, vector_dim = blocks.shape
    if covariance_diag is not None:
        diagonal = np.asarray(covariance_diag, dtype=np.float64)
    elif covariance is not None:
        full = np.asarray(covariance, dtype=np.float64)
        diagonal = np.diagonal(full, axis1=1, axis2=2)
    else:
        features = []
        for value in (-1, 0, 1):
            features.append(np.mean(blocks == value, axis=0).T)
        return np.concatenate(features, axis=0).T
    if diagonal.shape != (groups, vector_dim):
        raise ValueError(
            f"activation statistics must have shape {(groups, vector_dim)}"
        )
    logged = np.log(np.maximum(diagonal, 1e-12))
    profile = logged - logged.mean(axis=1, keepdims=True)
    magnitude = logged.mean(axis=1, keepdims=True)
    return np.concatenate([profile, magnitude], axis=1)


def cluster_groups(
    features: np.ndarray,
    cluster_count: int,
    *,
    seed: int = 20260717,
    max_iterations: int = 50,
) -> tuple[np.ndarray, np.ndarray]:
    """Cluster input groups deterministically and canonicalize cluster IDs."""
    x = np.asarray(features, dtype=np.float64)
    if x.ndim != 2 or x.shape[0] == 0:
        raise ValueError("features must be a non-empty rank-2 matrix")
    if not np.isfinite(x).all():
        raise ValueError("features must be finite")
    if cluster_count <= 0:
        raise ValueError("cluster_count must be positive")
    k = min(int(cluster_count), x.shape[0])
    scale = x.std(axis=0)
    normalized = (x - x.mean(axis=0)) / np.where(scale > 1e-12, scale, 1.0)
    rng = np.random.default_rng(seed)
    first = int(rng.integers(0, normalized.shape[0]))
    selected = [first]
    distances = np.sum(
        (normalized - normalized[first : first + 1]) ** 2,
        axis=1,
    )
    for _ in range(1, k):
        probabilities = np.maximum(distances, 0.0)
        probabilities[selected] = 0.0
        total = float(probabilities.sum())
        if total <= 0.0:
            remaining = np.setdiff1d(
                np.arange(normalized.shape[0]),
                np.asarray(selected),
            )
            next_index = int(remaining[0])
        else:
            next_index = int(
                rng.choice(normalized.shape[0], p=probabilities / total)
            )
        selected.append(next_index)
        new_distance = np.sum(
            (normalized - normalized[next_index : next_index + 1]) ** 2,
            axis=1,
        )
        distances = np.minimum(distances, new_distance)
    centroids = normalized[np.asarray(selected)].copy()
    labels = np.zeros(normalized.shape[0], dtype=np.int32)
    for _ in range(max(1, max_iterations)):
        distance_matrix = np.sum(
            (normalized[:, None, :] - centroids[None, :, :]) ** 2,
            axis=2,
        )
        updated_labels = np.argmin(distance_matrix, axis=1).astype(np.int32)
        for cluster in range(k):
            if np.any(updated_labels == cluster):
                continue
            nearest = distance_matrix[
                np.arange(normalized.shape[0]), updated_labels
            ]
            donor = int(np.argmax(nearest))
            updated_labels[donor] = cluster
        updated_centroids = np.stack(
            [normalized[updated_labels == cluster].mean(axis=0) for cluster in range(k)]
        )
        if np.array_equal(updated_labels, labels) and np.allclose(
            updated_centroids, centroids
        ):
            labels = updated_labels
            centroids = updated_centroids
            break
        labels = updated_labels
        centroids = updated_centroids

    order = sorted(
        range(k),
        key=lambda cluster: int(np.flatnonzero(labels == cluster)[0]),
    )
    remap = np.empty(k, dtype=np.int32)
    remap[np.asarray(order, dtype=np.int32)] = np.arange(k, dtype=np.int32)
    return remap[labels], centroids[np.asarray(order)]


def fit_hierarchical_ternary_vq(
    blocks: np.ndarray,
    *,
    global_k: int,
    local_k: int,
    cluster_count: int,
    distortion_type: str = "mse",
    covariance_diag: Optional[np.ndarray] = None,
    covariance: Optional[np.ndarray] = None,
    row_importance: Optional[np.ndarray] = None,
    seed: int = 20260717,
    max_iterations: int = 30,
    max_train_blocks: int = 200_000,
    chunk_size: int = 4096,
) -> HierarchicalVQFit:
    """Fit a global codebook plus one local codebook per group cluster."""
    tensor = vq_core.validate_ternary(blocks, "blocks")
    if tensor.ndim != 3:
        raise ValueError("blocks must have shape [rows, groups, vector_dim]")
    rows, groups, _ = tensor.shape
    if groups == 0:
        raise ValueError("blocks must contain at least one input group")
    if global_k <= 0 or local_k <= 0:
        raise ValueError("global_k and local_k must be positive")
    importance = _normalized_row_importance(row_importance, rows)
    flat, group_ids = vq_core.flatten_blocks(tensor)
    sample_weights = np.repeat(importance, groups)
    features = _group_features(tensor, covariance_diag, covariance)
    group_clusters, _ = cluster_groups(
        features,
        cluster_count,
        seed=seed + 17,
    )
    global_fit = vq_core.fit_ternary_vq(
        flat,
        group_ids,
        global_k,
        distortion_type=distortion_type,
        covariance_diag=covariance_diag,
        covariance=covariance,
        sample_weights=sample_weights,
        seed=seed,
        max_iterations=max_iterations,
        max_train_blocks=max_train_blocks,
        chunk_size=chunk_size,
    )

    local_fits = []
    source_kind = np.full(flat.shape[0], ROUTE_GLOBAL, dtype=np.int8)
    source_index = global_fit.indices.astype(np.int32, copy=True)
    block_error = global_fit.block_error.astype(np.float64, copy=True)
    block_clusters = group_clusters[group_ids]
    for cluster in range(int(group_clusters.max()) + 1):
        mask = block_clusters == cluster
        cluster_group_ids = np.flatnonzero(group_clusters == cluster)
        compact_group_map = np.full(groups, -1, dtype=np.int32)
        compact_group_map[cluster_group_ids] = np.arange(
            cluster_group_ids.size, dtype=np.int32
        )
        local_group_ids = compact_group_map[group_ids[mask]]
        local_diag = (
            np.asarray(covariance_diag)[cluster_group_ids]
            if covariance_diag is not None
            else None
        )
        local_covariance = (
            np.asarray(covariance)[cluster_group_ids]
            if covariance is not None
            else None
        )
        local_fit = vq_core.fit_ternary_vq(
            flat[mask],
            local_group_ids,
            local_k,
            distortion_type=distortion_type,
            covariance_diag=local_diag,
            covariance=local_covariance,
            sample_weights=sample_weights[mask],
            seed=seed + (cluster + 1) * 1_000_003,
            max_iterations=max_iterations,
            max_train_blocks=max_train_blocks,
            chunk_size=chunk_size,
        )
        local_fits.append(local_fit)
        local_indices, local_error = vq_core.assign_codewords(
            flat[mask],
            local_fit.codebook,
            local_group_ids,
            distortion_type=distortion_type,
            covariance_diag=local_diag,
            covariance=local_covariance,
            sample_weights=sample_weights[mask],
            chunk_size=chunk_size,
        )
        choose_local = local_error < block_error[mask] - 1e-12
        selected_positions = np.flatnonzero(mask)[choose_local]
        source_kind[selected_positions] = ROUTE_LOCAL
        source_index[selected_positions] = local_indices[choose_local]
        block_error[selected_positions] = local_error[choose_local]

    objective = float(block_error.sum() / sample_weights.sum())
    return HierarchicalVQFit(
        global_fit=global_fit,
        local_fits=tuple(local_fits),
        group_clusters=group_clusters,
        source_kind=source_kind.reshape(rows, groups),
        source_index=source_index.reshape(rows, groups),
        block_error=block_error.reshape(rows, groups),
        row_importance=importance,
        distortion_type=distortion_type,
        objective=objective,
        seed=int(seed),
    )


def reconstruct_hierarchical_blocks(fit: HierarchicalVQFit) -> np.ndarray:
    rows, groups = fit.source_kind.shape
    vector_dim = fit.global_fit.codebook.shape[1]
    reconstructed = np.empty((rows, groups, vector_dim), dtype=np.int8)
    for row in range(rows):
        for group in range(groups):
            source_id = int(fit.source_index[row, group])
            if int(fit.source_kind[row, group]) == ROUTE_GLOBAL:
                reconstructed[row, group] = fit.global_fit.codebook[source_id]
            elif int(fit.source_kind[row, group]) == ROUTE_LOCAL:
                cluster = int(fit.group_clusters[group])
                reconstructed[row, group] = fit.local_fits[cluster].codebook[
                    source_id
                ]
            else:
                raise ValueError("hierarchical fit contains an invalid source kind")
    return reconstructed


def _candidate_key(
    fit: HierarchicalVQFit,
    row: int,
    group: int,
) -> tuple[int, int, int]:
    kind = int(fit.source_kind[row, group])
    cluster = (
        -1 if kind == ROUTE_GLOBAL else int(fit.group_clusters[group])
    )
    return kind, cluster, int(fit.source_index[row, group])


def _candidate_codeword(
    fit: HierarchicalVQFit,
    key: tuple[int, int, int],
) -> np.ndarray:
    kind, cluster, source_id = key
    if kind == ROUTE_GLOBAL:
        return fit.global_fit.codebook[source_id]
    if kind == ROUTE_LOCAL:
        return fit.local_fits[cluster].codebook[source_id]
    raise ValueError(f"unsupported candidate kind {kind}")


def _valid_hamming_fraction(
    original: np.ndarray,
    reconstructed: np.ndarray,
    valid_dim: int,
) -> float:
    return float(
        np.mean(original[:valid_dim] != reconstructed[:valid_dim])
    )


def build_hardwired_hybrid_plan(
    original_blocks: np.ndarray,
    fit: HierarchicalVQFit,
    *,
    head_limit: int,
    max_hamming_fraction: float,
    valid_dims: Optional[np.ndarray] = None,
    covariance_diag: Optional[np.ndarray] = None,
    covariance: Optional[np.ndarray] = None,
    selector_term_penalty: float = 0.0,
    chunk_size: int = 4096,
) -> HardwiredHybridPlan:
    """Choose frequent codewords for hardware and route all other blocks direct."""
    original = vq_core.validate_ternary(original_blocks, "original_blocks")
    rows, groups, vector_dim = original.shape
    if fit.source_kind.shape != (rows, groups):
        raise ValueError("fit and original block shapes do not match")
    if head_limit <= 0:
        raise ValueError("head_limit must be positive")
    if not 0.0 <= max_hamming_fraction <= 1.0:
        raise ValueError("max_hamming_fraction must be in [0, 1]")
    if valid_dims is None:
        valid = np.full(groups, vector_dim, dtype=np.int32)
    else:
        valid = np.asarray(valid_dims, dtype=np.int32)
        if valid.shape != (groups,) or np.any(valid <= 0) or np.any(valid > vector_dim):
            raise ValueError("valid_dims contains an invalid group width")

    candidate_stats: Dict[tuple[int, int, int], list[float]] = {}
    for row in range(rows):
        for group in range(groups):
            key = _candidate_key(fit, row, group)
            codeword = _candidate_codeword(fit, key)
            hamming = _valid_hamming_fraction(
                original[row, group],
                codeword,
                int(valid[group]),
            )
            if hamming > max_hamming_fraction + 1e-12:
                continue
            stats = candidate_stats.setdefault(key, [0.0, 0.0])
            stats[0] += 1.0
            stats[1] += float(
                np.count_nonzero(original[row, group, : int(valid[group])])
            )

    ranked = []
    for key, (frequency, direct_terms) in candidate_stats.items():
        codeword_terms = float(np.count_nonzero(_candidate_codeword(fit, key)))
        reuse_score = (
            direct_terms
            - codeword_terms
            - selector_term_penalty * frequency
        )
        ranked.append((key, frequency, reuse_score))
    ranked.sort(
        key=lambda item: (
            -item[2],
            -item[1],
            item[0][0],
            item[0][1],
            item[0][2],
        )
    )
    selected = ranked[:head_limit]

    global_entries = []
    global_source_ids = []
    local_entries: list[list[np.ndarray]] = [
        [] for _ in fit.local_fits
    ]
    local_source_ids: list[list[int]] = [
        [] for _ in fit.local_fits
    ]
    for key, _, _ in selected:
        kind, cluster, source_id = key
        if kind == ROUTE_GLOBAL:
            global_entries.append(_candidate_codeword(fit, key))
            global_source_ids.append(source_id)
        else:
            local_entries[cluster].append(_candidate_codeword(fit, key))
            local_source_ids[cluster].append(source_id)
    global_head = (
        np.stack(global_entries).astype(np.int8)
        if global_entries
        else np.zeros((0, vector_dim), dtype=np.int8)
    )
    local_heads = tuple(
        np.stack(entries).astype(np.int8)
        if entries
        else np.zeros((0, vector_dim), dtype=np.int8)
        for entries in local_entries
    )

    route_kind = np.full((rows, groups), ROUTE_FALLBACK, dtype=np.int8)
    route_index = np.zeros((rows, groups), dtype=np.int32)
    block_error = np.zeros((rows, groups), dtype=np.float64)
    hamming_fraction = np.zeros((rows, groups), dtype=np.float64)
    flat, group_ids = vq_core.flatten_blocks(original)
    sample_weights = np.repeat(fit.row_importance, groups)
    block_clusters = fit.group_clusters[group_ids]
    for cluster in range(len(local_heads)):
        available = []
        route_descriptors: list[tuple[int, int]] = []
        for index, codeword in enumerate(global_head):
            available.append(codeword)
            route_descriptors.append((ROUTE_GLOBAL, index))
        for index, codeword in enumerate(local_heads[cluster]):
            available.append(codeword)
            route_descriptors.append((ROUTE_LOCAL, index))
        if not available:
            continue
        mask = block_clusters == cluster
        cluster_group_ids = np.flatnonzero(fit.group_clusters == cluster)
        compact_group_map = np.full(groups, -1, dtype=np.int32)
        compact_group_map[cluster_group_ids] = np.arange(
            cluster_group_ids.size, dtype=np.int32
        )
        local_group_ids = compact_group_map[group_ids[mask]]
        local_diag = (
            np.asarray(covariance_diag)[cluster_group_ids]
            if covariance_diag is not None
            else None
        )
        local_covariance = (
            np.asarray(covariance)[cluster_group_ids]
            if covariance is not None
            else None
        )
        available_codebook = np.stack(available).astype(np.int8)
        assigned, errors = vq_core.assign_codewords(
            flat[mask],
            available_codebook,
            local_group_ids,
            distortion_type=fit.distortion_type,
            covariance_diag=local_diag,
            covariance=local_covariance,
            sample_weights=sample_weights[mask],
            chunk_size=chunk_size,
        )
        flat_positions = np.flatnonzero(mask)
        for local_position, flat_position in enumerate(flat_positions):
            row = int(flat_position // groups)
            group = int(flat_position % groups)
            code_index = int(assigned[local_position])
            codeword = available_codebook[code_index]
            hamming = _valid_hamming_fraction(
                original[row, group],
                codeword,
                int(valid[group]),
            )
            if hamming <= max_hamming_fraction + 1e-12:
                kind, bank_index = route_descriptors[code_index]
                route_kind[row, group] = kind
                route_index[row, group] = bank_index
                block_error[row, group] = errors[local_position]
                hamming_fraction[row, group] = hamming

    fallback = route_kind == ROUTE_FALLBACK
    fallback_blocks = np.where(fallback[:, :, None], original, 0).astype(np.int8)
    return HardwiredHybridPlan(
        global_head_codebook=global_head,
        global_head_source_ids=np.asarray(global_source_ids, dtype=np.int32),
        local_head_codebooks=local_heads,
        local_head_source_ids=tuple(
            np.asarray(values, dtype=np.int32) for values in local_source_ids
        ),
        group_clusters=fit.group_clusters.copy(),
        route_kind=route_kind,
        route_index=route_index,
        fallback_blocks=fallback_blocks,
        block_error=block_error,
        hamming_fraction=hamming_fraction,
        selected_source_kind=np.asarray(
            [item[0][0] for item in selected], dtype=np.int8
        ),
        selected_source_cluster=np.asarray(
            [item[0][1] for item in selected], dtype=np.int32
        ),
        selected_source_id=np.asarray(
            [item[0][2] for item in selected], dtype=np.int32
        ),
        selected_frequency=np.asarray(
            [item[1] for item in selected], dtype=np.int64
        ),
        selected_reuse_score=np.asarray(
            [item[2] for item in selected], dtype=np.float64
        ),
        max_hamming_fraction=float(max_hamming_fraction),
        distortion_type=fit.distortion_type,
    )


def reconstruct_hybrid_blocks(
    original_blocks: np.ndarray,
    plan: HardwiredHybridPlan,
) -> np.ndarray:
    original = vq_core.validate_ternary(original_blocks, "original_blocks")
    if original.shape[:2] != plan.route_kind.shape:
        raise ValueError("plan and original block shapes do not match")
    reconstructed = original.copy()
    rows, groups = plan.route_kind.shape
    for row in range(rows):
        for group in range(groups):
            kind = int(plan.route_kind[row, group])
            index = int(plan.route_index[row, group])
            if kind == ROUTE_GLOBAL:
                reconstructed[row, group] = plan.global_head_codebook[index]
            elif kind == ROUTE_LOCAL:
                cluster = int(plan.group_clusters[group])
                reconstructed[row, group] = plan.local_head_codebooks[cluster][
                    index
                ]
            elif kind != ROUTE_FALLBACK:
                raise ValueError(f"invalid route kind {kind}")
    return reconstructed


def hybrid_rate_accounting(
    plan: HardwiredHybridPlan,
    layout: vq_core.BlockLayout,
) -> Dict[str, float]:
    """Account a decodable compiled description, not runtime SRAM usage."""
    rows, groups = plan.route_kind.shape
    if (rows, groups) != (layout.rows, layout.group_count):
        raise ValueError("plan and block layout do not match")
    total_weights = float(layout.rows * layout.cols)
    global_count = int(plan.global_head_codebook.shape[0])
    local_counts = np.asarray(
        [codebook.shape[0] for codebook in plan.local_head_codebooks],
        dtype=np.int32,
    )
    head_entries = global_count + int(local_counts.sum())
    head_payload_bits = (
        float(head_entries * layout.vector_dim) * vq_core.LOG2_TRIT
    )
    route_mode_bits = float(rows * groups * 2)
    route_index_bits = 0.0
    for group in range(groups):
        cluster = int(plan.group_clusters[group])
        global_width = 0 if global_count <= 1 else math.ceil(math.log2(global_count))
        local_count = int(local_counts[cluster])
        local_width = 0 if local_count <= 1 else math.ceil(math.log2(local_count))
        route_index_bits += float(
            np.count_nonzero(plan.route_kind[:, group] == ROUTE_GLOBAL)
            * global_width
        )
        route_index_bits += float(
            np.count_nonzero(plan.route_kind[:, group] == ROUTE_LOCAL)
            * local_width
        )
    cluster_count = len(plan.local_head_codebooks)
    cluster_width = 0 if cluster_count <= 1 else math.ceil(math.log2(cluster_count))
    group_cluster_bits = float(groups * cluster_width)
    fallback_payload_bits = 0.0
    for group in range(groups):
        fallback_payload_bits += (
            float(np.count_nonzero(plan.route_kind[:, group] == ROUTE_FALLBACK))
            * int(layout.valid_dims[group])
            * vq_core.LOG2_TRIT
        )
    metadata_bits = 8.0 * 32.0
    total_bits = (
        head_payload_bits
        + route_mode_bits
        + route_index_bits
        + group_cluster_bits
        + fallback_payload_bits
        + metadata_bits
    )
    return {
        "head_entries": float(head_entries),
        "global_head_entries": float(global_count),
        "local_head_entries": float(local_counts.sum()),
        "head_payload_bits": head_payload_bits,
        "route_mode_bits": route_mode_bits,
        "route_index_bits": route_index_bits,
        "group_cluster_bits": group_cluster_bits,
        "fallback_payload_bits": fallback_payload_bits,
        "metadata_bits": metadata_bits,
        "description_bits": total_bits,
        "description_bpw": total_bits / total_weights,
        "hardwired_fraction": float(np.mean(plan.route_kind != ROUTE_FALLBACK)),
        "fallback_fraction": float(np.mean(plan.route_kind == ROUTE_FALLBACK)),
        "runtime_weight_memory_bits": 0.0,
    }


def hybrid_gate_proxy(
    original_blocks: np.ndarray,
    plan: HardwiredHybridPlan,
    *,
    valid_dims: Optional[Sequence[int]] = None,
) -> Dict[str, float]:
    """Return structural arithmetic terms; this is not synthesis PPA."""
    original = vq_core.validate_ternary(original_blocks, "original_blocks")
    rows, groups, vector_dim = original.shape
    if valid_dims is None:
        valid = np.full(groups, vector_dim, dtype=np.int32)
    else:
        valid = np.asarray(valid_dims, dtype=np.int32)
    direct_terms = 0
    fallback_terms = 0
    hardwired_direct_terms = 0
    for group in range(groups):
        width = int(valid[group])
        group_terms = np.count_nonzero(original[:, group, :width], axis=1)
        direct_terms += int(group_terms.sum())
        fallback = plan.route_kind[:, group] == ROUTE_FALLBACK
        fallback_terms += int(group_terms[fallback].sum())
        hardwired_direct_terms += int(group_terms[~fallback].sum())
    head_engine_terms = int(np.count_nonzero(plan.global_head_codebook))
    head_engine_terms += sum(
        int(np.count_nonzero(codebook))
        for codebook in plan.local_head_codebooks
    )
    proxy_terms = head_engine_terms + fallback_terms
    return {
        "direct_nonzero_terms": float(direct_terms),
        "head_engine_nonzero_terms": float(head_engine_terms),
        "fallback_nonzero_terms": float(fallback_terms),
        "hardwired_covered_direct_terms": float(hardwired_direct_terms),
        "hybrid_proxy_terms": float(proxy_terms),
        "term_reduction": (
            1.0 - float(proxy_terms) / float(direct_terms)
            if direct_terms
            else 0.0
        ),
        "hardwired_block_fraction": float(
            np.mean(plan.route_kind != ROUTE_FALLBACK)
        ),
        "fallback_block_fraction": float(
            np.mean(plan.route_kind == ROUTE_FALLBACK)
        ),
        "precomputed_head_count": float(
            plan.global_head_codebook.shape[0]
            + sum(book.shape[0] for book in plan.local_head_codebooks)
        ),
        "is_synthesis_ppa": 0.0,
    }
