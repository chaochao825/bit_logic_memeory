#!/usr/bin/env bash
set -uo pipefail

repo_root="${1:?repository root is required}"
results_root="${2:?results root is required}"
python_bin="${3:?Python executable is required}"

cd "$repo_root"
config_path="configs/source_function_transfer_v1.json"
max_iterations="$($python_bin -c 'import json,sys; print(json.load(open(sys.argv[1], encoding="utf-8"))["candidate_grid"]["max_iterations"])' "$config_path")"
if [[ "$max_iterations" != "200" ]]; then
    printf 'unexpected max_iterations=%s\n' "$max_iterations" >&2
    exit 2
fi

mkdir -p "$results_root/pq" "$results_root/logs/pq"
status_path="$results_root/logs/pq/job_status.tsv"
printf 'model\tlayer\tstatus\n' > "$status_path"
sha256sum "$config_path" > "$results_root/logs/pq/config.sha256"

if [[ "$#" -gt 3 ]]; then
    specs=("${@:4}")
else
    specs=(
        "bitnet_3b:0"
        "bitnet_3b:10"
        "bitnet_3b:20"
        "bitnet_3b:25"
        "bitnet_large:0"
        "bitnet_large:8"
        "bitnet_large:16"
        "bitnet_large:23"
    )
fi
pids=()
models=()
layers=()

for spec in "${specs[@]}"; do
    model="${spec%%:*}"
    layer="${spec##*:}"
    output_dir="$results_root/pq/$model/layer$layer"
    log_path="$results_root/logs/pq/${model}_layer${layer}.log"
    mkdir -p "$output_dir"
    OMP_NUM_THREADS=2 MKL_NUM_THREADS=2 OPENBLAS_NUM_THREADS=2 \
        "$python_bin" scripts/run_entropy_task_pq.py \
        --weight-dir "$results_root/weights/$model" \
        --signal-dir "$results_root/task_signals/$model" \
        --lossless-results \
            "$results_root/lossless/$model/layer$layer/lossless_codec_results.csv" \
        --output-dir "$output_dir" \
        --layer-index "$layer" \
        --projections q_proj k_proj v_proj o_proj up_proj down_proj \
        --max-rows 128 \
        --vector-dim 16 \
        --subvector-dim 4 \
        --codebook-sizes 4 8 16 32 64 \
        --lambda-ratios 0 0.1 0.3 \
        --correction-counts 0 \
        --rate-targets 0.5 0.75 1.0 1.2 1.4 \
        --nmse-targets 0.01 0.001 \
        --calibration-samples 256 \
        --selection-samples 128 \
        --final-test-samples 128 \
        --restarts 2 \
        --max-iterations "$max_iterations" \
        --max-train-blocks 50000 \
        --chunk-size 4096 \
        --prior-alpha 0.5 \
        --seed 2026080901 > "$log_path" 2>&1 &
    pids+=("$!")
    models+=("$model")
    layers+=("$layer")
done

failed=0
for index in "${!pids[@]}"; do
    if wait "${pids[$index]}"; then
        status="PASS"
    else
        status="FAIL"
        failed=1
    fi
    printf '%s\t%s\t%s\n' \
        "${models[$index]}" "${layers[$index]}" "$status" >> "$status_path"
done

if [[ "$failed" -eq 0 ]]; then
    printf 'PASS\n' > "$results_root/logs/pq/attempt_complete.txt"
else
    printf 'FAIL\n' > "$results_root/logs/pq/attempt_complete.txt"
fi
exit "$failed"
