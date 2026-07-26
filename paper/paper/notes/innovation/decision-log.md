# Innovation Decision Log

## Log
- 2026-07-26: Rejected a broad "random ternary weights are compressible by
  logic" framing. Exact COPY/NEG reuse is strongly tile-size dependent, and
  previous aggregate logic-memory rows do not beat 1.58 bpw.
- 2026-07-26: Retained activation/Hessian-aware VQ because existing held-out
  layer-output results outperform weight-only objectives, but classified it as
  prior-art-grounded rather than novel by itself.
- 2026-07-26: Measured an exploratory full-q_proj upper bound in which the V2
  representation plus an ideal exact residual costs 1.54479 bpw; a practical
  mask-plus-value estimate costs 1.55575 bpw. These remain hypotheses until a
  complete serializer reproduces the rate.
- 2026-07-26: Compared correction families on a q_proj crop. Sparse sensitive
  correction reaches output NMSE below 1e-3 near a 1% correction budget, while
  weighted low rank requires roughly rank 64 for the same threshold. Low rank
  was moved from the main route to an ablation.
- 2026-07-26: Selected I1, synthesis-calibrated per-region routing, as the only
  plausible primary contribution. Added hard kill conditions for complete codec
  rate, held-out quality, and mapped hardware non-regression.
- 2026-07-26: Completed exploratory V3 six-projection complete-stream accounting.
  Exact hybrid streams are below 1.58 bit/weight only for Q and K, and zero of six beat the
  measured direct lossless ternary stream. Reframed C3 as a negative accounting
  result rather than a compression win.
- 2026-07-26: Completed exploratory V3 weighted low-rank ranks 1--256. Q and V need rank 96
  (3.24 factor bit/weight) and K needs rank 64 (2.16 bit/weight) to cross the
  held-out NMSE gate; sparse residual deltas are only 0.061--0.075 bit/weight.
- 2026-07-26: Completed exploratory V3 Chisel/RTL and mapped synthesis controls. Exact-residual
  area changes range from +2.984% on Q to -4.355% on a zero-heavy K crop; a K
  window without zero output rows regresses by 0.140%. The fitted cost model has
  grouped sign accuracy 0.714 and is marked non-transferable.
- 2026-07-26: Added TOM and the ISPASS 2026 LUT-generator paper to the closest
  prior art. TOM already synthesizes ternary weights as standard-cell logic and
  uses synthesis CSE; Unrolling TNN already stores fixed ternary weights in
  routing. Removed any novelty claim for direct hardwiring or logic CSE.
- 2026-07-26: Recast I1 as a three-domain characterization of complete rate,
  task distortion, and mapped hardware opportunity. The publishable conclusion
  is Mixed and localized, not a globally positive hybrid-compression claim.
- 2026-07-27: Replaced V3 selection with a strict 4/2/2 sequence-disjoint
  calibration/selection/final-test protocol and reproduced all six published
  artifacts from calibration-only importance. Only K is below 1.58 bit/weight;
  zero of six exact streams beat direct lossless coding. Exactly one selected K
  sparse correction candidate sees final test; each predeclared base is reported
  once on final test without using that metric for selection.
- 2026-07-27: Completed ten matched V4 DC runs with verified
  `compile_ultra -no_autoungroup` and one-source closures. Area change spans
  -17.298% for the selected V crop to +17.941% for K. Q is near neutral, O
  collapses exactly, and all report-health checks pass. Raw status remains seven
  `PASS_WITH_WAIVER` plus three explained `WARN` rows. V3 surrogate results are
  retained only as a rejected exploratory model.
