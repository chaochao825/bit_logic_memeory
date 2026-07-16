# Reproducibility

## 1. Python Environment

Use Python 3.10+ with:

```bash
pip install -r requirements.txt
```

The real checkpoint must be available locally. Example:

```bash
MODEL_ROOTS=(
  /path/to/bitnet
  /path/to/BitBitforward
)
```

## 2. Entropy And Shuffle Nulls

```bash
python scripts/run_entropy_reuse_analysis.py \
  --repo-root . \
  --model-roots "${MODEL_ROOTS[@]}" \
  --layer-indices 0 10 20 29 \
  --projections q_proj k_proj v_proj o_proj up_proj down_proj \
  --tile-m-list 8 16 32 64 128 \
  --crop-count 2 \
  --crop-rows 256 \
  --crop-cols 512 \
  --shuffle-repeats 8 \
  --seed 20260716
```

## 3. Cost-Aware COPYNEG And Signed CSE

```bash
python scripts/run_signed_cse.py \
  --repo-root . \
  --crop-manifest results/representative_crops.csv \
  --model-roots "${MODEL_ROOTS[@]}" \
  --layer-indices 0 10 20 29 \
  --projections q_proj k_proj v_proj o_proj up_proj down_proj \
  --tile-m-list 8 16 32 \
  --hardware-rows 32 \
  --hardware-cols 128 \
  --x-width 8 \
  --acc-width 32 \
  --max-fanout 16 \
  --max-column-distance 64 \
  --min-cse-usage 2 \
  --seed 20260716
```

## 4. Unified RTL

```bash
python scripts/generate_signed_cse_rtl.py \
  --repo-root . \
  --model-roots "${MODEL_ROOTS[@]}" \
  --layer-crop 0:crop00 20:crop01 \
  --tile-m-list 8 16 \
  --hardware-rows 16 \
  --hardware-cols 64 \
  --x-width 8 \
  --acc-width 32
```

The generated manifest is `results/rtl_design_manifest.csv`.

## 5. Chisel

Required:

- Java 11+;
- sbt 1.9.9;
- Chisel 7.11.0 / Scala 2.13.18;
- Verilator 5.x for ChiselSim.

```bash
python scripts/run_chisel_signed_cse_flow.py \
  --repo-root . \
  --model-roots "${MODEL_ROOTS[@]}" \
  --case-index 0 \
  --tile-m 16 \
  --run-sbt
```

Equivalent direct project commands:

```bash
cd chisel_signed_cse
sbt -batch test
sbt -batch "runMain bitnet.EmitAll"
```

## 6. Fault Amplification

```bash
python scripts/run_fault_amplification.py \
  --repo-root . \
  --model-roots "${MODEL_ROOTS[@]}" \
  --tile-m-list 8 16 32
```

## 7. Full-Width Probe

```bash
python scripts/generate_full_width_probe.py \
  --repo-root . \
  --model-roots "${MODEL_ROOTS[@]}" \
  --projection q_proj \
  --row-count 1
```

## 8. EDA Sweep

The public repository contains the sweep driver, not the private standard-cell
library or server credentials. Point `--eda-root` to a configured copy of the
EDA wrapper and provide the remote upload directory through an environment
variable.

```powershell
$env:BIT_LOGIC_EDA_REMOTE_RTL_DIR = "/path/to/EDA_flow/rtl/src/bit_logic_memory"

python scripts\run_eda_sweep.py `
  --repo-root . `
  --eda-root E:\path\to\eda_flow `
  --profile 169 `
  --case-indices 0 1 2 3 4 5 6 7 8 9 10 11 `
  --tile-m-list 16
```

Reclassify archived runs after updating report parsing:

```powershell
python scripts\run_eda_sweep.py `
  --repo-root . `
  --eda-root E:\path\to\eda_flow `
  --profile 169 `
  --case-indices 0 1 2 3 4 5 6 7 8 9 10 11 `
  --tile-m-list 16 `
  --reparse-only
```

Run the full-input-width row probe after uploading its generated source:

```powershell
python scripts\run_eda_sweep.py `
  --repo-root . `
  --eda-root E:\path\to\eda_flow `
  --profile 169 `
  --manifest results\full_width_probe_manifest.csv `
  --case-indices 100 `
  --tile-m-list 1 `
  --methods direct `
  --output results\full_width_synthesis.csv `
  --skip-upload
```

Summarize:

```bash
python scripts/summarize_synthesis.py --repo-root .
```

## 9. Artifact Integrity

```bash
python scripts/verify_mapping_artifacts.py
```

Use `--repair` only when migrating an older result set whose embedded hash was
computed before final case identity metadata was added.

## 10. Local Tests

```bash
python -m unittest discover -s tests -p "test_*.py"
```

Every randomized operation uses a recorded deterministic seed. Result files
record tensor coordinates, hashes, tool settings, and fallback status.
