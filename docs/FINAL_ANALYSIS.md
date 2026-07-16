# Final Analysis

## 1. What The Experiment Establishes

The fixed-model ternary flow is functionally validated:

```text
real BitNet tensor
  -> deterministic ternarization
  -> exact Direct/COPYNEG/Signed CSE mapping
  -> Python and Chisel reference checks
  -> synthesizable SystemVerilog
  -> VCS and Design Compiler validation
```

All production datapaths are combinational fixed-function arithmetic. Weights
are not runtime ports, memories, or address-decoded objects.

## 2. Is COPYNEG Learned Structure Or Random Collision?

The broad result is collision-limited, with local exceptions.

At tile 8, mean raw segment reuse is 26.97%, but useful nonzero-weighted reuse
is only 9.76%. At tile 16, useful reuse falls to 0.355%, and it is effectively
zero by tile 64/128. The residual raw reuse at long tiles comes from all-zero
segments that remove no arithmetic.

Against a strict per-row ternary-histogram-preserving null, tile-8 median
useful-reuse Z-score is 0.97. Eighteen of 48 crops exceed `Z=2`, while eight
are below `Z=-2`. Some real tensors contain local excess motifs, but the
aggregate data does not support a model-wide exact segment codebook.

Conclusion:

```text
Broad exact COPYNEG opportunity: Negative
Short-tile local opportunity:    Positive/Mixed
```

## 3. Does Signed CSE Improve Real PPA?

Signed CSE is structurally strong but not an aggregate mapped PPA win.

The FA-equivalent proxy falls by 37.8% to 42.6% across tile 8 to 32. Under the
controlled standard-cell sweep, however:

- mean mapped area increases by 5.56% at tile 8 and 3.60% at tile 16;
- mean vectorless power increases by 11.45% and 11.36%;
- mean combinational delay improves by 11.97% and 9.83%;
- delay improves in 15/18 case/tile points;
- area improves in only 1/18;
- vectorless power improves in 0/18.

The synthesis tool is not ignoring the structure. It prunes zero terms,
propagates constant coefficients, re-associates arithmetic, maps balanced
trees, and sometimes keeps a shallower shared DAG. It also inserts or
duplicates cells to satisfy fanout and Boolean mapping, which erases the
structural area estimate.

Conclusion:

```text
Signed CSE structural opportunity: Positive
Mapped delay direction:           Mostly Positive
Mapped area/power direction:      Negative on average
Aggregate PPA claim:              Not supported
```

## 4. Which Tiles And Layers Are Most Suitable?

Exact COPYNEG should be restricted to short row tiles, primarily tile 8, and
selected by positive mapped-cost evidence rather than pair count.

Signed CSE is less tile-fragile because it shares partial row patterns. Its
structural proxy is positive across all studied layers and projections, but
mapped behavior remains case-dependent. The strongest sampled delay points
occur in layer-20 q/v projections, while layer-0 down/o and one layer-20 k
case show delay regressions.

This variability argues for per-region selection:

```text
Direct fallback
  + optional exact COPYNEG when library-cost-positive
  + optional Signed CSE when delay/area/fanout constraints are satisfied
```

A single global sharing policy is not justified by the current data.

## 5. Is Fault Amplification Acceptable?

The current experiment bounds, but does not sign off, fault risk.

- ordinary term and row-tree nodes have `A_g=1`;
- mean Signed CSE shared-node amplification is `3.27365`;
- maximum observed shared-node amplification is `11`;
- maximum normalized shared-node output error is `3.787662e-6` for the tested
  unit-error arithmetic model.

The fanout cap prevents unbounded common-mode propagation, but no product
reliability target, FIT budget, physical fault model, or task-level accuracy
study has been applied. The result is suitable for architectural screening,
not a reliability claim.

## 6. Full-Layer Interpretation

The repository includes a real full-input-width q-projection row probe and a
first-order row-replication estimate in
[SYNTHESIS_ANALYSIS.md](SYNTHESIS_ANALYSIS.md). The estimate is useful for
order-of-magnitude logic scale only.

It excludes:

- full-layer routing and congestion;
- high-fanout buffering across output rows;
- placement and clocking;
- physical timing closure;
- signoff power.

No full-layer physical PPA claim is made.

## 7. Recommended Next Experiment

Do not move directly to larger exact groups. The next controlled experiment
should be:

1. Calibrate per-expression cost from the current SCC28 synthesis data.
2. Select CSE nodes with explicit area, delay, distance, and fanout penalties.
3. Permit the Direct fallback at row/expression granularity.
4. Re-synthesize the same fixed crop set and the full-width row probe.
5. Add optional pipeline cuts only as a separate, latency-controlled study.
6. Proceed to placement-aware analysis only if mapped area or power becomes
   consistently positive without losing the delay result.

Train-aware logic regularization is still scientifically promising, but the
current exact post-training study first needs a synthesis-calibrated selector.

## 8. Final Verdict

```text
Functional fixed-model hardwire flow: PASS
Exact COPYNEG as broad redundancy:    Negative
Signed CSE as exact arithmetic DAG:   Valid and structurally Positive
Current mapped delay opportunity:     Positive/Mixed
Current mapped area/power benefit:    Negative
Fault result:                         Bounded, not signoff
Proceed to cost-aware adaptive DAG:   Yes
Proceed to broad PPA claim:           No
```
