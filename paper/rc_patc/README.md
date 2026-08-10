# RC-PATC Paper Project

> **Historical status (2026-08-10): PARKED / superseded as the project
> mainline.** This working draft predates the adverse Source-Function transfer
> result and the accepted Information-to-Topology decision. It is retained to
> preserve the paper-development attempt and its evidence contracts. It must
> not be read as the repository's current scientific conclusion. See
> [Research History](../../RESEARCH_HISTORY_LEDGER.md) and
> [Source-Function Mainline Decision](../../docs/SOURCE_FUNCTION_MAINLINE_DECISION.md).

This project turns the verified BitNet source-coding and task-tolerance results into an
evidence-bounded working paper inspired by, but technically distinct from, BiSCo-LLM.

## Current Status

- Working title: **What Survives Ternarization? Row-Conditioned, Projection-Adaptive Coding for Native BitNet Weights**
- Method shorthand: **RC-PATC**
- Decision status: historical prototype; no longer the accepted novelty core
- Manuscript: `paper/main.tex`
- Built paper: `paper/build/main.pdf`
- Chinese direction summary: `PAPER_DIRECTION_SUMMARY_ZH.md`
- Numerical evidence index: `paper/results/verified_results_manifest.csv`
- Claim-to-evidence contract: `paper/brief/evidence-matrix.csv`
- Open experiment contract: `paper/notes/design/experiment-matrix.csv`
- Independent audit: `paper/reviews/paper_review.md`

Verified findings and arithmetic-only supported points are explicitly separated from open
cross-layer, second-model, unified-container, and runtime experiments. The current manuscript
makes no inference-speed, hardware-PPA, cross-model superiority, or full-system completion claim.

## Build

From `paper/`:

```powershell
tectonic main.tex --outdir build --keep-logs --keep-intermediates
```

Tectonic currently emits a harmless local Fontconfig warning and a few underfull-box warnings;
the six-page PDF has no undefined citations, undefined references, or overfull boxes.
