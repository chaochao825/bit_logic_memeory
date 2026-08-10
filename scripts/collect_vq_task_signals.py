#!/usr/bin/env python3
"""Collect projection inputs and LM-loss gradient row importance."""

from __future__ import annotations

import argparse
import importlib.util
import json
import sys
import time
from pathlib import Path
from typing import Dict, Iterable, Sequence

import numpy as np

if __package__:
    from . import vq_experiment
else:
    import vq_experiment


PROJECTIONS = ("q_proj", "k_proj", "v_proj", "o_proj", "up_proj", "down_proj")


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
        token_ids = tokenizer.encode(text, add_special_tokens=False)
        if eos_id is not None:
            token_ids.append(int(eos_id))
        buffer.extend(int(value) for value in token_ids)
        while len(buffer) >= sequence_length:
            yield np.asarray(buffer[:sequence_length], dtype=np.int64)
            del buffer[:sequence_length]
            emitted += 1
            if emitted >= sequence_count:
                return
    if emitted < sequence_count:
        raise RuntimeError(
            f"cached dataset produced only {emitted} complete token sequences"
        )


def module_for(model: object, layer_index: int, projection: str) -> object:
    layer = model.model.layers[layer_index]
    if projection in {"q_proj", "k_proj", "v_proj", "o_proj"}:
        return getattr(layer.self_attn, projection)
    if projection in {"up_proj", "down_proj"}:
        return getattr(layer.mlp, projection)
    raise ValueError(f"unsupported projection {projection}")


def normalize_row_importance(mean_square: np.ndarray) -> np.ndarray:
    values = np.asarray(mean_square, dtype=np.float64)
    if values.ndim != 1 or values.size == 0:
        raise ValueError("gradient mean square must be a non-empty vector")
    values = np.maximum(values, 0.0)
    mean = float(values.mean())
    if mean <= 0.0:
        return np.ones_like(values)
    return np.maximum(values / mean, 1e-8)


def _balanced_counts(total: int, buckets: int, capacity: int) -> list[int]:
    if buckets <= 0 or total <= 0:
        raise ValueError("total and buckets must be positive")
    quotient, remainder = divmod(total, buckets)
    counts = [quotient + (index < remainder) for index in range(buckets)]
    if min(counts) <= 0 or max(counts) > capacity:
        raise ValueError("sample budget cannot be distributed across sequences")
    return counts


def split_sample_schedule(
    *,
    total_samples: int,
    importance_samples: int,
    sequence_count: int,
    sequence_capacity: int,
) -> tuple[list[int], int]:
    """Allocate disjoint calibration and evaluation sequences.

    The first returned sequence group contains exactly ``importance_samples``
    activations. The remaining sequences contain the evaluation activations, so
    no causal context is shared across the two groups.
    """
    if not 0 < importance_samples < total_samples:
        raise ValueError("importance_samples must be in (0, total_samples)")
    if sequence_count < 2 or sequence_capacity <= 0:
        raise ValueError("at least two non-empty sequences are required")
    target = sequence_count * importance_samples / total_samples
    feasible: list[int] = []
    for calibration_sequences in range(1, sequence_count):
        evaluation_sequences = sequence_count - calibration_sequences
        if (
            importance_samples <= calibration_sequences * sequence_capacity
            and total_samples - importance_samples
            <= evaluation_sequences * sequence_capacity
        ):
            feasible.append(calibration_sequences)
    if not feasible:
        raise ValueError("sample budgets exceed the available sequence capacity")
    calibration_sequences = min(
        feasible, key=lambda count: (abs(count - target), count)
    )
    schedule = _balanced_counts(
        importance_samples, calibration_sequences, sequence_capacity
    )
    schedule.extend(
        _balanced_counts(
            total_samples - importance_samples,
            sequence_count - calibration_sequences,
            sequence_capacity,
        )
    )
    return schedule, calibration_sequences


def split_sample_schedule_three_way(
    *,
    total_samples: int,
    importance_samples: int,
    selection_samples: int,
    sequence_count: int,
    sequence_capacity: int,
) -> tuple[list[int], int, int]:
    """Allocate calibration, selection, and test samples to disjoint sequences."""

    heldout_samples = total_samples - importance_samples - selection_samples
    budgets = (importance_samples, selection_samples, heldout_samples)
    if min(budgets) <= 0:
        raise ValueError("all three sample budgets must be positive")
    if sequence_count < 3 or sequence_capacity <= 0:
        raise ValueError("at least three non-empty sequences are required")
    targets = tuple(sequence_count * budget / total_samples for budget in budgets)
    feasible: list[tuple[int, int, int]] = []
    for calibration_sequences in range(1, sequence_count - 1):
        for selection_sequences in range(1, sequence_count - calibration_sequences):
            heldout_sequences = (
                sequence_count - calibration_sequences - selection_sequences
            )
            counts = (
                calibration_sequences,
                selection_sequences,
                heldout_sequences,
            )
            if all(
                budget <= count * sequence_capacity
                for budget, count in zip(budgets, counts)
            ):
                feasible.append(counts)
    if not feasible:
        raise ValueError("sample budgets exceed the available sequence capacity")
    sequence_groups = min(
        feasible,
        key=lambda counts: (
            sum(abs(count - target) for count, target in zip(counts, targets)),
            counts,
        ),
    )
    schedule: list[int] = []
    for budget, count in zip(budgets, sequence_groups):
        schedule.extend(_balanced_counts(budget, count, sequence_capacity))
    return schedule, sequence_groups[0], sequence_groups[1]


def selected_token_loss(
    loss_function: object,
    shift_logits: object,
    shift_labels: object,
    positions: Sequence[int],
) -> object:
    selected_logits = shift_logits[:, list(positions), :].contiguous()
    selected_labels = shift_labels[:, list(positions)].contiguous()
    return loss_function(
        selected_logits.view(-1, selected_logits.shape[-1]),
        selected_labels.view(-1),
    )


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser()
    parser.add_argument("--model-dir", type=Path, required=True)
    parser.add_argument("--c4-arrow", type=Path, required=True)
    parser.add_argument("--layer-indices", nargs="+", type=int, default=[0, 10, 20, 25])
    parser.add_argument("--projections", nargs="+", choices=PROJECTIONS, default=list(PROJECTIONS))
    parser.add_argument("--calibration-sequences", type=int, default=8)
    parser.add_argument("--sequence-length", type=int, default=256)
    parser.add_argument("--max-activation-samples", type=int, default=1024)
    parser.add_argument(
        "--importance-activation-samples",
        type=int,
        default=256,
        help=(
            "Number of leading activation samples and disjoint source "
            "sequences used to estimate LM-loss gradient/Fisher importance."
        ),
    )
    parser.add_argument(
        "--selection-activation-samples",
        type=int,
        default=None,
        help=(
            "Samples assigned to sequence-disjoint route selection. The default "
            "splits the non-calibration samples equally between selection and test."
        ),
    )
    parser.add_argument("--seed", type=int, default=20260717)
    parser.add_argument("--device", default="cuda:0")
    parser.add_argument("--output-dir", type=Path, default=Path("work/vq_task_signals"))
    parser.add_argument(
        "--quantize-activations",
        action=argparse.BooleanOptionalAction,
        default=True,
    )
    return parser


def main() -> int:
    args = build_parser().parse_args()
    if args.calibration_sequences <= 0 or args.sequence_length <= 1:
        raise SystemExit("calibration sequence count and length must be positive")
    if args.max_activation_samples <= 0:
        raise SystemExit("max activation samples must be positive")
    if not 0 < args.importance_activation_samples < args.max_activation_samples:
        raise SystemExit(
            "importance activation samples must be in (0, max activation samples)"
        )
    selection_activation_samples = args.selection_activation_samples
    if selection_activation_samples is None:
        selection_activation_samples = (
            args.max_activation_samples - args.importance_activation_samples
        ) // 2
    if not 0 < selection_activation_samples < (
        args.max_activation_samples - args.importance_activation_samples
    ):
        raise SystemExit(
            "selection activation samples must leave a non-empty final test split"
        )

    import torch
    from datasets import Dataset
    from transformers import PreTrainedTokenizerFast

    model_dir = args.model_dir.resolve()
    sys.path.insert(0, str(model_dir))
    from modeling_bitnet import BitnetForCausalLM
    from utils_quant import activation_quant

    tokenizer = PreTrainedTokenizerFast(
        tokenizer_file=str(model_dir / "tokenizer.json"),
        bos_token="<s>",
        eos_token="</s>",
        unk_token="<unk>",
    )
    dataset = Dataset.from_file(str(args.c4_arrow.resolve()))
    output_dir = args.output_dir.resolve()
    output_dir.mkdir(parents=True, exist_ok=True)

    print("LOADING_MODEL", flush=True)
    load_kwargs = {
        "low_cpu_mem_usage": True,
        "dtype": torch.float16,
        "local_files_only": True,
    }
    if importlib.util.find_spec("accelerate") is not None:
        model = BitnetForCausalLM.from_pretrained(
            str(model_dir), device_map={"": args.device}, **load_kwargs
        )
        model_load_strategy = "accelerate_device_map"
    else:
        model = BitnetForCausalLM.from_pretrained(str(model_dir), **load_kwargs)
        model.to(args.device)
        model_load_strategy = "explicit_model_to_device"
    model.eval()
    for parameter in model.parameters():
        parameter.requires_grad_(False)
    if not hasattr(model, "model") or not hasattr(model.model, "layers"):
        raise RuntimeError("loaded model does not expose model.layers")
    if not hasattr(model.model, "embed_tokens"):
        raise RuntimeError("loaded model does not expose model.embed_tokens")

    available_layers = len(model.model.layers)
    selected_layers = sorted(set(int(value) for value in args.layer_indices))
    if any(layer < 0 or layer >= available_layers for layer in selected_layers):
        raise ValueError(
            f"requested layers {selected_layers}, model has {available_layers} layers"
        )
    selected_projections = tuple(dict.fromkeys(args.projections))
    keys = [
        (layer_index, projection)
        for layer_index in selected_layers
        for projection in selected_projections
    ]
    (
        sample_schedule,
        importance_sequence_count,
        selection_sequence_count,
    ) = split_sample_schedule_three_way(
        total_samples=args.max_activation_samples,
        importance_samples=args.importance_activation_samples,
        selection_samples=selection_activation_samples,
        sequence_count=args.calibration_sequences,
        sequence_capacity=args.sequence_length - 1,
    )
    captured_inputs: Dict[tuple[int, str], list[np.ndarray]] = {
        key: [] for key in keys
    }
    gradient_sum_square: Dict[tuple[int, str], np.ndarray] = {}
    gradient_samples: Dict[tuple[int, str], int] = {key: 0 for key in keys}
    output_refs: Dict[tuple[int, str], object] = {}
    current_positions = np.zeros(1, dtype=np.int64)
    handles = []

    def require_embedding_gradient(
        _module: object,
        _inputs: tuple[object, ...],
        output: object,
    ) -> object:
        return output.detach().requires_grad_(True)

    handles.append(
        model.model.embed_tokens.register_forward_hook(require_embedding_gradient)
    )

    def register(module: object, key: tuple[int, str]) -> None:
        def input_hook(_module: object, inputs: tuple[object, ...]) -> None:
            tensor = inputs[0].detach()
            if args.quantize_activations:
                tensor = activation_quant(tensor, 8)
            selected = tensor[0, current_positions.tolist(), :]
            captured_inputs[key].append(
                selected.to(dtype=torch.float16, device="cpu").numpy()
            )

        def output_hook(
            _module: object,
            _inputs: tuple[object, ...],
            output: object,
        ) -> None:
            if key in output_refs:
                raise RuntimeError(f"projection {key} executed more than once")
            output_refs[key] = output

        handles.append(module.register_forward_pre_hook(input_hook))
        handles.append(module.register_forward_hook(output_hook))

    for key in keys:
        register(module_for(model, *key), key)

    rng = np.random.default_rng(args.seed)
    loss_function = torch.nn.CrossEntropyLoss(reduction="mean")
    processed = 0
    started = time.time()
    try:
        for sequence_index, token_ids in enumerate(
            token_sequences(
                dataset,
                tokenizer,
                args.sequence_length,
                args.calibration_sequences,
            )
        ):
                position_count = sample_schedule[sequence_index]
                current_positions = rng.choice(
                    args.sequence_length - 1,
                    size=position_count,
                    replace=False,
                ).astype(np.int64)
                is_importance_sequence = sequence_index < importance_sequence_count
                output_refs.clear()
                input_ids = torch.from_numpy(token_ids).view(1, -1).to(args.device)
                grad_context = (
                    torch.enable_grad() if is_importance_sequence else torch.no_grad()
                )
                with grad_context:
                    logits = model(input_ids, use_cache=False).logits
                missing = [key for key in keys if key not in output_refs]
                if missing:
                    raise RuntimeError(f"projection outputs were not captured: {missing}")
                loss_value = "NA"
                if is_importance_sequence:
                    shift_logits = logits[:, :-1, :].contiguous()
                    shift_labels = input_ids[:, 1:].contiguous()
                    loss = selected_token_loss(
                        loss_function,
                        shift_logits,
                        shift_labels,
                        current_positions.tolist(),
                    )
                    ordered_outputs = [output_refs[key] for key in keys]
                    gradients = torch.autograd.grad(
                        loss,
                        ordered_outputs,
                        retain_graph=False,
                        create_graph=False,
                        allow_unused=False,
                    )
                    for key, gradient in zip(keys, gradients):
                        selected = gradient.detach()[
                            0, current_positions.tolist(), :
                        ].float()
                        sum_square = (
                            selected.square().sum(dim=0).cpu().double().numpy()
                        )
                        if key not in gradient_sum_square:
                            gradient_sum_square[key] = sum_square
                        else:
                            gradient_sum_square[key] += sum_square
                        gradient_samples[key] += int(selected.shape[0])
                    loss_value = f"{float(loss.item()):.6f}"
                    del shift_logits, loss, gradients, ordered_outputs
                processed += 1
                print(
                    f"TASK_SIGNAL_PROGRESS={processed}/{args.calibration_sequences} "
                    f"split={'calibration' if is_importance_sequence else 'evaluation'} "
                    f"loss={loss_value} "
                    f"elapsed_s={time.time() - started:.2f}",
                    flush=True,
                )
                del logits
                output_refs.clear()
                if processed >= args.calibration_sequences:
                    break
    finally:
        for handle in handles:
            handle.remove()

    dataset_name = (
        f"C4_cached_task:{args.calibration_sequences}x{args.sequence_length}"
        f":quantized_input={args.quantize_activations}"
    )
    rows = []
    for layer_index, projection in keys:
        activations = np.concatenate(
            captured_inputs[(layer_index, projection)], axis=0
        )[: args.max_activation_samples]
        count = gradient_samples[(layer_index, projection)]
        if count != args.importance_activation_samples:
            raise RuntimeError(
                f"gradient sample count {count} does not match the strict "
                f"calibration budget {args.importance_activation_samples}"
            )
        raw_mean_square = gradient_sum_square[(layer_index, projection)] / max(
            1, count
        )
        importance = normalize_row_importance(raw_mean_square)
        path = (
            output_dir
            / f"layer{layer_index}_{projection}_task_signals.npz"
        )
        metadata = {
            "signal_type": "calibration_lm_loss_gradient_fisher_diag",
            "dataset": dataset_name,
            "model_checkpoint": f"external://models/{model_dir.name}",
            "layer_index": layer_index,
            "projection": projection,
            "seed": args.seed,
            "calibration_sequences": args.calibration_sequences,
            "sequence_length": args.sequence_length,
            "activation_samples": int(activations.shape[0]),
            "gradient_samples": count,
            "importance_activation_samples": args.importance_activation_samples,
            "importance_sequence_count": importance_sequence_count,
            "selection_sequence_count": selection_sequence_count,
            "row_importance_scope": "calibration_only",
            "importance_loss_scope": "selected_calibration_positions",
            "sequence_disjoint_calibration": True,
            "sequence_disjoint_calibration_selection_heldout": True,
            "selection_activation_samples": selection_activation_samples,
            "heldout_activation_samples": int(activations.shape[0])
            - args.importance_activation_samples
            - selection_activation_samples,
            "activation_split": {
                "calibration": [0, args.importance_activation_samples],
                "selection": [
                    args.importance_activation_samples,
                    args.importance_activation_samples
                    + selection_activation_samples,
                ],
                "heldout": [
                    args.importance_activation_samples
                    + selection_activation_samples,
                    int(activations.shape[0]),
                ],
            },
            "sequence_split": {
                "calibration": [0, importance_sequence_count],
                "selection": [
                    importance_sequence_count,
                    importance_sequence_count + selection_sequence_count,
                ],
                "heldout": [
                    importance_sequence_count + selection_sequence_count,
                    args.calibration_sequences,
                ],
            },
            "quantized_input": args.quantize_activations,
        }
        np.savez_compressed(
            path,
            activations=activations,
            row_gradient_mean_square=raw_mean_square,
            row_importance=importance,
            metadata_json=np.asarray(json.dumps(metadata, sort_keys=True)),
        )
        rows.append(
            {
                **metadata,
                "activation_shape": "x".join(
                    str(value) for value in activations.shape
                ),
                "row_count": importance.size,
                "activation_sha256_16": vq_experiment.matrix_sha256_16(
                    activations
                ),
                "row_importance_sha256_16": vq_experiment.matrix_sha256_16(
                    importance
                ),
                "artifact": path.name,
            }
        )
    manifest_path = output_dir / "task_signal_manifest.json"
    manifest_path.write_text(
        json.dumps(
            {
                "generated_at": time.strftime("%Y-%m-%d %H:%M:%S"),
                "python": sys.executable,
                "torch_version": torch.__version__,
                "cuda_version": torch.version.cuda,
                "device": args.device,
                "model_load_strategy": model_load_strategy,
                "elapsed_seconds": time.time() - started,
                "artifacts": rows,
            },
            indent=2,
        ),
        encoding="utf-8",
    )
    print(f"TASK_SIGNAL_ARTIFACTS={len(rows)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
