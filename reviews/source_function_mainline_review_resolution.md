# Source-Function Mainline Review Resolution

Date: 2026-08-09

The sole independent review returned **PASS WITH MINOR ISSUES**. No major issue
or result-changing defect was found.

## Resolved Minor Issues

1. `docs/SOURCE_FUNCTION_TRANSFER_PROTOCOL.md` now states the actual
   calibration-enabled cross-model contract: training-derived option-average
   curves are frozen on 3B, while the unseen large model may contribute source
   weights, complete candidate rates, and calibration-only Source-Function
   costs. It is not described as zero-shot 3B-only allocation.
2. `scripts/run_source_function_allocator.py` now fails closed unless every PQ
   row declares `fit_all_components_converged=True`. A regression test covers
   the guard.

## Result Immutability

The measured allocation artifacts were not regenerated. All 720 PQ candidates
in the frozen result already satisfy the new convergence guard, as verified by
the review agent. `RESULT-002` therefore retains the executed allocator SHA-256
`0131368dc9e966799a3979445c6a316f0986661f8294813e923460e247abc653`.
The post-review hardened allocator SHA-256 is
`6403d7a729283ef8646bea758744298bc5547c342dfbf72f1fedf9c8e295f064`.

## Verification

- Focused local tests: `17 passed`.
- Full local suite: `283 passed, 1 skipped`.
- Remote hardened allocator tests: `10 passed`.
- Strict research-control validation: PASS with zero errors and warnings.
- Independent review stream check: `720 PQ + 48 exact` decodes PASS.
- Independent remote artifact-manifest check: `71/71`, zero mismatch.

The frozen `NEGATIVE_TRANSFER` classification and the accepted
`L-000 Information-to-Topology` mainline are unchanged.
