#!/usr/bin/env python3
"""Evaluate baseline and single-projection VQ substitutions on cached LM datasets."""

from __future__ import annotations

import argparse
import csv
import json
import math
import sys
import time
from pathlib import Path
from typing import Iterable, Mapping

import numpy as np

if __package__:
    from . import vq_core
    from . import vq_experiment
else:
    import vq_core
    import vq_experiment


def write_csv(path: Path, rows: list[Mapping[str, object]]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    fields: list[str] = []
    seen = set()
    for row in rows:
        for key in row:
            if key not in seen:
                seen.add(key)
                fields.append(key)
    temp = path.with_suffix(path.suffix + ".tmp")
    with temp.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=fields)
        writer.writeheader()
        writer.writerows(rows)
    temp.replace(path)


def token_sequences(
    dataset: object,
    tokenizer: object,
    sequence_length: int,
    sequence_count: int,
) -> Iterable[np.ndarray]:
    buffer: list[int] = []
    emitted = 0
    eos_id = tokenizer.eos_token_id
    for record in dataset:
        text = str(record.get("text", ""))
        if not text.strip():
            continue
        ids = tokenizer.encode(text, add_special_tokens=False)
        if eos_id is not None:
            ids.append(int(eos_id))
        buffer.extend(int(value) for value in ids)
        while len(buffer) >= sequence_length:
            yield np.asarray(buffer[:sequence_length], dtype=np.int64)
            del buffer[:sequence_length]
            emitted += 1
            if emitted >= sequence_count:
                return
    if emitted < sequence_count:
        raise RuntimeError(
            f"dataset yielded only {emitted}/{sequence_count} complete sequences"
        )


def module_for(model: object, layer_index: int, projection: str) -> object:
    layer = model.model.layers[layer_index]
    if projection in {"q_proj", "k_proj", "v_proj", "o_proj"}:
        return getattr(layer.self_attn, projection)
    if projection in {"up_proj", "down_proj"}:
        return getattr(layer.mlp, projection)
    raise ValueError(f"unsupported projection {projection}")


def reconstruct_matrix(
    artifact_path: Path,
    repo_root: Path,
) -> tuple[np.ndarray, dict[str, object], dict[str, float]]:
    codebook, indices, block_error, metadata = vq_experiment.load_vq_artifact(
        artifact_path
    )
    active_ks = vq_experiment.load_active_ks(artifact_path, metadata)
    weight_path = vq_experiment.resolve_repo_path(
        str(metadata["weight_artifact"]), repo_root
    )
    matrix, _, weight_metadata = vq_experiment.load_weight_artifact(weight_path)
    if weight_metadata["row_selection"] != "full_tensor":
        raise ValueError(
            f"PPL substitution requires full_tensor weights, got "
            f"{weight_metadata['row_selection']}"
        )
    blocks, layout = vq_core.blockify_rows(matrix, int(metadata["vector_dim"]))
    if metadata["vq_type"] == "product_mse":
        reconstructed_blocks = vq_core.reconstruct_product_blocks(
            codebook, indices, active_ks, blocks.shape
        )
        rates = vq_core.product_rate_accounting(
            indices, codebook, active_ks, layout
        )
    else:
        reconstructed_blocks = vq_core.reconstruct_blocks(
            codebook, indices, blocks.shape
        )
        rates = vq_core.rate_accounting(indices, codebook, layout)
    reconstructed = vq_core.unblockify_rows(reconstructed_blocks, layout)
    return reconstructed, metadata, rates


def evaluate_dataset(
    model: object,
    sequences: list[np.ndarray],
    device: str,
) -> tuple[float, float, int]:
    import torch

    total_loss = 0.0
    total_tokens = 0
    started = time.time()
    loss_function = torch.nn.CrossEntropyLoss(reduction="sum")
    with torch.inference_mode():
        for index, values in enumerate(sequences):
            input_ids = torch.from_numpy(values).view(1, -1).to(device)
            logits = model(input_ids, use_cache=False).logits
            shift_logits = logits[:, :-1, :].contiguous()
            shift_labels = input_ids[:, 1:].contiguous()
            loss = loss_function(
                shift_logits.view(-1, shift_logits.shape[-1]),
                shift_labels.view(-1),
            )
            total_loss += float(loss.item())
            total_tokens += int(shift_labels.numel())
            print(
                f"PPL_PROGRESS={index + 1}/{len(sequences)} "
                f"nll={total_loss / max(1, total_tokens):.6f}",
                flush=True,
            )
    mean_nll = total_loss / max(1, total_tokens)
    ppl = float(math.exp(mean_nll)) if mean_nll < 700.0 else math.inf
    return ppl, time.time() - started, total_tokens


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser()
    parser.add_argument("--repo-root", type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument("--model-dir", type=Path, required=True)
    parser.add_argument("--artifacts", nargs="*", type=Path, default=[])
    parser.add_argument(
        "--dataset",
        nargs=2,
        action="append",
        metavar=("NAME", "ARROW_PATH"),
        required=True,
    )
    parser.add_argument("--eval-sequences", type=int, default=8)
    parser.add_argument("--sequence-length", type=int, default=2048)
    parser.add_argument("--device", default="cuda:0")
    parser.add_argument(
        "--output", type=Path, default=Path("results/vq_end_to_end_ppl.csv")
    )
    return parser


def main() -> int:
    args = build_parser().parse_args()
    if args.eval_sequences <= 0 or args.sequence_length <= 1:
        raise SystemExit("invalid PPL sequence count or length")
    import torch
    from datasets import Dataset
    from transformers import PreTrainedTokenizerFast

    repo_root = args.repo_root.resolve()
    model_dir = args.model_dir.resolve()
    sys.path.insert(0, str(model_dir))
    from modeling_bitnet import BitnetForCausalLM

    tokenizer = PreTrainedTokenizerFast(
        tokenizer_file=str(model_dir / "tokenizer.json"),
        bos_token="<s>",
        eos_token="</s>",
        unk_token="<unk>",
    )
    datasets = {}
    for name, arrow_text in args.dataset:
        arrow_path = Path(arrow_text).resolve()
        dataset = Dataset.from_file(str(arrow_path))
        datasets[name] = {
            "path": arrow_path,
            "sequences": list(
                token_sequences(
                    dataset,
                    tokenizer,
                    args.sequence_length,
                    args.eval_sequences,
                )
            ),
        }

    model = BitnetForCausalLM.from_pretrained(
        str(model_dir),
        device_map={"": args.device},
        low_cpu_mem_usage=True,
        torch_dtype=torch.float16,
        local_files_only=True,
    )
    model.eval()
    rows = []
    baseline_ppl = {}
    for dataset_name, payload in datasets.items():
        ppl, elapsed, token_count = evaluate_dataset(
            model, payload["sequences"], args.device
        )
        baseline_ppl[dataset_name] = ppl
        rows.append(
            {
                "scenario": "baseline_original_bitnet",
                "dataset": dataset_name,
                "model_checkpoint": f"external://models/{model_dir.name}",
                "layer_index": "",
                "projection": "",
                "vq_type": "none",
                "vector_dim": "",
                "requested_k": "",
                "practical_bpw": vq_core.LOG2_TRIT,
                "tensor_sha256_16": "",
                "codebook_sha256_16": "",
                "eval_sequences": args.eval_sequences,
                "sequence_length": args.sequence_length,
                "token_count": token_count,
                "perplexity": ppl,
                "relative_ppl_increase_pct": 0.0,
                "elapsed_seconds": elapsed,
                "status": "PASS",
            }
        )

    for artifact_arg in args.artifacts:
        artifact_path = (
            artifact_arg if artifact_arg.is_absolute() else repo_root / artifact_arg
        )
        reconstructed, metadata, rates = reconstruct_matrix(
            artifact_path, repo_root
        )
        layer_index = int(metadata["layer_index"])
        projection = str(metadata["projection"])
        module = module_for(model, layer_index, projection)
        if tuple(module.weight.shape) != tuple(reconstructed.shape):
            raise ValueError(
                f"module weight shape {tuple(module.weight.shape)} != "
                f"VQ matrix {reconstructed.shape}"
            )
        original_weight = module.weight.detach().clone()
        alpha = float(metadata["ternary_scale"])
        nonzero_ratio = float(np.mean(reconstructed != 0))
        if nonzero_ratio <= 0.0:
            parameter_values = np.zeros_like(reconstructed, dtype=np.float32)
        else:
            parameter_values = (
                reconstructed.astype(np.float32) * alpha / nonzero_ratio
            )
        module.weight.data.copy_(
            torch.from_numpy(parameter_values).to(
                device=module.weight.device, dtype=module.weight.dtype
            )
        )
        try:
            for dataset_name, payload in datasets.items():
                ppl, elapsed, token_count = evaluate_dataset(
                    model, payload["sequences"], args.device
                )
                baseline = baseline_ppl[dataset_name]
                rows.append(
                    {
                        "scenario": "single_layer_projection_vq",
                        "dataset": dataset_name,
                        "model_checkpoint": metadata["model_checkpoint"],
                        "layer_index": layer_index,
                        "projection": projection,
                        "vq_type": metadata["vq_type"],
                        "vector_dim": metadata["vector_dim"],
                        "requested_k": metadata["requested_k"],
                        "practical_bpw": rates["practical_bpw"],
                        "tensor_sha256_16": metadata["tensor_sha256_16"],
                        "codebook_sha256_16": metadata["codebook_sha256_16"],
                        "eval_sequences": args.eval_sequences,
                        "sequence_length": args.sequence_length,
                        "token_count": token_count,
                        "perplexity": ppl,
                        "relative_ppl_increase_pct": (
                            100.0 * (ppl / baseline - 1.0)
                        ),
                        "elapsed_seconds": elapsed,
                        "status": "PASS" if math.isfinite(ppl) else "FAIL",
                    }
                )
        finally:
            module.weight.data.copy_(original_weight)

    output_path = args.output if args.output.is_absolute() else repo_root / args.output
    write_csv(output_path, rows)
    output_path.with_suffix(".metadata.json").write_text(
        json.dumps(
            {
                "python": sys.executable,
                "torch_version": torch.__version__,
                "cuda_version": torch.version.cuda,
                "device": args.device,
                "model_checkpoint": f"external://models/{model_dir.name}",
                "datasets": {
                    name: f"external://datasets/{payload['path'].name}"
                    for name, payload in datasets.items()
                },
                "eval_sequences": args.eval_sequences,
                "sequence_length": args.sequence_length,
            },
            indent=2,
        ),
        encoding="utf-8",
    )
    print(f"PPL_ROWS={len(rows)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
