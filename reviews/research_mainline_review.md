# Research Mainline Independent Review

- Review date: 2026-07-31
- Repository: `E:\Codex_work\ssh_experiment\bit_logic_memeory_github`
- Branch: `exp/vq_information_attribution`
- Scope: the complete current working tree, including uncommitted documentation and result artifacts. Implementation, results, and source documents were reviewed read-only; only this report was added.

## Overall Verdict

**FAIL - documentation convergence is not release-ready.**

The underlying evidence, machine-readable numbers, three-track separation, positive-rate objective, hardwired claim boundaries, links, and regression suite all pass. There are no major scientific or functional findings. However, two stale/ambiguous statements remain in the consolidated narrative: one promotes the fitting-time ECVQ occupancy proxy to the physical `R_actual_index` term, and one still calls already completed entropy-constrained product-codebook and sparse-correction work a future method. Because this review specifically gates documentation convergence, those unresolved minor contradictions require a FAIL until corrected and narrowly rereviewed.

| Area | Verdict |
|---|---|
| Three orthogonal tracks | PASS |
| Positive complete-rate objective | PASS |
| V2 implementation boundary | **FAIL (wording inconsistency)** |
| Lossless V3 numbers/model-class boundary | PASS |
| Entropy-task-PQ V2 numbers | PASS |
| Hardwired evidence boundary | PASS |
| Old-narrative cleanup | **FAIL (one stale statement)** |
| Links, diff hygiene, tests | PASS |

## Major Issues

**None.**

## Minor Issues

1. **[MEDIUM] The consolidated status overstates the fitting-time index term as physical `R_actual_index`.**

   [CURRENT_METHODS_AND_RESULTS.md:23](../CURRENT_METHODS_AND_RESULTS.md#L23) defines the intended target using `R_actual_index`, then [CURRENT_METHODS_AND_RESULTS.md:29](../CURRENT_METHODS_AND_RESULTS.md#L29) says V2 “explicitly optimizes the first two terms during ECVQ fitting.” The actual fit assigns with the occupancy-model proxy `-log2(prior)` at [scripts/vq_core.py:619](../scripts/vq_core.py#L619) and records distortion plus that entropy proxy at [scripts/vq_core.py:643](../scripts/vq_core.py#L643). The physical transmitted histogram, framing, rANS state/payload, and byte effects are encoded and charged afterward; complete `total_bpw` is then used in the discrete operating-point sweep at [scripts/run_entropy_task_pq.py:378](../scripts/run_entropy_task_pq.py#L378).

   The authoritative mainline is more careful: it says the fit has an explicit index-rate multiplier, then separately lists transmitted static rANS and complete accounting at [docs/RESEARCH_MAINLINE.md:91](../docs/RESEARCH_MAINLINE.md#L91). The lossless-boundary document is fully explicit that fitting uses `-log2 p(index)` while physical sparse/codebook choices are swept at [docs/LOSSLESS_ENTROPY_CODEC_BOUNDARIES.md:223](../docs/LOSSLESS_ENTROPY_CODEC_BOUNDARIES.md#L223). [RANDOM_TERNARY_PQVQ_ANALYSIS.md:300](../RANDOM_TERNARY_PQVQ_ANALYSIS.md#L300) has the same ambiguity when it calls the fitted quantity “the index-rate term” without distinguishing the occupancy proxy from the actual rANS rate.

   Impact: a reader can incorrectly infer that the byte-exact rANS rate, including model/framing/state overhead, is differentiated or directly optimized inside ECVQ. The measured overhead is small but nonzero (`0.002771-0.007314 bpw`), so the quantities are demonstrably not identical.

   Required fix: state consistently that V2 fits `D_task + lambda_i[-log2 p(i)]`, then encodes and charges the actual rANS/model/framing stream and selects from the resulting discrete complete-rate frontier. Sparse-prefix and codebook penalties are physically charged and swept, not jointly optimized end to end.

2. **[LOW] A historical attribution paragraph still presents completed ETPQ/sparse work as the next method.**

   [CURRENT_METHODS_AND_RESULTS.md:365](../CURRENT_METHODS_AND_RESULTS.md#L365) says “The next defensible methods are entropy-constrained additive or product codebooks ... and calibrated sparse correction.” The same current-status document later states that entropy-constrained product PQ and calibrated sparse correction are implemented and reviewed at [CURRENT_METHODS_AND_RESULTS.md:414](../CURRENT_METHODS_AND_RESULTS.md#L414). This is the old “next implement entropy-coded PQ” narrative that the three-track convergence was meant to remove.

   Impact: the chronology is internally inconsistent even though the later result section is accurate.

   Required fix: put the sentence in explicit historical tense, for example “At that screening stage, the next candidates were ...”; then mark entropy-constrained product PQ and calibrated sparse correction as completed, while leaving additive codebooks and lattice/trellis methods as prospective.

## Requirement-By-Requirement Audit

1. **PASS - objectives, baselines, artifacts, and verdicts remain orthogonal.**

   [docs/RESEARCH_MAINLINE.md:5](../docs/RESEARCH_MAINLINE.md#L5) defines exact storage, task-aware lossy coding, and fixed-model hardwired compute as separate questions and explicitly forbids cross-track promotion at [docs/RESEARCH_MAINLINE.md:14](../docs/RESEARCH_MAINLINE.md#L14). The per-track table gives distinct evidence and release gates at [docs/RESEARCH_MAINLINE.md:20](../docs/RESEARCH_MAINLINE.md#L20). README repeats the separation at [README.md:3](../README.md#L3) and rejects one aggregate GO/NO-GO at [README.md:128](../README.md#L128). The unified protocol provides separate comparison rules and execution gates at [docs/UNIFIED_ENTROPY_RATE_DISTORTION_PROTOCOL.md:113](../docs/UNIFIED_ENTROPY_RATE_DISTORTION_PROTOCOL.md#L113). No storage, lossy-quality, or hardware result is promoted across tracks.

2. **PASS - the intended minimization uses positive rate penalties.**

   The authoritative objective is

   ```text
   minimize D_task
          + lambda_i R_actual_index
          + lambda_s R_actual_sparse
          + lambda_c R_codebook
   ```

   at [docs/RESEARCH_MAINLINE.md:71](../docs/RESEARCH_MAINLINE.md#L71), including an explicit warning that a minus sign would reward larger streams at [docs/RESEARCH_MAINLINE.md:80](../docs/RESEARCH_MAINLINE.md#L80). The same positive-sign objective appears in [README.md:138](../README.md#L138), [CURRENT_METHODS_AND_RESULTS.md:19](../CURRENT_METHODS_AND_RESULTS.md#L19), [RANDOM_TERNARY_PQVQ_ANALYSIS.md:284](../RANDOM_TERNARY_PQVQ_ANALYSIS.md#L284), and [docs/UNIFIED_ENTROPY_RATE_DISTORTION_PROTOCOL.md:61](../docs/UNIFIED_ENTROPY_RATE_DISTORTION_PROTOCOL.md#L61). No negative rate reward was found.

3. **FAIL - the implementation distinction is correct in the authoritative method documents but not fully converged across summaries.**

   V2 does implement fitting-time entropy-constrained assignment, executable rANS, physical sparse streams, complete codebook/model/framing/padding/digest accounting, and a discrete codebook/lambda/correction sweep. It does not jointly optimize sparse and codebook penalties inside one end-to-end optimizer, as correctly stated at [docs/RESEARCH_MAINLINE.md:101](../docs/RESEARCH_MAINLINE.md#L101) and [docs/LOSSLESS_ENTROPY_CODEC_BOUNDARIES.md:235](../docs/LOSSLESS_ENTROPY_CODEC_BOUNDARIES.md#L235). Minor issue 1 prevents a full PASS because the consolidated/analysis summaries blur the ECVQ `-log2 p` proxy with physical `R_actual_index`.

4. **PASS - lossless V3 rates and near-bound scope reproduce.**

   Independent recomputation from `lossless_codec_results.csv` found 18 real, exact PASS codecs per projection. The minimum complete stream for every projection is `per_row_enumerative`:

   | Projection | Recomputed enumerative bpw | Recomputed `row_cluster_rans_k16` bpw | K16 minus enumerative |
   |---|---:|---:|---:|
   | Q | `1.2580859375` | `1.2756250000` | `0.0175390625` |
   | K | `1.1671875000` | `1.1852734375` | `0.0180859375` |
   | V | `1.1830078125` | `1.2010546875` | `0.0180468750` |

   Header, checksum, probability-model, framing, payload, and padding bits sum exactly to physical bytes for all six independently checked rows. These values match [docs/LOSSLESS_ENTROPY_CODEC_BOUNDARIES.md:93](../docs/LOSSLESS_ENTROPY_CODEC_BOUNDARIES.md#L93) and [CURRENT_METHODS_AND_RESULTS.md:379](../CURRENT_METHODS_AND_RESULTS.md#L379). The `0.0050-0.0054 bpw` near-bound statement is explicitly limited to the declared row-exchangeable/type-class model at [docs/LOSSLESS_ENTROPY_CODEC_BOUNDARIES.md:144](../docs/LOSSLESS_ENTROPY_CODEC_BOUNDARIES.md#L144), [docs/RESEARCH_MAINLINE.md:45](../docs/RESEARCH_MAINLINE.md#L45), and [README.md:132](../README.md#L132); no universal shortest-code claim was found.

5. **PASS - entropy-task-PQ V2 counts and quality gate reproduce.**

   Independent CSV grouping gives `405` candidate rows and `405` physical `.etpq` files, split `135` per Q/K/V. Grouping by `(projection, requested_k, lambda_ratio)` gives `45` unique fits and nine correction prefixes per fit. All `45/45` fits have every component converged; maximum recorded component iterations are `27` (Q, `K=16`, `lambda_ratio=1.0`, represented at [candidate_results.csv:91](../results/entropy_constrained_task_pq_v2_20260730/candidate_results.csv#L91)). The minimum selection-weighted NMSE values are Q `0.0535796334`, K `0.0152891212`, and V `0.0358043496`; all exceed `1e-2`. These independently recomputed values match [audit_summary.json](../results/entropy_constrained_task_pq_v2_20260730/audit_summary.json) and the claims at [docs/RESEARCH_MAINLINE.md:107](../docs/RESEARCH_MAINLINE.md#L107).

6. **PASS - hardwired success is no longer a storage-rate claim.**

   The mainline explicitly says the track no longer uses `1.58 bpw` as its success criterion at [docs/RESEARCH_MAINLINE.md:141](../docs/RESEARCH_MAINLINE.md#L141); README says the same at [README.md:138](../README.md#L138). Structural terms and Yosys generic cells are labeled as proxies, mapped standard-cell evidence is library/constraint specific, and system memory-traffic evidence remains absent/separate at [docs/RESEARCH_MAINLINE.md:135](../docs/RESEARCH_MAINLINE.md#L135), [CURRENT_METHODS_AND_RESULTS.md:468](../CURRENT_METHODS_AND_RESULTS.md#L468), and [docs/REVIEW_GATES.md:64](../docs/REVIEW_GATES.md#L64). The V/K mapped percentages are explicitly selected `16x128` pre-layout crops, not full-layer PPA, at [CURRENT_METHODS_AND_RESULTS.md:298](../CURRENT_METHODS_AND_RESULTS.md#L298) and [RANDOM_TERNARY_PQVQ_ANALYSIS.md:203](../RANDOM_TERNARY_PQVQ_ANALYSIS.md#L203).

7. **FAIL - one old future-tense statement remains.**

   No “unique codebook-centric mainline” or aggregate project GO/NO-GO was found. README's historical “full-layer VQ + hardwired codebook GO” row at [README.md:168](../README.md#L168) is scoped to that earlier combined design and does not override the present three-track verdict. Minor issue 2 is the sole stale “next method” conflict found.

8. **PASS - links, diff hygiene, and tests.**

   A local-link parser checked 79 relative Markdown targets across all eight requested documents; all 79 exist. `git diff --check` returned success with no output. The full regression suite reproduced the stated baseline: `225 passed, 1 skipped`; the only skip is the unrelated optional `networkx` check in `tests/test_signed_cse.py:30`.

## Independent Evidence

```text
git branch --show-current
  exp/vq_information_attribution

Independent lossless CSV recomputation
  rows=702; real exact PASS rows=54 (18 per projection)
  best Q/K/V codec=per_row_enumerative
  rates=1.2580859375 / 1.1671875 / 1.1830078125 bpw
  row_cluster_rans_k16=1.275625 / 1.1852734375 / 1.2010546875 bpw
  selected component-accounting identities=6/6 PASS

Independent entropy-task-PQ CSV/JSON recomputation
  candidates=405; stream files=405; projections=3 x 135
  unique fits=45; correction rows per fit=9
  converged fits=45/45; maximum component iterations=27
  min selection weighted NMSE:
    Q=0.05357963344994432
    K=0.015289121154863194
    V=0.03580434957025484
  projections meeting 1e-2=0/3
  canonical audit lossless decoded=54/54

Independent local Markdown link check
  local targets checked=79; broken=0

git diff --check
  exit 0; no output

python -B -m pytest -q -p no:cacheprovider -rs
  225 passed, 1 skipped in 6.57s
  skip: optional networkx is not installed
```

## Claim Boundary Audit

- **Exact storage:** properly limited to bit-exact complete same-source streams and the tested row-exchangeable model class. Per-row enumerative is the measured rate winner; row-cluster rANS/tANS is only a deployment candidate pending throughput/access benchmarks.
- **Task-aware lossy codec:** properly labeled Weak Positive / Mixed. Layer-crop output NMSE is not promoted to PPL or full-model quality, lossless codecs remain `D=0` anchors, and no tested point reaches the declared `1e-2` threshold.
- **Fixed-model hardwired compute:** functional construction, term proxy, Yosys generic mapping, standard-cell mapped evidence, and system memory traffic remain distinct. No whole-layer, post-layout, silicon-power, or universal PPA claim was found.
- **Historical results:** shared-decoder sub-`1.58` and combined VQ/hardwire GO/NO-GO labels are retained as scoped historical experiments, not reused as current cross-track acceptance gates.
- **Cross-track promotion:** none found. The two findings concern implementation-stage wording and chronology, not promotion of a positive result between tracks.

## Recommended Next Step

Before treating `docs/RESEARCH_MAINLINE.md` as the release authority, make two narrowly scoped documentation corrections without changing results:

1. In `CURRENT_METHODS_AND_RESULTS.md` and `RANDOM_TERNARY_PQVQ_ANALYSIS.md`, name the fitting term as the ECVQ occupancy/code-length proxy `-log2 p(i)` and reserve `R_actual_index` for the physically encoded model/framing/rANS stream used in complete-rate selection.
2. Put the attribution-screening recommendation in historical tense and distinguish the completed entropy-task-PQ/sparse work from still-unimplemented additive-codebook or lattice/trellis directions.

Then rerun the Markdown-link check, `git diff --check`, and the focused documentation/codec tests, and perform a narrow read-only rereview of only these two findings. No experiment regeneration is required.
