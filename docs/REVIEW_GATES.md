# Review Gates

Every development change involving Python, Chisel, RTL, mappings, testbenches,
EDA automation, result-generation code, or release-level scientific claims
requires one independent read-only review before completion.

## Reviewer Scope

The reviewer checks:

1. Ternary values are exactly `{-1, 0, +1}` after the stated conversion.
2. Weight, codebook, index, mapping, and calibration hashes identify the exact
   tested artifacts.
3. VQ block assignment uses only weight blocks and the declared training
   objective. Evaluation activations, outputs, labels, and target answers do
   not leak into training or mapping.
4. Activation-aware rows name the calibration dataset, split, covariance
   approximation, sample count, and calibration hash.
5. `practical_bpw` includes fixed or coded indices, codebook payload,
   metadata, escape bitmap, and exact escape payload. The report discloses
   the `log2(3)` packed-ternary assumption, and ideal index entropy is never
   substituted for the complete accounting model.
6. Escape correction stores only explicitly accounted exact blocks and does
   not silently alter non-escaped codewords.
7. Signed CSE reconstructs every codebook coefficient exactly and consumes
   only source terms that match the selected signed expression.
8. Python direct, Python CSE, width-aware CSE, Chisel, selectors, integrated
   VQ tiles, and testbenches use the same signed-width and lane contract.
9. Production RTL contains no runtime scalar weight memory, `initial`, file I/O,
   dynamic arrays, simulation system tasks, or black-box shortcut.
10. VCS pass rows contain exact test and comparison counts, a pass marker, zero
    mismatch markers, and successful simulator/wrapper return codes.
11. EDA file lists contain only the selected source closure and the Tcl top
   matches the design module.
12. Area, power, timing, and full-layer claims do not exceed the actual
    evidence. Yosys generic cell counts are not presented as standard-cell PPA.
13. Structural term reduction is never presented as mapped area reduction.
14. Intentional unconnected input warnings are accepted only for complete
    all-zero activation lanes that are unused in source RTL.
15. Constant-output warnings are accepted only for a complete result
    lane whose generated RTL explicitly drives the corresponding all-zero
    codeword from a constant-zero source.
16. Cross-codeword output aliases or input/output feedthroughs are accepted
    only inside a generated codebook engine with matching source hash and
    complete independently assigned output lanes. The selector and top-level
    outputs remain subject to the stricter lane-local audit.
17. All reported pass counts and hashes agree with machine-readable results.
18. Each mapping hash is recomputed from the final canonical JSON after case
    identity and weight hash fields are present.
19. A Design Compiler `VO-4` warning is accepted only when the emitted
    netlist contains pure wire-to-wire continuous assignments and no `tran`
    primitive or logic expression.
20. The conclusion keeps software quality gates, codebook-engine synthesis,
    integrated selector amortization, and overall go/no-go separate.
21. Exact storage, task-aware lossy coding, and fixed-model hardwired compute
    retain separate objectives, baselines, artifacts, and verdicts. Evidence is
    never promoted across tracks.
22. The exact-storage winner is selected from complete same-source executable
    streams joined by full source digest. The nominal `log2(3)` rate is only a
    raw reference.
23. A lossy objective uses positive rate penalties in minimization form and
    distinguishes terms optimized during fitting from discrete choices swept
    and selected afterward.
24. Hardwired compute does not claim sub-`1.58 bpw` storage. Structural counts,
    generic synthesis, mapped standard-cell evidence, and system memory-traffic
    evidence remain separately labeled.
25. A preregistered model-quality run is fail-closed to the unique selected
    row, selected/candidate table digests, source/reconstruction/stream
    digests, complete bits/bytes/bpw, checkpoint manifest and dtype, dataset
    and token-sequence digests, sequence count/length, and scenario list.
    Differing CLI assertions fail before inference, and every temporary model
    substitution restores the original parameter on success and exception.

The legacy exact COPY/NEG review additionally checks that reuse is tile-local,
exact, and independent of activations or outputs.

## Output

The single reviewer writes a stage-specific report under `reviews/` or, for
legacy flows, the following default path:

```text
reports/review_report.md
```

Findings are listed by severity with location, evidence, impact, and action.
Any accepted finding is fixed and the affected checks are rerun before the
repository is published.
