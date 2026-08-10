# RESULT-002: Source-Function allocation transfer V1

- Experiment: EXP-003
- Date: 2026-08-09
- Protocol identity: `configs/source_function_transfer_v1.json` SHA-256 `9cb0154fe1d137a5e4cbc9598877c66ea016a5250cb21ba549d8262e93a4474e`
- Code identity: `scripts/run_source_function_allocator.py` SHA-256 `0131368dc9e966799a3979445c6a316f0986661f8294813e923460e247abc653`
- Data identity: 48 source-closed endpoints; selection manifest SHA-256 `0fbc7d3b81b66458cb562a1363d70fbf62a50ea3f4744303172a2d0800f1ca1e`
- Configuration identity: protocol version 3, seed `2026080901`
- Evaluator identity: heldout raw-Fisher-weighted layer-output NMSE
- Artifact identity/checksum: `artifact_manifest.sha256` SHA-256 `a3e420acc86512e10eccfe4366bc4a6d4844ac63a520644fa9d8c0f485967967`
- Evidence tier: prospective exploratory decision support
- Independent unit: unseen 3B layer folds and an unseen BitNet large model
- Validity: valid
- Outcome class: adverse
- Protocol deviations: control-plane registration occurred at closure; the scientific protocol and configuration were frozen before execution

## Observations

- Frozen outcome: `NEGATIVE_TRANSFER`.
- 48 endpoints expose 768 common candidate features.
- The frozen allocation ledger has 1,392 rows and evaluates 480 unique
  endpoint/reconstruction pairs after the selection manifest is hashed.
- Combined wins all four common-feasible unseen-model targets by
  `26.74%-51.90%` against the best non-oracle baseline.
- Combined wins every tested budget on heldout 3B layers 10, 20, and 25
  against projection sensitivity, but loses four of five budgets on layer 0.
- Only one of four common-feasible within-model aggregate targets is a material
  win, below the required three.
- Mean Source-Function portfolio Spearman is `0.8972` overall and `0.9111` on
  the unseen model. Layer-0 mid-budget rank transfer is materially weaker.
- Exact sampled shape-reweighted rates are `1.506598 bpw` for 3B and
  `1.574341 bpw` for large; these do not establish hardware area.

## Validity checks

- Eight PQ jobs each contain 90 candidates and every product fit records exact
  assignment-and-codebook convergence.
- Exact lossless fallbacks are physically decoded and compared with the source.
- PQ streams are hashed and decoder-roundtrip checked.
- Calibration, selection, and heldout sequences are disjoint.
- Heldout values are unavailable to allocators; the selection manifest is
  written and hashed first.
- All methods share the same candidates; the four adaptive methods use the
  same deterministic greedy implementation.
- Five Uniform-PQ rows at 0.50 bpw are explicitly infeasible and excluded from
  common-baseline decisions.
- Local focused tests: 16 passed. Remote allocator tests: 9 passed.
- Downloaded manifest subset: 54 files verified, zero mismatch. The 17
  remote-only entries are 14 preserved failed-fit logs/protocol snapshots and
  three task-signal manifests; they were checked on server 210 and remain
  covered by the remote manifest.

## Claim update

- `C-002`: support the narrower statement that task damage is strongly
  projection/layer dependent and source-only cost is insufficient.
- `C-007`: refute the universal sufficiency of a static, local block-diagonal
  Source-Function allocator under the frozen support rule.
- `C-000`: inconclusive. The result neither validates nor rejects the broader
  Information-to-Topology compiler claim.

## Gate recommendation

`narrow`. Do not promote the selected crop allocations to full-model PPL. The
single proposed follow-up is a frozen context-stability diagnostic that
separates finite-sample/calibration shift from a genuine failure of local
functional separability. It may not replace `G-001` without researcher
approval.

## Artifacts

- `results/source_function_transfer_v1/allocation/SOURCE_FUNCTION_TRANSFER_REPORT.md`
- `results/source_function_transfer_v1/allocation/allocation_summary.csv`
- `results/source_function_transfer_v1/allocation/decision_table.csv`
- `results/source_function_transfer_v1/allocation/prediction_diagnostics.csv`
- `results/source_function_transfer_v1/allocation/protocol.json`
- `results/source_function_transfer_v1/analysis/CAPACITY_AND_AREA_BOUND.md`
- `results/source_function_transfer_v1/artifact_manifest.sha256`
- `docs/SOURCE_FUNCTION_MAINLINE_DECISION.md`
- `reviews/source_function_mainline_review.md`
- `reviews/source_function_mainline_review_resolution.md`
