# Review Report

## Verdict

**PASS WITH REVIEW-PROCESS LIMITATION**

The implementation, published result tables, RTL source boundary, and claims
pass the local fallback audit after remediation of the findings below. No
unresolved major functional or result-accounting issue was found.

The mandatory independent reviewer could not be started in this environment.
Claude and Gemini CLIs were unavailable. Three Codex CLI attempts stopped
before model inference because the installed CLI/configuration requested an
unsupported reasoning level or a model unavailable to the current ChatGPT
account. This report therefore records the required local review checklist
fallback and must not be represented as an independent subagent opinion.

## Major Issues

None unresolved.

## Remediated Findings

1. **Product-VQ index entropy mixed independent component streams.**
   `scripts/analyze_index_entropy.py` previously flattened all product
   component indices before computing the auxiliary entropy-table fields.
   The primary `practical_bpw` rows already used correct component-wise rate
   accounting, so the 2,400-row rate/quality verdict was unaffected.
   The script now sums entropy and fixed width across independent component
   streams. A regression test was added, and `results/vq_index_entropy.csv`
   was regenerated on server 210 from all 600 retained VQ artifacts. All 72
   product rows now match the no-escape primary rate table exactly.

2. **Published VCS rows contained workstation-absolute paths.**
   `scripts/run_codebook_vcs.py` now emits repository-relative testbench and
   RTL source paths. The four archived VCS rows were reparsed without rerunning
   simulation, and the public result table no longer exposes local paths.

3. **Packed-ternary storage assumption needed an explicit boundary.**
   Documentation now states that codebook and escape payloads are charged at
   `log2(3)` bits/trit under efficient packed base-3 storage. No serialized
   bitstream codec or measured file-size result is claimed.

## Minor Issues

- One legacy exact COPY/NEG test is skipped because optional `networkx` is not
  installed. The VQ, RTL generation, VCS parsing, synthesis parsing, and Pareto
  tests are not skipped.
- Local ChiselSim remains unavailable because of the Windows/POSIX simulator
  launcher environment. CIRCT emission and independent VCS validation pass.
- A full Yosys formal-equivalence run did not converge within the attempted
  runtime. No formal-equivalence claim is made; exact mapping reconstruction,
  Python oracles, and VCS four-state checks are the functional evidence.

## Checklist Evidence

- Ternary loaders reject values outside `{-1, 0, +1}`.
- Weight, codebook, index, mapping, calibration, and generated RTL hashes are
  recorded and checked at artifact boundaries.
- Activation-aware training uses a recorded calibration prefix; layer-output
  evaluation uses the held-out second half.
- Escape-enabled rows do not inherit no-escape PPL or hardware evidence.
- Signed CSE reconstructs each generated codebook exactly before RTL emission.
- Production hardwired VQ RTL has no runtime scalar-weight port, file I/O,
  `initial`, simulation system task, DPI, or dynamic-array shortcut.
- VCS reports 34,304 expected and observed comparisons with zero mismatch.
- Yosys passes 7/7 selected designs.
- Design Compiler passes 9/9 codebook engines and 11/11 integrated VQ rows;
  five scalar baselines remain explicitly classified as `WARN`.
- The system table has 2,400 rows, 2,218 below 1.2 bpw, zero joint
  rate/output-NMSE passes, and zero overall GO candidates.
- Hardware area break-even is reported separately from software quality. No
  post-layout PPA, physical power, or successful sub-1.58-bit inference claim
  is made.
- Local regression: 86 tests PASS, 1 optional legacy test SKIP.
- `python -m compileall -q scripts tests` passes.
- Secret scan and production-RTL simulation-construct scan find no matches.

## Recommended Next Step

Treat the current branch as a reproducible negative model-quality result with
a conditional high-reuse hardware mechanism. The next experiment should
jointly sweep smaller `K`, projection-specific `d/K`, and hierarchical or
frequency-aware selectors, and should only advance hardware-positive points
that first pass the held-out output and perplexity gates.
