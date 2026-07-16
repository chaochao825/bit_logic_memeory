#!/usr/bin/env python3
"""Evaluate full-tensor hierarchical VQ substitutions on cached LM datasets."""

from __future__ import annotations

import argparse
import json
import math
import sys
from pathlib import Path

import numpy as np

if __package__:
    from . import evaluate_vq_ppl
    from . import hierarchical_vq
    from . import hierarchical_vq_experiment
    from . import vq_core
    from . import vq_experiment
else:
    import evaluate_vq_ppl
    import hierarchical_vq
    import hierarchical_vq_experiment
    import vq_core
    import vq_experiment


def reconstruct_matrix(
    artifact_path: Path,
    repo_root: Path,
) -> tuple[np.ndarray, dict[str, object], dict[str, float]]:
    _, metadata = hierarchical_vq_experiment.load_hybrid_artifact(artifact_path)
    weight_path = vq_experiment.resolve_repo_path(
        str(metadata["weight_artifact"]), repo_root
    )
    matrix, row_indices, weight_metadata = vq_experiment.load_weight_artifact(
        weight_path
    )
    if weight_metadata["row_selection"] != "full_tensor":
        raise ValueError(
            "PPL substitution requires full_tensor weights, got "
            f"{weight_metadata['row_selection']}"
        )
    expected_rows = np.arange(matrix.shape[0], dtype=np.int32)
    if not np.array_equal(row_indices, expected_rows):
        raise ValueError("full_tensor weight artifact has noncanonical row indices")
    if (
        str(weight_metadata["tensor_sha256_16"])
        != str(metadata["tensor_sha256_16"])
    ):
        raise ValueError("weight/hierarchical artifact tensor hash mismatch")

    blocks, layout = vq_core.blockify_rows(
        matrix, int(metadata["vector_dim"])
    )
    plan, metadata = hierarchical_vq_experiment.load_hybrid_artifact(
        artifact_path,
        original_blocks=blocks,
    )
    reconstructed_blocks = hierarchical_vq.reconstruct_hybrid_blocks(
        blocks, plan
    )
    reconstructed = vq_core.unblockify_rows(reconstructed_blocks, layout)
    rates = hierarchical_vq.hybrid_rate_accounting(plan, layout)
    return reconstructed, metadata, rates


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--repo-root",
        type=Path,
        default=Path(__file__).resolve().parents[1],
    )
    parser.add_argument("--model-dir", type=Path, required=True)
    parser.add_argument("--artifacts", nargs="+", type=Path, required=True)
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
        "--output",
        type=Path,
        default=Path("results/hierarchical_vq_ppl.csv"),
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
                evaluate_vq_ppl.token_sequences(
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
        ppl, elapsed, token_count = evaluate_vq_ppl.evaluate_dataset(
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
                "artifact_id": "",
                "task_signal_type": "none",
                "vector_dim": "",
                "global_k": "",
                "local_k": "",
                "cluster_count": "",
                "head_limit": "",
                "max_hamming_fraction": "",
                "description_bpw": vq_core.LOG2_TRIT,
                "hardwired_fraction": 0.0,
                "fallback_fraction": 1.0,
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
            artifact_arg
            if artifact_arg.is_absolute()
            else repo_root / artifact_arg
        )
        reconstructed, metadata, rates = reconstruct_matrix(
            artifact_path, repo_root
        )
        layer_index = int(metadata["layer_index"])
        projection = str(metadata["projection"])
        module = evaluate_vq_ppl.module_for(model, layer_index, projection)
        if tuple(module.weight.shape) != tuple(reconstructed.shape):
            raise ValueError(
                f"module weight shape {tuple(module.weight.shape)} != "
                f"hierarchical matrix {reconstructed.shape}"
            )
        original_weight = module.weight.detach().clone()
        alpha = float(metadata["ternary_scale"])
        nonzero_ratio = float(np.mean(reconstructed != 0))
        parameter_values = (
            np.zeros_like(reconstructed, dtype=np.float32)
            if nonzero_ratio <= 0.0
            else reconstructed.astype(np.float32) * alpha / nonzero_ratio
        )
        module.weight.data.copy_(
            torch.from_numpy(parameter_values).to(
                device=module.weight.device,
                dtype=module.weight.dtype,
            )
        )
        try:
            for dataset_name, payload in datasets.items():
                ppl, elapsed, token_count = evaluate_vq_ppl.evaluate_dataset(
                    model, payload["sequences"], args.device
                )
                baseline = baseline_ppl[dataset_name]
                rows.append(
                    {
                        "scenario": "single_projection_hierarchical_vq",
                        "dataset": dataset_name,
                        "model_checkpoint": metadata["model_checkpoint"],
                        "layer_index": layer_index,
                        "projection": projection,
                        "artifact_id": (
                            hierarchical_vq_experiment.artifact_id(metadata)
                        ),
                        "task_signal_type": metadata["task_signal_type"],
                        "vector_dim": metadata["vector_dim"],
                        "global_k": metadata["global_k"],
                        "local_k": metadata["local_k"],
                        "cluster_count": metadata["cluster_count"],
                        "head_limit": metadata["head_limit"],
                        "max_hamming_fraction": metadata[
                            "max_hamming_fraction"
                        ],
                        "description_bpw": rates["description_bpw"],
                        "hardwired_fraction": rates["hardwired_fraction"],
                        "fallback_fraction": rates["fallback_fraction"],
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

    output_path = (
        args.output if args.output.is_absolute() else repo_root / args.output
    )
    evaluate_vq_ppl.write_csv(output_path, rows)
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
                "scope": "single full-tensor projection substitution",
            },
            indent=2,
        ),
        encoding="utf-8",
    )
    print(f"HIERARCHICAL_PPL_ROWS={len(rows)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
