# Source-Function Transfer and Information-to-Topology Independent Review

- Date: 2026-08-09
- Reviewer role: sole independent review agent
- Verdict: **PASS WITH MINOR ISSUES**

## Findings

### Minor 1: the prose overstates what is frozen in cross-model transfer

The protocol says that cross-model transfer "freezes all option-level
statistics on 3B and evaluates large only after allocation"
(`E:\Codex_work\ssh_experiment\bit_logic_memeory_github\docs\SOURCE_FUNCTION_TRANSFER_PROTOCOL.md:34`).
The implementation instead permits the intended calibration-enabled transfer:
`source_cost` and `combined_cost` come from each test endpoint, including the
large model, while only the option-average source curve used by the
sensitivity-only baseline is learned from 3B
(`E:\Codex_work\ssh_experiment\bit_logic_memeory_github\scripts\run_source_function_allocator.py:433`,
`:449`, and `:452`). This is consistent with the experiment's main question,
which prohibits heldout quality rather than calibration on the unseen model,
and with the frozen selection rule in the JSON configuration. It is not a
zero-shot 3B-only option-statistics transfer result. The current numerical
outcome remains valid, but the sentence should be corrected before external
use so that the cross-model evidence is not described too strongly.

### Minor 2: allocator preflight does not itself enforce the convergence field

The frozen support rule requires every convergence identity to pass
(`E:\Codex_work\ssh_experiment\bit_logic_memeory_github\.research-control\experiments\protocols\EXP-003.md:46`).
`load_endpoint` checks source SHA, shape, decoder roundtrip status, stream
existence, and stream SHA, but does not assert
`fit_all_components_converged == True`
(`E:\Codex_work\ssh_experiment\bit_logic_memeory_github\scripts\run_source_function_allocator.py:260`).
The present result is not invalidated: all eight tables contain 90 candidates,
all 720 rows record exact convergence, and this review independently decoded
all 720 PQ streams. Still, a later malformed candidate table could reach a
decision without this guard. Add a fail-closed convergence assertion before
any selection in future runs.

## Major Issues

None found. Neither minor issue changes the frozen selections, recomputed
metrics, or `NEGATIVE_TRANSFER` classification for the inspected artifacts.

## Independent Checks

### Identity, streams, and retry provenance

- The config, allocator, selection manifest, and artifact-manifest SHA-256
  values independently match the identities recorded in
  `E:\Codex_work\ssh_experiment\bit_logic_memeory_github\.research-control\results\RESULT-002.md:5`.
- There are 48 source-closed endpoints and 768 candidate rows: exactly 16
  options per endpoint, comprising the frozen 15-option PQ grid plus one exact
  fallback. No endpoint has a conflicting source SHA.
- Every one of the eight PQ result tables contains 90 rows; all 720 rows have
  `fit_all_components_converged=True` and
  `decoder_exact_reconstruction=True`.
- A read-only check on server 210 verified all 71/71 manifest entries with zero
  mismatch. It independently decoded and rehashed all 720 PQ streams and
  decoded all 48 selected same-source lossless fallbacks against their 128-row
  source crops: `pq=720 exact=48 sources=48 PASS`.
- Retry evidence is coherent. The 30-iteration archive contains eight
  fail-closed non-convergence termini; the 80-iteration ledger passes six jobs
  and fails only 3B layers 0 and 25; the final 200-iteration ledger passes those
  two jobs. The scientific grid and seed identities are unchanged in the
  recorded protocols.

### Fair allocation and heldout isolation

- The selection manifest has 1,392 unique rows and no heldout columns. Every
  selected source/reconstruction/stream identity exists in the common feature
  table, every portfolio stays within its declared budget, and feasible
  methods use identical endpoint sets.
- Uniform PQ is correctly identified as an analytical fixed-index baseline,
  while the other methods use complete executable stream rates
  (`E:\Codex_work\ssh_experiment\bit_logic_memeory_github\docs\SOURCE_FUNCTION_TRANSFER_PROTOCOL.md:49`).
  Its five infeasible 0.50-bpw rows are excluded from common-feasible decisions,
  not silently imputed.
- The four adaptive methods and diagnostic oracle use the same deterministic
  greedy mechanism; the two global baselines use their predeclared common-option
  rules. This is method-fair, although it does not prove globally optimal
  multiple-choice allocation.
- Allocation writes and hashes `selection_manifest.csv` before calling
  `expose_heldout_after_selection`
  (`E:\Codex_work\ssh_experiment\bit_logic_memeory_github\scripts\run_source_function_allocator.py:1160`).
  Evaluation also fails closed when heldout is absent (`:625`). The initial
  loader returns a zero-length heldout slice. No heldout value or metric is
  present in the selection table or used by an allocator.

### Outcome, boundary, ranks, and regret

- Independent aggregation exactly reproduces all 174 summary rows and all
  eight common-feasible decision rows. Cross-model Combined wins four of four
  common targets by `26.74%-51.90%`; within-model aggregate wins only one of
  four. The frozen requirement is three in both scopes, so
  `NEGATIVE_TRANSFER` is correct
  (`E:\Codex_work\ssh_experiment\bit_logic_memeory_github\results\source_function_transfer_v1\allocation\SOURCE_FUNCTION_TRANSFER_REPORT.md:72`).
- Layer-level recomputation confirms that Combined beats projection sensitivity
  at all five targets for layers 10, 20, and 25. At layer 0 it loses four of
  five, including relative losses of `101.60%` and `105.99%` at 1.0 and 1.2
  bpw. The boundary statement in
  `E:\Codex_work\ssh_experiment\bit_logic_memeory_github\docs\SOURCE_FUNCTION_MAINLINE_DECISION.md:75`
  is accurate.
- Portfolio Spearman values independently reproduce `0.897164` overall and
  `0.911092` cross-model. Excluding the diagnostic selection oracle gives
  `0.915789` and `0.940000`, respectively, so the reported rank signal is not
  created by including the oracle. The report correctly limits each
  correlation to five or six portfolios and does not treat repeated budgets as
  independent samples (`SOURCE_FUNCTION_MAINLINE_DECISION.md:83`).
- Every stored selection-oracle regret equals
  `method heldout NMSE / selection-oracle heldout NMSE - 1`. Four values are
  negative, which is valid because this is a selection-split greedy oracle, not
  a heldout oracle; the protocol states that semantic explicitly
  (`SOURCE_FUNCTION_TRANSFER_PROTOCOL.md:104`).

### Fisher-floor correction

The collector computes `max(raw / full_mean, 1e-8)`
(`E:\Codex_work\ssh_experiment\bit_logic_memeory_github\scripts\collect_vq_task_signals.py:63`).
The repaired verifier computes the algebraically identical floored raw signal
before crop normalization
(`E:\Codex_work\ssh_experiment\bit_logic_memeory_github\scripts\run_source_function_allocator.py:131`).
The archived failed allocator exits at the Fisher identity check, before a
selection manifest exists. Therefore this repair cannot have changed a prior
selection. Its focused regression test passes.

### Capacity, physical claims, and mainline governance

- Exact-capacity formulas and all 28 aggregate rows recompute exactly. The
  shape-reweighted values are `1.506598 bpw` for 3B and `1.574341 bpw` for
  large. They are explicitly labeled sampled-rate extrapolations rather than
  full-row streams
  (`E:\Codex_work\ssh_experiment\bit_logic_memeory_github\results\source_function_transfer_v1\analysis\CAPACITY_AND_AREA_BOUND.md:12`).
- The TOM-derived `2.69%` and `0.21%` figures are clearly conditional,
  optimistic illustrations with free decoding and linear bit-to-area
  assumptions. Local mapped evidence is reported as Mixed, including negative
  Signed-CSE mean area reduction. No PPA, timing, power, or whole-chip claim is
  made (`CAPACITY_AND_AREA_BOUND.md:16`).
- The refined core is a falsifiable conditional functional rate-distortion and
  common-boundary lowering program, not a claim to invent another codec,
  mixed-precision heuristic, or hardwired implementation
  (`E:\Codex_work\ssh_experiment\bit_logic_memeory_github\docs\SOURCE_FUNCTION_MAINLINE_DECISION.md:130`).
  It explicitly calls the current state a framework hypothesis pending
  transferred decisions and physical evidence (`:154`).
- The negative static-separability result is preserved as refuted claim C-007
  (`E:\Codex_work\ssh_experiment\bit_logic_memeory_github\.research-control\research\claims.csv:9`).
  Accepted `L-000` remains the sole mainline, `G-001` remains the active gate,
  and the context-stability follow-up is visibly pending researcher priority
  (`E:\Codex_work\ssh_experiment\bit_logic_memeory_github\.research-control\STATUS.md:5`).
  No protected decision was silently replaced.

## Test and Control Results

- Focused local tests: **16 passed**.
- Strict research-control validation: **PASS**, zero errors and zero warnings.
- Local manifest subset: 54 present files, zero mismatch; remote completion:
  71 present files, zero mismatch.
- Independent remote stream verification: **720 PQ + 48 exact PASS**.

## Minor Issues

1. Clarify that cross-model selection uses unseen-model source and calibration
   Source-Function costs while freezing training-derived option statistics on
   3B; do not call it zero-shot 3B-only allocation.
2. Enforce `fit_all_components_converged=True` inside allocator preflight rather
   than relying on generator behavior and post-run audit.

## Residual Risks

- The allocator is deterministic greedy, not an exact global optimizer; method
  comparisons are fair under that frozen heuristic but do not bound global
  allocation regret.
- The primary endpoint is crop-level raw-Fisher output NMSE. It cannot establish
  full-model perplexity, downstream quality, or interaction-aware transfer.
- The unseen-model result covers one model family and repeated rate targets
  share endpoints, so the high rank correlation has limited independent-sample
  strength.
- The physical evidence is crop-level and heterogeneous; no decoder/ROM/direct
  common-boundary PPA or chip-area result exists yet.

## Recommended Next Step

Before opening any follow-up experiment, make one non-result-changing hardening
patch that (a) corrects the cross-model protocol wording and (b) adds a
fail-closed convergence assertion with a regression test. Preserve the current
`NEGATIVE_TRANSFER` artifacts unchanged; any context-stability gate remains a
separate researcher-priority decision and must use newly hashed untouched final
sequences.
