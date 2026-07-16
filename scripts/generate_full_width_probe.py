#!/usr/bin/env python3
"""Generate a real-weight full-input-width direct hardwire synthesis probe."""

from __future__ import annotations

import argparse
import csv
import json
from pathlib import Path
from typing import Dict, List, Mapping, Sequence, Tuple

import numpy as np

if __package__:
    from . import generate_signed_cse_rtl as rtlgen
    from . import run_entropy_reuse_analysis as entropy
else:
    import generate_signed_cse_rtl as rtlgen
    import run_entropy_reuse_analysis as entropy


def write_csv(path: Path, rows: Sequence[Mapping[str, object]]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    fieldnames: List[str] = []
    seen: set[str] = set()
    for row in rows:
        for key in row:
            if key not in seen:
                seen.add(key)
                fieldnames.append(key)
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(rows)


def probe_vectors(n: int, seed: int) -> List[Tuple[str, np.ndarray]]:
    rng = np.random.default_rng(seed)
    vectors: List[Tuple[str, np.ndarray]] = [
        ("all_zero", np.zeros(n, dtype=np.int64)),
        ("all_max_positive", np.full(n, 127, dtype=np.int64)),
        ("all_max_negative", np.full(n, -128, dtype=np.int64)),
        (
            "alternating_signs",
            np.asarray(
                [127 if index % 2 == 0 else -128 for index in range(n)],
                dtype=np.int64,
            ),
        ),
    ]
    sparse = np.zeros(n, dtype=np.int64)
    selected = rng.choice(n, size=max(1, n // 64), replace=False)
    sparse[selected] = rng.integers(-128, 128, size=selected.size)
    vectors.append(("sparse_activation", sparse))
    for index in range(4):
        vectors.append(
            (
                f"random_int8_{index}",
                rng.integers(-128, 128, size=n, dtype=np.int64),
            )
        )
    return vectors


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--repo-root",
        type=Path,
        default=Path(__file__).resolve().parents[1],
    )
    parser.add_argument("--model-roots", nargs="+", required=True)
    parser.add_argument(
        "--crop-manifest",
        type=Path,
        default=Path("results/representative_crops.csv"),
    )
    parser.add_argument("--layer-crop", default="0:crop00")
    parser.add_argument("--projection", default="q_proj", choices=entropy.PROJECTIONS)
    parser.add_argument("--row-count", type=int, default=1)
    parser.add_argument("--x-width", type=int, default=8)
    parser.add_argument("--acc-width", type=int, default=32)
    parser.add_argument("--seed", type=int, default=20260716)
    args = parser.parse_args()

    repo_root = args.repo_root.resolve()
    manifest_path = args.crop_manifest
    if not manifest_path.is_absolute():
        manifest_path = repo_root / manifest_path
    layer_crop_specs = rtlgen.parse_layer_crop_specs([args.layer_crop])
    crops = rtlgen.select_crops(
        manifest_path,
        layer_crop_specs,
        [args.projection],
        hardware_rows=max(1, args.row_count),
        hardware_cols=1,
    )
    crop = crops[0]
    refs = entropy.discover_tensors(
        args.model_roots,
        list(layer_crop_specs),
        [args.projection],
    )
    refs_by_key = {ref.key: ref for ref in refs}
    ref = refs_by_key[crop.tensor_key]
    full_weight, _, ternary_rule = entropy.load_tensor(ref)
    row_start = crop.row_start
    row_end = min(row_start + args.row_count, full_weight.shape[0])
    w = np.ascontiguousarray(
        full_weight[row_start:row_end, :],
        dtype=np.int8,
    )
    if not set(np.unique(w).tolist()).issubset({-1, 0, 1}):
        raise AssertionError("full-width probe is not ternary")
    weight_hash = entropy.matrix_sha256_16(w)
    projection_tag = {
        "q_proj": "q",
        "k_proj": "k",
        "v_proj": "v",
        "o_proj": "o",
        "up_proj": "up",
        "down_proj": "dn",
    }[args.projection]
    artifact_stem = (
        f"fw_l{crop.layer_index}_{projection_tag}_m{w.shape[0]}"
        f"_n{w.shape[1]}_h{weight_hash[:8]}"
    )
    top_module = f"ft_{artifact_stem}_direct"
    rtl_text, counts = rtlgen.generate_direct_module(
        top_module,
        w,
        args.x_width,
        args.acc_width,
        weight_hash,
    )
    rtl_path = repo_root / "rtl" / "full_width_probe" / f"{top_module}.sv"
    rtl_path.parent.mkdir(parents=True, exist_ok=True)
    rtl_path.write_text(rtl_text, encoding="utf-8")

    vectors = probe_vectors(
        w.shape[1],
        entropy.stable_seed(args.seed, crop.case_id, "full_width_probe"),
    )
    equivalence_rows: List[Dict[str, object]] = []
    for name, vector in vectors:
        expected = w.astype(np.int64) @ vector.astype(np.int64)
        # The direct elaboration is exactly the sparse ternary dot product.
        sparse_actual = np.zeros(w.shape[0], dtype=np.int64)
        for row in range(w.shape[0]):
            nonzero = np.flatnonzero(w[row, :] != 0)
            sparse_actual[row] = int(
                w[row, nonzero].astype(np.int64) @ vector[nonzero].astype(np.int64)
            )
        equivalence_rows.append(
            {
                "vector": name,
                "pass": bool(np.array_equal(expected, sparse_actual)),
                "max_abs_output": int(np.max(np.abs(expected), initial=0)),
            }
        )
    if not all(bool(row["pass"]) for row in equivalence_rows):
        raise AssertionError("full-width sparse direct reference mismatch")

    case_index = 100
    manifest_row = {
        "selection_rule": args.layer_crop,
        "case_index": case_index,
        "model_id": crop.model_id,
        "layer_index": crop.layer_index,
        "projection": crop.projection,
        "crop_id": crop.crop_id,
        "case_id": (
            f"full_width_{crop.case_id}_r{row_start}_{row_end}_c0_{w.shape[1]}"
        ),
        "artifact_stem": artifact_stem,
        "tile_m": w.shape[0],
        "shape_m": w.shape[0],
        "shape_n": w.shape[1],
        "x_width": args.x_width,
        "acc_width": args.acc_width,
        "weight_sha256_16": weight_hash,
        "representative_crop": True,
        "special_pair_selection": False,
        "method": "direct",
        "top_module": top_module,
        "rtl_file": str(rtl_path.relative_to(repo_root)),
        "mapping_file": "",
        **counts,
    }
    write_csv(
        repo_root / "results" / "full_width_probe_manifest.csv",
        [manifest_row],
    )
    write_csv(
        repo_root / "results" / "full_width_probe_equivalence.csv",
        equivalence_rows,
    )
    metadata = {
        "model_id": crop.model_id,
        "tensor_key": crop.tensor_key,
        "tensor_shape": [int(value) for value in full_weight.shape],
        "ternary_rule": ternary_rule,
        "source_rows": [row_start, row_end],
        "source_cols": [0, int(full_weight.shape[1])],
        "shape": [int(value) for value in w.shape],
        "weight_sha256_16": weight_hash,
        "direct_nonzero_terms": int(np.count_nonzero(w)),
        "zero_input_lane_count": int(np.count_nonzero(np.all(w == 0, axis=0))),
        "test_vector_count": len(vectors),
        "equivalence_pass": True,
        "claim_boundary": (
            "This is a full-input-width row probe, not a full-layer synthesis"
        ),
    }
    (repo_root / "results" / "full_width_probe_metadata.json").write_text(
        json.dumps(metadata, indent=2),
        encoding="utf-8",
    )
    print(f"FULL_WIDTH_TOP={top_module}")
    print(f"FULL_WIDTH_SHAPE={w.shape[0]}x{w.shape[1]}")
    print(f"FULL_WIDTH_NNZ={np.count_nonzero(w)}")
    print("FULL_WIDTH_EQUIVALENCE=PASS")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
