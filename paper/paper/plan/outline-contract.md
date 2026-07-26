# Outline Contract

## Section Tree

| # | Section | Intent | Citation Quota | Figure Quota |
|---|---------|--------|---------------|--------------|
| 1 | Introduction | Motivate fixed ternary fabrics, state the joint quality-rate-hardware gap, and bound the claims | 8-12 | 1 |
| 2 | Background and Related Work | Contrast Hessian/AQ/VQ, sparse and low-rank correction, codebook accelerators, and unrolled logic | 16-24 | 0-1 |
| 3 | Problem Formulation | Define fixed ternary layers, calibration/held-out distortion, complete rate, and mapped QoR constraints | 4-8 | 1 |
| 4 | Synthesis-Calibrated Hybrid Method | Specify candidate routes, sparse-sensitive correction, codec, cost model, and deterministic selector | 6-10 | 2 |
| 5 | Experimental Methodology | Freeze models/layers/splits, baselines, EDA setup, metrics, and statistical protocol | 5-10 | 1-2 |
| 6 | Results | Report Pareto, codec, residual ablation, synthesis calibration, and cross-layer behavior | 4-8 | 4-6 |
| 7 | Discussion and Limitations | Analyze when randomness is still exploitable, failure modes, and external-validity limits | 4-8 | 0-1 |
| 8 | Conclusion | Give only evidence-backed takeaways and the next falsifiable experiment | 1-3 | 0 |

## Totals
- Target citations: 35-55 primary sources.
- Target figures/tables: 9-13 combined.
- Target pages: 8 main-text pages, with detailed codec and EDA logs in supplementary material.

## Required Result Gates
1. No rate claim without complete serialized bytes and bit-exact decode.
2. No quality claim without a held-out activation split.
3. No area, delay, or power claim from a structural proxy.
4. No joint-positive conclusion unless the same candidate passes all declared gates.
5. A negative outcome remains publishable as a bounded characterization study.
