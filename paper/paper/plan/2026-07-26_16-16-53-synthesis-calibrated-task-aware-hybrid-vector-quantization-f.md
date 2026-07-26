# Paper Plan: When Does Sharing Survive Synthesis?

## Goal

- Produce an empirical characterization of fixed ternary BitNet
  representations in IEEEtran format.
- Bind every quantitative statement to a verified repository artifact.
- Preserve negative and contradictory outcomes rather than promote one metric
  into a global claim.

## Project Config

- Workflow mode: empirical-results-backed.
- Target venue style: DATE / IEEE conference.
- Target length: 6-10 pages including references for the current draft.
- Evidence date: 2026-07-26.
- Machine-readable policy: `paper.config.yaml`.

## Scope

In scope:

- Native ternary BitNet layer-0 Q/K/V/O/Up/Down projection crops.
- Complete serialized codec rate.
- Calibration-only fitting and disjoint held-out layer-output NMSE.
- Sparse and weighted low-rank correction ablations.
- Exact COPY/NEG/codebook routes and direct fallback.
- Chisel RTL, independent simulation, Yosys source closure, and selected
  source-matched Design Compiler crops.

Out of scope:

- Full-model perplexity or downstream task quality for the V3 representation.
- Place-and-route, signoff timing, silicon power, or full-layer PPA.
- Approximate COPY/NEG, K=4 grouping, or a transferable learned selector.
- Novelty claims for direct hardwiring, logic ROM, LUT mapping, or CSE.

## Confirmed Questions

| Question | Answer |
|---|---|
| Primary contribution | A bounded characterization showing that complete source rate, held-out task distortion, and mapped hardware cost expose different and sometimes opposing redundancy in fixed ternary BitNet crops. |
| Mandatory baselines | Raw 1.58, measured direct ternary codec, prior hierarchical VQ, sparse residual, weighted low rank, exact logic reuse, and direct hardwire. |
| Required evidence | Complete-stream round trip, calibration/held-out split, source hashes, bit-exact RTL checks, and direct-matched synthesis. |
| Current evidence status | Codec, six-projection held-out distortion, residual ablations, RTL validation, window scans, and selected DC crops are verified. |
| Remaining gaps | Full-model quality, robust selector transfer, broader synthesis corpus, and routed PPA. |

## Contribution Contract

- Primary claim: rate, functional distortion, and mapped cost must be measured
  independently before selecting a fixed-ternary representation.
- Secondary claim: sparse sensitive correction is more economical than dense
  weighted low rank on the tested native-ternary residuals.
- Secondary claim: exact relation incidence is a weak hardware screen; mapped
  benefit is localized and synthesis-dependent.
- Decision implication: use task-aware VQ and sparse correction only where
  rate-quality gates pass, optional low rank behind a regional spectral/rate
  gate, exact logic reuse behind mapped validation, and direct RTL fallback.

The strongest reviewer objection is that this is a known component mixture
whose source gains vanish after complete accounting or synthesis. The paper
addresses that objection directly: exact hybrid coding never beats measured
direct lossless coding in the tested set, and several structurally promising
routes regress after mapping.

## Experiment Contract

- Source: cached BitNet b1.58 3B checkpoint with tensor and region hashes.
- Crops: deterministic 256-row layer-0 Q/K/V/O/Up/Down matrices; Down has
  8,640 columns and the others use their native 3,200-column widths.
- Task split: 512 activation/sensitivity samples, first 256 for fitting and
  route selection, remaining 256 for held-out output NMSE.
- Codec: byte-aligned versioned streams that charge headers, codebooks,
  assignments, direct fallback, residual positions/values, padding, and
  checksums.
- Low rank: quantized factor payload reported as an analytical estimate, never
  as a measured complete stream.
- RTL: Chisel 7.11.0, signed 8-bit activation, signed 16-bit crop accumulator,
  synchronous active-low reset, one activation group accepted per cycle.
- EDA: selected `16x128` crops, SCC28 TT, 0.8 V, 25 C, 6 ns, pre-layout
  Design Compiler comparison against source-matched direct RTL.

## Verified Result Gates

| Gate | Outcome |
|---|---|
| Exact codec round trip | PASS |
| Exact hybrid below 1.58 bit/weight | K only |
| Exact hybrid beats measured direct codec | 0 / 6, Negative |
| Sparse correction at selection NMSE below 1e-3 | Positive for Q/K/V at 0.060-0.071 bit/weight delta; one selected K final-test evaluation |
| Dense weighted low-rank correction | Negative as a global default; rank 64-96 and 2.16-3.24 bit/weight estimate |
| Cross-projection RTL checks | 18 Verilator lint, 6 Icarus three-way, and 18 Yosys synthesis rows PASS |
| Exact mapped area | Mixed/local: +17.941% K to -17.298% selected V crop; 7 PASS_WITH_WAIVER + 3 explained WARN; 10/10 secondary report health |
| Synthesis surrogate transfer | FAIL gate; direct fallback required |

## Outline

1. Introduction and bounded contributions.
2. Task-aware quantization, sparse/low-rank correction, and fixed-weight prior
   work.
3. Entropy, rate-distortion, task anisotropy, and exact-reuse probability.
4. VQ/residual/exact-route representations and regional decision policy.
5. Source, split, codec, RTL, and EDA methodology.
6. Complete rate, residual, structural, and mapped results.
7. Direct answers to what PQ/VQ exploits and whether differential logic is
   theoretically impossible.
8. Limitations and conclusion.

## Visual And Citation Plan

- Figure 1: evidence-separated decision flow.
- Figure 2: measured complete rate versus held-out output NMSE.
- Figure 3: measured sparse stream delta versus analytical low-rank factor
  estimate.
- Figure 4: exact-route incidence versus positive structural proxy.
- Figure 5: matched DC exact-residual area deltas.
- Prior-art guardrails: `notes/literature-notes.md`.
- Result provenance: `results/verified_results_manifest.csv`.

## Execution Ledger

- Issues: `issues/2026-07-26_16-16-53-synthesis-calibrated-task-aware-hybrid-vector-quantization-f.csv`.
- Design matrices: `notes/design/`.
- Claim/evidence contract: `brief/`.
- Final independent audit remains the only open QA issue before release.
