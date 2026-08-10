# Multi-Layer Context Prior Review

## Verdict

**PASS**

One review agent (`Boole`, agent `019fbef1-48f9-70e0-9b43-1906003616fd`)
performed the independent review and the post-fix review. No additional review
agent was used.

## Major Issues

None.

## Minor Issues and Resolution

1. The initial maxT implementation independently permuted labels for each
   candidate and did not preserve cross-candidate dependence.
   - Fixed by sharing one fit/held-out-preserving row permutation across all
     candidates for an endpoint and replicate.
   - Replayed all 24 endpoints and 999 permutations.
   - The corrected result remains `p=0.001` and the broad crop gate still fails.
2. The report could overstate what the permutation test establishes.
   - Narrowed the claim to row-index association with maxT model-selection
     control. Complete physical byte length separately tests whether the
     association amortizes coding overhead.
3. Several `require_*` protocol fields were descriptive rather than executable.
   - Bound the runner checks to the machine-readable switches and added a
     regression test that disables the optional positive-gain requirements.
4. Decoder metadata used an overly broad `digest_verified` field.
   - Replaced it with `stream_checksum_verified`,
     `reconstruction_checksum_verified`, and `source_digest_embedded`.
5. Malformed-stream and whole-run decode coverage was thin.
   - Added header/payload truncation and multi-position corruption cases.
   - The runner test now decodes every generated stream and checks synchronized
     permutation behavior.
6. The protocol status did not disclose that candidate coupling was corrected
   after the initial decision run.
   - Added a machine-readable post-review amendment and performed a final full
     replay whose protocol snapshot contains that amendment.

## Independent Checks

- Real ternary inputs only; no synthetic fallback.
- 24 endpoints, six methods, and 144 complete `CTXPQ` streams.
- Fixed source, PQ indices, codebooks, and reconstruction across methods for
  each endpoint.
- Side labels, side-label model, all context tables, headers, codebooks,
  framing, and rANS payload charged by physical file length.
- 144/144 final streams decode exactly.
- 247/247 final artifact-manifest entries match file size and SHA-256.
- 999 unique synchronized permutation seeds; recomputed upper-tail count zero,
  yielding `(1 + 0) / (999 + 1) = 0.001`.
- 241 repository tests pass; one unrelated optional-dependency test is skipped.
- `git diff --check` passes.

## Recomputed Decision

```text
global complete rate                 1.160714 bpw
learned-hyperprior complete rate     1.141997 bpw
physical gain                        0.018717 bpw
positive confirmation endpoints      6 / 12
attention aggregate gain            +0.052863 bpw
FFN aggregate gain                  -0.018197 bpw
family-wise permutation p            0.001
crop gate                            FAIL
conditional ECVQ                     CLOSED
```

The two failed gate requirements are the positive-endpoint fraction (`0.5`
versus required `2/3`) and positive FFN aggregate gain. Stopping before full
matrices and conditional ECVQ is therefore correct.

## Residual Risks

- Evidence remains limited to deterministic 256-row crops.
- The learned row latent is source-derived and transmitted; the permutation
  test does not establish superiority over a matched-marginal iid source.
- The q/k/v-positive and o/FFN-negative split is a supported next hypothesis,
  not a pre-specified adaptive codec result.
- No full-model quality, decoding-throughput, or hardware-cost claim is made.

## Recommended Next Step

Open a new pre-specified attention-only or projection-adaptive gate. Compare
real q/k/v matrices with matched-marginal iid and row-shuffle controls, charge a
method selector, and use complete executable rate. Joint PQ assignment and
conditional-rate optimization should begin only if that full-matrix gate passes.

The authoritative reviewed replay is
`results/context_prior_multilayer_v1_crop_syncmaxt_final`.
