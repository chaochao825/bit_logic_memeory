# VQ/PQ Information Attribution Review

## Verdict

**PASS**

The sole review agent completed two review rounds. The first round returned
FAIL with two high-severity, one medium-severity, and two minor findings. The
implementation and reports were corrected, and the same reviewer found no
remaining major or minor issues in the second round.

## Resolved Findings

1. Task-aware difference-in-differences now reports both distinct actual-rate
   operating points: `0.5044140625` and `1.0059375 bit/weight`. The low-rate
   K/V pattern is explicitly exploratory, and only targeted replication is
   recommended.
2. Task-signal loading now fails closed on calibration-only importance,
   projection/layer identity, exact activation and sequence partitions, and
   payload counts. Q/K/V weight-crop, row-index, activation, and importance
   hashes are bound in `protocol.json`.
3. The `real` source audit now requires exact matrix identity, not only matching
   histograms and zero masks.
4. Adversarial tests cover provenance rejection, real identity, task operating
   point deduplication, complete stream accounting, and Product-VQ covariance
   slicing.
5. COPY/NEG probability claims now state the iid-coordinate assumption and the
   product-of-coordinate-collisions generalization for heterogeneous sources.

## Independent Replay

- Distinct task-aware actual rates: `0.5044140625`, `1.0059375 bit/weight`.
- PQ versus task-PQ rate gap at both points: `0`.
- Maximum exploratory DID z-score: `16.5524` low-rate, `1.5339` high-rate.
- Minimum empirical one-sided p-value with four null seeds: `0.2`.
- Exact streams beating canonical direct lossless: `0/1365`.
- Stream component-accounting and selection rows replayed: `1365/1365`.
- Focused reviewer tests: `26 passed`.
- Full test suite: `201 passed, 1 skipped`.

## Claim Audit

- Generic lossy rate-distortion gain: supported.
- Robust trained-coordinate short-vector structure: not established.
- Low-rate K/V task-aware effect: exploratory replication signal only.
- Exact VQ/PQ residual compression: Negative in this screen.
- Statistical significance, full-model quality, and hardware PPA: not claimed.

## Residual Risks

Evidence is limited to layer-0 Q/K/V deterministic 64-row crops, four null
seeds, one restart, and four fitting iterations. Weight and task-signal payloads
remain external, although their hashes are bound and the task-signal hashes
match the archived V4 manifest. Layer-output reconstruction is not a substitute
for full-model perplexity or downstream evaluation.

## Recommended Next Step

Run a narrowly targeted replication of low-rate K/V ordinary PQ versus
task-aware PQ at approximately `0.5044 bit/weight`, retaining per-row-shuffle
and zero-mask/sign-shuffle controls. Use at least the preregistered eight seeds
for direction checking and 32 seeds before any empirical `p < 0.05` claim.
Increase restarts before expanding the codebook grid, then evaluate full-model
quality only if the strict-null effect reproduces.
