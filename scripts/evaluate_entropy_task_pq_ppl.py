#!/usr/bin/env python3
"""Evaluate preregistered full-projection entropy-task-PQ substitutions."""

from __future__ import annotations

import argparse
import csv
import hashlib
import json
import math
import sys
from contextlib import contextmanager
from dataclasses import dataclass
from pathlib import Path, PurePosixPath
from typing import Iterator, Mapping, Sequence

import numpy as np

if __package__:
    from . import entropy_task_pq
    from . import evaluate_vq_ppl
    from . import vq_attribution
    from . import vq_experiment
else:
    import entropy_task_pq
    import evaluate_vq_ppl
    import vq_attribution
    import vq_experiment


@dataclass(frozen=True)
class LoadedCandidate:
    projection: str
    candidate_id: str
    experiment_dir: Path
    stream_path: Path
    weight_artifact: Path
    source: np.ndarray
    reconstructed: np.ndarray
    weight_metadata: Mapping[str, object]
    stream_metadata: Mapping[str, object]
    result_row: Mapping[str, str]


def _resolve(path: Path, repo_root: Path) -> Path:
    return path if path.is_absolute() else repo_root / path


def _sha256_file(path: Path, chunk_bytes: int = 8 << 20) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as handle:
        while chunk := handle.read(chunk_bytes):
            digest.update(chunk)
    return digest.hexdigest()


def _require_sha256(value: object, field: str) -> str:
    text = str(value)
    if len(text) != 64 or any(ch not in "0123456789abcdef" for ch in text):
        raise ValueError(f"{field} must be a lowercase SHA-256 digest")
    return text


def _checkpoint_manifest_sha256(files: Sequence[Mapping[str, object]]) -> str:
    digest = hashlib.sha256()
    seen: set[str] = set()
    for entry in sorted(files, key=lambda item: str(item["path"])):
        path_text = str(entry["path"])
        path = PurePosixPath(path_text)
        if path.is_absolute() or ".." in path.parts or path_text in seen:
            raise ValueError(f"invalid checkpoint manifest path {path_text!r}")
        seen.add(path_text)
        size = int(entry["size"])
        if size < 0:
            raise ValueError(f"negative checkpoint file size for {path_text}")
        file_sha256 = _require_sha256(
            entry["sha256"], f"checkpoint file {path_text} sha256"
        )
        digest.update(
            f"{path_text}\0{size}\0{file_sha256}\n".encode("utf-8")
        )
    if not seen:
        raise ValueError("checkpoint manifest is empty")
    return digest.hexdigest()


def verify_checkpoint_manifest(
    model_dir: Path, spec: Mapping[str, object]
) -> str:
    expected_name = str(spec["checkpoint_name"])
    if model_dir.name != expected_name:
        raise ValueError(
            f"model checkpoint name mismatch: {model_dir.name!r} != "
            f"{expected_name!r}"
        )
    files = spec["files"]
    if not isinstance(files, list):
        raise ValueError("model files must be a list")
    manifest_sha256 = _checkpoint_manifest_sha256(files)
    if manifest_sha256 != _require_sha256(
        spec["manifest_sha256"], "checkpoint manifest sha256"
    ):
        raise ValueError("frozen checkpoint manifest digest mismatch")
    for entry in files:
        relative = Path(str(entry["path"]))
        path = model_dir / relative
        if not path.is_file():
            raise ValueError(f"missing frozen checkpoint file {relative.as_posix()}")
        if path.stat().st_size != int(entry["size"]):
            raise ValueError(
                f"checkpoint file size mismatch for {relative.as_posix()}"
            )
        if _sha256_file(path) != str(entry["sha256"]):
            raise ValueError(
                f"checkpoint file SHA-256 mismatch for {relative.as_posix()}"
            )
    return manifest_sha256


def _read_csv(path: Path) -> list[dict[str, str]]:
    with path.open(newline="", encoding="utf-8") as handle:
        return list(csv.DictReader(handle))


def _single_artifact(root: Path, layer_index: int, projection: str) -> Path:
    matches = sorted(root.glob(f"layer{layer_index}_{projection}_rows*.npz"))
    if len(matches) != 1:
        raise ValueError(
            f"expected one full weight artifact for layer {layer_index} "
            f"{projection}, found {len(matches)}"
        )
    return matches[0]


def _full_projection_source(
    path: Path,
    *,
    layer_index: int,
    projection: str,
) -> tuple[np.ndarray, Mapping[str, object]]:
    source, row_indices, metadata = vq_experiment.load_weight_artifact(path)
    source_shape = tuple(int(value) for value in metadata.get("source_shape", ()))
    if (
        int(metadata.get("layer_index", -1)) != layer_index
        or metadata.get("projection") != projection
    ):
        raise ValueError(f"weight metadata does not match {projection}")
    if metadata.get("row_selection") != "full_tensor":
        raise ValueError(
            f"PPL substitution requires full_tensor weights for {projection}, got "
            f"{metadata.get('row_selection')!r}"
        )
    if source_shape != tuple(source.shape):
        raise ValueError(f"full_tensor source shape mismatch for {projection}")
    expected_rows = np.arange(source.shape[0], dtype=row_indices.dtype)
    if not np.array_equal(row_indices, expected_rows):
        raise ValueError(f"full_tensor row indices are not identity for {projection}")
    digest16 = vq_experiment.matrix_sha256_16(source)
    if metadata.get("tensor_sha256_16") != digest16:
        raise ValueError(f"full tensor hash mismatch for {projection}")
    return source, metadata


def load_candidate(
    *,
    repo_root: Path,
    weight_dir: Path,
    experiment_dir: Path,
    layer_index: int,
    projection: str,
    spec: Mapping[str, object],
) -> LoadedCandidate:
    protocol_path = experiment_dir / "protocol.json"
    candidate_results_path = experiment_dir / "candidate_results.csv"
    selected_results_path = experiment_dir / "selected_results.csv"
    frozen_files = (
        (candidate_results_path, "candidate_results_sha256"),
        (selected_results_path, "selected_results_sha256"),
    )
    for path, key in frozen_files:
        expected = _require_sha256(spec[key], f"{projection} {key}")
        if _sha256_file(path) != expected:
            raise ValueError(f"frozen {key} mismatch for {projection}")

    protocol = json.loads(protocol_path.read_text(encoding="utf-8"))
    if protocol.get("row_scope") != "full_projection":
        raise ValueError(
            f"ETPQ experiment for {projection} is not full_projection"
        )
    if int(protocol.get("layer_index", -1)) != layer_index:
        raise ValueError(f"ETPQ layer mismatch for {projection}")

    candidate_id = str(spec["candidate_id"])
    selected_rows = [
        row
        for row in _read_csv(selected_results_path)
        if row.get("selection_status") == spec["selection_status"]
    ]
    if len(selected_rows) != 1:
        raise ValueError(
            f"expected one selection-chosen row for {projection}, "
            f"found {len(selected_rows)}"
        )
    selected_row = selected_rows[0]
    if (
        selected_row.get("projection") != projection
        or selected_row.get("candidate_id") != candidate_id
    ):
        raise ValueError(f"frozen selected candidate mismatch for {projection}")

    candidate_rows = [
        row
        for row in _read_csv(candidate_results_path)
        if row.get("projection") == projection
        and row.get("candidate_id") == candidate_id
    ]
    if len(candidate_rows) != 1:
        raise ValueError(
            f"expected one result row for {projection}:{candidate_id}, "
            f"found {len(candidate_rows)}"
        )
    candidate_row = candidate_rows[0]
    for key, value in candidate_row.items():
        if selected_row.get(key) != value:
            raise ValueError(
                f"selected/candidate row mismatch for {projection}:{key}"
            )
    result_row = selected_row

    for key in (
        "requested_k",
        "correction_count",
        "rows",
        "cols",
        "weight_count",
        "total_bits",
        "total_bytes",
    ):
        if int(result_row[key]) != int(spec[key]):
            raise ValueError(f"frozen {key} mismatch for {projection}")
    for key in ("lambda_ratio", "selection_target", "total_bpw"):
        if not math.isclose(
            float(result_row[key]),
            float(spec[key]),
            rel_tol=0.0,
            abs_tol=1e-12,
        ):
            raise ValueError(f"frozen {key} mismatch for {projection}")
    for key in (
        "selection_status",
        "selection_kind",
        "source_sha256",
        "reconstruction_sha256",
        "stream_sha256",
    ):
        if result_row.get(key) != str(spec[key]):
            raise ValueError(f"frozen {key} mismatch for {projection}")

    stream_path = experiment_dir / result_row["stream_path"]
    stream = stream_path.read_bytes()
    actual_stream_sha256 = hashlib.sha256(stream).hexdigest()
    if actual_stream_sha256 != str(spec["stream_sha256"]):
        raise ValueError(f"frozen stream_sha256 mismatch for {projection}")
    reconstructed, stream_metadata = entropy_task_pq.decode_entropy_pq_stream(
        stream
    )
    weight_artifact = _single_artifact(weight_dir, layer_index, projection)
    source, weight_metadata = _full_projection_source(
        weight_artifact,
        layer_index=layer_index,
        projection=projection,
    )
    source_digest = vq_attribution.matrix_digest(source).hex()
    reconstruction_digest = vq_attribution.matrix_digest(reconstructed).hex()
    if reconstructed.shape != source.shape:
        raise ValueError(f"ETPQ reconstruction shape mismatch for {projection}")
    if tuple(source.shape) != (int(spec["rows"]), int(spec["cols"])):
        raise ValueError(f"frozen source shape mismatch for {projection}")
    if int(source.size) != int(spec["weight_count"]):
        raise ValueError(f"frozen weight_count mismatch for {projection}")
    if source_digest != str(spec["source_sha256"]):
        raise ValueError(f"frozen source_sha256 mismatch for {projection}")
    if reconstruction_digest != str(spec["reconstruction_sha256"]):
        raise ValueError(
            f"frozen reconstruction_sha256 mismatch for {projection}"
        )
    if stream_metadata["source_sha256"] != source_digest:
        raise ValueError(f"ETPQ source digest mismatch for {projection}")
    if stream_metadata["reconstruction_sha256"] != reconstruction_digest:
        raise ValueError(f"ETPQ reconstruction digest mismatch for {projection}")
    if result_row.get("source_sha256") != source_digest:
        raise ValueError(f"candidate table source digest mismatch for {projection}")
    if result_row.get("reconstruction_sha256") != reconstruction_digest:
        raise ValueError(
            f"candidate table reconstruction digest mismatch for {projection}"
        )
    if result_row.get("stream_sha256") != actual_stream_sha256:
        raise ValueError(f"candidate table stream digest mismatch for {projection}")
    if int(result_row["total_bits"]) != int(stream_metadata["total_bits"]):
        raise ValueError(f"candidate table total_bits mismatch for {projection}")
    if int(result_row["total_bytes"]) != len(stream):
        raise ValueError(f"candidate table total_bytes mismatch for {projection}")
    if int(result_row["correction_count"]) != int(
        stream_metadata["correction_count"]
    ):
        raise ValueError(f"candidate correction count mismatch for {projection}")
    if not math.isclose(
        float(result_row["total_bpw"]),
        float(stream_metadata["total_bpw"]),
        rel_tol=0.0,
        abs_tol=1e-12,
    ):
        raise ValueError(f"candidate table total_bpw mismatch for {projection}")

    return LoadedCandidate(
        projection=projection,
        candidate_id=candidate_id,
        experiment_dir=experiment_dir,
        stream_path=stream_path,
        weight_artifact=weight_artifact,
        source=source,
        reconstructed=reconstructed,
        weight_metadata=weight_metadata,
        stream_metadata=stream_metadata,
        result_row=result_row,
    )


def ternarize_parameter_values(values: np.ndarray) -> tuple[np.ndarray, float]:
    array = np.asarray(values, dtype=np.float32)
    scale = float(np.mean(np.abs(array)))
    if scale <= 1e-12:
        return np.zeros_like(array, dtype=np.int8), scale
    ternary = np.rint(array / scale).clip(-1, 1).astype(np.int8)
    return ternary, scale


def parameter_values_for_ternary(
    ternary: np.ndarray,
    ternary_scale: float,
) -> np.ndarray:
    values = np.asarray(ternary, dtype=np.int8)
    nonzero_ratio = float(np.mean(values != 0))
    if nonzero_ratio <= 0.0:
        return np.zeros_like(values, dtype=np.float32)
    return values.astype(np.float32) * float(ternary_scale) / nonzero_ratio


def _load_config(path: Path) -> dict[str, object]:
    config = json.loads(path.read_text(encoding="utf-8"))
    if int(config.get("protocol_version", -1)) != 2:
        raise ValueError("unsupported full-projection evaluation protocol")
    if config.get("selection_policy") != "frozen_before_full_model_evaluation":
        raise ValueError("candidate selection is not preregistered")
    model = config.get("model")
    if not isinstance(model, dict):
        raise ValueError("frozen model identity is missing")
    if model.get("dtype") not in {"float32", "bfloat16", "float16"}:
        raise ValueError("invalid frozen model dtype")
    files = model.get("files")
    if not isinstance(files, list):
        raise ValueError("frozen checkpoint file list is missing")
    manifest_sha256 = _checkpoint_manifest_sha256(files)
    if manifest_sha256 != _require_sha256(
        model.get("manifest_sha256"), "checkpoint manifest sha256"
    ):
        raise ValueError("frozen checkpoint manifest digest mismatch")

    candidates = config.get("candidates")
    if not isinstance(candidates, dict) or not candidates:
        raise ValueError("frozen candidates are missing")
    required_candidate_fields = {
        "candidate_id",
        "requested_k",
        "lambda_ratio",
        "correction_count",
        "rows",
        "cols",
        "weight_count",
        "selection_status",
        "selection_kind",
        "selection_target",
        "candidate_results_sha256",
        "selected_results_sha256",
        "source_sha256",
        "reconstruction_sha256",
        "stream_sha256",
        "total_bits",
        "total_bytes",
        "total_bpw",
    }
    for projection, spec in candidates.items():
        if not isinstance(spec, dict):
            raise ValueError(f"invalid frozen candidate for {projection}")
        missing = required_candidate_fields - set(spec)
        if missing:
            raise ValueError(
                f"frozen candidate {projection} is missing {sorted(missing)}"
            )
        for key in (
            "candidate_results_sha256",
            "selected_results_sha256",
            "source_sha256",
            "reconstruction_sha256",
            "stream_sha256",
        ):
            _require_sha256(spec[key], f"{projection} {key}")
        if spec["selection_status"] != "SELECTED_ON_SELECTION_SPLIT":
            raise ValueError(f"{projection} is not frozen to a selected row")

    evaluation = config.get("evaluation")
    if not isinstance(evaluation, dict):
        raise ValueError("frozen evaluation identity is missing")
    if int(evaluation.get("eval_sequences", 0)) <= 0:
        raise ValueError("frozen eval_sequences must be positive")
    if int(evaluation.get("sequence_length", 0)) <= 1:
        raise ValueError("frozen sequence_length must exceed one")
    datasets = evaluation.get("datasets")
    if not isinstance(datasets, dict) or not datasets:
        raise ValueError("frozen datasets are missing")
    for name, dataset in datasets.items():
        if not isinstance(dataset, dict):
            raise ValueError(f"invalid frozen dataset {name}")
        _require_sha256(dataset.get("file_sha256"), f"{name} file_sha256")
        _require_sha256(
            dataset.get("sequence_sha256"), f"{name} sequence_sha256"
        )
    scenarios = evaluation.get("scenarios")
    if not isinstance(scenarios, list) or not scenarios:
        raise ValueError("frozen scenarios are missing")
    names: set[str] = set()
    for scenario in scenarios:
        if not isinstance(scenario, dict):
            raise ValueError("invalid frozen scenario")
        name = str(scenario.get("name", ""))
        projections = scenario.get("projections")
        if not name or name in names:
            raise ValueError(f"duplicate or empty frozen scenario {name!r}")
        names.add(name)
        if not isinstance(projections, list) or not projections:
            raise ValueError(f"empty projection set in frozen scenario {name}")
        if any(value not in candidates for value in projections):
            raise ValueError(f"unknown projection in frozen scenario {name}")
        float(scenario["max_relative_ppl_increase_pct"])
    return config


def _frozen_int_override(
    supplied: int | None, frozen: object, field: str
) -> int:
    value = int(frozen)
    if supplied is not None and int(supplied) != value:
        raise ValueError(
            f"{field} override {supplied} differs from frozen value {value}"
        )
    return value


def _frozen_text_override(
    supplied: str | None, frozen: object, field: str
) -> str:
    value = str(frozen)
    if supplied is not None and str(supplied) != value:
        raise ValueError(
            f"{field} override {supplied!r} differs from frozen value {value!r}"
        )
    return value


def _dataset_paths(
    values: Sequence[Sequence[str]], expected: Mapping[str, object]
) -> dict[str, Path]:
    result: dict[str, Path] = {}
    for name, path_text in values:
        if name in result:
            raise ValueError(f"duplicate dataset {name}")
        result[name] = Path(path_text).resolve()
    if set(result) != set(expected):
        raise ValueError("dataset names do not match the frozen evaluation")
    return result


def _require_ternary_match(
    observed: np.ndarray,
    expected: np.ndarray,
    *,
    context: str,
) -> None:
    if not np.array_equal(observed, expected):
        raise ValueError(f"{context} ternary matrix mismatch")


def _verify_model_source(
    observed: np.ndarray,
    expected: np.ndarray,
    *,
    observed_scale: float,
    expected_scale: float,
    projection: str,
) -> None:
    _require_ternary_match(
        observed,
        expected,
        context=f"loaded model source for {projection}",
    )
    if not math.isclose(
        observed_scale, expected_scale, rel_tol=5e-3, abs_tol=1e-8
    ):
        raise ValueError(f"loaded model ternary scale mismatch for {projection}")


@contextmanager
def _restoring_module_weights(
    modules: Mapping[str, object], projections: Sequence[str]
) -> Iterator[None]:
    originals = {
        projection: modules[projection].weight.detach().clone()
        for projection in projections
    }
    try:
        yield
    finally:
        for projection, original in originals.items():
            modules[projection].weight.data.copy_(original)


def _experiment_paths(
    values: Sequence[Sequence[str]], repo_root: Path
) -> dict[str, Path]:
    result: dict[str, Path] = {}
    for projection, path_text in values:
        if projection in result:
            raise ValueError(f"duplicate experiment directory for {projection}")
        result[projection] = _resolve(Path(path_text), repo_root).resolve()
    return result


def _sequence_digest(sequences: Sequence[np.ndarray]) -> str:
    digest = hashlib.sha256()
    for sequence in sequences:
        array = np.ascontiguousarray(sequence)
        digest.update(array.tobytes())
    return digest.hexdigest()


def _verify_dataset_file(
    name: str, path: Path, spec: Mapping[str, object]
) -> str:
    digest = _sha256_file(path)
    if digest != str(spec["file_sha256"]):
        raise ValueError(f"frozen dataset file SHA-256 mismatch for {name}")
    expected_basename = spec.get("path_basename")
    if expected_basename is not None and path.name != str(expected_basename):
        raise ValueError(f"frozen dataset basename mismatch for {name}")
    return digest


def _verify_dataset_sequences(
    name: str,
    sequences: Sequence[np.ndarray],
    spec: Mapping[str, object],
) -> str:
    digest = _sequence_digest(sequences)
    if digest != str(spec["sequence_sha256"]):
        raise ValueError(f"frozen sequence SHA-256 mismatch for {name}")
    return digest


def _write_report(
    output_path: Path,
    rows: Sequence[Mapping[str, object]],
    *,
    technical_gate_pass: bool,
) -> None:
    lines = [
        "# Full-Projection Entropy-Task-PQ PPL Report",
        "",
        "## Scope",
        "",
        "This is a preregistered layer-0 Q/K/V substitution test. Candidate "
        "hyperparameters were frozen before PPL evaluation. It is not a full-model "
        "quantization result and makes no throughput or PPA claim.",
        "",
        "## Results",
        "",
        "| Scenario | Dataset | Complete bpw | Perplexity | Relative increase | Gate |",
        "|---|---|---:|---:|---:|---|",
    ]
    for row in rows:
        complete_bpw = row.get("complete_bpw", "")
        bpw_text = "n/a" if complete_bpw == "" else f"{float(complete_bpw):.6f}"
        lines.append(
            f"| {row['scenario']} | {row['dataset']} | {bpw_text} | "
            f"{float(row['perplexity']):.6f} | "
            f"{float(row['relative_ppl_increase_pct']):.4f}% | "
            f"{row['quality_gate_status']} |"
        )
    quality_rows = [row for row in rows if row["scenario"] != "baseline"]
    quality_pass = bool(quality_rows) and all(
        row["quality_gate_status"] == "PASS" for row in quality_rows
    )
    lines.extend(
        [
            "",
            "## Decision",
            "",
            f"- Technical integrity gate: {'PASS' if technical_gate_pass else 'FAIL'}",
            f"- Frozen quality gate: {'PASS' if quality_pass else 'FAIL'}",
            "- A failed quality gate is a Negative transfer result; it does not "
            "authorize retuning on these evaluation sequences.",
        ]
    )
    output_path.with_suffix(".md").write_text(
        "\n".join(lines) + "\n", encoding="utf-8"
    )


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--repo-root", type=Path, default=Path(__file__).resolve().parents[1]
    )
    parser.add_argument("--model-dir", type=Path, required=True)
    parser.add_argument("--weight-dir", type=Path, required=True)
    parser.add_argument("--protocol-config", type=Path, required=True)
    parser.add_argument(
        "--experiment-dir",
        nargs=2,
        action="append",
        metavar=("PROJECTION", "PATH"),
        required=True,
    )
    parser.add_argument(
        "--dataset",
        nargs=2,
        action="append",
        metavar=("NAME", "ARROW_PATH"),
        required=True,
    )
    parser.add_argument("--eval-sequences", type=int, default=None)
    parser.add_argument("--sequence-length", type=int, default=None)
    parser.add_argument("--device", default="cuda:1")
    parser.add_argument(
        "--model-dtype",
        choices=("float32", "bfloat16", "float16"),
        default=None,
        help="Optional assertion; must equal the dtype frozen in the protocol.",
    )
    parser.add_argument(
        "--output",
        type=Path,
        default=Path("results/entropy_task_pq_full_projection_ppl.csv"),
    )
    return parser


def run(args: argparse.Namespace) -> Path:
    if args.eval_sequences is not None and args.eval_sequences <= 0:
        raise ValueError("eval-sequences must be positive")
    if args.sequence_length is not None and args.sequence_length <= 1:
        raise ValueError("sequence-length must exceed one")

    import torch
    from datasets import Dataset
    from transformers import PreTrainedTokenizerFast

    repo_root = args.repo_root.resolve()
    model_dir = args.model_dir.resolve()
    weight_dir = _resolve(args.weight_dir, repo_root).resolve()
    config_path = _resolve(args.protocol_config, repo_root).resolve()
    config = _load_config(config_path)
    eval_config = config["evaluation"]
    eval_sequences = _frozen_int_override(
        args.eval_sequences, eval_config["eval_sequences"], "eval_sequences"
    )
    sequence_length = _frozen_int_override(
        args.sequence_length, eval_config["sequence_length"], "sequence_length"
    )
    model_spec = config["model"]
    model_dtype = _frozen_text_override(
        args.model_dtype, model_spec["dtype"], "model_dtype"
    )
    checkpoint_manifest_sha256 = verify_checkpoint_manifest(
        model_dir, model_spec
    )
    experiment_dirs = _experiment_paths(args.experiment_dir, repo_root)
    layer_index = int(config["layer_index"])
    candidate_specs = config["candidates"]
    if set(experiment_dirs) != set(candidate_specs):
        raise ValueError("experiment projections do not match frozen candidates")

    candidates = {
        projection: load_candidate(
            repo_root=repo_root,
            weight_dir=weight_dir,
            experiment_dir=experiment_dirs[projection],
            layer_index=layer_index,
            projection=projection,
            spec=spec,
        )
        for projection, spec in candidate_specs.items()
    }

    sys.path.insert(0, str(model_dir))
    from modeling_bitnet import BitnetForCausalLM

    tokenizer = PreTrainedTokenizerFast(
        tokenizer_file=str(model_dir / "tokenizer.json"),
        bos_token="<s>",
        eos_token="</s>",
        unk_token="<unk>",
    )
    frozen_datasets = eval_config["datasets"]
    dataset_paths = _dataset_paths(args.dataset, frozen_datasets)
    datasets: dict[str, dict[str, object]] = {}
    for name, frozen_dataset in frozen_datasets.items():
        arrow_path = dataset_paths[name]
        file_sha256 = _verify_dataset_file(name, arrow_path, frozen_dataset)
        dataset = Dataset.from_file(str(arrow_path))
        sequences = list(
            evaluate_vq_ppl.token_sequences(
                dataset, tokenizer, sequence_length, eval_sequences
            )
        )
        sequence_sha256 = _verify_dataset_sequences(
            name, sequences, frozen_dataset
        )
        datasets[name] = {
            "path": arrow_path,
            "file_sha256": file_sha256,
            "sequences": sequences,
            "sequence_sha256": sequence_sha256,
        }

    dtype = {
        "float32": torch.float32,
        "bfloat16": torch.bfloat16,
        "float16": torch.float16,
    }[model_dtype]
    model = BitnetForCausalLM.from_pretrained(
        str(model_dir),
        device_map={"": args.device},
        low_cpu_mem_usage=True,
        torch_dtype=dtype,
        local_files_only=True,
    )
    model.eval()

    modules = {
        projection: evaluate_vq_ppl.module_for(model, layer_index, projection)
        for projection in candidates
    }
    source_verification: dict[str, dict[str, object]] = {}
    for projection, candidate in candidates.items():
        module = modules[projection]
        if tuple(module.weight.shape) != tuple(candidate.source.shape):
            raise ValueError(f"model module shape mismatch for {projection}")
        observed, observed_scale = ternarize_parameter_values(
            module.weight.detach().float().cpu().numpy()
        )
        expected_scale = float(candidate.weight_metadata["ternary_scale"])
        _verify_model_source(
            observed,
            candidate.source,
            observed_scale=observed_scale,
            expected_scale=expected_scale,
            projection=projection,
        )
        source_verification[projection] = {
            "source_sha256": vq_attribution.matrix_digest(candidate.source).hex(),
            "observed_scale": observed_scale,
            "artifact_scale": expected_scale,
            "verified": True,
        }

    rows: list[dict[str, object]] = []
    baseline_ppl: dict[str, float] = {}
    for dataset_name, payload in datasets.items():
        ppl, elapsed, token_count = evaluate_vq_ppl.evaluate_dataset(
            model, payload["sequences"], args.device
        )
        baseline_ppl[dataset_name] = ppl
        rows.append(
            {
                "scenario": "baseline",
                "dataset": dataset_name,
                "projections": "",
                "candidate_ids": "",
                "complete_bits": "",
                "complete_bpw": "",
                "perplexity": ppl,
                "baseline_perplexity": ppl,
                "relative_ppl_increase_pct": 0.0,
                "absolute_ppl_increase": 0.0,
                "quality_gate_max_relative_increase_pct": 0.0,
                "quality_gate_status": "PASS" if math.isfinite(ppl) else "FAIL",
                "eval_sequences": eval_sequences,
                "sequence_length": sequence_length,
                "token_count": token_count,
                "elapsed_seconds": elapsed,
            }
        )

    for scenario in eval_config["scenarios"]:
        scenario_name = str(scenario["name"])
        projections = tuple(str(value) for value in scenario["projections"])
        threshold = float(scenario["max_relative_ppl_increase_pct"])
        if not projections or any(value not in candidates for value in projections):
            raise ValueError(f"invalid projection set in scenario {scenario_name}")
        with _restoring_module_weights(modules, projections):
            for projection in projections:
                candidate = candidates[projection]
                module = modules[projection]
                parameter_values = parameter_values_for_ternary(
                    candidate.reconstructed,
                    float(candidate.weight_metadata["ternary_scale"]),
                )
                module.weight.data.copy_(
                    torch.from_numpy(parameter_values).to(
                        device=module.weight.device, dtype=module.weight.dtype
                    )
                )
                observed, _ = ternarize_parameter_values(
                    module.weight.detach().float().cpu().numpy()
                )
                _require_ternary_match(
                    observed,
                    candidate.reconstructed,
                    context=f"patched model for {projection}",
                )

            complete_bits = sum(
                int(candidates[value].stream_metadata["total_bits"])
                for value in projections
            )
            weight_count = sum(candidates[value].source.size for value in projections)
            complete_bpw = complete_bits / weight_count
            for dataset_name, payload in datasets.items():
                ppl, elapsed, token_count = evaluate_vq_ppl.evaluate_dataset(
                    model, payload["sequences"], args.device
                )
                baseline = baseline_ppl[dataset_name]
                relative = 100.0 * (ppl / baseline - 1.0)
                gate_pass = math.isfinite(ppl) and relative <= threshold
                rows.append(
                    {
                        "scenario": scenario_name,
                        "dataset": dataset_name,
                        "projections": "|".join(projections),
                        "candidate_ids": "|".join(
                            candidates[value].candidate_id for value in projections
                        ),
                        "complete_bits": complete_bits,
                        "complete_bpw": complete_bpw,
                        "perplexity": ppl,
                        "baseline_perplexity": baseline,
                        "relative_ppl_increase_pct": relative,
                        "absolute_ppl_increase": ppl - baseline,
                        "quality_gate_max_relative_increase_pct": threshold,
                        "quality_gate_status": "PASS" if gate_pass else "FAIL",
                        "eval_sequences": eval_sequences,
                        "sequence_length": sequence_length,
                        "token_count": token_count,
                        "elapsed_seconds": elapsed,
                    }
                )
    output_path = _resolve(args.output, repo_root).resolve()
    evaluate_vq_ppl.write_csv(output_path, rows)
    quality_rows = [row for row in rows if row["scenario"] != "baseline"]
    quality_gate_pass = bool(quality_rows) and all(
        row["quality_gate_status"] == "PASS" for row in quality_rows
    )
    metadata = {
        "protocol_config": vq_experiment.repo_relative(config_path, repo_root),
        "protocol_config_sha256": _sha256_file(config_path),
        "selection_policy": config["selection_policy"],
        "layer_index": layer_index,
        "model_checkpoint": f"external://models/{model_dir.name}",
        "model_dtype": model_dtype,
        "checkpoint_manifest_sha256": checkpoint_manifest_sha256,
        "checkpoint_files": model_spec["files"],
        "device": args.device,
        "python": sys.executable,
        "torch_version": torch.__version__,
        "cuda_version": torch.version.cuda,
        "eval_sequences": eval_sequences,
        "sequence_length": sequence_length,
        "datasets": {
            name: {
                "path": f"external://datasets/{payload['path'].name}",
                "file_sha256": payload["file_sha256"],
                "sequence_sha256": payload["sequence_sha256"],
            }
            for name, payload in datasets.items()
        },
        "candidates": {
            projection: {
                "candidate_id": candidate.candidate_id,
                "source_sha256": candidate.stream_metadata["source_sha256"],
                "reconstruction_sha256": candidate.stream_metadata[
                    "reconstruction_sha256"
                ],
                "stream_sha256": _sha256_file(candidate.stream_path),
                "total_bits": candidate.stream_metadata["total_bits"],
                "total_bytes": candidate.stream_metadata["total_bytes"],
                "total_bpw": candidate.stream_metadata["total_bpw"],
                "correction_count": candidate.stream_metadata["correction_count"],
                "candidate_results_sha256": candidate_specs[projection][
                    "candidate_results_sha256"
                ],
                "selected_results_sha256": candidate_specs[projection][
                    "selected_results_sha256"
                ],
            }
            for projection, candidate in candidates.items()
        },
        "scenarios": eval_config["scenarios"],
        "source_verification": source_verification,
        "technical_integrity_gate": "PASS",
        "quality_gate": "PASS" if quality_gate_pass else "FAIL",
        "claim_limit": (
            "preregistered layer-0 Q/K/V full-projection substitution PPL only; "
            "not a full-model quantization, downstream, throughput, or PPA claim"
        ),
    }
    output_path.with_suffix(".metadata.json").write_text(
        json.dumps(metadata, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    _write_report(output_path, rows, technical_gate_pass=True)
    print(f"ETPQ_PPL_ROWS={len(rows)}", flush=True)
    print(f"ETPQ_PPL_QUALITY_GATE={metadata['quality_gate']}", flush=True)
    return output_path


def main(argv: Sequence[str] | None = None) -> int:
    args = build_parser().parse_args(argv)
    run(args)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
