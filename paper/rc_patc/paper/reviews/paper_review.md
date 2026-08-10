# Independent Paper Review

## Final Verdict

**PASS** for delivery as an artifact-backed working draft.

The audit used exactly one read-only Review Subagent. The reviewer did not modify files and did
not delegate. The first review returned **FAIL**; the same reviewer performed the post-fix review
and returned **PASS** with no unresolved major issue.

## Initial Major Issue and Resolution

The manuscript originally placed crop-scale exact-codec shuffle evidence next to full-projection
rate results without a sufficiently explicit scope boundary. The underlying order and null controls
used deterministic `64x3200` Q/K/V crops, while the rate table used full `3200x3200` matrices.

Resolution:

- The abstract, contribution statement, results, limitations, conclusion, evidence matrix, outline,
  and experiment matrix now separate full-matrix contextual attribution from crop-scale exact
  attribution.
- `EXP-15` and issue `E5` keep full-projection exact null controls visibly open.
- No full-projection exact-attribution claim remains.

## Corrected Minor Issues

- The frozen PPL gates now distinguish `1%` for single-projection replacements from `3%` for joint
  QKV.
- The Q/K-exact plus V-lossy rate is computed from integer bit counts as `1.218990625 bpw` and
  displayed as `1.218991 bpw`.
- Row conditioning and conditional entropy coding are no longer marked as foundationally novel.
  Novelty is limited to the BitNet-specific empirical composition and fail-closed protocol.
- The closure contract now freezes the selection/final split sizes, seven downstream tasks,
  acceptance thresholds, second checkpoint, digests, and no-retuning rule.
- Table V now states the full-contextual/crop-exact attribution boundary directly.

## Evidence Spot-Checks

- Full layer-0 Q/K/V exact rates match the authoritative stream artifacts:
  `1.263964 bpw` enumerative and `1.280073 bpw` row-cluster rANS.
- Fixed-index contextual Q/K/V changes `1.1135166` to `1.0139137 bpw`, saving
  `0.09960293 bpw` (`8.9449%`), with all `12/12` endpoints positive.
- Global/contextual bytes, control q95 values, and the `0.004256 bpw` attribution margin match the
  CSV/JSON artifacts.
- Q/K/V/QKV rates, NMSE, PPL deltas, and gate outcomes match the original evaluation CSV.
- Python decode times (`26.789/31.196 s`) and `0.347 MB/s` break-even match the benchmark artifact.
- BiSCo and conditional-ECVQ positioning is bounded by primary literature; no unsupported speed,
  PPA, full-model, or cross-model superiority claim was found.

## Residual Risks

- This is not a completed full-model RC-PATC result.
- Full-projection exact attribution, cross-layer allocation, the unified container, second-model
  replication, and compiled/fused runtime remain open experiments.
- Minor underfull and local font-configuration warnings remain in the TeX log; the six-page PDF has
  no overlap, overfull box, unresolved citation, unresolved reference, or LaTeX error.

## Recommended Next Step

Run untouched-layer V-only candidate expansion and interaction-aware cross-layer allocation under
the frozen closure protocol. Run `EXP-15` before promoting exact row-composition attribution from
crop scale to full projections.
