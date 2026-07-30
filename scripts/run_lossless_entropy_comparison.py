#!/usr/bin/env python3
"""Compare complete lossless entropy streams on real and null ternary sources."""

from __future__ import annotations

import argparse
import csv
import hashlib
import json
import platform
import time
from collections import defaultdict
from pathlib import Path
from statistics import mean
from typing import Mapping, Sequence

import numpy as np

if __package__:
    from . import lossless_entropy_codecs as codecs
    from . import vq_attribution
    from . import vq_experiment
else:
    import lossless_entropy_codecs as codecs
    import vq_attribution
    import vq_experiment


EXPERIMENT = "ternary_lossless_entropy_comparison_v3"

CODEC_DESCRIPTIONS = {
    "base3_raw": ("fixed radix-3 packing", "packing", "GPU-friendly fixed unpack"),
    "base3_zlib": ("byte/LZ context", "DEFLATE", "storage baseline; not fused-GPU-first"),
    "base3_bz2": ("byte/block context", "BWT+Huffman", "CPU storage baseline"),
    "base3_lzma": ("byte/dictionary context", "range coder", "CPU storage baseline"),
    "base3_zstd": ("byte/dictionary context", "Zstd", "GPU library support; generic format"),
    "global_huffman": ("global ternary histogram", "Huffman", "simple table/prefix hardware"),
    "global_arithmetic": ("global ternary histogram", "arithmetic", "serial within a stream"),
    "per_row_arithmetic": ("exact per-row histogram", "arithmetic", "parallel across rows"),
    "per_row_enumerative": ("exact per-row type class", "enumerative", "diagnostic; rank/unrank is serial"),
    "global_rans": ("quantized global ternary histogram", "byte rANS", "GPU-friendly batched ANS"),
    "per_row_rans": ("quantized per-row histogram", "byte rANS", "GPU-friendly independent row streams"),
    "row_cluster_rans_k2": ("two shared row-histogram clusters", "byte rANS", "two decode tables; independent row streams"),
    "row_cluster_rans_k4": ("four shared row-histogram clusters", "byte rANS", "four decode tables; independent row streams"),
    "row_cluster_rans_k8": ("eight shared row-histogram clusters", "byte rANS", "eight decode tables; independent row streams"),
    "row_cluster_rans_k16": ("sixteen shared row-histogram clusters", "byte rANS", "sixteen decode tables; independent row streams"),
    "zero_sign_arithmetic_o0": ("adaptive zero-mask/sign order-0", "arithmetic", "parallel across rows"),
    "zero_sign_arithmetic_o1": ("adaptive zero-mask/sign order-1", "arithmetic", "context-branching; row parallel"),
    "zero_sign_arithmetic_o2": ("adaptive zero-mask/sign order-2", "arithmetic", "context-branching; row parallel"),
}


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--repo-root", type=Path, default=Path(__file__).resolve().parents[1]
    )
    parser.add_argument("--weight-dir", type=Path, required=True)
    parser.add_argument(
        "--output-dir",
        type=Path,
        default=Path("results/lossless_entropy_boundaries_v3"),
    )
    parser.add_argument("--layer-index", type=int, default=0)
    parser.add_argument(
        "--projections", nargs="+", default=["q_proj", "k_proj", "v_proj"]
    )
    parser.add_argument(
        "--source-kinds",
        nargs="+",
        choices=vq_attribution.SOURCE_KINDS,
        default=list(vq_attribution.SOURCE_KINDS),
    )
    parser.add_argument("--null-seed-base", type=int, default=2026072801)
    parser.add_argument("--null-seed-count", type=int, default=4)
    parser.add_argument(
        "--max-rows",
        type=int,
        default=64,
        help="Maximum leading artifact rows to evaluate; <= 0 uses every artifact row.",
    )
    parser.add_argument(
        "--codecs", nargs="+", choices=tuple(codecs.CODEC_IDS), default=list(codecs.DEFAULT_CODECS)
    )
    parser.add_argument(
        "--save-streams", choices=("none", "real", "all"), default="real"
    )
    parser.add_argument(
        "--published-stream-prefix",
        default="",
        help="Optional external URI prefix written into stream manifests.",
    )
    return parser


def _resolve(path: Path, repo_root: Path) -> Path:
    return path if path.is_absolute() else repo_root / path


def _effective_max_rows(max_rows: int | None) -> int | None:
    return max_rows if max_rows is not None and max_rows > 0 else None


def _row_scope(
    reference: np.ndarray,
    row_indices: np.ndarray,
    metadata: Mapping[str, object],
) -> str:
    source_shape = tuple(int(value) for value in metadata.get("source_shape", ()))
    is_full_projection = (
        metadata.get("row_selection") == "full_tensor"
        and source_shape == tuple(reference.shape)
        and np.array_equal(
            row_indices, np.arange(reference.shape[0], dtype=row_indices.dtype)
        )
    )
    return "full_projection" if is_full_projection else "row_crop"


def _single_artifact(root: Path, pattern: str) -> Path:
    matches = sorted(root.glob(pattern))
    if len(matches) != 1:
        raise ValueError(f"expected one artifact for {pattern!r}, found {len(matches)}")
    return matches[0]


def _write_csv(path: Path, rows: Sequence[Mapping[str, object]]) -> None:
    if not rows:
        raise ValueError(f"refusing to write empty result table {path}")
    vq_experiment.write_csv(path, rows)


def _read_csv(path: Path) -> list[dict[str, str]]:
    with path.open(newline="", encoding="utf-8") as handle:
        return list(csv.DictReader(handle))


def _stream_sha256_16(stream: bytes) -> str:
    return hashlib.sha256(stream).hexdigest()[:16]


def _stream_sha256(stream: bytes) -> str:
    return hashlib.sha256(stream).hexdigest()


def _realizations(args: argparse.Namespace) -> list[tuple[str, int]]:
    result: list[tuple[str, int]] = []
    if "real" in args.source_kinds:
        result.append(("real", 0))
    for kind in args.source_kinds:
        if kind == "real":
            continue
        result.extend(
            (kind, args.null_seed_base + index)
            for index in range(args.null_seed_count)
        )
    return result


def _save_stream(
    output_dir: Path,
    projection: str,
    source_kind: str,
    source_seed: int,
    codec: str,
    stream: bytes,
) -> tuple[str, Path]:
    path = (
        output_dir
        / "streams"
        / projection
        / source_kind
        / f"seed{source_seed}"
        / f"{codec}.blmec"
    )
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(stream)
    return path.relative_to(output_dir).as_posix(), path


def run(args: argparse.Namespace) -> Path:
    repo_root = args.repo_root.resolve()
    weight_dir = _resolve(args.weight_dir, repo_root).resolve()
    output_dir = _resolve(args.output_dir, repo_root).resolve()
    output_dir.mkdir(parents=True, exist_ok=True)

    codec_rows: list[dict[str, object]] = []
    bound_rows: list[dict[str, object]] = []
    audit_rows: list[dict[str, object]] = []
    stream_rows: list[dict[str, object]] = []
    provenance: list[dict[str, object]] = []
    effective_max_rows = _effective_max_rows(args.max_rows)

    for projection in args.projections:
        artifact = _single_artifact(
            weight_dir, f"layer{args.layer_index}_{projection}_rows*.npz"
        )
        reference, row_indices, metadata = vq_experiment.load_weight_artifact(artifact)
        if metadata.get("projection") != projection or int(
            metadata.get("layer_index", -1)
        ) != args.layer_index:
            raise ValueError("weight artifact metadata does not match the requested case")
        if effective_max_rows is not None:
            reference = reference[:effective_max_rows].copy()
            row_indices = row_indices[:effective_max_rows].copy()
        row_scope = _row_scope(reference, row_indices, metadata)
        provenance.append(
            {
                "projection": projection,
                "layer_index": args.layer_index,
                "weight_artifact": vq_experiment.repo_relative(artifact, repo_root),
                "shape": list(reference.shape),
                "row_scope": row_scope,
                "weight_sha256_16": vq_experiment.matrix_sha256_16(reference),
                "weight_sha256": vq_attribution.matrix_digest(reference).hex(),
                "row_indices_sha256_16": vq_experiment.matrix_sha256_16(row_indices),
            }
        )

        for source_kind, source_seed in _realizations(args):
            source = vq_attribution.generate_source(
                reference, source_kind, seed=source_seed
            )
            audit = vq_attribution.audit_source(
                reference, source, kind=source_kind, seed=source_seed
            )
            if not bool(audit["invariant_pass"]):
                raise AssertionError("source-control invariant failed")
            audit_rows.append({"projection": projection, **audit})
            bounds = codecs.source_model_bounds(source)
            bound_rows.append(
                {
                    "projection": projection,
                    "source_kind": source_kind,
                    "source_seed": source_seed,
                    "source_sha256_16": vq_attribution.matrix_sha256_16(source),
                    "source_sha256": vq_attribution.matrix_digest(source).hex(),
                    **bounds,
                }
            )

            for codec in args.codecs:
                started = time.perf_counter()
                try:
                    encoded = codecs.encode(source, codec)
                except RuntimeError as error:
                    codec_rows.append(
                        {
                            "projection": projection,
                            "source_kind": source_kind,
                            "source_seed": source_seed,
                            "codec": codec,
                            "status": "UNAVAILABLE",
                            "exact_roundtrip": False,
                            "error": str(error),
                        }
                    )
                    continue
                encoded_at = time.perf_counter()
                decoded = codecs.decode(encoded.stream)
                finished = time.perf_counter()
                exact = bool(np.array_equal(decoded, source))
                if not exact:
                    raise AssertionError(f"{codec} failed bit-exact round-trip")
                stream_path = ""
                if args.save_streams == "all" or (
                    args.save_streams == "real" and source_kind == "real"
                ):
                    relative_stream_path, _ = _save_stream(
                        output_dir,
                        projection,
                        source_kind,
                        source_seed,
                        codec,
                        encoded.stream,
                    )
                    stream_path = (
                        args.published_stream_prefix.rstrip("/")
                        + "/"
                        + relative_stream_path
                        if args.published_stream_prefix
                        else relative_stream_path
                    )
                    stream_rows.append(
                        {
                            "projection": projection,
                            "source_kind": source_kind,
                            "source_seed": source_seed,
                            "source_sha256": vq_attribution.matrix_digest(source).hex(),
                            "codec": codec,
                            "stream_path": stream_path,
                            "stream_bytes": len(encoded.stream),
                            "stream_sha256": _stream_sha256(encoded.stream),
                        }
                    )
                model, engine, deployment = CODEC_DESCRIPTIONS[codec]
                codec_rows.append(
                    {
                        "projection": projection,
                        "source_kind": source_kind,
                        "source_seed": source_seed,
                        "source_sha256_16": vq_attribution.matrix_sha256_16(source),
                        "source_sha256": vq_attribution.matrix_digest(source).hex(),
                        "codec": codec,
                        "probability_model": model,
                        "entropy_engine": engine,
                        "deployment_note": deployment,
                        "status": "PASS",
                        "exact_roundtrip": exact,
                        "encode_seconds": encoded_at - started,
                        "decode_seconds": finished - encoded_at,
                        "stream_sha256_16": _stream_sha256_16(encoded.stream),
                        "stream_sha256": _stream_sha256(encoded.stream),
                        "stream_path": stream_path,
                        **encoded.accounting,
                    }
                )
            print(
                f"LOSSLESS_CASE={projection}:{source_kind}:{source_seed}", flush=True
            )

    _write_csv(output_dir / "lossless_codec_results.csv", codec_rows)
    _write_csv(output_dir / "source_model_bounds.csv", bound_rows)
    _write_csv(output_dir / "source_control_audit.csv", audit_rows)
    if stream_rows:
        _write_csv(output_dir / "stream_manifest.csv", stream_rows)
    protocol = {
        "experiment": EXPERIMENT,
        "generated_at": time.strftime("%Y-%m-%d %H:%M:%S"),
        "python": platform.python_version(),
        "numpy": np.__version__,
        "codec_versions": codecs.implementation_versions(),
        "layer_index": args.layer_index,
        "projections": list(args.projections),
        "source_kinds": list(args.source_kinds),
        "null_seed_base": args.null_seed_base,
        "null_seed_count": args.null_seed_count,
        "max_rows": effective_max_rows,
        "row_scope": (
            "full_projection"
            if provenance
            and all(row["row_scope"] == "full_projection" for row in provenance)
            else "row_crop"
        ),
        "requested_codecs": list(args.codecs),
        "available_codecs": list(codecs.available_codecs()),
        "save_streams": args.save_streams,
        "published_stream_prefix": args.published_stream_prefix,
        "artifact_provenance": provenance,
        "complete_rate_contract": (
            "payload + probability model + framing/row lengths + padding + "
            "container header + source SHA-256 + encoded-stream SHA-256"
        ),
        "source_model_rule": (
            "Models inferred from the target are transmitted in the stream, "
            "or an adaptive universal model is reset deterministically."
        ),
        "claim_limit": (
            "Storage compression only; no hardwired RTL area, power, timing, "
            "or PPA conclusion follows from these rates."
        ),
    }
    vq_experiment.write_json(output_dir / "protocol.json", protocol)
    write_report(output_dir)
    return output_dir


def _float(row: Mapping[str, str], key: str) -> float:
    return float(row[key])


def _group_mean(
    rows: Sequence[Mapping[str, str]], key: str
) -> float:
    return mean(_float(row, key) for row in rows)


def write_report(output_dir: Path) -> None:
    codec_rows = [
        row
        for row in _read_csv(output_dir / "lossless_codec_results.csv")
        if row["status"] == "PASS"
    ]
    bound_rows = _read_csv(output_dir / "source_model_bounds.csv")
    real_codecs = [row for row in codec_rows if row["source_kind"] == "real"]
    real_bounds = [row for row in bound_rows if row["source_kind"] == "real"]
    by_projection: dict[str, list[dict[str, str]]] = defaultdict(list)
    for row in real_codecs:
        by_projection[row["projection"]].append(row)
    generic_base3_codecs = {
        "base3_zlib",
        "base3_zstd",
        "base3_bz2",
        "base3_lzma",
    }

    lines = [
        "# Ternary BitNet Lossless Entropy Codec Comparison",
        "",
        "## 1. Executive Summary",
        "",
        "- Every reported `PASS` stream was encoded, decoded, checksum-verified, and compared bit-exactly with its source matrix.",
        "- Rates include payload, transmitted probability models, row/framing fields, byte padding, container header, source SHA-256, and encoded-stream SHA-256.",
        "- Generic compressor frame metadata and probability tables are opaque but included wholesale in their compressed payload bytes.",
        "- Probability model and entropy engine are reported separately: arithmetic and rANS should be rate-near-equivalent under the same static model, while their deployment behavior differs.",
        "- Row-cluster rANS transmits cluster assignments and shared histograms; no target-fitted table or assignment is treated as free.",
        "- These are weight-storage results. They do not establish hardwired RTL area, power, or timing benefits.",
        "",
        "## 2. Best Complete Streams",
        "",
        "| Projection | Best codec | Complete bpw | Best base3+generic | Per-row enumerative bound | Gap to bound |",
        "|---|---|---:|---:|---:|---:|",
    ]
    for projection in sorted(by_projection):
        candidates = by_projection[projection]
        best = min(candidates, key=lambda row: _float(row, "total_bpw"))
        generic_rows = [
            row for row in candidates if row["codec"] in generic_base3_codecs
        ]
        generic = (
            min(generic_rows, key=lambda row: _float(row, "total_bpw"))
            if generic_rows
            else next(row for row in candidates if row["codec"] == "base3_raw")
        )
        bound = next(row for row in real_bounds if row["projection"] == projection)
        lower = _float(bound, "per_row_enumerative_bound_bpw")
        lines.append(
            f"| {projection} | `{best['codec']}` | {_float(best, 'total_bpw'):.6f} | "
            f"`{generic['codec']}` {_float(generic, 'total_bpw'):.6f} | {lower:.6f} | "
            f"{_float(best, 'total_bpw') - lower:+.6f} |"
        )

    lines.extend(
        [
            "",
            "The per-row enumerative bound is conditional on explicitly transmitting each row's ternary counts. It is a model-class benchmark, not a universal Kolmogorov lower bound for one fixed tensor.",
        ]
    )

    cluster_codecs = tuple(
        f"row_cluster_rans_k{cluster_count}"
        for cluster_count in (2, 4, 8, 16)
    )
    if all(
        any(row["codec"] == codec for row in real_codecs)
        for codec in cluster_codecs
    ):
        lines.extend(
            [
                "",
                "### Row-cluster rANS model-granularity sweep",
                "",
                "Each row remains an independent rANS stream. The sweep changes only the number of shared fitted histograms and charges cluster IDs, histogram fields, row lengths, states, padding, and integrity metadata.",
                "",
                "| Projection | K=2 | K=4 | K=8 | K=16 | Per-row rANS | Best cluster minus per-row |",
                "|---|---:|---:|---:|---:|---:|---:|",
            ]
        )
        for projection in sorted(by_projection):
            candidates = by_projection[projection]
            cluster_rows = [
                next(row for row in candidates if row["codec"] == codec)
                for codec in cluster_codecs
            ]
            per_row = next(
                row for row in candidates if row["codec"] == "per_row_rans"
            )
            rates = [_float(row, "total_bpw") for row in cluster_rows]
            per_row_rate = _float(per_row, "total_bpw")
            lines.append(
                f"| {projection} | {rates[0]:.6f} | {rates[1]:.6f} | "
                f"{rates[2]:.6f} | {rates[3]:.6f} | {per_row_rate:.6f} | "
                f"{min(rates) - per_row_rate:+.6f} |"
            )

    lines.extend(
        [
            "",
            "## 3. Real-Weight Codec Matrix",
            "",
            "| Projection | Codec | Model | Engine | Complete bpw | Model bpw | Payload bpw | Encode s | Decode s |",
            "|---|---|---|---|---:|---:|---:|---:|---:|",
        ]
    )
    for row in sorted(real_codecs, key=lambda item: (item["projection"], _float(item, "total_bpw"))):
        count = _float(row, "weight_count")
        lines.append(
            f"| {row['projection']} | `{row['codec']}` | {row['probability_model']} | "
            f"{row['entropy_engine']} | {_float(row, 'total_bpw'):.6f} | "
            f"{_float(row, 'probability_model_bits') / count:.6f} | "
            f"{_float(row, 'payload_bits') / count:.6f} | "
            f"{_float(row, 'encode_seconds'):.4f} | {_float(row, 'decode_seconds'):.4f} |"
        )

    lines.extend(
        [
            "",
            "Runtime is Python-reference timing and must not be used as a GPU throughput claim.",
            "",
            "## 4. Source-Model Boundaries",
            "",
            "| Projection | Global H | Per-row H | Per-row type class | Count model | Complete enumerative bound | Zero/sign chain error |",
            "|---|---:|---:|---:|---:|---:|---:|",
        ]
    )
    for row in sorted(real_bounds, key=lambda item: item["projection"]):
        lines.append(
            f"| {row['projection']} | {_float(row, 'global_plugin_entropy_bpw'):.6f} | "
            f"{_float(row, 'per_row_plugin_entropy_bpw'):.6f} | "
            f"{_float(row, 'per_row_type_class_bpw'):.6f} | "
            f"{_float(row, 'per_row_count_model_bpw'):.6f} | "
            f"{_float(row, 'per_row_enumerative_bound_bpw'):.6f} | "
            f"{_float(row, 'zero_sign_chain_rule_error_bits'):.3e} |"
        )

    lines.extend(
        [
            "",
            "`H(W) = H(nonzero-mask) + P(nonzero) H(sign | nonzero)` holds to numerical precision. Therefore zero/sign factorization alone cannot beat the same ideal probability model; gains require better contexts, cheaper implementation, or both.",
            "",
            "### Universal context diagnostics",
            "",
            "KT code length includes universal-model redundancy and does not transmit a fitted target probability table.",
            "",
            "| Projection | Ternary KT o0 | Ternary KT o1 | Ternary KT o2 | Zero/sign KT o0 | Zero/sign KT o1 | Zero/sign KT o2 |",
            "|---|---:|---:|---:|---:|---:|---:|",
        ]
    )
    for row in sorted(real_bounds, key=lambda item: item["projection"]):
        lines.append(
            f"| {row['projection']} | {_float(row, 'ternary_context_o0_kt_bpw'):.6f} | "
            f"{_float(row, 'ternary_context_o1_kt_bpw'):.6f} | "
            f"{_float(row, 'ternary_context_o2_kt_bpw'):.6f} | "
            f"{_float(row, 'zero_sign_context_o0_kt_bpw'):.6f} | "
            f"{_float(row, 'zero_sign_context_o1_kt_bpw'):.6f} | "
            f"{_float(row, 'zero_sign_context_o2_kt_bpw'):.6f} |"
        )

    lines.extend(
        [
            "",
            "Orders 1 and 2 are worse than order 0 after universal-model redundancy. Executable shuffle invariance is claimed only when the corresponding null sources are present in this run; a focused real-only run leaves that attribution to the frozen null-control experiment.",
        ]
    )
    diagnostic_codecs = (
        "per_row_enumerative",
        "per_row_arithmetic",
        "per_row_rans",
        "row_cluster_rans_k2",
        "row_cluster_rans_k4",
        "row_cluster_rans_k8",
        "row_cluster_rans_k16",
        "zero_sign_arithmetic_o0",
        "zero_sign_arithmetic_o1",
        "zero_sign_arithmetic_o2",
        "base3_zlib",
    )
    null_kinds = {
        "matched_marginal_iid",
        "per_row_shuffle",
        "zero_mask_sign_shuffle",
    }
    has_null_controls = any(row["source_kind"] in null_kinds for row in codec_rows)
    if has_null_controls:
        lines.extend(
            [
                "",
                "## 5. Null-Control Diagnostics",
                "",
                "The table reports `real bpw - mean(null bpw)`. A negative value means the real ordering is easier to code than that null under the selected complete codec.",
                "",
                "| Projection | Codec | Matched-marginal iid | Per-row shuffle | Zero-mask/sign shuffle |",
                "|---|---|---:|---:|---:|",
            ]
        )
        for projection in sorted(by_projection):
            for codec in diagnostic_codecs:
                real = next(
                    (
                        row
                        for row in real_codecs
                        if row["projection"] == projection
                        and row["codec"] == codec
                    ),
                    None,
                )
                if real is None:
                    continue
                deltas = []
                for kind in (
                    "matched_marginal_iid",
                    "per_row_shuffle",
                    "zero_mask_sign_shuffle",
                ):
                    nulls = [
                        row
                        for row in codec_rows
                        if row["projection"] == projection
                        and row["codec"] == codec
                        and row["source_kind"] == kind
                    ]
                    deltas.append(
                        _float(real, "total_bpw")
                        - _group_mean(nulls, "total_bpw")
                        if nulls
                        else float("nan")
                    )
                lines.append(
                    f"| {projection} | `{codec}` | {deltas[0]:+.6f} | {deltas[1]:+.6f} | {deltas[2]:+.6f} |"
                )
        lines.extend(
            [
                "",
                "Interpretation rules:",
                "",
                "- Per-row enumerative/arithmetic/rANS remaining unchanged after per-row shuffle means their gain comes from row histograms, not column order.",
                "- A context codec must beat its per-row-shuffle distribution before claiming horizontal dependency.",
                "- Zero-mask/sign shuffle preserves zero positions and row counts; a real advantage against it isolates sign-order structure more narrowly.",
            ]
        )
    else:
        lines.extend(
            [
                "",
                "## 5. Null-Control Diagnostics",
                "",
                "This focused full-projection run contains real weights only. It does not independently rerun matched-marginal iid, per-row-shuffle, or zero-mask/sign-shuffle controls. Information-source attribution remains limited to the frozen reviewed crop experiment.",
            ]
        )

    lines.extend(
        [
            "",
            "## 6. GPU and Hardware Triage",
            "",
            "| Priority | Route | Why | Main limitation |",
            "|---:|---|---|---|",
            "| 1 | Per-row or row-cluster rANS/tANS | Independent streams map to warps; table decode; rate approaches arithmetic under the same model | Per-row state and table metadata; normalized frequencies |",
            "| 2 | Fixed short-block ternary table code | Coalesced fixed-size access and direct fused unpack-to-GEMM | Integer/block redundancy above entropy bound |",
            "| 3 | Zero-mask + packed sign bitplanes | Simple binary operations, predictable memory access, useful for sparse corrections | Factorization alone gives no information-theoretic gain |",
            "| 4 | Zstd/GDeflate/ANS through GPU libraries | Mature batched GPU decompression baseline | Generic byte model may miss ternary row statistics; fusion/random access costs |",
            "| 5 | Arithmetic/range coding | Strong CPU/reference rate | Serial dependency and carry/renormalization make fused GPU decode harder |",
            "| 6 | Enumerative/CTW-style rich contexts | Near-bound diagnostics or specialized hardware candidates | Rank/unrank or adaptive tree state is serial and control-heavy |",
            "",
            "Promising custom-hardware tags: multi-lane tANS/rANS fused with ternary MAC, row-cluster frequency-table decoders, short-block enumerative lookup, and bitmap/sign sparse-correction decode. These require synthesis and throughput experiments before any PPA claim.",
            "",
            "## 7. Consequences for VQ/PQ",
            "",
            "- Every exact VQ/PQ residual stream must now compare against the best complete direct entropy stream in this report, not only base3+zlib.",
            "- Approximate VQ/PQ indices should be entropy-coded and charged for index probability tables, codebooks, padding, and headers.",
            "- Entropy-constrained assignment should optimize a task distortion plus an estimated `-log2 p(index)` rate term; sparse corrections must include positions, values, row pointers, and alignment.",
            "- There is no single universally best codec. The best measured stream is conditional on this tensor crop, model class, framing policy, and decoder constraints.",
            "",
            "## 8. Files",
            "",
            "- `lossless_codec_results.csv`: complete executable-stream accounting and round-trip status.",
            "- `source_model_bounds.csv`: entropy, type-class, KT/context diagnostics.",
            "- `source_control_audit.csv`: source-identity checks for real weights and any included null controls.",
            "- `stream_manifest.csv`: external canonical-stream paths, full SHA-256 values, and byte sizes.",
            "- `protocol.json`: provenance and claim limits.",
        ]
    )
    (output_dir / "LOSSLESS_ENTROPY_CODEC_REPORT.md").write_text(
        "\n".join(lines) + "\n", encoding="utf-8"
    )


def main(argv: Sequence[str] | None = None) -> int:
    args = build_parser().parse_args(argv)
    output = run(args)
    print(f"LOSSLESS_OUTPUT={output}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
