#!/usr/bin/env python3
"""BitNet ternary block logic-memory compression probe.

The experiment tests whether ternary BitNet weight blocks can be represented as

    block_code || local_row || local_col -> pos, neg

with a shared decoder and sparse residual correction.  It intentionally reports
bit costs pessimistically enough that "compressed" is only claimed when the
computed total is below the requested raw 1.58 bpp baseline.
"""

from __future__ import annotations

import argparse
import csv
import json
import math
import os
import random
import re
import shutil
import time
from collections import Counter, defaultdict
from dataclasses import dataclass
from pathlib import Path
from typing import Dict, Iterable, List, Optional, Sequence, Tuple

import numpy as np

try:
    import torch
except Exception as exc:  # pragma: no cover
    torch = None
    TORCH_IMPORT_ERROR = repr(exc)
else:
    TORCH_IMPORT_ERROR = ""

try:
    from safetensors import safe_open
except Exception as exc:  # pragma: no cover
    safe_open = None
    SAFETENSORS_IMPORT_ERROR = repr(exc)
else:
    SAFETENSORS_IMPORT_ERROR = ""

try:
    from sklearn.cluster import MiniBatchKMeans
except Exception as exc:  # pragma: no cover
    MiniBatchKMeans = None
    SKLEARN_IMPORT_ERROR = repr(exc)
else:
    SKLEARN_IMPORT_ERROR = ""

try:
    from pyeda.inter import And as PyedaAnd
    from pyeda.inter import Or as PyedaOr
    from pyeda.inter import espresso_exprs as pyeda_espresso_exprs
    from pyeda.inter import expr as pyeda_expr
    from pyeda.inter import exprvars as pyeda_exprvars
except Exception as exc:  # pragma: no cover
    PyedaAnd = None
    PyedaOr = None
    pyeda_espresso_exprs = None
    pyeda_expr = None
    pyeda_exprvars = None
    PYEDA_IMPORT_ERROR = repr(exc)
else:
    PYEDA_IMPORT_ERROR = ""

try:
    import matplotlib

    matplotlib.use("Agg")
    import matplotlib.pyplot as plt
except Exception as exc:  # pragma: no cover
    plt = None
    MATPLOTLIB_IMPORT_ERROR = repr(exc)
else:
    MATPLOTLIB_IMPORT_ERROR = ""


RAW_BPP = 1.58
TRIT_BITS = math.log2(3.0)
TARGET_SUFFIXES = ("q_proj", "k_proj", "v_proj", "o_proj", "up_proj", "down_proj")
TARGET_PATTERNS = tuple(f"{name}.weight" for name in TARGET_SUFFIXES)


@dataclass
class TensorRef:
    model_dir: Path
    key: str
    shape: Tuple[int, int]
    source: str
    suffix: str
    dtype: str = ""


@dataclass
class BlockSet:
    matrix_id: str
    suffix: str
    model_dir: str
    tensor_key: str
    shape: Tuple[int, int]
    block_size: int
    blocks: np.ndarray
    block_positions: List[Tuple[int, int]]
    ternary_counts: Dict[int, int]
    ternarize_scale: float
    raw_dtype: str
    raw_min: float
    raw_max: float
    raw_mean: float
    source_kind: str


def bit_width(n: int) -> int:
    if n <= 1:
        return 1
    return int(math.ceil(math.log2(n)))


def bits_of_int(values: np.ndarray, width: int) -> np.ndarray:
    values = values.astype(np.int64).reshape(-1, 1)
    shifts = np.arange(width - 1, -1, -1, dtype=np.int64).reshape(1, -1)
    return ((values >> shifts) & 1).astype(np.float32)


def ensure_dir(path: Path) -> None:
    path.mkdir(parents=True, exist_ok=True)


def discover_model_dirs(roots: Sequence[Path]) -> List[Path]:
    dirs: List[Path] = []
    seen = set()
    for root in roots:
        if not root.exists():
            continue
        candidates = [root]
        candidates.extend(p for p in root.rglob("*") if p.is_dir())
        for path in candidates:
            has_model = (
                (path / "model.safetensors.index.json").exists()
                or (path / "pytorch_model.bin.index.json").exists()
                or any(path.glob("*.safetensors"))
                or any(path.glob("pytorch_model*.bin"))
                or any(path.glob("*.pt"))
                or any(path.glob("*.pth"))
            )
            if has_model and path not in seen:
                seen.add(path)
                dirs.append(path)

    def size_key(path: Path) -> Tuple[int, int, str]:
        total = 0
        for pattern in ("*.safetensors", "pytorch_model*.bin", "*.pt", "*.pth"):
            for file_path in path.glob(pattern):
                try:
                    total += file_path.stat().st_size
                except OSError:
                    pass
        prefer_unpacked = 0 if "bf16" in str(path).lower() else 1
        return prefer_unpacked, total, str(path)

    return sorted(dirs, key=size_key)


class CheckpointReader:
    def __init__(self, model_dir: Path) -> None:
        self.model_dir = model_dir
        self.safetensor_weight_map: Dict[str, str] = {}
        self.safetensor_files: List[Path] = []
        self.bin_weight_map: Dict[str, str] = {}
        self.bin_files: List[Path] = []
        self._bin_cache: Dict[str, Dict[str, object]] = {}
        self._discover()

    def _discover(self) -> None:
        st_index = self.model_dir / "model.safetensors.index.json"
        if st_index.exists():
            with st_index.open("r", encoding="utf-8") as handle:
                self.safetensor_weight_map = json.load(handle).get("weight_map", {})
        else:
            self.safetensor_files = sorted(self.model_dir.glob("*.safetensors"))

        bin_index = self.model_dir / "pytorch_model.bin.index.json"
        if bin_index.exists():
            with bin_index.open("r", encoding="utf-8") as handle:
                self.bin_weight_map = json.load(handle).get("weight_map", {})
        else:
            files: List[Path] = []
            for pattern in ("pytorch_model*.bin", "*.pt", "*.pth"):
                files.extend(sorted(self.model_dir.glob(pattern)))
            self.bin_files = [
                p
                for p in dict.fromkeys(files)
                if not re.search(r"(optimizer|scheduler|trainer|rng|training_args)", p.name, re.I)
            ]

    def iter_keys_shapes(self) -> Iterable[Tuple[str, Tuple[int, ...], str]]:
        if self.safetensor_weight_map:
            if safe_open is None:
                return
            by_file: Dict[str, List[str]] = defaultdict(list)
            for key, file_name in self.safetensor_weight_map.items():
                by_file[file_name].append(key)
            for file_name, keys in by_file.items():
                with safe_open(self.model_dir / file_name, framework="pt", device="cpu") as handle:
                    key_set = set(handle.keys())
                    for key in keys:
                        if key in key_set:
                            yield key, tuple(handle.get_slice(key).get_shape()), file_name

        for file_path in self.safetensor_files:
            if safe_open is None:
                continue
            with safe_open(file_path, framework="pt", device="cpu") as handle:
                for key in handle.keys():
                    yield key, tuple(handle.get_slice(key).get_shape()), file_path.name

        if self.bin_weight_map:
            by_file = defaultdict(list)
            for key, file_name in self.bin_weight_map.items():
                by_file[file_name].append(key)
            for file_name, keys in by_file.items():
                state = self._load_bin_file(self.model_dir / file_name)
                for key in keys:
                    value = state.get(key)
                    if hasattr(value, "shape"):
                        yield key, tuple(value.shape), file_name

        for file_path in self.bin_files:
            try:
                state = self._load_bin_file(file_path)
            except Exception:
                continue
            for key, value in state.items():
                if hasattr(value, "shape"):
                    yield key, tuple(value.shape), file_path.name

    def _load_bin_file(self, path: Path) -> Dict[str, object]:
        if torch is None:
            raise RuntimeError(f"torch is required for {path}: {TORCH_IMPORT_ERROR}")
        cache_key = str(path)
        if cache_key not in self._bin_cache:
            obj = torch.load(path, map_location="cpu")
            if isinstance(obj, dict) and isinstance(obj.get("state_dict"), dict):
                obj = obj["state_dict"]
            if not isinstance(obj, dict):
                raise TypeError(f"{path} is not a state dict")
            self._bin_cache[cache_key] = obj
        return self._bin_cache[cache_key]

    def load_tensor(self, key: str) -> np.ndarray:
        arr, _info = self.load_tensor_with_info(key)
        return arr

    def load_tensor_with_info(self, key: str) -> Tuple[np.ndarray, Dict[str, object]]:
        if self.safetensor_weight_map:
            if safe_open is None:
                raise RuntimeError(f"safetensors is required: {SAFETENSORS_IMPORT_ERROR}")
            file_name = self.safetensor_weight_map[key]
            with safe_open(self.model_dir / file_name, framework="pt", device="cpu") as handle:
                tensor = handle.get_tensor(key)
                return tensor.float().cpu().numpy(), {"raw_dtype": str(tensor.dtype)}

        for file_path in self.safetensor_files:
            if safe_open is None:
                raise RuntimeError(f"safetensors is required: {SAFETENSORS_IMPORT_ERROR}")
            with safe_open(file_path, framework="pt", device="cpu") as handle:
                if key in handle.keys():
                    tensor = handle.get_tensor(key)
                    return tensor.float().cpu().numpy(), {"raw_dtype": str(tensor.dtype)}

        if self.bin_weight_map:
            file_name = self.bin_weight_map[key]
            value = self._load_bin_file(self.model_dir / file_name)[key]
            return value.float().cpu().numpy(), {"raw_dtype": str(value.dtype)}

        for file_path in self.bin_files:
            state = self._load_bin_file(file_path)
            if key in state:
                value = state[key]
                return value.float().cpu().numpy(), {"raw_dtype": str(value.dtype)}

        raise KeyError(key)


def suffix_for_key(key: str) -> Optional[str]:
    for suffix in TARGET_SUFFIXES:
        if key.endswith(f"{suffix}.weight") or f".{suffix}.weight" in key:
            return suffix
    return None


def choose_tensors(model_dirs: Sequence[Path], max_matrices: int) -> List[TensorRef]:
    chosen: Dict[str, TensorRef] = {}
    fallback: List[TensorRef] = []
    for model_dir in model_dirs:
        reader = CheckpointReader(model_dir)
        for key, shape, source in reader.iter_keys_shapes():
            if len(shape) != 2:
                continue
            suffix = suffix_for_key(key)
            if suffix is None:
                continue
            if min(shape) < 64:
                continue
            ref = TensorRef(model_dir, key, (int(shape[0]), int(shape[1])), source, suffix)
            fallback.append(ref)
            if suffix not in chosen:
                chosen[suffix] = ref
            if len(chosen) >= len(TARGET_SUFFIXES):
                break
        if len(chosen) >= len(TARGET_SUFFIXES):
            break
    refs = [chosen[name] for name in TARGET_SUFFIXES if name in chosen]
    if len(refs) < max_matrices:
        seen = {(r.model_dir, r.key) for r in refs}
        for ref in fallback:
            if (ref.model_dir, ref.key) not in seen:
                refs.append(ref)
                seen.add((ref.model_dir, ref.key))
            if len(refs) >= max_matrices:
                break
    return refs[:max_matrices]


def ternarize_weight(weight: np.ndarray) -> Tuple[np.ndarray, float, Dict[int, int]]:
    arr = np.nan_to_num(weight.astype(np.float32), nan=0.0, posinf=0.0, neginf=0.0)
    finite = arr[np.isfinite(arr)]
    if finite.size == 0:
        ternary = np.zeros_like(arr, dtype=np.int8)
        return ternary, 0.0, {0: int(ternary.size)}

    unique = np.unique(finite[: min(finite.size, 2_000_000)])
    integer_like = np.all(np.isclose(unique, np.rint(unique), atol=1e-6))
    if integer_like and unique.size > 8 and float(np.min(unique)) >= 0.0 and float(np.max(unique)) <= 255.0:
        raise ValueError(
            "Encountered integer-like 0..255 weight tensor. This looks like a packed BitNet/int2 checkpoint, "
            "not an unpacked floating weight matrix. Use the bf16/unpacked checkpoint or add an explicit unpacker."
        )
    if unique.size <= 8 and np.all(np.isclose(unique[:, None], np.array([-1.0, 0.0, 1.0]), atol=1e-6).any(axis=1)):
        ternary = np.rint(arr).clip(-1, 1).astype(np.int8)
        scale = 1.0
    else:
        scale = float(np.mean(np.abs(finite)))
        if scale <= 1e-12:
            ternary = np.zeros_like(arr, dtype=np.int8)
        else:
            ternary = np.rint(arr / scale).clip(-1, 1).astype(np.int8)

    values, counts = np.unique(ternary.reshape(-1), return_counts=True)
    count_dict = {-1: 0, 0: 0, 1: 0}
    count_dict.update({int(v): int(c) for v, c in zip(values, counts)})
    return ternary, scale, count_dict


def sample_blocks(
    ternary: np.ndarray,
    block_size: int,
    max_blocks: int,
    seed: int,
) -> Tuple[np.ndarray, List[Tuple[int, int]]]:
    rows, cols = ternary.shape
    grid_rows = rows // block_size
    grid_cols = cols // block_size
    positions = [(r * block_size, c * block_size) for r in range(grid_rows) for c in range(grid_cols)]
    if not positions:
        return np.zeros((0, block_size, block_size), dtype=np.int8), []
    rng = random.Random(seed + block_size * 9973 + rows * 13 + cols)
    if len(positions) > max_blocks:
        positions = sorted(rng.sample(positions, max_blocks))
    blocks = np.stack([ternary[r : r + block_size, c : c + block_size] for r, c in positions]).astype(np.int8)
    return blocks, positions


def blockset_from_ref(ref: TensorRef, block_size: int, max_blocks: int, seed: int) -> BlockSet:
    reader = CheckpointReader(ref.model_dir)
    weight, info = reader.load_tensor_with_info(ref.key)
    ternary, scale, counts = ternarize_weight(weight)
    blocks, positions = sample_blocks(ternary, block_size, max_blocks, seed)
    matrix_id = f"{ref.model_dir.name}:{ref.key}"
    raw_dtype = str(info.get("raw_dtype", ref.dtype or "unknown"))
    source_kind = "unpacked_float" if "float" in raw_dtype or "bfloat" in raw_dtype else "discrete_or_other"
    return BlockSet(
        matrix_id=matrix_id,
        suffix=ref.suffix,
        model_dir=str(ref.model_dir),
        tensor_key=ref.key,
        shape=tuple(int(x) for x in weight.shape),
        block_size=block_size,
        blocks=blocks,
        block_positions=positions,
        ternary_counts=counts,
        ternarize_scale=scale,
        raw_dtype=raw_dtype,
        raw_min=float(np.min(weight)) if weight.size else float("nan"),
        raw_max=float(np.max(weight)) if weight.size else float("nan"),
        raw_mean=float(np.mean(weight)) if weight.size else float("nan"),
        source_kind=source_kind,
    )


def dual_rail(blocks: np.ndarray) -> Tuple[np.ndarray, np.ndarray]:
    return blocks == 1, blocks == -1


def trit_from_dual(pos_hat: np.ndarray, neg_hat: np.ndarray) -> np.ndarray:
    return pos_hat.astype(np.int8) - neg_hat.astype(np.int8)


def metric_counts(
    blocks: np.ndarray,
    pos_hat: np.ndarray,
    neg_hat: np.ndarray,
    decoder_bits: float,
    code_bits_per_block: float,
    method: str,
    blockset: BlockSet,
    code_size: Optional[int] = None,
    decoder_size: Optional[int] = None,
    depth: Optional[int] = None,
    extra: Optional[Dict[str, object]] = None,
) -> Tuple[Dict[str, object], List[Dict[str, object]]]:
    n_blocks = int(blocks.shape[0])
    area = int(blocks.shape[1] * blocks.shape[2])
    total_weights = int(n_blocks * area)
    pos_true, neg_true = dual_rail(blocks)
    trit_hat = trit_from_dual(pos_hat, neg_hat)
    conflict = pos_hat & neg_hat
    dual_error = (pos_hat != pos_true) | (neg_hat != neg_true)
    trit_error = trit_hat != blocks

    residual_pos_bits = bit_width(area)
    residual_count_bits = bit_width(area + 1)
    residual_bits_per_error = residual_pos_bits + TRIT_BITS
    errors_per_block = dual_error.reshape(n_blocks, -1).sum(axis=1).astype(np.int64)
    residual_bits_per_block = errors_per_block.astype(np.float64) * residual_bits_per_error
    metadata_bits_per_block = np.full(n_blocks, residual_count_bits, dtype=np.float64)

    decoder_bpp_shared = float(decoder_bits) / max(total_weights, 1)
    block_code_bpp = float(code_bits_per_block) / max(area, 1)
    residual_bpp = float(residual_bits_per_block.sum()) / max(total_weights, 1)
    metadata_bpp = float(metadata_bits_per_block.sum()) / max(total_weights, 1)
    total_bpp = decoder_bpp_shared + block_code_bpp + residual_bpp + metadata_bpp

    class_recalls: List[float] = []
    class_accuracy: Dict[str, float] = {}
    for value in (-1, 0, 1):
        mask = blocks == value
        if mask.any():
            acc = float((trit_hat[mask] == value).mean())
            class_recalls.append(acc)
            class_accuracy[f"recall_{value}"] = acc
        else:
            class_accuracy[f"recall_{value}"] = float("nan")

    zero_mask = blocks == 0
    zero_recon_acc = float(((~pos_hat[zero_mask]) & (~neg_hat[zero_mask])).mean()) if zero_mask.any() else float("nan")

    row: Dict[str, object] = {
        "method": method,
        "matrix_id": blockset.matrix_id,
        "suffix": blockset.suffix,
        "model_dir": blockset.model_dir,
        "tensor_key": blockset.tensor_key,
        "shape": list(blockset.shape),
        "raw_dtype": blockset.raw_dtype,
        "raw_min": blockset.raw_min,
        "raw_max": blockset.raw_max,
        "raw_mean": blockset.raw_mean,
        "source_kind": blockset.source_kind,
        "ternarize_scale": blockset.ternarize_scale,
        "ternary_count_neg": int(blockset.ternary_counts.get(-1, 0)),
        "ternary_count_zero": int(blockset.ternary_counts.get(0, 0)),
        "ternary_count_pos": int(blockset.ternary_counts.get(1, 0)),
        "block_size": blockset.block_size,
        "num_blocks": n_blocks,
        "num_weights": total_weights,
        "code_size": code_size if code_size is not None else "",
        "decoder_size": decoder_size if decoder_size is not None else "",
        "depth": depth if depth is not None else "",
        "ternary_accuracy": float((trit_hat == blocks).mean()) if total_weights else float("nan"),
        "balanced_ternary_accuracy": float(np.mean(class_recalls)) if class_recalls else float("nan"),
        "pos_accuracy": float((pos_hat == pos_true).mean()) if total_weights else float("nan"),
        "neg_accuracy": float((neg_hat == neg_true).mean()) if total_weights else float("nan"),
        "conflict_rate": float(conflict.mean()) if total_weights else float("nan"),
        "zero_reconstruction_accuracy": zero_recon_acc,
        "miss_pos": int(((blocks == 1) & trit_error).sum()),
        "miss_neg": int(((blocks == -1) & trit_error).sum()),
        "false_pos": int(((blocks != 1) & pos_hat).sum()),
        "false_neg": int(((blocks != -1) & neg_hat).sum()),
        "conflict_count": int(conflict.sum()),
        "dual_error_count": int(dual_error.sum()),
        "trit_error_count": int(trit_error.sum()),
        "decoder_bits": float(decoder_bits),
        "decoder_bpp": decoder_bpp_shared,
        "block_code_bpp": block_code_bpp,
        "residual_bpp": residual_bpp,
        "metadata_bpp": metadata_bpp,
        "total_bpp": total_bpp,
        "raw_bpp": RAW_BPP,
        "compress_success": bool(total_bpp < RAW_BPP),
        "pct_blocks_lt_1_58": float((
            decoder_bpp_shared
            + block_code_bpp
            + residual_bits_per_block / area
            + metadata_bits_per_block / area
        < RAW_BPP).mean())
        if n_blocks
        else float("nan"),
        "pct_blocks_lt_1_2": float((
            decoder_bpp_shared
            + block_code_bpp
            + residual_bits_per_block / area
            + metadata_bits_per_block / area
        < 1.2).mean())
        if n_blocks
        else float("nan"),
        "avg_block_bpp": float(np.mean(
            decoder_bpp_shared
            + block_code_bpp
            + residual_bits_per_block / area
            + metadata_bits_per_block / area
        ))
        if n_blocks
        else float("nan"),
        "median_block_bpp": float(np.median(
            decoder_bpp_shared
            + block_code_bpp
            + residual_bits_per_block / area
            + metadata_bits_per_block / area
        ))
        if n_blocks
        else float("nan"),
    }
    row.update(class_accuracy)
    if extra:
        row.update(extra)

    per_block_rows: List[Dict[str, object]] = []
    per_block_bpp = decoder_bpp_shared + block_code_bpp + residual_bits_per_block / area + metadata_bits_per_block / area
    for idx, ((r, c), err_count, bpp) in enumerate(zip(blockset.block_positions, errors_per_block, per_block_bpp)):
        per_block_rows.append(
            {
                "method": method,
                "matrix_id": blockset.matrix_id,
                "suffix": blockset.suffix,
                "block_size": blockset.block_size,
                "code_size": code_size if code_size is not None else "",
                "decoder_size": decoder_size if decoder_size is not None else "",
                "depth": depth if depth is not None else "",
                "block_index": idx,
                "row": int(r),
                "col": int(c),
                "dual_error_count": int(err_count),
                "total_bpp": float(bpp),
                "lt_1_58": bool(bpp < RAW_BPP),
                "lt_1_2": bool(bpp < 1.2),
            }
        )

    return row, per_block_rows


def dictionary_assign(blocks: np.ndarray, code_size: int, seed: int) -> Tuple[np.ndarray, np.ndarray, Dict[str, object]]:
    n_blocks = int(blocks.shape[0])
    area = int(blocks.shape[1] * blocks.shape[2])
    max_codes = 2 ** int(code_size)
    k_actual = max(1, min(max_codes, n_blocks))
    flat = blocks.reshape(n_blocks, area).astype(np.float32)

    if k_actual >= n_blocks:
        code_ids = np.arange(n_blocks, dtype=np.int64)
        codebook = blocks.copy()
        inertia = 0.0
        mode = "identity"
    elif k_actual == 1:
        centroid = np.mean(flat, axis=0)
        codebook_flat = np.where(centroid > 0.333, 1, np.where(centroid < -0.333, -1, 0)).astype(np.int8)
        codebook = codebook_flat.reshape(1, blocks.shape[1], blocks.shape[2])
        code_ids = np.zeros(n_blocks, dtype=np.int64)
        inertia = float(((flat - codebook_flat.reshape(1, -1)) ** 2).sum())
        mode = "majority"
    else:
        if MiniBatchKMeans is None:
            raise RuntimeError(f"sklearn is required for dictionary clustering: {SKLEARN_IMPORT_ERROR}")
        km = MiniBatchKMeans(
            n_clusters=k_actual,
            random_state=seed,
            batch_size=max(64, min(1024, n_blocks)),
            n_init=5,
            max_iter=80,
            reassignment_ratio=0.01,
        )
        code_ids = km.fit_predict(flat).astype(np.int64)
        centers = km.cluster_centers_
        codebook_flat = np.where(centers > 0.333, 1, np.where(centers < -0.333, -1, 0)).astype(np.int8)

        # Reassign to the quantized centroids, because those are what would be stored.
        distances = np.empty((n_blocks, k_actual), dtype=np.int32)
        flat_i8 = flat.astype(np.int8)
        for cid in range(k_actual):
            distances[:, cid] = (flat_i8 != codebook_flat[cid]).sum(axis=1)
        code_ids = distances.argmin(axis=1).astype(np.int64)
        codebook = codebook_flat.reshape(k_actual, blocks.shape[1], blocks.shape[2])
        inertia = float(distances[np.arange(n_blocks), code_ids].sum())
        mode = "minibatch_kmeans_quantized"

    meta = {
        "k_actual": int(k_actual),
        "max_codes": int(max_codes),
        "dictionary_mode": mode,
        "dictionary_inertia": float(inertia),
    }
    return code_ids, codebook.astype(np.int8), meta


def address_only_baseline(blockset: BlockSet) -> Tuple[Dict[str, object], List[Dict[str, object]]]:
    blocks = blockset.blocks
    pos_true, neg_true = dual_rail(blocks)
    pos_pattern = pos_true.mean(axis=0) > 0.5
    neg_pattern = neg_true.mean(axis=0) > 0.5
    pos_hat = np.broadcast_to(pos_pattern, pos_true.shape).copy()
    neg_hat = np.broadcast_to(neg_pattern, neg_true.shape).copy()
    decoder_bits = 2.0 * blocks.shape[1] * blocks.shape[2]
    return metric_counts(
        blocks,
        pos_hat,
        neg_hat,
        decoder_bits=decoder_bits,
        code_bits_per_block=0.0,
        method="address_only_logic_rom",
        blockset=blockset,
        extra={"decoder_cost_model": "shared local-address dual-rail ROM"},
    )


def dictionary_baseline(
    blockset: BlockSet,
    code_size: int,
    seed: int,
) -> Tuple[Dict[str, object], List[Dict[str, object]], np.ndarray, np.ndarray, Dict[str, object]]:
    blocks = blockset.blocks
    code_ids, codebook, meta = dictionary_assign(blocks, code_size, seed)
    pred = codebook[code_ids]
    pos_hat, neg_hat = dual_rail(pred)
    area = blocks.shape[1] * blocks.shape[2]
    decoder_bits = meta["k_actual"] * area * TRIT_BITS
    row, per_block = metric_counts(
        blocks,
        pos_hat,
        neg_hat,
        decoder_bits=decoder_bits,
        code_bits_per_block=float(code_size),
        method="dictionary_residual",
        blockset=blockset,
        code_size=code_size,
        extra={
            **meta,
            "decoder_cost_model": "stored ternary codebook entries at log2(3) bits/trit",
        },
    )
    return row, per_block, code_ids, codebook, meta


def minterm_expr(vars_obj: object, value: int, n_bits: int) -> object:
    terms = []
    for bit_idx in range(n_bits):
        shift = n_bits - 1 - bit_idx
        var = vars_obj[bit_idx]
        terms.append(var if ((value >> shift) & 1) else ~var)
    return PyedaAnd(*terms)


def pyeda_sop_cost(expr_obj: object, n_inputs: int) -> Tuple[float, Dict[str, int]]:
    dnf = expr_obj.to_dnf()
    if dnf.is_zero():
        return 0.0, {"cubes": 0, "literals": 0}
    if dnf.is_one():
        return 1.0, {"cubes": 1, "literals": 0}
    cover = dnf.cover
    cubes = len(cover)
    literals = sum(len(cube) for cube in cover)
    selector_bits = bit_width(n_inputs)
    # Store each selected literal as (input selector + polarity) and account
    # for simple AND/OR connective gates. This is a compact classical logic
    # cost proxy derived from the minimized SOP cover.
    bits = literals * (selector_bits + 1) + max(cubes - 1, 0) + cubes
    return float(bits), {"cubes": int(cubes), "literals": int(literals)}


def espresso_cost_for_codebook(
    codebook: np.ndarray,
    code_size: int,
    max_minterms: int,
) -> Tuple[Optional[float], Dict[str, object]]:
    if pyeda_exprvars is None or pyeda_espresso_exprs is None:
        return None, {"espresso_status": "missing_pyeda", "pyeda_error": PYEDA_IMPORT_ERROR}
    block_size = int(codebook.shape[1])
    row_bits = bit_width(block_size)
    col_bits = bit_width(block_size)
    n_inputs = int(code_size + row_bits + col_bits)
    area = block_size * block_size
    code_count = int(codebook.shape[0])
    vars_obj = pyeda_exprvars("x", n_inputs)
    total_bits = 0.0
    stats: Dict[str, object] = {"espresso_status": "ok", "espresso_outputs": 2}
    for output_name, target in (("pos", 1), ("neg", -1)):
        coords = np.argwhere(codebook == target)
        minterm_count = int(coords.shape[0])
        stats[f"espresso_{output_name}_on_minterms"] = minterm_count
        if minterm_count > max_minterms:
            return None, {
                "espresso_status": "skipped_large_onset",
                "espresso_max_minterms": int(max_minterms),
                "espresso_skipped_output": output_name,
                "espresso_skipped_minterms": minterm_count,
            }
        if minterm_count == 0:
            expr_obj = pyeda_expr(0)
        else:
            terms = []
            for code_idx, row, col in coords:
                minterm_value = (int(code_idx) << (row_bits + col_bits)) | (int(row) << col_bits) | int(col)
                terms.append(minterm_expr(vars_obj, minterm_value, n_inputs))
            expr_obj = PyedaOr(*terms) if len(terms) > 1 else terms[0]
        minimized = pyeda_espresso_exprs(expr_obj.to_dnf())[0]
        bits, cover_stats = pyeda_sop_cost(minimized, n_inputs)
        total_bits += bits
        stats[f"espresso_{output_name}_bits"] = bits
        stats[f"espresso_{output_name}_cubes"] = cover_stats["cubes"]
        stats[f"espresso_{output_name}_literals"] = cover_stats["literals"]
    stats["espresso_active_codes"] = code_count
    stats["espresso_area"] = int(area)
    return total_bits, stats


def route_b_classical(
    blockset: BlockSet,
    code_size: int,
    code_ids: np.ndarray,
    codebook: np.ndarray,
    dictionary_meta: Dict[str, object],
) -> Tuple[Dict[str, object], List[Dict[str, object]]]:
    blocks = blockset.blocks
    pred = codebook[code_ids]
    pos_hat, neg_hat = dual_rail(pred)
    area = blocks.shape[1] * blocks.shape[2]
    k_actual = int(dictionary_meta["k_actual"])
    row_bits = bit_width(blocks.shape[1])
    col_bits = bit_width(blocks.shape[2])
    input_bits = int(code_size + row_bits + col_bits)
    pos_ones = int((codebook == 1).sum())
    neg_ones = int((codebook == -1).sum())

    espresso_bits, espresso_meta = espresso_cost_for_codebook(
        codebook,
        code_size,
        max_minterms=getattr(route_b_classical, "espresso_max_minterms", 4096),
    )
    # SOP is exact minterm cover; LUT is a truth-table ROM over active code IDs;
    # AIG is a conservative two-level AND/OR accounting proxy. Espresso is used
    # when PyEDA can minimize the on-set within the configured cap.
    sop_bits = float((pos_ones + neg_ones) * (input_bits + 1))
    aig_bits = float((pos_ones + neg_ones) * (2 * input_bits + 3))
    lut_rom_bits = float(2 * k_actual * area)
    candidates = {
        "sop_minterm": sop_bits,
        "aig_proxy": aig_bits,
        "lut_rom": lut_rom_bits,
    }
    if espresso_bits is not None:
        candidates["espresso_minimized_sop"] = float(espresso_bits)
    mapper = min(candidates, key=candidates.get)
    decoder_bits = candidates[mapper]
    espresso_available = shutil.which("espresso") is not None

    return metric_counts(
        blocks,
        pos_hat,
        neg_hat,
        decoder_bits=decoder_bits,
        code_bits_per_block=float(code_size),
        method="route_b_classical_logic",
        blockset=blockset,
        code_size=code_size,
        extra={
            **dictionary_meta,
            "decoder_cost_model": "min(SOP minterm, AIG proxy, LUT truth table) over clustered codebook",
            "route_b_mapper": mapper,
            "route_b_sop_bits": sop_bits,
            "route_b_aig_bits": aig_bits,
            "route_b_lut_bits": lut_rom_bits,
            "route_b_espresso_bits": float(espresso_bits) if espresso_bits is not None else "",
            "espresso_available": bool(espresso_available),
            "pyeda_available": bool(pyeda_exprvars is not None),
            "input_bits": input_bits,
            **espresso_meta,
        },
    )


TorchModuleBase = torch.nn.Module if torch is not None else object


class DiffLogicDecoder(TorchModuleBase):  # type: ignore[misc]
    def __init__(self, n_inputs: int, decoder_size: int, depth: int, seed: int) -> None:
        super().__init__()
        self.n_inputs = int(n_inputs)
        self.decoder_size = int(decoder_size)
        self.depth = int(depth)
        self.gates_per_layer = max(1, int(math.ceil(decoder_size / max(depth, 1))))
        rng = np.random.default_rng(seed)
        self.left_indices: List[torch.Tensor] = []
        self.right_indices: List[torch.Tensor] = []
        self.gate_logits = torch.nn.ParameterList()
        prev_width = self.n_inputs
        for _ in range(self.depth):
            left = rng.integers(0, prev_width, size=self.gates_per_layer, endpoint=False)
            right = rng.integers(0, prev_width, size=self.gates_per_layer, endpoint=False)
            self.register_buffer(f"left_{len(self.left_indices)}", torch.tensor(left, dtype=torch.long))
            self.register_buffer(f"right_{len(self.right_indices)}", torch.tensor(right, dtype=torch.long))
            self.left_indices.append(getattr(self, f"left_{len(self.left_indices)}"))
            self.right_indices.append(getattr(self, f"right_{len(self.right_indices)}"))
            self.gate_logits.append(torch.nn.Parameter(torch.zeros(self.gates_per_layer, 16)))
            prev_width = self.gates_per_layer
        self.out_left_logits = torch.nn.Parameter(torch.zeros(2, prev_width))
        self.out_right_logits = torch.nn.Parameter(torch.zeros(2, prev_width))
        self.out_gate_logits = torch.nn.Parameter(torch.zeros(2, 16))
        truth = []
        for gate_id in range(16):
            truth.append([(gate_id >> bit) & 1 for bit in range(4)])
        self.register_buffer("truth_table", torch.tensor(truth, dtype=torch.float32))

    def _apply_soft_gates(self, a: torch.Tensor, b: torch.Tensor, logits: torch.Tensor) -> torch.Tensor:
        terms = torch.stack(((1 - a) * (1 - b), (1 - a) * b, a * (1 - b), a * b), dim=-1)
        gate_values = torch.einsum("bgf,kf->bgk", terms, self.truth_table)
        probs = torch.softmax(logits, dim=-1)
        return (gate_values * probs.unsqueeze(0)).sum(dim=-1)

    def forward(self, x: torch.Tensor) -> torch.Tensor:
        signals = x
        for layer_id, logits in enumerate(self.gate_logits):
            left = self.left_indices[layer_id].to(signals.device)
            right = self.right_indices[layer_id].to(signals.device)
            signals = self._apply_soft_gates(signals[:, left], signals[:, right], logits)
        left_probs = torch.softmax(self.out_left_logits, dim=-1)
        right_probs = torch.softmax(self.out_right_logits, dim=-1)
        a = torch.matmul(signals, left_probs.t())
        b = torch.matmul(signals, right_probs.t())
        terms = torch.stack(((1 - a) * (1 - b), (1 - a) * b, a * (1 - b), a * b), dim=-1)
        gate_values = torch.einsum("bof,kf->bok", terms, self.truth_table)
        out_probs = torch.softmax(self.out_gate_logits, dim=-1)
        out = (gate_values * out_probs.unsqueeze(0)).sum(dim=-1)
        return out.clamp(1e-4, 1 - 1e-4)


def make_decoder_features(block_count: int, block_size: int, code_ids: np.ndarray, code_size: int) -> np.ndarray:
    area = block_size * block_size
    rows = np.repeat(np.arange(block_size, dtype=np.int64), block_size)
    cols = np.tile(np.arange(block_size, dtype=np.int64), block_size)
    row_features = bits_of_int(rows, bit_width(block_size))
    col_features = bits_of_int(cols, bit_width(block_size))
    local = np.concatenate([row_features, col_features], axis=1)
    local = np.tile(local, (block_count, 1))
    code_features = bits_of_int(code_ids, int(code_size))
    code_features = np.repeat(code_features, area, axis=0)
    return np.concatenate([code_features, local], axis=1).astype(np.float32)


def route_a_decoder_bits(n_inputs: int, decoder_size: int, depth: int) -> float:
    gates_per_layer = max(1, int(math.ceil(decoder_size / max(depth, 1))))
    bits = 0.0
    prev_width = n_inputs
    for _ in range(depth):
        selector_bits = bit_width(prev_width)
        bits += gates_per_layer * (4 + 2 * selector_bits)
        prev_width = gates_per_layer
    bits += 2 * (4 + 2 * bit_width(prev_width))
    return float(bits)


def route_a_differentiable(
    blockset: BlockSet,
    code_size: int,
    decoder_size: int,
    depth: int,
    code_ids: np.ndarray,
    args: argparse.Namespace,
) -> Tuple[Dict[str, object], List[Dict[str, object]]]:
    if torch is None:
        raise RuntimeError(f"torch is required for Route A: {TORCH_IMPORT_ERROR}")
    blocks = blockset.blocks
    n_blocks = int(blocks.shape[0])
    block_size = int(blocks.shape[1])
    features = make_decoder_features(n_blocks, block_size, code_ids, code_size)
    pos_true, neg_true = dual_rail(blocks)
    targets = np.stack([pos_true.reshape(-1), neg_true.reshape(-1)], axis=1).astype(np.float32)
    total_samples = int(features.shape[0])
    rng = np.random.default_rng(args.seed + decoder_size * 17 + depth * 101 + code_size)
    train_n = min(args.route_a_train_samples, total_samples)
    eval_n = min(args.route_a_eval_samples, total_samples)
    train_idx = rng.choice(total_samples, size=train_n, replace=False) if train_n < total_samples else np.arange(total_samples)
    eval_idx = rng.choice(total_samples, size=eval_n, replace=False) if eval_n < total_samples else np.arange(total_samples)

    device_name = args.route_a_device
    if device_name == "auto":
        device_name = "cuda" if torch.cuda.is_available() else "cpu"
    device = torch.device(device_name)
    model = DiffLogicDecoder(features.shape[1], decoder_size, depth, args.seed + decoder_size + depth).to(device)
    optimizer = torch.optim.Adam(model.parameters(), lr=args.route_a_lr)
    batch_size = min(args.route_a_batch_size, train_n)
    x_train_np = features[train_idx]
    y_train_np = targets[train_idx]

    model.train()
    for _epoch in range(args.route_a_epochs):
        order = rng.permutation(train_n)
        for start in range(0, train_n, batch_size):
            batch = order[start : start + batch_size]
            xb = torch.from_numpy(x_train_np[batch]).to(device)
            yb = torch.from_numpy(y_train_np[batch]).to(device)
            pred = model(xb)
            bce = torch.nn.functional.binary_cross_entropy(pred, yb)
            conflict_penalty = (pred[:, 0] * pred[:, 1]).mean()
            loss = bce + args.route_a_conflict_weight * conflict_penalty
            optimizer.zero_grad(set_to_none=True)
            loss.backward()
            optimizer.step()

    # Evaluate on either all samples or a deterministic subset. If a subset is
    # used, tile the sampled error rate back into the cost estimate.
    model.eval()
    with torch.no_grad():
        x_eval = torch.from_numpy(features[eval_idx]).to(device)
        pred_eval = model(x_eval).cpu().numpy() >= 0.5

    if eval_n == total_samples:
        pos_hat = pred_eval[:, 0].reshape(blocks.shape)
        neg_hat = pred_eval[:, 1].reshape(blocks.shape)
        metric_blocks = blocks
        metric_blockset = blockset
    else:
        # For large sweeps, keep exact metric code by constructing a synthetic
        # one-column blockset over the evaluated positions. This preserves the
        # dual-rail residual accounting for the evaluated sample and marks the
        # row as sampled.
        flat_blocks = blocks.reshape(-1)[eval_idx].reshape(-1, 1, 1)
        pos_hat = pred_eval[:, 0].reshape(-1, 1, 1)
        neg_hat = pred_eval[:, 1].reshape(-1, 1, 1)
        metric_blocks = flat_blocks
        metric_blockset = BlockSet(
            matrix_id=blockset.matrix_id,
            suffix=blockset.suffix,
            model_dir=blockset.model_dir,
            tensor_key=blockset.tensor_key,
            shape=blockset.shape,
            block_size=1,
            blocks=flat_blocks,
            block_positions=[(0, int(i)) for i in range(eval_n)],
            ternary_counts=blockset.ternary_counts,
            ternarize_scale=blockset.ternarize_scale,
            raw_dtype=blockset.raw_dtype,
            raw_min=blockset.raw_min,
            raw_max=blockset.raw_max,
            raw_mean=blockset.raw_mean,
            source_kind=blockset.source_kind,
        )

    decoder_bits = route_a_decoder_bits(features.shape[1], decoder_size, depth)
    row, per_block = metric_counts(
        metric_blocks,
        pos_hat,
        neg_hat,
        decoder_bits=decoder_bits,
        code_bits_per_block=float(code_size) if eval_n == total_samples else 0.0,
        method="route_a_differentiable_logic",
        blockset=metric_blockset,
        code_size=code_size,
        decoder_size=decoder_size,
        depth=depth,
        extra={
            "decoder_cost_model": "differentiable soft truth-table gates with stored gate type and input selectors",
            "route_a_train_samples": int(train_n),
            "route_a_eval_samples": int(eval_n),
            "route_a_eval_is_sampled": bool(eval_n != total_samples),
            "route_a_epochs": int(args.route_a_epochs),
            "route_a_device": str(device),
            "input_bits": int(features.shape[1]),
        },
    )
    if eval_n != total_samples:
        # Recompute bpp on the original block area scale for sampled Route A.
        area = blockset.block_size * blockset.block_size
        row["block_code_bpp"] = float(code_size) / area
        row["metadata_bpp"] = bit_width(area + 1) / area
        # Residual rate from sampled positions, converted to per original weight.
        dual_error_rate = float(row["dual_error_count"]) / max(eval_n, 1)
        residual_bits_per_error = bit_width(area) + TRIT_BITS
        row["residual_bpp"] = dual_error_rate * residual_bits_per_error
        row["decoder_bpp"] = decoder_bits / max(blockset.blocks.shape[0] * area, 1)
        row["total_bpp"] = row["decoder_bpp"] + row["block_code_bpp"] + row["residual_bpp"] + row["metadata_bpp"]
        row["compress_success"] = bool(row["total_bpp"] < RAW_BPP)
    return row, per_block


def raw_storage_row(blockset: BlockSet) -> Dict[str, object]:
    blocks = blockset.blocks
    return {
        "method": "raw_storage",
        "matrix_id": blockset.matrix_id,
        "suffix": blockset.suffix,
        "model_dir": blockset.model_dir,
        "tensor_key": blockset.tensor_key,
        "shape": list(blockset.shape),
        "raw_dtype": blockset.raw_dtype,
        "raw_min": blockset.raw_min,
        "raw_max": blockset.raw_max,
        "raw_mean": blockset.raw_mean,
        "source_kind": blockset.source_kind,
        "ternarize_scale": blockset.ternarize_scale,
        "ternary_count_neg": int(blockset.ternary_counts.get(-1, 0)),
        "ternary_count_zero": int(blockset.ternary_counts.get(0, 0)),
        "ternary_count_pos": int(blockset.ternary_counts.get(1, 0)),
        "block_size": blockset.block_size,
        "num_blocks": int(blocks.shape[0]),
        "num_weights": int(blocks.size),
        "code_size": "",
        "decoder_size": "",
        "depth": "",
        "ternary_accuracy": 1.0,
        "balanced_ternary_accuracy": 1.0,
        "pos_accuracy": 1.0,
        "neg_accuracy": 1.0,
        "conflict_rate": 0.0,
        "zero_reconstruction_accuracy": 1.0,
        "miss_pos": 0,
        "miss_neg": 0,
        "false_pos": 0,
        "false_neg": 0,
        "conflict_count": 0,
        "dual_error_count": 0,
        "trit_error_count": 0,
        "decoder_bits": 0.0,
        "decoder_bpp": 0.0,
        "block_code_bpp": 0.0,
        "residual_bpp": 0.0,
        "metadata_bpp": 0.0,
        "total_bpp": RAW_BPP,
        "raw_bpp": RAW_BPP,
        "compress_success": False,
        "pct_blocks_lt_1_58": 0.0,
        "pct_blocks_lt_1_2": 0.0,
        "avg_block_bpp": RAW_BPP,
        "median_block_bpp": RAW_BPP,
        "decoder_cost_model": "fixed requested raw ternary baseline",
    }


def write_csv(path: Path, rows: Sequence[Dict[str, object]]) -> None:
    ensure_dir(path.parent)
    if not rows:
        path.write_text("", encoding="utf-8")
        return
    fieldnames: List[str] = []
    seen = set()
    for row in rows:
        for key in row.keys():
            if key not in seen:
                seen.add(key)
                fieldnames.append(key)
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=fieldnames, extrasaction="ignore")
        writer.writeheader()
        for row in rows:
            writer.writerow(row)


def plot_accuracy_cost(rows: Sequence[Dict[str, object]], out_dir: Path) -> None:
    if plt is None:
        return
    fig, ax = plt.subplots(figsize=(9, 6))
    colors = {
        "raw_storage": "black",
        "address_only_logic_rom": "#D55E00",
        "dictionary_residual": "#0072B2",
        "route_a_differentiable_logic": "#009E73",
        "route_b_classical_logic": "#CC79A7",
    }
    for method, color in colors.items():
        xs = [float(r["total_bpp"]) for r in rows if r.get("method") == method and np.isfinite(float(r["total_bpp"]))]
        ys = [float(r["balanced_ternary_accuracy"]) for r in rows if r.get("method") == method and np.isfinite(float(r["total_bpp"]))]
        if not xs:
            continue
        ax.scatter(xs, ys, s=28, alpha=0.7, label=method, color=color)
    ax.axvline(RAW_BPP, color="black", linestyle="--", linewidth=1, label="raw 1.58 bpp")
    ax.set_xlabel("total_bpp")
    ax.set_ylabel("balanced ternary accuracy")
    ax.set_title("Accuracy-Cost Curve")
    ax.grid(True, alpha=0.25)
    ax.legend(fontsize=8)
    fig.tight_layout()
    fig.savefig(out_dir / "accuracy_cost_curve.png", dpi=180)
    plt.close(fig)


def plot_code_ablation(rows: Sequence[Dict[str, object]], out_dir: Path) -> None:
    if plt is None:
        return
    methods = ["dictionary_residual", "route_a_differentiable_logic", "route_b_classical_logic"]
    fig, ax = plt.subplots(figsize=(9, 5))
    for method in methods:
        xs: List[int] = []
        ys: List[float] = []
        for code_size in (2, 4, 8, 16):
            vals = [
                float(r["residual_bpp"])
                for r in rows
                if r.get("method") == method and str(r.get("code_size")) == str(code_size)
            ]
            if vals:
                xs.append(code_size)
                ys.append(float(np.mean(vals)))
        if xs:
            ax.plot(xs, ys, marker="o", label=method)
    ax.set_xlabel("block_code bits")
    ax.set_ylabel("mean residual_bpp")
    ax.set_title("Code Size Ablation")
    ax.grid(True, alpha=0.25)
    ax.legend(fontsize=8)
    fig.tight_layout()
    fig.savefig(out_dir / "code_size_ablation.png", dpi=180)
    plt.close(fig)


def plot_compressible_ratio(rows: Sequence[Dict[str, object]], out_dir: Path) -> None:
    if plt is None:
        return
    selected = [r for r in rows if r.get("method") != "raw_storage"]
    labels = []
    vals = []
    for method in sorted({str(r["method"]) for r in selected}):
        method_rows = [r for r in selected if r["method"] == method]
        if not method_rows:
            continue
        labels.append(method.replace("_", "\n"))
        vals.append(float(np.mean([float(r["pct_blocks_lt_1_58"]) for r in method_rows])))
    fig, ax = plt.subplots(figsize=(9, 5))
    ax.bar(labels, vals, color="#4C78A8")
    ax.set_ylim(0, 1)
    ax.set_ylabel("fraction of blocks below 1.58 bpp")
    ax.set_title("Compressible Block Ratio")
    fig.tight_layout()
    fig.savefig(out_dir / "compressible_block_ratio.png", dpi=180)
    plt.close(fig)


def plot_error_breakdown(rows: Sequence[Dict[str, object]], out_dir: Path) -> None:
    if plt is None:
        return
    metrics = ["miss_pos", "miss_neg", "false_pos", "false_neg", "conflict_count"]
    methods = [m for m in sorted({str(r["method"]) for r in rows}) if m != "raw_storage"]
    data = np.array(
        [
            [sum(int(r.get(metric, 0)) for r in rows if r.get("method") == method) for metric in metrics]
            for method in methods
        ],
        dtype=np.float64,
    )
    fig, ax = plt.subplots(figsize=(10, 5))
    bottom = np.zeros(len(methods))
    for idx, metric in enumerate(metrics):
        ax.bar(methods, data[:, idx], bottom=bottom, label=metric)
        bottom += data[:, idx]
    ax.set_yscale("symlog")
    ax.set_ylabel("count (symlog)")
    ax.set_title("Error Breakdown")
    ax.tick_params(axis="x", labelrotation=20)
    ax.legend(fontsize=8)
    fig.tight_layout()
    fig.savefig(out_dir / "error_breakdown.png", dpi=180)
    plt.close(fig)


def summarize(rows: Sequence[Dict[str, object]], per_block_rows: Sequence[Dict[str, object]]) -> Dict[str, object]:
    method_summary: Dict[str, Dict[str, object]] = {}
    for method in sorted({str(r["method"]) for r in rows}):
        method_rows = [r for r in rows if r.get("method") == method]
        method_summary[method] = {
            "rows": len(method_rows),
            "mean_total_bpp": float(np.mean([float(r["total_bpp"]) for r in method_rows])),
            "median_total_bpp": float(np.median([float(r["total_bpp"]) for r in method_rows])),
            "mean_balanced_accuracy": float(np.mean([float(r["balanced_ternary_accuracy"]) for r in method_rows])),
            "mean_conflict_rate": float(np.mean([float(r["conflict_rate"]) for r in method_rows])),
            "success_rows": int(sum(bool(r.get("compress_success")) for r in method_rows)),
        }
    best = sorted(per_block_rows, key=lambda r: float(r["total_bpp"]))[:10]
    worst = sorted(per_block_rows, key=lambda r: float(r["total_bpp"]), reverse=True)[:10]
    return {
        "raw_bpp": RAW_BPP,
        "trit_bits_log2_3": TRIT_BITS,
        "method_summary": method_summary,
        "best_blocks": best,
        "worst_blocks": worst,
    }


def write_report(
    path: Path,
    args: argparse.Namespace,
    tensor_refs: Sequence[TensorRef],
    rows: Sequence[Dict[str, object]],
    summary: Dict[str, object],
) -> None:
    lines: List[str] = []
    lines.append("# Bit Logic Memory Experiment Report")
    lines.append("")
    lines.append(f"Run time: {time.strftime('%Y-%m-%d %H:%M:%S')}")
    lines.append("")
    lines.append("## Scope")
    lines.append("")
    lines.append(f"- Raw baseline: {RAW_BPP} bpp")
    lines.append(f"- Block sizes: {', '.join(map(str, args.block_sizes))}")
    lines.append(f"- Code sizes: {', '.join(map(str, args.code_sizes))}")
    lines.append(f"- Decoder sizes: {', '.join(map(str, args.decoder_sizes))}")
    lines.append(f"- Depths: {', '.join(map(str, args.depths))}")
    lines.append(f"- Route A mode: differentiable soft truth-table gate decoder")
    lines.append("")
    lines.append("## Selected Matrices")
    lines.append("")
    for ref in tensor_refs:
        lines.append(f"- {ref.suffix}: `{ref.model_dir}/{ref.key}` shape={ref.shape} source={ref.source}")
    lines.append("")
    lines.append("## Ternary Data Audit")
    lines.append("")
    lines.append("| suffix | raw dtype | raw min | raw max | scale | count -1 | count 0 | count +1 |")
    lines.append("|---|---|---:|---:|---:|---:|---:|---:|")
    seen_audit = set()
    for r in rows:
        audit_key = (r.get("matrix_id"), r.get("block_size"))
        if r.get("method") != "raw_storage" or audit_key in seen_audit:
            continue
        seen_audit.add(audit_key)
        lines.append(
            f"| {r['suffix']} bs={r['block_size']} | {r.get('raw_dtype','')} | "
            f"{float(r.get('raw_min', 0.0)):.4g} | {float(r.get('raw_max', 0.0)):.4g} | "
            f"{float(r.get('ternarize_scale', 0.0)):.4g} | {int(r.get('ternary_count_neg', 0))} | "
            f"{int(r.get('ternary_count_zero', 0))} | {int(r.get('ternary_count_pos', 0))} |"
        )
    lines.append("")
    lines.append("## Method Summary")
    lines.append("")
    lines.append("| method | rows | mean total_bpp | median total_bpp | mean balanced acc | mean conflict | success rows |")
    lines.append("|---|---:|---:|---:|---:|---:|---:|")
    for method, item in summary["method_summary"].items():
        lines.append(
            f"| {method} | {item['rows']} | {item['mean_total_bpp']:.4f} | "
            f"{item['median_total_bpp']:.4f} | {item['mean_balanced_accuracy']:.4f} | "
            f"{item['mean_conflict_rate']:.6f} | {item['success_rows']} |"
        )
    lines.append("")

    promising = [
        r
        for r in rows
        if r.get("method") != "raw_storage"
        and bool(r.get("compress_success"))
        and float(r.get("balanced_ternary_accuracy", 0.0)) > 0.95
    ]
    weak = [
        r
        for r in rows
        if r.get("method") != "raw_storage" and bool(r.get("compress_success"))
    ]
    if promising:
        verdict = "Strong Positive"
        reason = "at least one non-raw method is below 1.58 bpp with balanced ternary accuracy above 0.95."
    elif weak:
        verdict = "Weak Positive"
        reason = "some non-raw rows are below 1.58 bpp, but high-accuracy compression is not broadly established."
    else:
        verdict = "Negative"
        reason = "no non-raw row is below 1.58 bpp under the reported accounting."
    lines.append("## Verdict")
    lines.append("")
    lines.append(f"**{verdict}.** {reason}")
    lines.append("")
    lines.append("The report never treats a method as compressed unless `total_bpp < 1.58`.")
    lines.append("")

    lines.append("## Lowest-Cost Non-Raw Rows")
    lines.append("")
    best_rows = sorted(
        [r for r in rows if r.get("method") != "raw_storage"],
        key=lambda r: (float(r["total_bpp"]), -float(r["balanced_ternary_accuracy"])),
    )[:12]
    lines.append("| method | suffix | block | code | decoder | depth | total_bpp | bal_acc | conflict | residual_bpp |")
    lines.append("|---|---|---:|---:|---:|---:|---:|---:|---:|---:|")
    for r in best_rows:
        lines.append(
            f"| {r['method']} | {r['suffix']} | {r['block_size']} | {r.get('code_size','')} | "
            f"{r.get('decoder_size','')} | {r.get('depth','')} | {float(r['total_bpp']):.4f} | "
            f"{float(r['balanced_ternary_accuracy']):.4f} | {float(r['conflict_rate']):.6f} | "
            f"{float(r['residual_bpp']):.4f} |"
        )
    lines.append("")

    lines.append("## Cost Accounting")
    lines.append("")
    lines.append("- `decoder_bpp`: shared decoder or codebook bits amortized over the sampled blocks for the same matrix/block-size run.")
    lines.append("- `block_code_bpp`: exactly `code_size / (block_size * block_size)` for coded methods.")
    lines.append("- `residual_bpp`: per dual-rail error stores block-local error position plus the correct trit.")
    lines.append("- `metadata_bpp`: residual count metadata per block.")
    lines.append("- `total_bpp = decoder_bpp + block_code_bpp + residual_bpp + metadata_bpp`.")
    lines.append("")

    lines.append("## Artifacts")
    lines.append("")
    lines.append("- `results.csv`: all method/config aggregate metrics")
    lines.append("- `per_block.csv`: per-block total_bpp and compressible flags")
    lines.append("- `summary.json`: aggregate summary plus best/worst blocks")
    lines.append("- `accuracy_cost_curve.png`, `code_size_ablation.png`, `compressible_block_ratio.png`, `error_breakdown.png`")
    path.write_text("\n".join(lines) + "\n", encoding="utf-8")


def run(args: argparse.Namespace) -> None:
    random.seed(args.seed)
    np.random.seed(args.seed)
    route_b_classical.espresso_max_minterms = int(args.route_b_espresso_max_minterms)
    out_dir = Path(args.output_dir)
    ensure_dir(out_dir)
    model_dirs = discover_model_dirs([Path(p) for p in args.model_roots])
    if not model_dirs:
        raise RuntimeError(f"No model directories found under {args.model_roots}")
    tensor_refs = choose_tensors(model_dirs, args.max_matrices)
    if not tensor_refs:
        raise RuntimeError("No q/k/v/o/up/down projection matrices found.")

    metadata = {
        "args": vars(args),
        "model_dirs": [str(p) for p in model_dirs],
        "tensor_refs": [ref.__dict__ | {"model_dir": str(ref.model_dir)} for ref in tensor_refs],
        "torch_error": TORCH_IMPORT_ERROR,
        "safetensors_error": SAFETENSORS_IMPORT_ERROR,
        "sklearn_error": SKLEARN_IMPORT_ERROR,
        "pyeda_error": PYEDA_IMPORT_ERROR,
    }
    (out_dir / "run_metadata.json").write_text(json.dumps(metadata, indent=2, ensure_ascii=False), encoding="utf-8")

    rows: List[Dict[str, object]] = []
    per_block_rows: List[Dict[str, object]] = []
    route_a_runs = 0
    total_route_a_configs = (
        len(tensor_refs)
        * len(args.block_sizes)
        * len(args.code_sizes)
        * len(args.decoder_sizes)
        * len(args.depths)
    )
    if args.route_a_config_budget and args.route_a_config_budget < total_route_a_configs:
        route_a_budget_indices = set(
            int(x)
            for x in np.linspace(0, total_route_a_configs - 1, args.route_a_config_budget, dtype=np.int64)
        )
    else:
        route_a_budget_indices = None
    route_a_seen = 0

    for ref_index, ref in enumerate(tensor_refs):
        for block_size in args.block_sizes:
            blockset = blockset_from_ref(ref, block_size, args.max_blocks_per_matrix, args.seed + ref_index)
            if blockset.blocks.shape[0] == 0:
                continue
            rows.append(raw_storage_row(blockset))
            row, pb = address_only_baseline(blockset)
            rows.append(row)
            per_block_rows.extend(pb)

            dictionaries: Dict[int, Tuple[np.ndarray, np.ndarray, Dict[str, object]]] = {}
            for code_size in args.code_sizes:
                row, pb, code_ids, codebook, dict_meta = dictionary_baseline(blockset, code_size, args.seed)
                rows.append(row)
                per_block_rows.extend(pb)
                dictionaries[code_size] = (code_ids, codebook, dict_meta)

                row, pb = route_b_classical(blockset, code_size, code_ids, codebook, dict_meta)
                rows.append(row)
                per_block_rows.extend(pb)

            for code_size in args.code_sizes:
                code_ids, _codebook, _dict_meta = dictionaries[code_size]
                for decoder_size in args.decoder_sizes:
                    for depth in args.depths:
                        should_run_route_a = (
                            route_a_budget_indices is None or route_a_seen in route_a_budget_indices
                        )
                        route_a_seen += 1
                        if not should_run_route_a:
                            continue
                        row, pb = route_a_differentiable(blockset, code_size, decoder_size, depth, code_ids, args)
                        rows.append(row)
                        per_block_rows.extend(pb)
                        route_a_runs += 1

            write_csv(out_dir / "results.partial.csv", rows)
            write_csv(out_dir / "per_block.partial.csv", per_block_rows)

    write_csv(out_dir / "results.csv", rows)
    write_csv(out_dir / "per_block.csv", per_block_rows)
    summary = summarize(rows, per_block_rows)
    (out_dir / "summary.json").write_text(json.dumps(summary, indent=2, ensure_ascii=False), encoding="utf-8")
    plot_accuracy_cost(rows, out_dir)
    plot_code_ablation(rows, out_dir)
    plot_compressible_ratio(rows, out_dir)
    plot_error_breakdown(rows, out_dir)
    write_report(out_dir / "report.md", args, tensor_refs, rows, summary)

    print(f"RESULT_DIR={out_dir}")
    print(f"ROWS={len(rows)}")
    print(f"PER_BLOCK_ROWS={len(per_block_rows)}")


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser()
    parser.add_argument("--model-roots", nargs="+", required=True)
    parser.add_argument("--output-dir", required=True)
    parser.add_argument("--max-matrices", type=int, default=6)
    parser.add_argument("--max-blocks-per-matrix", type=int, default=64)
    parser.add_argument("--block-sizes", nargs="+", type=int, default=[16, 32, 64])
    parser.add_argument("--code-sizes", nargs="+", type=int, default=[2, 4, 8, 16])
    parser.add_argument("--decoder-sizes", nargs="+", type=int, default=[128, 256, 512, 1024, 2048])
    parser.add_argument("--depths", nargs="+", type=int, default=[2, 3, 4, 6])
    parser.add_argument("--seed", type=int, default=20260427)
    parser.add_argument("--route-a-config-budget", type=int, default=0, help="0 means run every Route A config.")
    parser.add_argument("--route-a-epochs", type=int, default=4)
    parser.add_argument("--route-a-train-samples", type=int, default=4096)
    parser.add_argument("--route-a-eval-samples", type=int, default=100000000)
    parser.add_argument("--route-a-batch-size", type=int, default=2048)
    parser.add_argument("--route-a-lr", type=float, default=0.03)
    parser.add_argument("--route-a-conflict-weight", type=float, default=0.05)
    parser.add_argument("--route-a-device", default="auto", choices=["auto", "cpu", "cuda"])
    parser.add_argument("--route-b-espresso-max-minterms", type=int, default=4096)
    return parser.parse_args()


if __name__ == "__main__":
    run(parse_args())
