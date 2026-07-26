# Innovation Candidates

Each candidate is intentionally narrower than the combined system. Individual
ingredients already have close prior art; novelty must come from a falsifiable
integration and its evidence, not a renamed component.

## Candidate Table

| ID | Candidate | Gap vs prior work | Key references | Evidence plan | Risks / objections | Status |
|---|---|---|---|---|---|---|
| I1 | Three-domain characterization of already-ternary fixed-model fabrics | Prior work separately optimizes rate-distortion or hardware; the measured relationship among complete stream rate, held-out task distortion, and mapped exact reuse on native ternary LLM weights remains unclear | GPTVQ; AQLM; Unrolling TNN; TOM; Geens et al. | EXP-01, EXP-03, EXP-08, EXP-12 | Characterization may be viewed as narrow; preserve negative results and provenance | selected |
| I2 | Synthesis-gated per-region routing with direct fallback | Structural predictors produce false positives and the fitted mapped-cost model does not transfer reliably | LogicNets; TOM; Geens et al. | EXP-07, EXP-08, EXP-09 | Current synthesis corpus is small; unsynthesized tiles must fall back to direct | supporting |
| I3 | Complete exact residual codec against a measured direct ternary stream | Existing repository results used analytical description length and omitted a deployable stream | SqueezeLLM; SpQR; Shannon source coding | EXP-01, EXP-11 | A sub-1.58 result can still lose to entropy-coded direct ternary | supporting |
| I4 | Calibration-sensitive sparse versus low-rank correction for ternary VQ | Both correction families are known, but their relative rate on pretrained native ternary residuals is not characterized | SqueezeLLM; SpQR; CALDERA; QERA | EXP-04 | Layer-output NMSE does not establish full-model quality | supporting |
| I5 | Exact COPY/NEG and Signed-CSE hardwiring | Fixed-weight unrolling, standard-cell ternary ROM, and synthesis CSE are established | Unrolling TNN; LUTNet; LogicNets; TOM | EXP-06, EXP-08 | Relation incidence is much larger than mapped benefit | baseline-route |

## Selection Notes
- Chosen primary contribution: I1, a bounded empirical characterization rather
  than a claim that any individual codec or hardware primitive is new.
- I2 is a conservative policy implication. The current synthesis model is
  explicitly non-transferable, so direct fallback is mandatory outside measured
  or re-synthesized regions.
- I3 and I4 are enabling evidence. I5 is a prior-art-grounded baseline route;
  its negative regions are as important as the localized positive V crop.
