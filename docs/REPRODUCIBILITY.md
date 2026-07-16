# Reproducibility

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

## 12. Legacy Exact-Reuse Flow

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

## 13. Local Regression

```bash
python -m unittest discover -s tests -p "test_*.py"
```

Randomized operations use recorded deterministic seeds. Published result rows
record model/tensor identity, hashes, tool settings, and fallback status.
