#!/usr/bin/env python3
"""Collect deterministic BitNet projection inputs from a cached C4 calibration set."""

from __future__ import annotations

import argparse
import hashlib
import json
import sys
import time
from pathlib import Path
from typing import Dict, Iterable

import numpy as np


PROJECTIONS = ("q_proj", "k_proj", "v_proj", "o_proj", "up_proj", "down_proj")


def matrix_sha256_16(values: np.ndarray) -> str:
    arr = np.ascontiguousarray(values)
    header = f"{arr.dtype.str}:{arr.shape}".encode("ascii")
    return hashlib.sha256(header + arr.tobytes()).hexdigest()[:16]


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser()
    parser.add_argument("--model-dir", type=Path, required=True)
    parser.add_argument("--c4-arrow", type=Path, required=True)
    parser.add_argument("--layer-indices", nargs="+", type=int, default=[0, 10, 20, 25])
    parser.add_argument("--calibration-sequences", type=int, default=128)
    parser.add_argument("--sequence-length", type=int, default=2048)
    parser.add_argument("--max-activation-samples", type=int, default=1024)
    parser.add_argument("--seed", type=int, default=20260716)
    parser.add_argument("--device", default="cuda:0")
    parser.add_argument("--output-dir", type=Path, default=Path("work/vq_activations"))
    parser.add_argument("--quantize-activations", action=argparse.BooleanOptionalAction, default=True)
    return parser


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


def main() -> int:
    args = build_parser().parse_args()
    if args.calibration_sequences <= 0 or args.sequence_length <= 0:
        raise SystemExit("calibration sequence count and length must be positive")
    if args.max_activation_samples <= 0:
        raise SystemExit("max activation samples must be positive")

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
    model = BitnetForCausalLM.from_pretrained(
        str(model_dir),
        device_map={"": args.device},
        low_cpu_mem_usage=True,
        torch_dtype=torch.float16,
        local_files_only=True,
    )
    model.eval()
    if not hasattr(model, "model") or not hasattr(model.model, "layers"):
        raise RuntimeError("loaded model does not expose model.layers")
    available_layers = len(model.model.layers)
    selected_layers = sorted(set(int(value) for value in args.layer_indices))
    if any(layer < 0 or layer >= available_layers for layer in selected_layers):
        raise ValueError(
            f"requested layers {selected_layers}, model has {available_layers} layers"
        )

    samples_per_sequence = max(
        1,
        int(
            np.ceil(
                args.max_activation_samples / float(args.calibration_sequences)
            )
        ),
    )
    captured: Dict[tuple[int, str], list[np.ndarray]] = {}
    current_positions = np.zeros(1, dtype=np.int64)

    def register(module: object, layer_index: int, capture_name: str) -> None:
        key = (layer_index, capture_name)
        captured[key] = []

        def hook(_module: object, inputs: tuple[object, ...]) -> None:
            tensor = inputs[0].detach()
            if args.quantize_activations:
                tensor = activation_quant(tensor, 8)
            selected = tensor[0, current_positions.tolist(), :]
            captured[key].append(
                selected.to(dtype=torch.float16, device="cpu").numpy()
            )

        module.register_forward_pre_hook(hook)

    for layer_index in selected_layers:
        layer = model.model.layers[layer_index]
        register(layer.self_attn.q_proj, layer_index, "qkv")
        register(layer.self_attn.o_proj, layer_index, "o_proj")
        register(layer.mlp.up_proj, layer_index, "up_proj")
        register(layer.mlp.down_proj, layer_index, "down_proj")

    rng = np.random.default_rng(args.seed)
    processed = 0
    started = time.time()
    with torch.inference_mode():
        for sequence_index, token_ids in enumerate(
            token_sequences(
                dataset,
                tokenizer,
                args.sequence_length,
                args.calibration_sequences,
            )
        ):
            position_count = min(samples_per_sequence, args.sequence_length)
            current_positions = np.sort(
                rng.choice(
                    args.sequence_length,
                    size=position_count,
                    replace=False,
                )
            ).astype(np.int64)
            input_ids = torch.from_numpy(token_ids).view(1, -1).to(args.device)
            model(input_ids, use_cache=False)
            processed += 1
            if processed == 1 or processed % 8 == 0:
                print(
                    f"CALIBRATION_PROGRESS={processed}/{args.calibration_sequences} "
                    f"elapsed_s={time.time() - started:.2f}",
                    flush=True,
                )
            if processed >= args.calibration_sequences:
                break

    rows = []
    dataset_name = (
        f"C4_cached:{args.calibration_sequences}x{args.sequence_length}"
        f":quantized_input={args.quantize_activations}"
    )
    for layer_index in selected_layers:
        qkv = np.concatenate(captured[(layer_index, "qkv")], axis=0)[
            : args.max_activation_samples
        ]
        projection_values = {
            "q_proj": qkv,
            "k_proj": qkv,
            "v_proj": qkv,
            "o_proj": np.concatenate(captured[(layer_index, "o_proj")], axis=0)[
                : args.max_activation_samples
            ],
            "up_proj": np.concatenate(captured[(layer_index, "up_proj")], axis=0)[
                : args.max_activation_samples
            ],
            "down_proj": np.concatenate(
                captured[(layer_index, "down_proj")], axis=0
            )[: args.max_activation_samples],
        }
        for projection, values in projection_values.items():
            path = output_dir / f"layer{layer_index}_{projection}_activations.npz"
            activation_hash = matrix_sha256_16(values)
            np.savez_compressed(
                path,
                activations=values,
                dataset=np.asarray(dataset_name),
                model_checkpoint=np.asarray(f"external://models/{model_dir.name}"),
                layer_index=np.asarray(layer_index, dtype=np.int32),
                projection=np.asarray(projection),
                seed=np.asarray(args.seed, dtype=np.int64),
                calibration_sequences=np.asarray(
                    args.calibration_sequences, dtype=np.int32
                ),
                sequence_length=np.asarray(args.sequence_length, dtype=np.int32),
                activation_sha256_16=np.asarray(activation_hash),
            )
            rows.append(
                {
                    "model_checkpoint": f"external://models/{model_dir.name}",
                    "layer_index": layer_index,
                    "projection": projection,
                    "activation_shape": "x".join(str(value) for value in values.shape),
                    "activation_sha256_16": activation_hash,
                    "dataset": dataset_name,
                    "seed": args.seed,
                    "calibration_sequences": args.calibration_sequences,
                    "sequence_length": args.sequence_length,
                    "quantized_input": args.quantize_activations,
                    "artifact": path.name,
                }
            )
    manifest_path = output_dir / "activation_manifest.json"
    manifest_path.write_text(
        json.dumps(
            {
                "generated_at": time.strftime("%Y-%m-%d %H:%M:%S"),
                "python": sys.executable,
                "torch_version": torch.__version__,
                "cuda_version": torch.version.cuda,
                "device": args.device,
                "model_checkpoint": f"external://models/{model_dir.name}",
                "c4_source": f"external://datasets/{args.c4_arrow.name}",
                "calibration_sequences": args.calibration_sequences,
                "sequence_length": args.sequence_length,
                "max_activation_samples": args.max_activation_samples,
                "seed": args.seed,
                "elapsed_seconds": time.time() - started,
                "artifacts": rows,
            },
            indent=2,
        ),
        encoding="utf-8",
    )
    print(f"ACTIVATION_ARTIFACTS={len(rows)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
