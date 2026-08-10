# Paper Plan: What Survives Ternarization?

## Goal

Produce an evidence-backed empirical manuscript that explains where usable
information remains in native ternary BitNet weights and proposes RC-PATC as the
falsifiable extension: row-conditioned physical coding plus projection/layer
exact-or-lossy allocation with exact fallback.

## Kickoff Gate

- [x] Scope confirmed by the user's request to synthesize the existing method
  into a BiSCo-informed paper and expand only promising directions.
- [x] Existing synthesis paper inventoried and kept separate.
- [x] Evidence date frozen at 2026-08-07.
- [x] Quantitative policy: verified artifacts only; otherwise use
  `supported inference` or `[OPEN]`.
- [x] Issue contract created under `issues/`.

## Contribution Contract

- Primary claim: row-wise trit-composition heterogeneity and
  projection-specific task tolerance are the strongest measured source and
  functional signals after native ternarization.
- Method: RC-PATC combines exact row-aware coding, task-aware ternary PQ,
  row-conditioned index recoding, and fail-closed mode selection.
- Current positive component: fixed-index row-conditioned recoding.
- Current model-quality result: layer-0 V-only passes; Q/K/joint fail.
- Main open claim: cross-layer RC-PATC improves the complete executable
  rate-quality frontier.
- Strongest objection: this is established conditional coding plus mixed
  precision. Response: contribution rests on native-ternary information
  attribution, physical streams, and preregistered exact-fallback dispatch, not
  on inventing conditional entropy coding.

## Experiment Contract

- Models: `1bitLLM/bitnet_b1_58-3B` verified; second native ternary model planned.
- Exact source scope: full layer-0 Q/K/V verified; full checkpoint planned.
- Context scope: layers 0/10/20/25 and seven projection families verified.
- Quality scope: layer-0 Q/K/V single/joint PPL verified; multi-layer and
  downstream planned.
- Primary rate metric: complete physical bits divided by represented ternary
  weights.
- Primary quality gate: relative PPL and downstream tolerances frozen before
  final evaluation.
- Controls: matched marginal, per-row shuffle, zero-mask/sign shuffle, random
  row labels, global prior.
- Runtime metrics: cold-load bytes and latency, decode throughput, resident
  tables/scratch, steady-state tokens/s.

The authoritative matrix is `notes/design/experiment-matrix.csv`.

## Outline

1. Introduction and native-ternary gap.
2. Related work and precise BiSCo relationship.
3. Source versus functional information formulation.
4. RC-PATC method.
5. Experimental protocol and claim-status policy.
6. Verified evidence.
7. Open submission gates.
8. Limitations and conclusion.

## Visualization Plan

- Information-separated RC-PATC pipeline.
- Null-control attribution diagram.
- Exact-rate, contextual-rate, and PPL tables.
- Submission-status ledger.

## Release Gate

The manuscript may be circulated as an artifact-backed working draft now. It
must not be described as a completed full-model codec paper until `EXP-009`,
`EXP-011`, and the relevant quality gates pass. Runtime claims additionally
require `EXP-013` and `EXP-014`.
