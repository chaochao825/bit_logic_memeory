#!/usr/bin/env python3
"""Core ternary vector-quantization algorithms and rate accounting."""

from __future__ import annotations

import hashlib
import itertools
import math
from dataclasses import dataclass, field
from functools import lru_cache
from typing import Dict, Iterable, Mapping, Optional, Sequence, Tuple

import numpy as np


LOG2_TRIT = math.log2(3.0)
EXACT_TERNARY_CENTROID_MAX_DIM = 8
MAX_COORDINATE_CENTROID_PASSES = 1024


@dataclass(frozen=True)
class BlockLayout:
    rows: int
    cols: int
    vector_dim: int
    group_count: int
    padded_cols: int
    valid_dims: np.ndarray


@dataclass
class VQFit:
    codebook: np.ndarray
    indices: np.ndarray
    block_error: np.ndarray
    objective_history: list[float]
    requested_k: int
    active_k: int
    iterations: int
    converged: bool
    distortion_type: str
    seed: int
    entropy_lambda: float = 0.0
    prior_alpha: float = 0.5
    distortion_history: list[float] = field(default_factory=list)
    index_rate_history: list[float] = field(default_factory=list)


@dataclass
class ProductVQFit:
    codebooks: np.ndarray
    indices: np.ndarray
    block_error: np.ndarray
    component_fits: list[VQFit]
    vector_dim: int
    subvector_dim: int
    product_count: int
    requested_k: int
    active_ks: np.ndarray
    distortion_type: str
    seed: int
    entropy_lambda: float = 0.0
    prior_alpha: float = 0.5


def validate_ternary(values: np.ndarray, name: str = "values") -> np.ndarray:
    arr = np.asarray(values)
    if arr.ndim == 0:
        raise ValueError(f"{name} must be an array")
    if not np.isin(arr, (-1, 0, 1)).all():
        unique = np.unique(arr)
        raise ValueError(f"{name} is not ternary; observed values={unique[:16]}")
    return arr.astype(np.int8, copy=False)


def blockify_rows(weights: np.ndarray, vector_dim: int) -> Tuple[np.ndarray, BlockLayout]:
    """Split every matrix row into fixed-width vectors, padding the last group."""
    w = validate_ternary(weights, "weights")
    if w.ndim != 2:
        raise ValueError(f"weights must be rank-2, got shape={w.shape}")
    if vector_dim <= 0:
        raise ValueError("vector_dim must be positive")
    rows, cols = map(int, w.shape)
    group_count = (cols + vector_dim - 1) // vector_dim
    padded_cols = group_count * vector_dim
    padded = np.zeros((rows, padded_cols), dtype=np.int8)
    padded[:, :cols] = w
    valid_dims = np.full(group_count, vector_dim, dtype=np.int32)
    if group_count:
        valid_dims[-1] = cols - (group_count - 1) * vector_dim
    layout = BlockLayout(
        rows=rows,
        cols=cols,
        vector_dim=vector_dim,
        group_count=group_count,
        padded_cols=padded_cols,
        valid_dims=valid_dims,
    )
    return padded.reshape(rows, group_count, vector_dim), layout


def unblockify_rows(blocks: np.ndarray, layout: BlockLayout) -> np.ndarray:
    arr = validate_ternary(blocks, "blocks")
    expected = (layout.rows, layout.group_count, layout.vector_dim)
    if arr.shape != expected:
        raise ValueError(f"blocks shape {arr.shape} does not match layout {expected}")
    return arr.reshape(layout.rows, layout.padded_cols)[:, : layout.cols].copy()


def flatten_blocks(blocks: np.ndarray) -> Tuple[np.ndarray, np.ndarray]:
    if blocks.ndim != 3:
        raise ValueError(f"blocks must be rank-3, got shape={blocks.shape}")
    rows, groups, vector_dim = blocks.shape
    flat = blocks.reshape(rows * groups, vector_dim)
    group_ids = np.tile(np.arange(groups, dtype=np.int32), rows)
    return flat, group_ids


def codebook_sha256_16(codebook: np.ndarray) -> str:
    c = validate_ternary(codebook, "codebook")
    return hashlib.sha256(np.ascontiguousarray(c).tobytes()).hexdigest()[:16]


def index_sha256_16(indices: np.ndarray) -> str:
    idx = np.ascontiguousarray(indices.astype(np.int32, copy=False))
    return hashlib.sha256(idx.tobytes()).hexdigest()[:16]


def _validate_distortion_inputs(
    distortion_type: str,
    group_count: int,
    vector_dim: int,
    covariance_diag: Optional[np.ndarray],
    covariance: Optional[np.ndarray],
) -> Tuple[Optional[np.ndarray], Optional[np.ndarray]]:
    if distortion_type == "mse":
        return None, None
    if distortion_type == "activation_diag":
        if covariance_diag is None:
            raise ValueError("activation_diag requires covariance_diag")
        diag = np.asarray(covariance_diag, dtype=np.float64)
        if diag.shape != (group_count, vector_dim):
            raise ValueError(
                "covariance_diag shape must be "
                f"{(group_count, vector_dim)}, got {diag.shape}"
            )
        return np.maximum(diag, 0.0), None
    if distortion_type == "activation_full":
        if covariance is None:
            raise ValueError("activation_full requires covariance")
        cov = np.asarray(covariance, dtype=np.float64)
        if cov.shape != (group_count, vector_dim, vector_dim):
            raise ValueError(
                "covariance shape must be "
                f"{(group_count, vector_dim, vector_dim)}, got {cov.shape}"
            )
        cov = 0.5 * (cov + np.swapaxes(cov, 1, 2))
        return None, cov
    raise ValueError(f"unsupported distortion_type={distortion_type!r}")


def _distance_matrix(
    samples: np.ndarray,
    codebook: np.ndarray,
    group_ids: np.ndarray,
    distortion_type: str,
    covariance_diag: Optional[np.ndarray],
    covariance: Optional[np.ndarray],
) -> np.ndarray:
    x = samples.astype(np.float64, copy=False)
    c = codebook.astype(np.float64, copy=False)
    if distortion_type == "mse":
        x_norm = np.sum(x * x, axis=1, keepdims=True)
        c_norm = np.sum(c * c, axis=1)
        return np.maximum(x_norm + c_norm[None, :] - 2.0 * (x @ c.T), 0.0)

    diff = x[:, None, :] - c[None, :, :]
    if distortion_type == "activation_diag":
        assert covariance_diag is not None
        return np.einsum(
            "bkd,bd,bkd->bk",
            diff,
            covariance_diag[group_ids],
            diff,
            optimize=True,
        )

    assert covariance is not None
    return np.einsum(
        "bki,bij,bkj->bk",
        diff,
        covariance[group_ids],
        diff,
        optimize=True,
    )


def assign_codewords(
    blocks: np.ndarray,
    codebook: np.ndarray,
    group_ids: np.ndarray,
    *,
    distortion_type: str = "mse",
    covariance_diag: Optional[np.ndarray] = None,
    covariance: Optional[np.ndarray] = None,
    sample_weights: Optional[np.ndarray] = None,
    rate_costs: Optional[np.ndarray] = None,
    entropy_lambda: float = 0.0,
    chunk_size: int = 4096,
) -> Tuple[np.ndarray, np.ndarray]:
    x = validate_ternary(blocks, "blocks")
    c = validate_ternary(codebook, "codebook")
    if x.ndim != 2 or c.ndim != 2 or x.shape[1] != c.shape[1]:
        raise ValueError(f"incompatible block/codebook shapes: {x.shape}, {c.shape}")
    groups = np.asarray(group_ids, dtype=np.int32)
    if groups.shape != (x.shape[0],):
        raise ValueError("group_ids must have one entry per block")
    weights = _validate_sample_weights(sample_weights, x.shape[0])
    rate = None
    if rate_costs is not None:
        rate = np.asarray(rate_costs, dtype=np.float64)
        if rate.shape != (c.shape[0],):
            raise ValueError("rate_costs must have one entry per codeword")
        if not np.isfinite(rate).all() or np.any(rate < 0.0):
            raise ValueError("rate_costs must be finite and non-negative")
    if not math.isfinite(entropy_lambda) or entropy_lambda < 0.0:
        raise ValueError("entropy_lambda must be finite and non-negative")
    if entropy_lambda > 0.0 and rate is None:
        raise ValueError("positive entropy_lambda requires rate_costs")
    normalized_weights = None
    if weights is not None and entropy_lambda > 0.0:
        normalized_weights = weights * (x.shape[0] / float(weights.sum()))
    group_count = int(groups.max()) + 1 if groups.size else 0
    diag, cov = _validate_distortion_inputs(
        distortion_type,
        group_count,
        x.shape[1],
        covariance_diag,
        covariance,
    )
    indices = np.empty(x.shape[0], dtype=np.int32)
    errors = np.empty(x.shape[0], dtype=np.float64)
    effective_chunk = max(1, int(chunk_size))
    if distortion_type == "activation_full":
        effective_chunk = min(effective_chunk, 512)
    for start in range(0, x.shape[0], effective_chunk):
        end = min(start + effective_chunk, x.shape[0])
        distances = _distance_matrix(
            x[start:end],
            c,
            groups[start:end],
            distortion_type,
            diag,
            cov,
        )
        selection_cost = distances
        if normalized_weights is not None:
            selection_cost = selection_cost * normalized_weights[start:end, None]
        if rate is not None and entropy_lambda > 0.0:
            selection_cost = selection_cost + entropy_lambda * rate[None, :]
        local = np.argmin(selection_cost, axis=1)
        indices[start:end] = local
        selected_error = distances[np.arange(end - start), local]
        if weights is not None:
            selected_error = selected_error * weights[start:end]
        errors[start:end] = selected_error
    return indices, errors


def _validate_sample_weights(
    sample_weights: Optional[np.ndarray],
    sample_count: int,
) -> Optional[np.ndarray]:
    if sample_weights is None:
        return None
    weights = np.asarray(sample_weights, dtype=np.float64)
    if weights.shape != (sample_count,):
        raise ValueError("sample_weights must have one entry per block")
    if not np.isfinite(weights).all() or np.any(weights < 0.0):
        raise ValueError("sample_weights must be finite and non-negative")
    if sample_count and float(weights.sum()) <= 0.0:
        raise ValueError("sample_weights must have positive total weight")
    return weights


def _sample_training_set(
    blocks: np.ndarray,
    group_ids: np.ndarray,
    sample_weights: Optional[np.ndarray],
    max_train_blocks: int,
    rng: np.random.Generator,
) -> Tuple[np.ndarray, np.ndarray, Optional[np.ndarray]]:
    if max_train_blocks <= 0 or blocks.shape[0] <= max_train_blocks:
        return blocks, group_ids, sample_weights
    selected = np.sort(
        rng.choice(blocks.shape[0], size=max_train_blocks, replace=False)
    )
    selected_weights = (
        sample_weights[selected] if sample_weights is not None else None
    )
    return blocks[selected], group_ids[selected], selected_weights


def _kmeans_plus_plus_init(
    samples: np.ndarray,
    group_ids: np.ndarray,
    k: int,
    rng: np.random.Generator,
    distortion_type: str,
    covariance_diag: Optional[np.ndarray],
    covariance: Optional[np.ndarray],
    sample_weights: Optional[np.ndarray] = None,
) -> np.ndarray:
    if samples.shape[0] == 0:
        raise ValueError("cannot initialize a codebook from zero blocks")
    pool_limit = min(samples.shape[0], 16384)
    if samples.shape[0] > pool_limit:
        pool_idx = np.sort(rng.choice(samples.shape[0], pool_limit, replace=False))
        pool = samples[pool_idx]
        pool_groups = group_ids[pool_idx]
        pool_weights = (
            sample_weights[pool_idx] if sample_weights is not None else None
        )
    else:
        pool = samples
        pool_groups = group_ids
        pool_weights = sample_weights

    unique, first_index, inverse = np.unique(
        pool, axis=0, return_index=True, return_inverse=True
    )
    unique_groups = pool_groups[first_index]
    unique_weights = None
    if pool_weights is not None:
        unique_weights = np.bincount(
            inverse,
            weights=pool_weights,
            minlength=unique.shape[0],
        ).astype(np.float64)
    target = min(k, unique.shape[0])
    if unique_weights is None:
        first = int(rng.integers(0, unique.shape[0]))
    else:
        first = int(rng.choice(unique.shape[0], p=unique_weights / unique_weights.sum()))
    selected = [first]
    distances = _distance_matrix(
        unique,
        unique[first : first + 1],
        unique_groups,
        distortion_type,
        covariance_diag,
        covariance,
    )[:, 0]
    for _ in range(1, target):
        weights = np.maximum(distances, 0.0)
        if unique_weights is not None:
            weights = weights * unique_weights
        weights[selected] = 0.0
        total = float(weights.sum())
        if total <= 0.0:
            remaining = np.setdiff1d(
                np.arange(unique.shape[0], dtype=np.int64),
                np.asarray(selected, dtype=np.int64),
                assume_unique=False,
            )
            next_index = int(remaining[0])
        else:
            next_index = int(rng.choice(unique.shape[0], p=weights / total))
        selected.append(next_index)
        new_distance = _distance_matrix(
            unique,
            unique[next_index : next_index + 1],
            unique_groups,
            distortion_type,
            covariance_diag,
            covariance,
        )[:, 0]
        distances = np.minimum(distances, new_distance)

    codebook = unique[np.asarray(selected, dtype=np.int64)].astype(np.int8, copy=True)
    if codebook.shape[0] < k:
        repeat = np.resize(np.arange(codebook.shape[0]), k - codebook.shape[0])
        codebook = np.concatenate([codebook, codebook[repeat]], axis=0)
    return codebook


def _update_mse(
    samples: np.ndarray,
    indices: np.ndarray,
    old_codebook: np.ndarray,
    sample_weights: Optional[np.ndarray] = None,
) -> np.ndarray:
    updated = old_codebook.copy()
    for code_id in range(old_codebook.shape[0]):
        mask = indices == code_id
        assigned = samples[mask]
        if assigned.size:
            if sample_weights is None:
                means = assigned.mean(axis=0)
            else:
                weights = sample_weights[mask]
                if float(weights.sum()) <= 0.0:
                    continue
                means = np.average(assigned, axis=0, weights=weights)
            updated[code_id] = np.rint(means).clip(-1, 1)
    return updated.astype(np.int8)


def _update_activation_diag(
    samples: np.ndarray,
    group_ids: np.ndarray,
    indices: np.ndarray,
    old_codebook: np.ndarray,
    covariance_diag: np.ndarray,
    sample_weights: Optional[np.ndarray] = None,
) -> np.ndarray:
    updated = old_codebook.copy()
    for code_id in range(old_codebook.shape[0]):
        mask = indices == code_id
        if not np.any(mask):
            continue
        weights = covariance_diag[group_ids[mask]]
        if sample_weights is not None:
            weights = weights * sample_weights[mask, None]
        denominator = weights.sum(axis=0)
        numerator = (weights * samples[mask]).sum(axis=0)
        means = np.divide(
            numerator,
            denominator,
            out=np.zeros_like(numerator),
            where=denominator > 0.0,
        )
        updated[code_id] = np.rint(means).clip(-1, 1)
    return updated.astype(np.int8)


@lru_cache(maxsize=None)
def _ternary_centroid_candidates(vector_dim: int) -> np.ndarray:
    if vector_dim <= 0 or vector_dim > EXACT_TERNARY_CENTROID_MAX_DIM:
        raise ValueError("exact ternary centroid dimension is outside the limit")
    values = np.asarray(
        list(itertools.product((-1, 0, 1), repeat=vector_dim)),
        dtype=np.float64,
    )
    values.setflags(write=False)
    return values


def _update_activation_full(
    samples: np.ndarray,
    group_ids: np.ndarray,
    indices: np.ndarray,
    old_codebook: np.ndarray,
    covariance: np.ndarray,
    sample_weights: Optional[np.ndarray] = None,
    max_coordinate_passes: int = MAX_COORDINATE_CENTROID_PASSES,
) -> np.ndarray:
    """Update full-covariance centroids exactly when the subspace is small."""
    updated = old_codebook.copy().astype(np.int8)
    candidates = (-1, 0, 1)
    for code_id in range(old_codebook.shape[0]):
        mask = indices == code_id
        if not np.any(mask):
            continue
        sigmas = covariance[group_ids[mask]]
        if sample_weights is not None:
            if float(sample_weights[mask].sum()) <= 0.0:
                continue
            sigmas = sigmas * sample_weights[mask, None, None]
        assigned = samples[mask].astype(np.float64, copy=False)
        a_matrix = sigmas.sum(axis=0)
        a_matrix = 0.5 * (a_matrix + a_matrix.T)
        b_vector = np.einsum("nij,nj->i", sigmas, assigned, optimize=True)
        if updated.shape[1] <= EXACT_TERNARY_CENTROID_MAX_DIM:
            vectors = _ternary_centroid_candidates(updated.shape[1])
            objectives = (
                np.einsum(
                    "ni,ij,nj->n",
                    vectors,
                    a_matrix,
                    vectors,
                    optimize=True,
                )
                - 2.0 * (vectors @ b_vector)
            )
            updated[code_id] = vectors[int(np.argmin(objectives))].astype(np.int8)
            continue

        code = updated[code_id].astype(np.float64)
        for _ in range(max(1, max_coordinate_passes)):
            changed = False
            for coord in range(code.shape[0]):
                best_value = int(code[coord])
                best_objective = math.inf
                for candidate in candidates:
                    trial = code.copy()
                    trial[coord] = candidate
                    objective = float(
                        trial @ a_matrix @ trial - 2.0 * (b_vector @ trial)
                    )
                    if objective < best_objective - 1e-12:
                        best_objective = objective
                        best_value = candidate
                if best_value != int(code[coord]):
                    code[coord] = best_value
                    changed = True
            if not changed:
                break
        else:
            raise RuntimeError(
                "full-covariance ternary centroid did not reach a "
                "coordinatewise stationary point"
            )
        updated[code_id] = code.astype(np.int8)
    return updated


def _compact_codebook(
    codebook: np.ndarray,
    indices: np.ndarray,
) -> Tuple[np.ndarray, np.ndarray]:
    counts = np.bincount(indices, minlength=codebook.shape[0])
    active = np.flatnonzero(counts > 0)
    if active.size == 0:
        raise AssertionError("VQ assignment produced no active codewords")
    active_sorted = sorted(
        active.tolist(),
        key=lambda code_id: (
            -int(counts[code_id]),
            tuple(int(v) for v in codebook[code_id].tolist()),
            int(code_id),
        ),
    )
    remap = np.full(codebook.shape[0], -1, dtype=np.int32)
    remap[np.asarray(active_sorted, dtype=np.int32)] = np.arange(
        len(active_sorted), dtype=np.int32
    )
    return codebook[active_sorted].copy(), remap[indices]


def smoothed_index_probabilities(
    indices: np.ndarray,
    codebook_size: int,
    *,
    alpha: float = 0.5,
) -> np.ndarray:
    if codebook_size <= 0:
        raise ValueError("codebook_size must be positive")
    if not math.isfinite(alpha) or alpha <= 0.0:
        raise ValueError("prior alpha must be finite and positive")
    idx = np.asarray(indices, dtype=np.int64).reshape(-1)
    if idx.size and (idx.min() < 0 or idx.max() >= codebook_size):
        raise ValueError("index is outside the requested codebook")
    counts = np.bincount(idx, minlength=codebook_size).astype(np.float64)
    return (counts + alpha) / (idx.size + alpha * codebook_size)


def fit_ternary_vq(
    blocks: np.ndarray,
    group_ids: np.ndarray,
    k: int,
    *,
    distortion_type: str = "mse",
    covariance_diag: Optional[np.ndarray] = None,
    covariance: Optional[np.ndarray] = None,
    sample_weights: Optional[np.ndarray] = None,
    entropy_lambda: float = 0.0,
    prior_alpha: float = 0.5,
    seed: int = 20260716,
    max_iterations: int = 30,
    max_train_blocks: int = 200_000,
    chunk_size: int = 4096,
) -> VQFit:
    """Train a shared ternary codebook with deterministic discrete updates."""
    x = validate_ternary(blocks, "blocks")
    if x.ndim != 2:
        raise ValueError("blocks must be rank-2")
    if k <= 0:
        raise ValueError("k must be positive")
    if not math.isfinite(entropy_lambda) or entropy_lambda < 0.0:
        raise ValueError("entropy_lambda must be finite and non-negative")
    if not math.isfinite(prior_alpha) or prior_alpha <= 0.0:
        raise ValueError("prior_alpha must be finite and positive")
    groups = np.asarray(group_ids, dtype=np.int32)
    if groups.shape != (x.shape[0],):
        raise ValueError("group_ids must have one entry per block")
    weights = _validate_sample_weights(sample_weights, x.shape[0])
    group_count = int(groups.max()) + 1 if groups.size else 0
    diag, cov = _validate_distortion_inputs(
        distortion_type,
        group_count,
        x.shape[1],
        covariance_diag,
        covariance,
    )
    rng = np.random.default_rng(seed)
    train_x, train_groups, train_weights = _sample_training_set(
        x, groups, weights, max_train_blocks, rng
    )
    codebook = _kmeans_plus_plus_init(
        train_x,
        train_groups,
        k,
        rng,
        distortion_type,
        diag,
        cov,
        train_weights,
    )
    history: list[float] = []
    distortion_history: list[float] = []
    index_rate_history: list[float] = []
    converged = False
    iterations = 0
    previous_indices: Optional[np.ndarray] = None
    prior = np.full(codebook.shape[0], 1.0 / codebook.shape[0], dtype=np.float64)
    for iteration in range(max(1, max_iterations)):
        iterations = iteration + 1
        rate_costs = -np.log2(prior) if entropy_lambda > 0.0 else None
        train_indices, train_error = assign_codewords(
            train_x,
            codebook,
            train_groups,
            distortion_type=distortion_type,
            covariance_diag=diag,
            covariance=cov,
            sample_weights=train_weights,
            rate_costs=rate_costs,
            entropy_lambda=entropy_lambda,
            chunk_size=chunk_size,
        )
        if train_weights is None:
            distortion = float(train_error.mean())
        else:
            distortion = float(train_error.sum() / train_weights.sum())
        index_rate = (
            float(np.mean(rate_costs[train_indices]))
            if rate_costs is not None
            else entropy_bits(train_indices)
        )
        distortion_history.append(distortion)
        index_rate_history.append(index_rate)
        history.append(distortion + entropy_lambda * index_rate)
        counts = np.bincount(train_indices, minlength=codebook.shape[0])
        dead = np.flatnonzero(counts == 0)
        if dead.size:
            if entropy_lambda > 0.0:
                codebook, train_indices = _compact_codebook(
                    codebook, train_indices
                )
                counts = np.bincount(
                    train_indices, minlength=codebook.shape[0]
                )
                previous_indices = None
            else:
                hardest = np.argsort(-train_error, kind="stable")
                used_samples: set[int] = set()
                for code_id, sample_id in zip(dead.tolist(), hardest.tolist()):
                    if sample_id in used_samples:
                        continue
                    codebook[code_id] = train_x[sample_id]
                    used_samples.add(sample_id)
                previous_indices = None
                continue

        if distortion_type == "mse":
            updated = _update_mse(
                train_x,
                train_indices,
                codebook,
                train_weights,
            )
        elif distortion_type == "activation_diag":
            assert diag is not None
            updated = _update_activation_diag(
                train_x,
                train_groups,
                train_indices,
                codebook,
                diag,
                train_weights,
            )
        else:
            assert cov is not None
            updated = _update_activation_full(
                train_x,
                train_groups,
                train_indices,
                codebook,
                cov,
                train_weights,
            )

        unchanged_assignment = (
            previous_indices is not None
            and np.array_equal(previous_indices, train_indices)
        )
        unchanged_codebook = np.array_equal(updated, codebook)
        codebook = updated
        prior = smoothed_index_probabilities(
            train_indices,
            codebook.shape[0],
            alpha=prior_alpha,
        )
        previous_indices = train_indices
        converged_now = unchanged_assignment and unchanged_codebook
        if converged_now:
            converged = True
            break

    final_rate_costs = -np.log2(prior) if entropy_lambda > 0.0 else None
    full_indices, full_error = assign_codewords(
        x,
        codebook,
        groups,
        distortion_type=distortion_type,
        covariance_diag=diag,
        covariance=cov,
        sample_weights=weights,
        rate_costs=final_rate_costs,
        entropy_lambda=entropy_lambda,
        chunk_size=chunk_size,
    )
    compact_codebook, compact_indices = _compact_codebook(codebook, full_indices)
    if compact_codebook.shape[0] != codebook.shape[0] and entropy_lambda == 0.0:
        compact_indices, full_error = assign_codewords(
            x,
            compact_codebook,
            groups,
            distortion_type=distortion_type,
            covariance_diag=diag,
            covariance=cov,
            sample_weights=weights,
            chunk_size=chunk_size,
        )
    return VQFit(
        codebook=compact_codebook,
        indices=compact_indices,
        block_error=full_error,
        objective_history=history,
        requested_k=int(k),
        active_k=int(compact_codebook.shape[0]),
        iterations=iterations,
        converged=converged,
        distortion_type=distortion_type,
        seed=int(seed),
        entropy_lambda=float(entropy_lambda),
        prior_alpha=float(prior_alpha),
        distortion_history=distortion_history,
        index_rate_history=index_rate_history,
    )


def fit_product_ternary_vq(
    blocks: np.ndarray,
    group_ids: np.ndarray,
    subvector_dim: int,
    k: int,
    *,
    distortion_type: str = "mse",
    covariance_diag: Optional[np.ndarray] = None,
    covariance: Optional[np.ndarray] = None,
    sample_weights: Optional[np.ndarray] = None,
    entropy_lambda: float = 0.0,
    prior_alpha: float = 0.5,
    seed: int = 20260716,
    max_iterations: int = 30,
    max_train_blocks: int = 200_000,
    chunk_size: int = 4096,
) -> ProductVQFit:
    x = validate_ternary(blocks, "blocks")
    if x.ndim != 2:
        raise ValueError("blocks must be rank-2")
    if subvector_dim <= 0 or x.shape[1] % subvector_dim != 0:
        raise ValueError("subvector_dim must evenly divide the block width")
    groups = np.asarray(group_ids, dtype=np.int32)
    if groups.shape != (x.shape[0],):
        raise ValueError("group_ids must have one entry per block")
    group_count = int(groups.max()) + 1 if groups.size else 0
    diag, cov = _validate_distortion_inputs(
        distortion_type,
        group_count,
        x.shape[1],
        covariance_diag,
        covariance,
    )
    weights = _validate_sample_weights(sample_weights, x.shape[0])
    product_count = x.shape[1] // subvector_dim
    component_fits = []
    for component in range(product_count):
        start = component * subvector_dim
        end = start + subvector_dim
        component_diag = None if diag is None else diag[:, start:end]
        component_cov = None if cov is None else cov[:, start:end, start:end]
        component_fits.append(
            fit_ternary_vq(
                x[:, start:end],
                groups,
                k,
                distortion_type=distortion_type,
                covariance_diag=component_diag,
                covariance=component_cov,
                sample_weights=weights,
                entropy_lambda=entropy_lambda,
                prior_alpha=prior_alpha,
                seed=seed + component * 1_000_003,
                max_iterations=max_iterations,
                max_train_blocks=max_train_blocks,
                chunk_size=chunk_size,
            )
        )
    active_ks = np.asarray(
        [fit.active_k for fit in component_fits], dtype=np.int32
    )
    padded_k = int(active_ks.max())
    codebooks = np.zeros(
        (product_count, padded_k, subvector_dim), dtype=np.int8
    )
    indices = np.empty((x.shape[0], product_count), dtype=np.int32)
    errors = np.zeros(x.shape[0], dtype=np.float64)
    for component, fit in enumerate(component_fits):
        codebooks[component, : fit.active_k] = fit.codebook
        indices[:, component] = fit.indices
        errors += fit.block_error
    return ProductVQFit(
        codebooks=codebooks,
        indices=indices,
        block_error=errors,
        component_fits=component_fits,
        vector_dim=int(x.shape[1]),
        subvector_dim=int(subvector_dim),
        product_count=int(product_count),
        requested_k=int(k),
        active_ks=active_ks,
        distortion_type=distortion_type,
        seed=int(seed),
        entropy_lambda=float(entropy_lambda),
        prior_alpha=float(prior_alpha),
    )


def reconstruct_product_blocks(
    codebooks: np.ndarray,
    indices: np.ndarray,
    active_ks: np.ndarray,
    block_shape: Tuple[int, int, int],
) -> np.ndarray:
    books = validate_ternary(codebooks, "product codebooks")
    if books.ndim != 3:
        raise ValueError("product codebooks must have shape [products,K,subdim]")
    rows, groups, vector_dim = block_shape
    product_count, _, subvector_dim = books.shape
    if vector_dim != product_count * subvector_dim:
        raise ValueError("product codebooks do not cover the requested vector width")
    idx = np.asarray(indices, dtype=np.int32).reshape(
        rows * groups, product_count
    )
    active = np.asarray(active_ks, dtype=np.int32)
    if active.shape != (product_count,):
        raise ValueError("active_ks must have one entry per product component")
    reconstructed = np.empty(
        (rows * groups, product_count, subvector_dim), dtype=np.int8
    )
    for component in range(product_count):
        component_indices = idx[:, component]
        if component_indices.size and (
            component_indices.min() < 0
            or component_indices.max() >= active[component]
        ):
            raise ValueError("product index references an inactive codeword")
        reconstructed[:, component] = books[component, component_indices]
    return reconstructed.reshape(rows, groups, vector_dim)


def reconstruct_product_with_escape(
    original_blocks: np.ndarray,
    codebooks: np.ndarray,
    indices: np.ndarray,
    active_ks: np.ndarray,
    escape_mask: np.ndarray,
) -> np.ndarray:
    original = validate_ternary(original_blocks, "original_blocks")
    reconstructed = reconstruct_product_blocks(
        codebooks, indices, active_ks, original.shape
    )
    mask = np.asarray(escape_mask, dtype=bool).reshape(original.shape[:2])
    reconstructed[mask] = original[mask]
    return reconstructed


def reconstruct_blocks(
    codebook: np.ndarray,
    indices: np.ndarray,
    shape: Tuple[int, int, int],
) -> np.ndarray:
    c = validate_ternary(codebook, "codebook")
    idx = np.asarray(indices, dtype=np.int32)
    expected = int(np.prod(shape[:2]))
    if idx.size != expected:
        raise ValueError(f"index count {idx.size} does not match block shape {shape}")
    if idx.size and (idx.min() < 0 or idx.max() >= c.shape[0]):
        raise ValueError("indices reference codewords outside the codebook")
    return c[idx.reshape(-1)].reshape(shape)


def choose_escape_mask(block_error: np.ndarray, fraction: float) -> np.ndarray:
    errors = np.asarray(block_error, dtype=np.float64).reshape(-1)
    if not 0.0 <= fraction <= 1.0:
        raise ValueError("escape fraction must be in [0, 1]")
    count = int(round(fraction * errors.size))
    mask = np.zeros(errors.size, dtype=bool)
    if count:
        order = np.argsort(-errors, kind="stable")
        mask[order[:count]] = True
    return mask


def reconstruct_with_escape(
    original_blocks: np.ndarray,
    codebook: np.ndarray,
    indices: np.ndarray,
    escape_mask: np.ndarray,
) -> np.ndarray:
    original = validate_ternary(original_blocks, "original_blocks")
    reconstructed = reconstruct_blocks(codebook, indices, original.shape)
    mask = np.asarray(escape_mask, dtype=bool).reshape(original.shape[:2])
    reconstructed[mask] = original[mask]
    return reconstructed


def entropy_bits(indices: np.ndarray) -> float:
    idx = np.asarray(indices).reshape(-1)
    if idx.size == 0:
        return 0.0
    _, counts = np.unique(idx, return_counts=True)
    probabilities = counts.astype(np.float64) / float(idx.size)
    return float(-np.sum(probabilities * np.log2(probabilities)))


def _ceil_log2(cardinality: int) -> int:
    return 0 if cardinality <= 1 else int(math.ceil(math.log2(cardinality)))


def rate_accounting(
    indices: np.ndarray,
    codebook: np.ndarray,
    layout: BlockLayout,
    *,
    escape_mask: Optional[np.ndarray] = None,
    raw_trit_bits: float = LOG2_TRIT,
) -> Dict[str, float]:
    """Report ideal fixed/entropy rates and a decodable group-local palette rate."""
    c = validate_ternary(codebook, "codebook")
    idx = np.asarray(indices, dtype=np.int32).reshape(layout.rows, layout.group_count)
    if escape_mask is None:
        escapes = np.zeros_like(idx, dtype=bool)
        escape_enabled = False
    else:
        escapes = np.asarray(escape_mask, dtype=bool).reshape(idx.shape)
        escape_enabled = True
    total_weights = layout.rows * layout.cols
    if total_weights <= 0:
        raise ValueError("rate accounting requires a non-empty matrix")
    active_k = int(c.shape[0])
    global_id_width = _ceil_log2(active_k)
    codebook_bits = float(active_k * layout.vector_dim) * LOG2_TRIT
    nonescape_values = idx[~escapes]
    fixed_index_bits = float(nonescape_values.size * global_id_width)
    global_entropy = entropy_bits(nonescape_values)
    entropy_index_bits = float(nonescape_values.size) * global_entropy

    local_index_bits = 0.0
    palette_map_bits = 0.0
    local_palette_sizes = []
    raw_escape_bits = 0.0
    for group in range(layout.group_count):
        keep = ~escapes[:, group]
        local_values = idx[keep, group]
        unique_count = int(np.unique(local_values).size) if local_values.size else 0
        local_palette_sizes.append(unique_count)
        local_index_bits += float(local_values.size * _ceil_log2(unique_count))
        palette_map_bits += float(unique_count * global_id_width)
        escaped_count = int(np.count_nonzero(escapes[:, group]))
        raw_escape_bits += (
            float(escaped_count * int(layout.valid_dims[group])) * raw_trit_bits
        )

    escape_bitmap_bits = float(idx.size) if escape_enabled else 0.0
    # Header plus one U_g field per group. Escape counts are derivable from the bitmap.
    header_bits = 4.0 * 32.0
    group_size_field_width = _ceil_log2(layout.rows + 1)
    metadata_bits = header_bits + float(layout.group_count * group_size_field_width)
    local_total = (
        codebook_bits
        + local_index_bits
        + palette_map_bits
        + escape_bitmap_bits
        + raw_escape_bits
        + metadata_bits
    )
    fixed_total = (
        codebook_bits + fixed_index_bits + escape_bitmap_bits + raw_escape_bits
    )
    entropy_total = (
        codebook_bits + entropy_index_bits + escape_bitmap_bits + raw_escape_bits
    )
    palette_array = np.asarray(local_palette_sizes, dtype=np.float64)
    return {
        "requested_matrix_weights": float(total_weights),
        "active_k": float(active_k),
        "global_index_width_bits": float(global_id_width),
        "global_index_entropy_bits": global_entropy,
        "codebook_bits": codebook_bits,
        "codebook_bpw": codebook_bits / total_weights,
        "codebook_2bit_packed_bpw": (
            float(active_k * layout.vector_dim * 2) / total_weights
        ),
        "fixed_index_bits": fixed_index_bits,
        "fixed_bpw": fixed_total / total_weights,
        "entropy_index_bits": entropy_index_bits,
        "entropy_bpw": entropy_total / total_weights,
        "local_index_bits": local_index_bits,
        "palette_map_bits": palette_map_bits,
        "escape_bitmap_bits": escape_bitmap_bits,
        "raw_escape_bits": raw_escape_bits,
        "metadata_bits": metadata_bits,
        "local_palette_bpw_formula": (
            codebook_bits + local_index_bits + palette_map_bits
        )
        / total_weights,
        "practical_bpw": local_total / total_weights,
        "escape_fraction": float(np.mean(escapes)),
        "avg_local_palette": float(palette_array.mean()) if palette_array.size else 0.0,
        "median_local_palette": (
            float(np.median(palette_array)) if palette_array.size else 0.0
        ),
        "max_local_palette": float(palette_array.max()) if palette_array.size else 0.0,
        "dead_codewords": float(
            active_k - np.unique(nonescape_values).size if nonescape_values.size else active_k
        ),
    }


def product_rate_accounting(
    indices: np.ndarray,
    codebooks: np.ndarray,
    active_ks: np.ndarray,
    layout: BlockLayout,
    *,
    escape_mask: Optional[np.ndarray] = None,
    raw_trit_bits: float = LOG2_TRIT,
) -> Dict[str, float]:
    books = validate_ternary(codebooks, "product codebooks")
    if books.ndim != 3:
        raise ValueError("product codebooks must have shape [products,K,subdim]")
    product_count, _, subvector_dim = books.shape
    if product_count * subvector_dim != layout.vector_dim:
        raise ValueError("product codebook width does not match the block layout")
    active = np.asarray(active_ks, dtype=np.int32)
    if active.shape != (product_count,):
        raise ValueError("active_ks must have one entry per product component")
    idx = np.asarray(indices, dtype=np.int32).reshape(
        layout.rows, layout.group_count, product_count
    )
    if escape_mask is None:
        escapes = np.zeros((layout.rows, layout.group_count), dtype=bool)
        escape_enabled = False
    else:
        escapes = np.asarray(escape_mask, dtype=bool).reshape(
            layout.rows, layout.group_count
        )
        escape_enabled = True
    total_weights = layout.rows * layout.cols
    if total_weights <= 0:
        raise ValueError("rate accounting requires a non-empty matrix")

    codebook_bits = float(np.sum(active) * subvector_dim) * LOG2_TRIT
    codebook_2bit = float(np.sum(active) * subvector_dim * 2)
    fixed_index_bits = 0.0
    entropy_index_bits = 0.0
    entropy_values = []
    local_index_bits = 0.0
    palette_map_bits = 0.0
    palette_sizes = []
    keep_flat = (~escapes).reshape(-1)
    flat_idx = idx.reshape(-1, product_count)
    for component in range(product_count):
        width = _ceil_log2(int(active[component]))
        values = flat_idx[keep_flat, component]
        component_entropy = entropy_bits(values)
        entropy_values.append(component_entropy)
        fixed_index_bits += float(values.size * width)
        entropy_index_bits += float(values.size) * component_entropy
        for group in range(layout.group_count):
            keep = ~escapes[:, group]
            local_values = idx[keep, group, component]
            unique_count = (
                int(np.unique(local_values).size) if local_values.size else 0
            )
            palette_sizes.append(unique_count)
            local_index_bits += float(
                local_values.size * _ceil_log2(unique_count)
            )
            palette_map_bits += float(unique_count * width)

    raw_escape_bits = 0.0
    for group in range(layout.group_count):
        raw_escape_bits += (
            float(np.count_nonzero(escapes[:, group]))
            * int(layout.valid_dims[group])
            * raw_trit_bits
        )
    escape_bitmap_bits = (
        float(layout.rows * layout.group_count) if escape_enabled else 0.0
    )
    header_bits = 6.0 * 32.0
    metadata_bits = header_bits + float(
        layout.group_count * _ceil_log2(layout.rows + 1)
    )
    fixed_total = (
        codebook_bits + fixed_index_bits + escape_bitmap_bits + raw_escape_bits
    )
    entropy_total = (
        codebook_bits + entropy_index_bits + escape_bitmap_bits + raw_escape_bits
    )
    local_total = (
        codebook_bits
        + local_index_bits
        + palette_map_bits
        + escape_bitmap_bits
        + raw_escape_bits
        + metadata_bits
    )
    palette_array = np.asarray(palette_sizes, dtype=np.float64)
    return {
        "requested_matrix_weights": float(total_weights),
        "product_count": float(product_count),
        "subvector_dim": float(subvector_dim),
        "active_k": float(np.max(active)),
        "active_k_sum": float(np.sum(active)),
        "global_index_width_bits": float(
            sum(_ceil_log2(int(value)) for value in active)
        ),
        "global_index_entropy_bits": float(sum(entropy_values)),
        "codebook_bits": codebook_bits,
        "codebook_bpw": codebook_bits / total_weights,
        "codebook_2bit_packed_bpw": codebook_2bit / total_weights,
        "fixed_index_bits": fixed_index_bits,
        "fixed_bpw": fixed_total / total_weights,
        "entropy_index_bits": entropy_index_bits,
        "entropy_bpw": entropy_total / total_weights,
        "local_index_bits": local_index_bits,
        "palette_map_bits": palette_map_bits,
        "escape_bitmap_bits": escape_bitmap_bits,
        "raw_escape_bits": raw_escape_bits,
        "metadata_bits": metadata_bits,
        "local_palette_bpw_formula": (
            codebook_bits + local_index_bits + palette_map_bits
        )
        / total_weights,
        "practical_bpw": local_total / total_weights,
        "escape_fraction": float(np.mean(escapes)),
        "avg_local_palette": float(palette_array.mean()) if palette_array.size else 0.0,
        "median_local_palette": (
            float(np.median(palette_array)) if palette_array.size else 0.0
        ),
        "max_local_palette": float(palette_array.max()) if palette_array.size else 0.0,
        "dead_codewords": 0.0,
    }


def reconstruction_metrics(
    original: np.ndarray,
    reconstructed: np.ndarray,
    *,
    activations: Optional[np.ndarray] = None,
) -> Dict[str, float]:
    w = validate_ternary(original, "original")
    w_hat = validate_ternary(reconstructed, "reconstructed")
    if w.shape != w_hat.shape:
        raise ValueError("original and reconstructed weights must have the same shape")
    difference = w_hat.astype(np.float64) - w.astype(np.float64)
    metrics: Dict[str, float] = {
        "weight_mse": float(np.mean(difference * difference)),
        "weight_mae": float(np.mean(np.abs(difference))),
        "weight_exact_fraction": float(np.mean(difference == 0.0)),
    }
    if activations is None:
        return metrics
    x = np.asarray(activations, dtype=np.float64)
    if x.ndim != 2 or x.shape[1] != w.shape[1]:
        raise ValueError(
            f"activations must have shape [samples,{w.shape[1]}], got {x.shape}"
        )
    y = x @ w.astype(np.float64).T
    y_hat = x @ w_hat.astype(np.float64).T
    error = y_hat - y
    denominator = float(np.sum(y * y))
    metrics["output_nmse"] = (
        float(np.sum(error * error) / denominator) if denominator > 0.0 else 0.0
    )
    flat_y = y.reshape(-1)
    flat_hat = y_hat.reshape(-1)
    norm_product = float(np.linalg.norm(flat_y) * np.linalg.norm(flat_hat))
    metrics["output_cosine"] = (
        float(np.dot(flat_y, flat_hat) / norm_product)
        if norm_product > 0.0
        else 1.0
    )
    metrics["output_max_abs_error"] = float(np.max(np.abs(error)))
    return metrics


def covariance_from_activations(
    activations: np.ndarray,
    vector_dim: int,
    *,
    diagonal_only: bool = False,
    epsilon: float = 1e-8,
) -> np.ndarray:
    x = np.asarray(activations, dtype=np.float64)
    if x.ndim != 2:
        raise ValueError("activations must be rank-2 [samples, columns]")
    samples, cols = x.shape
    groups = (cols + vector_dim - 1) // vector_dim
    padded = np.zeros((samples, groups * vector_dim), dtype=np.float64)
    padded[:, :cols] = x
    grouped = padded.reshape(samples, groups, vector_dim)
    if diagonal_only:
        return np.mean(grouped * grouped, axis=0) + epsilon
    covariance = np.einsum("sgi,sgj->gij", grouped, grouped, optimize=True)
    covariance /= max(1, samples)
    covariance += np.eye(vector_dim, dtype=np.float64)[None, :, :] * epsilon
    return covariance


def pareto_front(
    rows: Sequence[Mapping[str, object]],
    *,
    rate_key: str,
    distortion_key: str,
) -> list[Mapping[str, object]]:
    valid = [
        row
        for row in rows
        if math.isfinite(float(row[rate_key]))
        and math.isfinite(float(row[distortion_key]))
    ]
    ordered = sorted(
        valid,
        key=lambda row: (float(row[rate_key]), float(row[distortion_key])),
    )
    front: list[Mapping[str, object]] = []
    best_distortion = math.inf
    for row in ordered:
        distortion = float(row[distortion_key])
        if distortion < best_distortion - 1e-15:
            front.append(row)
            best_distortion = distortion
    return front
