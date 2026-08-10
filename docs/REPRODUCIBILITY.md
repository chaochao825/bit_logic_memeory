# Reproducibility

The commands below cover several historical stages. Use
[RESEARCH_MAINLINE.md](RESEARCH_MAINLINE.md) to choose the applicable track and
acceptance gate: exact storage, task-aware lossy coding, or fixed-model
hardwired compute. Do not combine successful checks from different tracks into
one claim.

## 1. Environment And External Data

Use Python 3.10+:

```bash
pip install -r requirements.txt
```

The model checkpoint, calibration datasets, trained VQ artifacts, EDA
libraries, credentials, and archived tool logs are external. Public result
rows identify them by logical path and content hash.

Example shell variables:

```bash
MODEL_DIR=/path/to/bitnet_b1_58-3B
C4_ARROW=/path/to/c4-validation.arrow
WIKITEXT_ARROW=/path/to/wikitext-test.arrow
ARTIFACT_DIR=/path/to/vq_artifacts
```

## 2. Extract Ternary Weights

```bash
python scripts/extract_ternary_blocks.py \
  --repo-root . \
  --model-roots "$MODEL_DIR" \
  --layer-indices 0 10 20 25 \
  --projections q_proj k_proj v_proj o_proj up_proj down_proj \
  --seed 20260716 \
  --output-dir work/vq_weights \
  --manifest work/vq_weights/manifest.csv
```

The extractor records source tensor coordinates and hashes and verifies that
the emitted values are exactly `{-1, 0, +1}`.

## 3. Train VQ Codebooks

Weight-MSE VQ:

```bash
python scripts/train_ternary_vq.py \
  --repo-root . \
  --weight-manifest work/vq_weights/manifest.csv \
  --vector-dims 8 16 32 \
  --codebook-sizes 16 32 64 128 256 \
  --seed 20260716 \
  --artifact-dir "$ARTIFACT_DIR/mse"
```

Collect calibration activations:

```bash
python scripts/collect_vq_activations.py \
  --model-dir "$MODEL_DIR" \
  --c4-arrow "$C4_ARROW" \
  --layer-indices 0 10 20 25 \
  --calibration-sequences 128 \
  --sequence-length 512 \
  --seed 20260716 \
  --output-dir work/vq_activations
```

Activation-aware VQ:

```bash
python scripts/train_activation_aware_vq.py \
  --repo-root . \
  --weight-manifest work/vq_weights/manifest.csv \
  --activation-dir work/vq_activations \
  --vector-dims 8 16 32 \
  --codebook-sizes 16 32 64 128 256 \
  --covariance-mode activation_diag \
  --seed 20260716 \
  --artifact-dir "$ARTIFACT_DIR/activation_diag"
```

Product-VQ experiments use `scripts/train_product_vq.py`; the exact product
specifications are stored in each artifact manifest.

## 4. Rate, Distortion, And Perplexity

```bash
python scripts/analyze_index_entropy.py \
  --repo-root . \
  --artifact-dirs "$ARTIFACT_DIR/mse" "$ARTIFACT_DIR/activation_diag" \
  --escape-fractions 0 0.01 0.05 0.1

python scripts/evaluate_vq_model.py \
  --repo-root . \
  --artifact-dirs "$ARTIFACT_DIR/mse" "$ARTIFACT_DIR/activation_diag" \
  --activation-dir work/vq_activations \
  --activation-split second_half \
  --escape-fractions 0 0.01 0.05 0.1 \
  --seed 20260716
```

Evaluate selected artifacts end to end:

```bash
python scripts/evaluate_vq_ppl.py \
  --repo-root . \
  --model-dir "$MODEL_DIR" \
  --artifacts /path/to/selected-a.npz /path/to/selected-b.npz \
  --dataset c4 "$C4_ARROW" \
  --eval-sequences 128 \
  --sequence-length 512 \
  --device cuda

python scripts/evaluate_vq_ppl.py \
  --repo-root . \
  --model-dir "$MODEL_DIR" \
  --artifacts /path/to/selected-a.npz /path/to/selected-b.npz \
  --dataset wikitext2 "$WIKITEXT_ARROW" \
  --eval-sequences 128 \
  --sequence-length 512 \
  --device cuda
```

`practical_bpw` includes index, codebook, metadata, escape bitmap, and exact
escape payload. Ternary payloads are charged at `log2(3)` bits/trit under an
efficient packed-base-3 assumption; no serialized codec is implemented.
Ideal index entropy is reported separately and is not substituted for the
complete accounting model.

## 5. Python-Generated RTL

```bash
python scripts/generate_codebook_rtl.py \
  --repo-root . \
  --artifacts \
    /path/to/layer0_q_d16_k64.npz \
    /path/to/layer10_down_d16_k64.npz \
    /path/to/layer25_k_d8_k64_activation_diag.npz \
  --x-width 8 \
  --reuse-rows 8 16 32 64 128 \
  --seed 20260716
```

This emits direct, Signed-CSE, width-aware Signed-CSE, selector, integrated
VQ tile, scalar runtime baseline, and self-checking testbench files. The
mapping reconstruction check must pass before RTL is written.

## 6. Chisel

Required:

- Java 11+;
- sbt 1.9.9;
- Chisel 7.11.0 / Scala 2.13.18;
- CIRCT/firtool available through the Chisel dependency;
- Verilator 5.x for local ChiselSim.

```bash
python scripts/run_chisel_vq_codebook_flow.py \
  --repo-root . \
  --artifact /path/to/layer0_q_d16_k64.npz \
  --x-width 8 \
  --reuse-rows 32 \
  --seed 20260716 \
  --run
```

Equivalent direct commands:

```bash
cd chisel_vq_codebook
sbt -batch test
sbt -batch "runMain bitnetvq.EmitAll"
```

When local ChiselSim is unavailable, the emitted RTL is validated by the
independent VCS testbench in `chisel_vq_codebook/generated/tb/`.

## 7. Yosys Generic Mapping

```powershell
python scripts\run_vq_yosys_analysis.py `
  --repo-root . `
  --yosys D:\path\to\oss-cad-suite\bin\yosys.exe
```

These rows compare generic Yosys/ABC topology only. They are not standard-cell
PPA and are not mixed with Design Compiler results.

## 8. VCS Bit-Exact Validation

Point `--eda-root` to a configured copy of the repository-local EDA wrapper:

```powershell
python scripts\run_codebook_vcs.py `
  --repo-root . `
  --eda-root E:\path\to\eda_flow `
  --profile 169 `
  --suites python chisel
```

Each run passes an explicit RTL source closure and testbench. A functional pass
requires the exact reported test count, exact comparison count, a
`SIM_SUMMARY PASS` marker, zero mismatch markers, and successful VCS/wrapper
return codes.

## 9. Design Compiler

Run codebook engines and integrated VQ/scalar tiles:

```powershell
python scripts\run_codebook_synthesis.py `
  --repo-root . `
  --eda-root E:\path\to\eda_flow `
  --profile 169 `
  --clock-period-ns 2.0 `
  --design-kinds codebook_engine vq_partial_tile scalar_partial_tile
```

Reclassify archived runs after changing only report/audit logic:

```powershell
python scripts\run_codebook_synthesis.py `
  --repo-root . `
  --eda-root E:\path\to\eda_flow `
  --profile 169 `
  --reparse-only
```

The wrapper initializes the remote EDA environment for every connection,
rewrites the selected top module, and supplies only the explicit source
closure. Reported power is vectorless low-effort estimation.

## 10. Pareto Summary

```bash
python scripts/summarize_vq_pareto.py --repo-root .
```

The system summary keeps separate gates for rate/output error, perplexity,
codebook mapping, and integrated VQ-tile area break-even. An overall positive
claim requires every applicable gate to pass.

## 11. Task-Aware Hierarchical VQ V2

The V2 contract and result interpretation are in:

- `docs/HIERARCHICAL_VQ_V2_CONTRACT.md`
- `docs/HIERARCHICAL_VQ_V2_RESULTS.md`

Generate the Python fixed-model RTL from a trained hierarchy:

```bash
python scripts/generate_hierarchical_vq_rtl.py --help
```

Generate and compile the Chisel/CIRCT project:

```bash
python scripts/run_chisel_hierarchical_vq_flow.py \
  --repo-root . \
  --artifact /path/to/hierarchical-artifact.npz \
  --weight-artifact /path/to/ternary-blocks.npz \
  --rows 16 \
  --groups 8 \
  --run

cd chisel_hierarchical_vq
sbt -batch compile
sbt -batch "Test / compile"
sbt -batch "runMain bitnethvq.EmitAll"
```

Reconstruct checked-in VCS and Design Compiler tables from downloaded EDA
archives:

```powershell
python scripts\collect_hierarchical_vq_vcs.py `
  --manifest results\hierarchical_vq_v2\vcs_run_manifest.json `
  --archive-root E:\path\to\results `
  --output results\hierarchical_vq_v2\rtl_validation.csv

python scripts\collect_hierarchical_vq_dc.py `
  --manifest results\hierarchical_vq_v2\dc_run_manifest.json `
  --archive-root E:\path\to\results `
  --output results\hierarchical_vq_v2\dc_synthesis_sweep.csv `
  --comparisons results\hierarchical_vq_v2\dc_synthesis_comparisons.csv
```

Run the independent artifact/equivalence and RTL-quality review:

```bash
python scripts/audit_hierarchical_vq_v2.py
```

The trained `.npz` payloads, model tensors, private libraries, and complete EDA
archives are intentionally external. Checked-in manifests preserve run IDs,
design variants, reset contracts, clock constraints, and expected validation
counts.

## 12. Strict Synthesis-Calibrated Hybrid V4

Collect task signals with three disjoint full-sequence groups. The published run
uses eight C4 sequences and 64 positions per sequence, yielding 256 calibration,
128 selection, and 128 final-test activations from 4/2/2 sequences:

```bash
python scripts/collect_vq_task_signals.py \
  --model-dir /path/to/bitnet_b1_58-3B \
  --c4-arrow /path/to/c4-validation.arrow \
  --layer-indices 0 \
  --projections q_proj k_proj v_proj o_proj up_proj down_proj \
  --calibration-sequences 8 --sequence-length 256 \
  --max-activation-samples 512 \
  --importance-activation-samples 256 \
  --selection-activation-samples 128 \
  --seed 20260717 --device cuda:0 \
  --output-dir work/synthesis_calibrated_vq_v4_noleak/task_signals
```

The requested BitNet conda environment is used for NumPy training and codec
analysis. The checked-in environment record explains that signal collection
alone used the existing CUDA-capable system environment because the requested
environment contains CPU-only PyTorch.

```bash
/path/to/bitnet-env/bin/python scripts/train_hierarchical_vq.py \
  --repo-root . \
  --weight-manifest work/synthesis_calibrated_vq_v4_noleak/layer0_six_weight_manifest.csv \
  --task-signal-dir work/synthesis_calibrated_vq_v4_noleak/task_signals \
  --vector-dims 16 --global-codebook-sizes 32 \
  --local-codebook-sizes 4 --cluster-counts 2 --head-limits 32 \
  --max-hamming-fractions 0.125 --covariance-mode activation_diag \
  --seed 20280163 --restarts 1 \
  --calibration-fraction 0.5 --selection-fraction 0.25 \
  --require-calibration-only-importance \
  --artifact-dir work/synthesis_calibrated_vq_v4_noleak/models_crop \
  --training-manifest work/synthesis_calibrated_vq_v4_noleak/training_crop.csv
```

Run complete sparse streams and the factor-only low-rank comparison. Operating
points are selected only with the selection split; the suite evaluates final
test exactly once for the selected K point.

```bash
python scripts/run_synthesis_calibrated_suite.py \
  --repo-root . \
  --training-manifest work/synthesis_calibrated_vq_v4_noleak/training_crop.csv \
  --output-dir work/synthesis_calibrated_vq_v4_noleak/cross_projection

python scripts/run_low_rank_cross_projection.py \
  --model-dir /path/to/bitnet_b1_58-3B \
  --weight-dir work/synthesis_calibrated_vq_v4_noleak/cross_projection_weights \
  --signal-dir work/synthesis_calibrated_vq_v4_noleak/task_signals \
  --sparse-root work/synthesis_calibrated_vq_v4_noleak/cross_projection \
  --output-dir work/synthesis_calibrated_vq_v4_noleak/low_rank_cross_projection
```

Generate a source-verified Chisel crop. A short `--module-stem` avoids Windows
path-length truncation while `flow_status.json` retains the descriptive identity:

```bash
python scripts/run_chisel_hierarchical_vq_flow.py \
  --repo-root . --artifact /path/to/hierarchical-artifact.npz \
  --weight-artifact /path/to/local-ternary-weight-mirror.npz \
  --project-dir chisel_synthesis_calibrated_vq_v4 \
  --module-stem v4_k_r32_g152_f224a22a \
  --rows 16 --groups 8 --row-start 32 --group-start 152 \
  --x-width 8 --acc-width 16 --random-tests 100 --run
```

Run generic source-closure checks and matched Design Compiler jobs:

```powershell
$edaRoot = Resolve-Path ..\eda_flow

python scripts\run_chisel_hvq_yosys_sweep.py `
  --project chisel_synthesis_calibrated_vq_v4 `
  --project chisel_synthesis_calibrated_vq_v4_sweep\q_proj `
  --project chisel_synthesis_calibrated_vq_v4_sweep\v_proj `
  --project chisel_synthesis_calibrated_vq_v4_sweep\o_proj `
  --project chisel_synthesis_calibrated_vq_v4_sweep\up_proj `
  --project chisel_synthesis_calibrated_vq_v4_sweep\down_proj `
  --tool-root D:\Tools\oss-cad-suite `
  --output results\synthesis_calibrated_vq_v4\hardware\multicase_yosys.csv

python scripts\run_hvq_multicase_dc.py `
  --case k_proj=chisel_synthesis_calibrated_vq_v4=synthesis_calibrated_vq_v4/k_proj `
  --case q_proj=chisel_synthesis_calibrated_vq_v4_sweep\q_proj=synthesis_calibrated_vq_v4/q_proj `
  --case v_proj=chisel_synthesis_calibrated_vq_v4_sweep\v_proj=synthesis_calibrated_vq_v4/v_proj `
  --case o_proj=chisel_synthesis_calibrated_vq_v4_sweep\o_proj=synthesis_calibrated_vq_v4/o_proj `
  --case up_proj=chisel_synthesis_calibrated_vq_v4_sweep\up_proj=synthesis_calibrated_vq_v4/up_proj `
  --role direct --role exact_residual `
  --eda-root $edaRoot `
  --result-root (Join-Path $edaRoot results) `
  --profile 169 --timeout 2400 `
  --output results\synthesis_calibrated_vq_v4\hardware\dc_all_manifest.json

python scripts\summarize_synthesis_calibrated_v4_dc.py `
  --manifest results\synthesis_calibrated_vq_v4\hardware\dc_all_manifest.json `
  --project k_proj=chisel_synthesis_calibrated_vq_v4 `
  --project q_proj=chisel_synthesis_calibrated_vq_v4_sweep\q_proj `
  --project v_proj=chisel_synthesis_calibrated_vq_v4_sweep\v_proj `
  --project o_proj=chisel_synthesis_calibrated_vq_v4_sweep\o_proj `
  --project up_proj=chisel_synthesis_calibrated_vq_v4_sweep\up_proj `
  --archive-root (Join-Path $edaRoot results) `
  --yosys results\synthesis_calibrated_vq_v4\hardware\multicase_yosys.csv `
  --output results\synthesis_calibrated_vq_v4\hardware
```

The EDA wrapper initializes the profile-169 flow environment on every
connection, writes only the explicit design source into `syn/flist/file_list.f`,
sets the top automatically, and archives the generated Tcl. V4 accepts an
archive only when it proves exactly one active
`compile_ultra -no_autoungroup` command. Checked-in values are pre-layout SCC28
TT, 0.8 V, 25 C estimates at a 6 ns clock constraint.

Freeze portable text evidence, run the scientific audit, regenerate figures,
and compile the paper:

```powershell
python scripts\freeze_synthesis_calibrated_v4_results.py `
  --source work\synthesis_calibrated_vq_v4_noleak `
  --output results\synthesis_calibrated_vq_v4
python scripts\audit_synthesis_calibrated_v4.py `
  --work-root work\synthesis_calibrated_vq_v4_noleak `
  --publication-root results\synthesis_calibrated_vq_v4 `
  --expected-dc-runs 10
python paper\figures\plot_verified_results.py
cd paper\paper
tectonic main.tex --outdir build --keep-logs --keep-intermediates
```

## 13. Legacy Exact-Reuse Flow

The earlier exact COPY/NEG and whole-matrix Signed-CSE flow remains
reproducible with:

```bash
python scripts/run_entropy_reuse_analysis.py --repo-root . ...
python scripts/run_signed_cse.py --repo-root . ...
python scripts/generate_signed_cse_rtl.py --repo-root . ...
python scripts/run_fault_amplification.py --repo-root . ...
python scripts/run_eda_sweep.py --repo-root . ...
```

See `docs/FINAL_ANALYSIS.md` and `docs/SYNTHESIS_ANALYSIS.md` for that
experiment's scope and conclusions.

## 14. Lossless Entropy Boundary

Use the same extracted layer-0 weight artifacts as the VQ attribution run:

```bash
python scripts/run_lossless_entropy_comparison.py \
  --repo-root . \
  --weight-dir work/vq_phase_a_extended/blocks \
  --output-dir results/lossless_entropy_boundaries_v3 \
  --layer-index 0 \
  --projections q_proj k_proj v_proj \
  --source-kinds real matched_marginal_iid per_row_shuffle zero_mask_sign_shuffle \
  --null-seed-base 2026072801 \
  --null-seed-count 4 \
  --max-rows 64 \
  --save-streams real

python scripts/compare_exact_residual_to_lossless.py \
  --exact-results results/attribution_stage1_q64_s4/exact_residual_results.csv \
  --codec-results results/lossless_entropy_boundaries_v3/lossless_codec_results.csv
```

The complete run uses `/home/wangmeiqi/zhuoziying/env/bitnet` on server 210.
The optional `zstandard` package must be present to execute the Zstd row; an
unavailable optional codec is recorded without stopping the remaining streams.

## 15. Entropy-Constrained Task-PQ

Run the frozen Q/K/V task-aware rate-distortion grid on server 210 with the
same 64-row weight crops, task signals, and exact lossless baseline table:

```bash
/home/wangmeiqi/zhuoziying/env/bitnet/bin/python \
  scripts/run_entropy_task_pq.py \
  --repo-root . \
  --weight-dir /home/wangmeiqi/bit_logic_memory/work/vq_phase_a_extended/blocks \
  --signal-dir /home/wangmeiqi/bit_logic_memory/work/synthesis_calibrated_vq_v4_noleak/task_signals \
  --lossless-results results/lossless_entropy_boundaries_v3/lossless_codec_results.csv \
  --output-dir results/entropy_constrained_task_pq_v2_20260730

/home/wangmeiqi/zhuoziying/env/bitnet/bin/python \
  scripts/audit_entropy_task_pq_results.py \
  --result-dir results/entropy_constrained_task_pq_v2_20260730
```

The driver refuses to overwrite a nonempty result directory. Before accepting
any exact baseline it checks shape, weight count, and matrix digest against the
active crop. The audit independently replays every ETPQ stream, recomputes
physical bpw, Pareto membership, rate/NMSE selection, and final-test isolation.

## 16. Full-Projection Mainline Replay

The reviewed server-210 replay uses separate codec/fitting and GPU PPL
environments. Choose a new empty `RUN` directory because result drivers refuse
to overwrite nonempty outputs:

```bash
REPO=/home/wangmeiqi/bit_logic_memory/work/mainline_full_projection_v1/runtime
RUN=/home/wangmeiqi/bit_logic_memory/work/mainline_full_projection_replay_v2
MODEL=/home/wangmeiqi/zhuoziying/BitBitforward/bitnet_b1_58-3B
SIGNALS=/home/wangmeiqi/bit_logic_memory/work/synthesis_calibrated_vq_v4_noleak/task_signals
PY_CODEC=/home/wangmeiqi/zhuoziying/env/bitnet/bin/python
PY_PPL=/home/wangmeiqi/anaconda3/envs/base-2-bitnet/bin/python
WIKI=/home/wangmeiqi/.cache/huggingface/datasets/wikitext/wikitext-2-raw-v1/0.0.0/b08601e04326c79dfdd32d625aee71d232d685c3/wikitext-test.arrow
C4=/home/wangmeiqi/.cache/huggingface/datasets/allenai___c4/default-c7bc8b0aefc5e48f/0.0.0/1588ec454efa1a09f29cd18ddd04fe05fc8653a2/c4-validation.arrow
mkdir -p "$RUN/results"
cd "$REPO"

$PY_CODEC scripts/extract_ternary_blocks.py \
  --repo-root . --model-roots "$MODEL" --layer-indices 0 \
  --projections q_proj k_proj v_proj --row-limit 0 \
  --output-dir "$RUN/weights" \
  --manifest "$RUN/results/full_weight_manifest.csv"

$PY_CODEC scripts/run_lossless_entropy_comparison.py \
  --repo-root . --weight-dir "$RUN/weights" \
  --output-dir "$RUN/lossless/full_qkv" --layer-index 0 \
  --projections q_proj k_proj v_proj --source-kinds real --max-rows 0 \
  --codecs base3_raw base3_zstd global_rans per_row_rans \
           row_cluster_rans_k16 per_row_enumerative \
  --save-streams real

$PY_CODEC scripts/run_entropy_task_pq.py \
  --repo-root . --weight-dir "$RUN/weights" --signal-dir "$SIGNALS" \
  --lossless-results "$RUN/lossless/full_qkv/lossless_codec_results.csv" \
  --output-dir "$RUN/etpq/q_proj" --layer-index 0 \
  --projections q_proj --max-rows 0 --codebook-sizes 32 \
  --lambda-ratios 0.03 --correction-counts 12800 \
  --rate-targets 1.2 --nmse-targets 0.01

$PY_CODEC scripts/run_entropy_task_pq.py \
  --repo-root . --weight-dir "$RUN/weights" --signal-dir "$SIGNALS" \
  --lossless-results "$RUN/lossless/full_qkv/lossless_codec_results.csv" \
  --output-dir "$RUN/etpq/k_proj" --layer-index 0 \
  --projections k_proj --max-rows 0 --codebook-sizes 32 \
  --lambda-ratios 0.03 --correction-counts 25600 \
  --rate-targets 1.2 --nmse-targets 0.01

$PY_CODEC scripts/run_entropy_task_pq.py \
  --repo-root . --weight-dir "$RUN/weights" --signal-dir "$SIGNALS" \
  --lossless-results "$RUN/lossless/full_qkv/lossless_codec_results.csv" \
  --output-dir "$RUN/etpq/v_proj" --layer-index 0 \
  --projections v_proj --max-rows 0 --codebook-sizes 32 \
  --lambda-ratios 0 --correction-counts 3200 \
  --rate-targets 1.2 --nmse-targets 0.01
```

The versioned fail-closed config freezes the canonical selected rows and
streams. A fresh fit is first compared with those identities; do not edit the
config to force a mismatch through. Run PPL only after the generated
`candidate_results.csv`, `selected_results.csv`, and `.etpq` hashes match:

```bash
CUDA_VISIBLE_DEVICES=3 $PY_PPL scripts/evaluate_entropy_task_pq_ppl.py \
  --repo-root . --model-dir "$MODEL" --weight-dir "$RUN/weights" \
  --protocol-config configs/entropy_task_pq_full_projection_preregistered.json \
  --experiment-dir q_proj "$RUN/etpq/q_proj" \
  --experiment-dir k_proj "$RUN/etpq/k_proj" \
  --experiment-dir v_proj "$RUN/etpq/v_proj" \
  --dataset wikitext2_test "$WIKI" \
  --dataset c4_validation "$C4" \
  --device cuda:0 --model-dtype float32 \
  --output "$RUN/results/etpq_full_projection_ppl.csv"

$PY_CODEC scripts/benchmark_lossless_deployment.py \
  --repo-root . \
  --codec-results "$RUN/lossless/full_qkv/lossless_codec_results.csv" \
  --output-dir "$RUN/results/lossless_deployment" \
  --codecs row_cluster_rans_k16 per_row_rans --warmups 1 --repeats 3

$PY_CODEC scripts/build_system_boundary_accounting.py \
  --repo-root . \
  --lossless-results "$RUN/lossless/full_qkv/lossless_codec_results.csv" \
  --etpq-dir "$RUN/etpq" \
  --ppl-results "$RUN/results/etpq_full_projection_ppl.csv" \
  --output-dir "$RUN/results/system_boundary"
```

`--eval-sequences`, `--sequence-length`, `--model-dtype`, dataset identities,
scenario definitions, selected-result hashes, candidate/stream hashes, and the
checkpoint manifest are frozen. Supplying a different assertion fails before
inference rather than silently changing the preregistered experiment.

## 17. Local Regression

```bash
pytest -q
```

Randomized operations use recorded deterministic seeds. Published result rows
record model/tensor identity, hashes, tool settings, and fallback status.
The release regression baseline is `283 passed, 1 skipped`.
