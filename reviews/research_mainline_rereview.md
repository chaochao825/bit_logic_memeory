# Research Mainline Narrow Rereview

- Review date: 2026-07-31
- Repository: `E:\Codex_work\ssh_experiment\bit_logic_memeory_github`
- Branch: `exp/vq_information_attribution`
- Scope: narrow read-only rereview of the two minor findings in [research_mainline_review.md](research_mainline_review.md). No implementation, result, or audited document was modified by this reviewer; only this report was added.

## Overall Verdict

**PASS**

Both prior minor findings are **CLOSED**. The revised documents now consistently distinguish the fitting-time ECVQ occupancy proxy from the physically encoded complete index rate, and the old information-attribution recommendation is explicitly historical. The fixes introduce no new contradiction in the three-track objectives, implementation status, release gates, or claim boundaries.

| Check | Verdict |
|---|---|
| Prior finding 1: ECVQ proxy versus physical rate | CLOSED / PASS |
| Prior finding 2: stale future-tense narrative | CLOSED / PASS |
| New major issues | None |
| New minor issues | None |
| Markdown links | PASS, 79/79 local targets exist |
| Diff hygiene | PASS |
| Regression tests | PASS, 225 passed and 1 unrelated skip |

## Prior Finding 1 Closure

**CLOSED: fitting-time occupancy proxy and physical complete rate are now separated accurately.**

[CURRENT_METHODS_AND_RESULTS.md:29](../CURRENT_METHODS_AND_RESULTS.md#L29) now states that V2 fitting minimizes

```text
D_task + lambda_i[-log2 p(i)]
```

and explicitly labels `-log2 p(i)` as an occupancy/code-length proxy rather than the physical rANS byte count. The following lines correctly state that the transmitted histogram, framing, rANS state/payload, codebook, and sparse stream are encoded and charged afterward, and that operating points are selected from the measured complete-rate frontier at [CURRENT_METHODS_AND_RESULTS.md:31](../CURRENT_METHODS_AND_RESULTS.md#L31). It also retains the boundary that all physical rate terms are not jointly optimized inside one end-to-end optimizer at [CURRENT_METHODS_AND_RESULTS.md:33](../CURRENT_METHODS_AND_RESULTS.md#L33).

[RANDOM_TERNARY_PQVQ_ANALYSIS.md:300](../RANDOM_TERNARY_PQVQ_ANALYSIS.md#L300) now makes the same distinction: fitting uses `-log2 p(i)`, while histogram, framing, rANS state/payload, codebook size, and sparse prefixes are physically charged and discretely selected after encoding. It explicitly leaves joint optimization of all three physical rate terms open at [RANDOM_TERNARY_PQVQ_ANALYSIS.md:304](../RANDOM_TERNARY_PQVQ_ANALYSIS.md#L304).

The authoritative mainline was strengthened consistently. [docs/RESEARCH_MAINLINE.md:91](../docs/RESEARCH_MAINLINE.md#L91) names the occupancy proxy, executable static rANS indices, physical sparse streams, and complete accounting as separate implemented pieces; [docs/RESEARCH_MAINLINE.md:102](../docs/RESEARCH_MAINLINE.md#L102) explicitly says physical rANS bytes are not placed directly inside ECVQ. [docs/LOSSLESS_ENTROPY_CODEC_BOUNDARIES.md:223](../docs/LOSSLESS_ENTROPY_CODEC_BOUNDARIES.md#L223) likewise separates the fitted `-log2 p(index)` term from subsequent actual rANS encoding and physical sparse/codebook sweep.

This wording now matches the implementation boundary identified in the original review: the ECVQ assignment uses an occupancy-model code-length proxy, while actual stream bytes determine the executable frontier and operating-point selection. No claim of differentiating through or jointly optimizing the byte-exact rANS container remains.

## Prior Finding 2 Closure

**CLOSED: the screening recommendation is now explicitly historical.**

[CURRENT_METHODS_AND_RESULTS.md:362](../CURRENT_METHODS_AND_RESULTS.md#L362) identifies the attribution experiment as a resource-bounded screening run. The revised chronology says that entropy-constrained product/additive codebooks, lattice/trellis quantization, and calibrated sparse correction were candidates **at that screening stage** at [CURRENT_METHODS_AND_RESULTS.md:366](../CURRENT_METHODS_AND_RESULTS.md#L366). It then states that V2 subsequently completed entropy-constrained product PQ plus calibrated sparse correction at [CURRENT_METHODS_AND_RESULTS.md:369](../CURRENT_METHODS_AND_RESULTS.md#L369), while additive and lattice/trellis routes remain prospective and the current product-PQ gate is full-model validation at [CURRENT_METHODS_AND_RESULTS.md:370](../CURRENT_METHODS_AND_RESULTS.md#L370).

The chronology now agrees with the implemented V2 result section at [CURRENT_METHODS_AND_RESULTS.md:414](../CURRENT_METHODS_AND_RESULTS.md#L414), with the current gate in [docs/RESEARCH_MAINLINE.md:107](../docs/RESEARCH_MAINLINE.md#L107), and with the recommendation in [RANDOM_TERNARY_PQVQ_ANALYSIS.md:279](../RANDOM_TERNARY_PQVQ_ANALYSIS.md#L279). No remaining statement says entropy-coded product PQ or calibrated sparse correction still needs to be implemented.

## New Issues

### New Major Issues

**None.**

### New Minor Issues

**None.**

The targeted edits preserve the positive-sign complete-rate objective, the distinction between target objective and current feasible implementation, the three orthogonal verdicts, and the prohibition on promoting layer-output NMSE to full-model quality or structural/Yosys evidence to PPA.

## Independent Evidence

```text
git branch --show-current
  exp/vq_information_attribution

Targeted narrative search across the eight mainline documents
  no remaining "first two terms" / physical-index-fit overstatement
  no remaining current-tense "next implement entropy-coded PQ" statement
  occupancy-proxy and post-encode complete-rate wording present consistently

Independent Markdown local-link check
  MARKDOWN_LOCAL_LINKS=PASS
  checked=79, broken=0

git diff --check
  exit 0, no output

python -B -m pytest -q -p no:cacheprovider -rs
  225 passed, 1 skipped in 6.82s
  skip: tests/test_signed_cse.py:30, optional networkx is not installed
```

The directed search covered:

- `docs/RESEARCH_MAINLINE.md`
- `README.md`
- `CURRENT_METHODS_AND_RESULTS.md`
- `RANDOM_TERNARY_PQVQ_ANALYSIS.md`
- `docs/UNIFIED_ENTROPY_RATE_DISTORTION_PROTOCOL.md`
- `docs/LOSSLESS_ENTROPY_CODEC_BOUNDARIES.md`
- `docs/REPRODUCIBILITY.md`
- `docs/REVIEW_GATES.md`

No broken local target, new cross-track promotion, single aggregate project GO/NO-GO, physical-rate optimization overclaim, or stale product-PQ implementation gate was found.

## Release Recommendation

The two documentation findings from the initial review are closed. The three-track documentation set is ready to release from this narrow-review perspective, preserving the existing evidence limits: exact storage is model-class scoped, task-PQ remains layer-crop Weak Positive / Mixed pending preregistered full-model validation, and hardwired compute remains a separate mapped/system experiment with no sub-`1.58 bpw`, full-layer, or PPA promotion.
