# Innovation Decision Log

## 2026-08-07: Separate this paper from the synthesis paper

The existing manuscript under `paper/paper` studies synthesis-calibrated
hardwired representations. This project instead centers source coding and
task-aware rate-distortion. Hardwired results appear only as a negative/control
boundary.

## 2026-08-07: Do not imitate BiSCo's decoder as the main contribution

BiSCo-LLM is the closest concurrent reference for codebook-free low-bit weight
coding. Native BitNet weights already have a three-value alphabet, and the
repository's shared-decoder-plus-exact-residual route was negative in aggregate.
The paper therefore adopts BiSCo's discipline around real-size accounting,
residual capacity, module sensitivity, and mixed-rate allocation, but not its
neural decoder as the proposed representation.

## 2026-08-07: Retain row-conditioned recoding with bounded attribution

All 12 full Q/K/V endpoints save physical bytes, but the per-row-shuffle control
retains nearly all gain. The method may claim that row composition predicts PQ
index frequencies. It may not claim that within-row order or a learned weight
grammar is responsible.

## 2026-08-07: Keep conditional ECVQ out of the current positive claim

Conditional ECVQ is established prior art and was not run after the frozen
attribution gate failed. It remains a planned ablation under a new, explicitly
registered row-composition hypothesis; the original failed gate remains in the
artifact record.

## 2026-08-07: Make mixed allocation the main falsifiable extension

The V-only PPL pass and Q/K failures provide direct evidence that a uniform
codec is poorly matched to native ternary BitNet. The next decisive experiment
is multi-layer exact/lossy allocation with interaction testing and untouched
model-quality evaluation, not a larger blind VQ or decoder sweep.
