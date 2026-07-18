# GitHub Sync Release Review

## 2026-07-18 Post-Sync Verification

### Status

**PASS - the final independent review finding is resolved.**

The task's only active Review Agent rechecked the default branch against the
published CSV/JSON evidence and found no blocker or major issue. Its one minor
finding was that the signed percentage convention in the standalone DLG-CIM
summary could be read backwards. The summary now states the physical direction
directly: mapped area and vectorless power grow while mapped delay improves.

The post-sync verification also confirmed that local `main`, `origin/main`,
and GitHub `main` matched before this clarification; all repository-local
Markdown links were valid; no credential, private key, checkpoint, `.npz`, or
cache payload was tracked; and the largest tracked file remained below
GitHub's per-file limit.

Local regression discovered 123 tests: 122 passed and the cost-aware COPY/NEG
test was skipped because the optional `networkx` dependency was unavailable.
The release-environment 123/123 statement remains correctly qualified in the
README.

### Major Issues

None.

### Minor Issues

None remain after the Signed CSE wording clarification.

## 2026-07-18 Consolidation Review

### Status

**PASS - no release-blocking issue remains.**

The task's single Review Agent independently audited the checked-in evidence,
then reviewed the final documentation diff. It confirmed the method lineage,
key aggregates, warning/waiver states, and claim boundaries without editing
the repository.

### Major Issues

None.

### Minor Issues

None remain after revision.

### Resolved Findings

- Distinguished raw segment `reuse_ratio` from
  `nonzero_weighted_reuse`; the tile-8 shuffle-null median is reported as
  `Z=0.9704`.
- Replaced the stale `Current` labels on stage-specific Signed-CSE reports and
  added a repository-wide method/result overview.
- Preserved `PASS_WITH_WAIVER` for all 11 hierarchical-VQ DC rows and `WARN`
  for the five runtime-scalar DC comparison rows.
- Relabeled the selected perplexity evidence as single-projection model-level
  evaluation rather than an all-layer end-to-end deployment.
- Corrected the publication statement: original checkpoints and training
  payloads are absent, while generated source and RTL intentionally retain
  selected fixed ternary codebooks and weight crops.
- Documented the `inf`/`nan` sentinel semantics in the three affected
  machine-readable tables.
- Sanitized private server paths from the edited entry-point documentation and
  made the cross-stage overview links clickable.
- Corrected the regression count to 123 discovered tests: 122 PASS and one
  environment-dependent SKIP.

### Checks Performed

- Hardware/VQ and streaming Python suites: 123 discovered, 122 PASS, 1 SKIP.
- `git diff --check`: PASS.
- Local Markdown link validation: PASS.
- Machine-readable assertions for initial q-proj tile-8 reuse, strict reuse
  aggregates, 2,218/2,400 VQ rate rows, and zero VQ joint passes: PASS.
- Credential/private-key scan over the release tree: no match.
- Edited entry documents contain no private server IP or `/home/<user>` path.
- Largest tracked file is the pre-existing
  `results/legacy_shared_decoder/per_block.csv` at 17.94 MiB, below GitHub's
  per-file hard limit; no new large artifact is introduced.

### Recommended Next Step

Commit the documentation-only consolidation, push its review branch, and
fast-forward `main` so the default GitHub view exposes the complete linear
method history.

---

*The sections below preserve the historical first-publication review.*

## Status

**PASS - no release-blocking issue remains.**

The current staged snapshot closes the previous evidence and reproducibility gaps without changing the already-audited functional conclusions. Yosys results now have machine-readable tables and provenance, all generator scripts parse and expose the documented CLI, helper imports are compatible with the generated output package, reproduction output is ignored, and no new functional or claim-boundary blocker was found.

## Major Issues

None.

## Minor Issues

### [P3] Exact original Yosys version and generated Chisel source hashes were not retained

- **Location:** `results/synthesis/yosys_provenance.json:5-9,27-39`
- **Evidence:** Provenance explicitly records that the original Yosys version was not captured and that generated Chisel RTL is not retained in Git. The current executable version is correctly labeled as a later check, not proof of the original version.
- **Impact:** Exact bit-for-bit reproduction of the historical Chisel synthesis rows is limited, but the limitation is transparent and the rows are not used for a PPA-positive claim.
- **Recommendation:** Future runs should archive `yosys -V` and SHA256 values for every synthesized source before deleting generated RTL.

## Resolved Findings

- **RESOLVED [P1] Yosys evidence gap:** `results/synthesis/yosys_synth_summary.csv`, `yosys_synth_deltas.csv`, and `yosys_provenance.json` are staged. Documentation now uses repository-relative artifact paths and explicitly excludes regenerable raw logs/netlists.
- **RESOLVED [P2] Legacy dependencies:** `requirements-legacy.txt` includes the base requirements plus scikit-learn, matplotlib, and PyEDA; `docs/REPRODUCIBILITY.md` distinguishes current and legacy installation commands.
- **RESOLVED [P2] Generated helper imports:** both flows create `agents/__init__.py`, copy the required implementation modules, and emit helpers that insert the output root into `sys.path` before importing `agents.*`.
- **RESOLVED [P2] Chisel switch:** `argparse.BooleanOptionalAction` exposes both `--include-chisel` and `--no-include-chisel`.
- **RESOLVED [P2] Custom Yosys designs:** repeatable `--design NAME,FAMILY,KIND,TOP,SV` arguments are parsed, kind-validated, resolved under `--root`, and documented with the direct/pair family requirement.
- **RESOLVED [P2] Generated output hygiene:** `.gitignore` contains `/work/`; `git check-ignore` confirms the synthetic smoke artifacts are ignored.
- **RESOLVED [P3] Artifact path normalization:** hardwire metadata uses repository-relative paths and `external://`; reuse CSV uses `generated://`; scripts no longer contain private absolute defaults. The staged legacy `results.csv` and `per_block.csv` now use `external://models/...` for every `model_dir`, with their original 1,620 and 102,528 data-row counts preserved.
- **RESOLVED [P3] License ambiguity:** README explicitly states that no license has been selected and that redistribution rights must not be assumed. No license was invented by the publisher.

## Checks Performed

- Reviewed only the current staged fix set and synthetic smoke outputs. The 15 MB `per_block.csv` was not rescanned.
- Parsed all five staged Python scripts with `ast`; all passed.
- Executed staged `--help` for the minimal, hardwire, Chisel, Yosys, and legacy scripts; all exited successfully.
- Confirmed Yosys help exposes `--include-chisel`, `--no-include-chisel`, and repeatable `--design NAME,FAMILY,KIND,TOP,SV`.
- Recomputed both Yosys delta rows from `yosys_synth_summary.csv`:
  - Python SV: cells `+3.295896%`, transistor proxy `-0.849852%`, LTP `+2` levels.
  - Chisel: cells `-0.050666%`, transistor proxy `-0.199015%`, LTP `-1` level.
- Verified the Python direct and pair source SHA256 values in `yosys_provenance.json` exactly match the staged RTL files.
- Confirmed the Yosys report's four design rows, two delta rows, proxy caveat, and repository-relative artifact paths match the new CSV/provenance files.
- Inspected `work/smoke` output: minimal weight audit, Python equivalence, RTL generation, and static synthesizable-subset checks report PASS; hardwire Python equivalence reports PASS. Full RTL simulation remains honestly marked PARTIAL/STATIC_ONLY because no local simulator was used.
- Confirmed smoke output contains all three helpers, `agents/__init__.py`, and copied minimal/hardwire agent modules. Helper source inserts the output root before importing those modules; generated `agents` bytecode confirms that package imports were exercised.
- Confirmed `/work/` ignores the smoke tree.
- Confirmed `requirements-legacy.txt` and its documentation match imports used by the historical experiment.
- Stream-checked the two staged legacy CSVs: `results.csv` has 1,620 data rows and `per_block.csv` has 102,528; both have zero `/home/` values and every nonempty `model_dir` starts with `external://models/`.
- Confirmed current functional metadata and reuse CSV paths are normalized. No EDA credential, password, token, private key, or private EDA host was introduced by the fixes.
- Inherited the prior passed checks unchanged, as requested: 300/300 Python equivalence, 110/110 hardwire equivalence, weight/mapping/RTL SHA consistency, legacy aggregate Negative with no non-raw row below 1.58 bpp, and DC deltas with both timing runs failing constraints.
- Claim boundaries remain professional: Yosys values are technology-light proxies, DC timing is not converged, and no area, power, timing, full-layer PPA, or sub-1.58 compression success is claimed.

## Recommended Next Step

Stage this updated review report, inspect the final staged diff, then commit and push the first GitHub publication. Stronger Yosys provenance can be added in future runs without blocking this release.
