#!/usr/bin/env python3
"""Shared I/O and experiment helpers for ternary VQ scripts."""

from __future__ import annotations

import csv
import hashlib
import json
import re
import time
from pathlib import Path
from typing import Dict, Iterable, Mapping, Optional, Sequence

import numpy as np

if __package__:
    from . import vq_core
else:
    import vq_core


ARTIFACT_VERSION = 1


def sanitize_id(text: str) -> str:
    return re.sub(r"[^0-9A-Za-z_]+", "_", text).strip("_")


def write_csv(path: Path, rows: Sequence[Mapping[str, object]]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    fieldnames: list[str] = []
    seen: set[str] = set()
    for row in rows:
        for key in row:
            if key not in seen:
                seen.add(key)
                fieldnames.append(key)
    temp = path.with_suffix(path.suffix + ".tmp")
    with temp.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(rows)
    temp.replace(path)


def read_csv(path: Path) -> list[Dict[str, str]]:
    with path.open(newline="", encoding="utf-8") as handle:
        return list(csv.DictReader(handle))


def write_json(path: Path, value: object) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    temp = path.with_suffix(path.suffix + ".tmp")
    temp.write_text(
        json.dumps(value, indent=2, ensure_ascii=False),
        encoding="utf-8",
    )
    temp.replace(path)


def matrix_sha256_16(values: np.ndarray) -> str:
    arr = np.ascontiguousarray(values)
    header = f"{arr.dtype.str}:{arr.shape}".encode("ascii")
    return hashlib.sha256(header + arr.tobytes()).hexdigest()[:16]


def repo_relative(path: Path, repo_root: Path) -> str:
    try:
        return path.resolve().relative_to(repo_root.resolve()).as_posix()
    except ValueError:
        return f"external://{path.name}"


def resolve_repo_path(path_text: str, repo_root: Path) -> Path:
    if path_text.startswith("external://"):
        raise ValueError(f"cannot resolve public-only path {path_text!r}")
    path = Path(path_text)
    return path if path.is_absolute() else repo_root / path


def metadata_from_npz(path: Path) -> Dict[str, object]:
    with np.load(path, allow_pickle=False) as data:
        return json.loads(str(data["metadata_json"].item()))


def load_weight_artifact(path: Path) -> tuple[np.ndarray, np.ndarray, Dict[str, object]]:
    with np.load(path, allow_pickle=False) as data:
        weights = data["weights"].astype(np.int8, copy=False)
        row_indices = data["row_indices"].astype(np.int32, copy=False)
        metadata = json.loads(str(data["metadata_json"].item()))
    vq_core.validate_ternary(weights, "weight artifact")
    return weights, row_indices, metadata


def save_vq_artifact(
    path: Path,
    fit: vq_core.VQFit,
    layout: vq_core.BlockLayout,
    weight_artifact: str,
    weight_metadata: Mapping[str, object],
    *,
    calibration_dataset: str,
    calibration_hash: str,
    extra_metadata: Optional[Mapping[str, object]] = None,
) -> Dict[str, object]:
    metadata: Dict[str, object] = {
        "artifact_version": ARTIFACT_VERSION,
        "generated_at": time.strftime("%Y-%m-%d %H:%M:%S"),
        "model_checkpoint": weight_metadata["model_checkpoint"],
        "model_id": weight_metadata["model_id"],
        "layer_index": int(weight_metadata["layer_index"]),
        "projection": weight_metadata["projection"],
        "tensor_key": weight_metadata["tensor_key"],
        "tensor_sha256_16": weight_metadata["tensor_sha256_16"],
        "region_sha256_16": weight_metadata["region_sha256_16"],
        "source_shape": weight_metadata["source_shape"],
        "region_shape": weight_metadata["region_shape"],
        "row_selection": weight_metadata["row_selection"],
        "ternary_rule": weight_metadata["ternary_rule"],
        "ternary_scale": float(weight_metadata["ternary_scale"]),
        "weight_artifact": weight_artifact,
        "vector_dim": int(layout.vector_dim),
        "group_count": int(layout.group_count),
        "requested_k": int(fit.requested_k),
        "active_k": int(fit.active_k),
        "vq_type": fit.distortion_type,
        "seed": int(fit.seed),
        "iterations": int(fit.iterations),
        "converged": bool(fit.converged),
        "objective_history": [float(value) for value in fit.objective_history],
        "calibration_dataset": calibration_dataset,
        "calibration_hash": calibration_hash,
        "codebook_sha256_16": vq_core.codebook_sha256_16(fit.codebook),
        "index_sha256_16": vq_core.index_sha256_16(fit.indices),
    }
    if extra_metadata:
        metadata.update(dict(extra_metadata))
    path.parent.mkdir(parents=True, exist_ok=True)
    np.savez_compressed(
        path,
        codebook=fit.codebook,
        indices=fit.indices.reshape(layout.rows, layout.group_count),
        block_error=fit.block_error.reshape(layout.rows, layout.group_count),
        valid_dims=layout.valid_dims,
        metadata_json=np.asarray(json.dumps(metadata, sort_keys=True)),
    )
    return metadata


def save_product_vq_artifact(
    path: Path,
    fit: vq_core.ProductVQFit,
    layout: vq_core.BlockLayout,
    weight_artifact: str,
    weight_metadata: Mapping[str, object],
    *,
    calibration_dataset: str,
    calibration_hash: str,
) -> Dict[str, object]:
    metadata: Dict[str, object] = {
        "artifact_version": ARTIFACT_VERSION,
        "generated_at": time.strftime("%Y-%m-%d %H:%M:%S"),
        "model_checkpoint": weight_metadata["model_checkpoint"],
        "model_id": weight_metadata["model_id"],
        "layer_index": int(weight_metadata["layer_index"]),
        "projection": weight_metadata["projection"],
        "tensor_key": weight_metadata["tensor_key"],
        "tensor_sha256_16": weight_metadata["tensor_sha256_16"],
        "region_sha256_16": weight_metadata["region_sha256_16"],
        "source_shape": weight_metadata["source_shape"],
        "region_shape": weight_metadata["region_shape"],
        "row_selection": weight_metadata["row_selection"],
        "ternary_rule": weight_metadata["ternary_rule"],
        "ternary_scale": float(weight_metadata["ternary_scale"]),
        "weight_artifact": weight_artifact,
        "vector_dim": int(layout.vector_dim),
        "group_count": int(layout.group_count),
        "requested_k": int(fit.requested_k),
        "active_k": [int(value) for value in fit.active_ks],
        "vq_type": f"product_{fit.distortion_type}",
        "product_count": int(fit.product_count),
        "product_subvector_dim": int(fit.subvector_dim),
        "seed": int(fit.seed),
        "iterations": [
            int(component.iterations) for component in fit.component_fits
        ],
        "converged": all(component.converged for component in fit.component_fits),
        "calibration_dataset": calibration_dataset,
        "calibration_hash": calibration_hash,
        "codebook_sha256_16": vq_core.codebook_sha256_16(fit.codebooks),
        "index_sha256_16": vq_core.index_sha256_16(fit.indices),
    }
    path.parent.mkdir(parents=True, exist_ok=True)
    np.savez_compressed(
        path,
        codebook=fit.codebooks,
        active_ks=fit.active_ks,
        indices=fit.indices.reshape(
            layout.rows, layout.group_count, fit.product_count
        ),
        block_error=fit.block_error.reshape(layout.rows, layout.group_count),
        valid_dims=layout.valid_dims,
        metadata_json=np.asarray(json.dumps(metadata, sort_keys=True)),
    )
    return metadata


def load_vq_artifact(
    path: Path,
) -> tuple[np.ndarray, np.ndarray, np.ndarray, Dict[str, object]]:
    with np.load(path, allow_pickle=False) as data:
        codebook = data["codebook"].astype(np.int8, copy=False)
        indices = data["indices"].astype(np.int32, copy=False)
        block_error = data["block_error"].astype(np.float64, copy=False)
        metadata = json.loads(str(data["metadata_json"].item()))
    vq_core.validate_ternary(codebook, "VQ codebook")
    if vq_core.codebook_sha256_16(codebook) != metadata["codebook_sha256_16"]:
        raise ValueError(f"codebook hash mismatch in {path}")
    if vq_core.index_sha256_16(indices) != metadata["index_sha256_16"]:
        raise ValueError(f"index hash mismatch in {path}")
    return codebook, indices, block_error, metadata


def load_active_ks(path: Path, metadata: Mapping[str, object]) -> np.ndarray:
    if "product_count" not in metadata:
        return np.asarray([int(metadata["active_k"])], dtype=np.int32)
    with np.load(path, allow_pickle=False) as data:
        return data["active_ks"].astype(np.int32, copy=False)


def artifact_id(metadata: Mapping[str, object]) -> str:
    product_suffix = (
        f"_p{metadata['product_count']}x{metadata['product_subvector_dim']}"
        if "product_count" in metadata
        else ""
    )
    return sanitize_id(
        f"layer{metadata['layer_index']}_{metadata['projection']}"
        f"_d{metadata['vector_dim']}_k{metadata['requested_k']}"
        f"_{metadata['vq_type']}{product_suffix}_s{metadata['seed']}"
    )


def iter_vq_artifacts(root: Path) -> Iterable[Path]:
    yield from sorted(root.glob("*.npz"))


def make_layout(metadata: Mapping[str, object]) -> vq_core.BlockLayout:
    rows, cols = (int(value) for value in metadata["region_shape"])
    vector_dim = int(metadata["vector_dim"])
    groups = (cols + vector_dim - 1) // vector_dim
    valid = np.full(groups, vector_dim, dtype=np.int32)
    if groups:
        valid[-1] = cols - (groups - 1) * vector_dim
    return vq_core.BlockLayout(
        rows=rows,
        cols=cols,
        vector_dim=vector_dim,
        group_count=groups,
        padded_cols=groups * vector_dim,
        valid_dims=valid,
    )
