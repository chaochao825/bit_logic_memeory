# VQ Hardwired Codebook Summary

## 1. Commands

```bash
python scripts/extract_ternary_blocks.py ...
python scripts/train_ternary_vq.py ...
python scripts/train_activation_aware_vq.py ...
python scripts/analyze_index_entropy.py ...
python scripts/evaluate_vq_model.py ...
python scripts/evaluate_vq_ppl.py ...
python scripts/generate_codebook_rtl.py ...
python scripts/run_chisel_vq_codebook_flow.py ... --run
python scripts/run_codebook_vcs.py ...
python scripts/run_vq_yosys_analysis.py ...
python scripts/run_codebook_synthesis.py ...
python scripts/summarize_vq_pareto.py
python -m unittest discover -s tests -p "test_*.py"
```

Complete command lines are in
[docs/REPRODUCIBILITY.md](docs/REPRODUCIBILITY.md).

## 2. Data

- Model: `bitnet_b1_58-3B`
- Layers: 0, 10, 20, 25
- Projections: q/k/v/o/up/down
- VQ: `d={8,16,32}`, `K={16,32,64,128,256}`
- Objectives: weight MSE, activation-aware, product VQ
- Published rows: 600 artifacts, 2,400 rate/error configurations
- Hardware codebooks: three real layer/projection artifacts

## 3. Key Results

- 2,218/2,400 rows are below `1.2 bpw`.
- 0/2,400 rows jointly satisfy `bpw < 1.2` and output `NMSE < 1e-3`.
- Rate accounting assumes efficient `log2(3)` ternary packing; no serialized
  bitstream codec is claimed.
- Best below `1.2 bpw`: `1.120673 bpw`, output NMSE `0.028842`.
- Activation-aware VQ wins all 384 matched comparisons, with median output
  NMSE reduction `54.23%`.
- Selected single-projection model-level perplexity increases range from
  `5.82%` to `23.68%`.
- VCS passes 34,304 four-state comparisons with zero mismatch.
- At `d=16,K=64,R=128`, VQ area is `50,329.06` versus scalar
  `66,755.18`: VQ is 24.61% smaller with 0.45% more delay.
- The same hardware-positive codebook has output NMSE `0.80536`.
- The better-quality d8 codebook is 76.54% larger than scalar at `R=64`.

## 4. Pass/Fail

```text
Ternary and artifact integrity:        PASS
Practical rate accounting:             PASS
Python/Chisel/VCS functionality:       PASS
Yosys generic mappings:                PASS
DC codebook engines:                   PASS
DC runtime-scalar comparison rows:     WARN (unresolved LINT-1)
High-reuse d16 hardware opportunity:   Positive
Model-quality gate:                    FAIL
Overall research claim:                NO-GO
Post-layout PPA claim:                 Not made
```

## 5. Next Experiment

Jointly sweep smaller `K`, projection-specific `d/K`, activation/task-aware
training, and frequency-aware or hierarchical selectors. Require model-quality
PASS before pipelining or physical PPA.
