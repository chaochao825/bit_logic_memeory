# GitHub Research-History Sync Review

Status: **PASS AFTER TWO FAIL ROUNDS**

Date: 2026-08-10

Reviewer: sole independent review subagent `Halley`
(`019feaf1-74cd-7e93-828c-54672eaddd18`)

Scope: the complete staged GitHub release on
`exp/vq_information_attribution`, including the canonical research history,
compact evidence, control plane, tests, and the proposed Functional Topology
Resynthesis direction. The reviewer inspected the staged tree and evidence,
not only the author's summary.

## Round 1: Initial Release Review - FAIL

The initial release review failed. Its findings are preserved here rather than
being replaced by the final disposition.

### Major findings

1. The release did not yet provide one complete account of positive, negative,
   invalid, superseded, abandoned, and review-failed work. Important early
   logic-decoder, exact-reuse, hardware, attribution, and transfer outcomes
   remained distributed across historical files.
2. The failed Entropy-Task-PQ V1 evidence was absent while the corrected V2
   result was presented. This made the failure and its correction difficult to
   audit independently.
3. Historical paper material and current supported claims were not separated
   sharply enough for external publication.

### Minor findings

- One V4 README link was broken.
- Several current scripts retained unused imports.
- Release manifests and binary-exclusion boundaries needed a final audit.

### Resolution

- [RESEARCH_HISTORY_LEDGER.md](../RESEARCH_HISTORY_LEDGER.md) now records the
  complete method history, quantitative null/adverse results, invalid runs,
  failed reviews, superseded artifacts, parked work, and accepted corrections.
- The compact failed V1 evidence and explicit non-authoritative status are
  restored under
  [results/entropy_constrained_task_pq_v1_20260730](../results/entropy_constrained_task_pq_v1_20260730/STATUS.md).
- The paper abstract now labels the manuscript as a historical working draft;
  the V4 link and current unused imports were repaired.
- [GitHub evidence manifest](../docs/GITHUB_EVIDENCE_MANIFEST.md) documents
  published compact evidence, omitted payloads, and replay boundaries.

## Round 2: Closure Review - FAIL

After the release-history fixes and addition of the new proposal, the reviewer
found no major issue but retained a FAIL disposition for three unresolved
items:

1. `tests/test_run_row_conditioned_index_prior.py` retained an unused `cols`
   variable.
2. The proposal defined theoretical `FTS` using a global minimum, but the
   finite 36-run search was written as though a null result could disprove the
   existence of slack.
3. The physical service still allowed bank versus full-vector and Direct versus
   logic-ROM choices, and the two unseen endpoints were not named.

### Resolution

- The unused variable was removed and the established test import pattern now
  carries explicit `E402` annotations.
- [The proposal](../docs/FUNCTIONAL_TOPOLOGY_RESYNTHESIS_PROPOSAL.md) separates
  theoretical `FTS` from the finite-search observable lower bound `FTS_hat`.
  `NULL/ADVERSE` now rejects only the frozen search procedure under its budget.
- Development is fixed to `layer0_v_proj`; unseen confirmation is fixed to
  `layer20_v_proj` and `layer25_v_proj`; `layer20_k_proj` is the sensitivity
  control.
- The sole physical service is a Direct-compatible, pure-combinational
  `16 x 64` bank with `XW=8` and `ACCW=32`. Each endpoint uses two frozen
  12-bank panels under one SCC28/Design Compiler contract. Four non-original
  methods produce exactly 32 candidate/baseline pairs.

## Final Disposition - PASS

The same reviewer verified the latest staged tree and concluded that all
blocking findings were closed. No release-blocking issue remains.

### Verified checks

- `pytest`: **283 passed, 1 skipped**.
- Focused Ruff over the repaired test and current research scripts: **PASS**.
- `git diff --cached --check`: **PASS**.
- strict Research Control Plane validation: **PASS**, with one accepted
  mainline and zero active side probes.
- staged Markdown local-link validation: **PASS**.
- structured JSON/JSONL/CSV parse audit: **PASS**.
- no unstaged or untracked release files, credential matches, binary diffs,
  excluded payload formats, or staged file over 10 MB were found.
- The proposal remains explicitly **PROPOSED / NOT YET ACCEPTED** and does not
  silently modify the protected mainline.

### Nonblocking minor issues

- Repository-wide Ruff still reports 17 historical `E402` findings across six
  other tests and one unsupported `WPS433` noqa warning in the historical paper
  runner. These do not affect the repaired target or executable evidence.

### Residual risks

- `FTS_hat` is evidence for the frozen panel service and search procedure, not
  global or full-layer PPA.
- Panel hashes, untouched quality-set hashes, total unique Design Compiler
  invocations, and baseline-reuse policy must be bound in the executable
  protocol before the proposal is run.
- The novelty search is targeted rather than exhaustive.
- Full replay still depends on external model weights and intentionally omitted
  large payload streams documented by the evidence manifest.

## Recommended Next Step

Publish the staged history release. Do not execute Functional Topology
Resynthesis until the researcher explicitly accepts it as the mainline and a
new decision/protocol record freezes the remaining identities and execution
policy.
