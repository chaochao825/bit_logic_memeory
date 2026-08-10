# Ternary VQ/PQ Information-Attribution Protocol

## 1. Research question

For a fixed ternary BitNet matrix, determine whether the measured VQ/PQ
rate-distortion gain comes from:

1. the one-symbol marginal distribution;
2. row-wise heterogeneity and zero-mask geometry;
3. short-vector dependence in the trained weight coordinates;
4. alignment between quantization error and the layer's activation/Fisher metric;
5. generic lossy rate-distortion coding that would also work for an iid source.

The experiment is an attribution study, not a new compression benchmark. It
must not convert an observed correlation into an additive percentage
decomposition unless the controls identify such a decomposition.

## 2. Literature-derived design constraints

- Shannon's fidelity-criterion formulation establishes that a memoryless
  random source can have a rate below its lossless entropy whenever nonzero
  distortion is permitted. Random appearance therefore does not imply poor
  lossy compressibility: [Shannon, 1959](https://ieeexplore.ieee.org/document/5311476).
- Entropy-constrained VQ jointly trades index entropy against distortion. A
  fixed `log2(K)` index rate and an entropy-coded rate are different operating
  models and must be reported separately:
  [Chou, Lookabaugh, and Gray, 1989](https://doi.org/10.1109/29.17498).
- Product Quantization factorizes a high-dimensional codebook into a Cartesian
  product of smaller codebooks. Its main representational advantage is not an
  assumption of adjacent-weight smoothness:
  [Jegou, Douze, and Schmid, 2011](https://doi.org/10.1109/TPAMI.2010.57).
- GPTVQ uses the Hessian of layer-output reconstruction error, while AQLM
  optimizes multi-codebook representations using calibration inputs and
  block-level objectives. A weight-MSE-only PQ baseline is therefore
  insufficient for measuring functional redundancy:
  [GPTVQ](https://arxiv.org/abs/2402.15319),
  [AQLM](https://arxiv.org/abs/2401.06118).
- QuIP and QuIP# deliberately apply incoherence processing before structured
  high-dimensional quantization. This is a direct warning against assuming
  that trained coordinate structure must make VQ easier than a randomized
  control: [QuIP](https://arxiv.org/abs/2307.13304),
  [QuIP#](https://arxiv.org/abs/2402.04396).
- QTIP separates effective quantization dimension from an exponentially large
  explicit VQ codebook using a trellis. VQ codebook size is therefore a method
  limitation, not evidence that the source lacks a useful rate-distortion
  representation: [QTIP](https://arxiv.org/abs/2406.11235).
- VPTQ, SqueezeLLM, and SpQR motivate second-order metrics and selective
  residual/outlier protection, but none implies that an exact residual is
  losslessly compressible below the source entropy:
  [VPTQ](https://arxiv.org/abs/2409.17066),
  [SqueezeLLM](https://arxiv.org/abs/2306.07629),
  [SpQR](https://arxiv.org/abs/2306.03078).

## 3. Source controls

All finite-sample controls preserve the global counts of `-1`, `0`, and `+1`
exactly. This removes marginal drift as an explanation for their rate
differences.

| Source | Exactly preserved | Deliberately destroyed | Identifiable contrast |
|---|---|---|---|
| `real` | all observed structure | nothing | reference |
| `matched_marginal_iid` | global trit histogram | row marginals, zero geometry, local dependence, task-coordinate alignment | broad non-marginal effect |
| `per_row_shuffle` | every row's trit histogram | column order, local vectors, task-coordinate alignment | ordering/dependence plus alignment |
| `zero_mask_sign_shuffle` | exact zero mask and each row's sign counts | sign organization and sign/task alignment | sign organization conditional on zero geometry |

`matched_marginal_iid` is implemented as a uniform random permutation of all
observed trits. It is the iid null conditional on the empirical counts: it is
exchangeable rather than strictly independent, with a finite-population
dependence of order `1 / number_of_weights`.

The controls overlap. In particular, `real - per_row_shuffle` is not a pure
local-correlation effect because shuffling also breaks alignment with the fixed
activation metric. Report paired contrasts and difference-in-differences; do
not add them into a claimed 100% attribution.

## 4. Methods and rates

The executable comparison contains:

1. deterministic ternary scalar mappings, enumerating all 27 maps from
   `{-1,0,+1}` to `{-1,0,+1}`;
2. shared ternary VQ over vectors of width 16;
3. Product VQ over width-16 vectors with width-4 subspaces;
4. task-aware Product VQ using calibration-only row Fisher weights and
   within-vector activation covariance blocks;
5. exact sparse residual streams for every approximate representation;
6. direct packed-base-3 lossless streams.

Primary rate is the measured size of a canonical decodable stream containing:

```text
fixed binary header
+ packed ternary codebook
+ fixed-width indices
+ optional Rice-coded residual positions and 2-bit residual values
```

The experiment also reports:

- index-entropy model rate;
- zlib-wrapped complete stream rate;
- packed direct ternary rate;
- codebook, index, header, and residual components.

The primary matched-rate selector never compares a theoretical entropy rate to
a fixed-width executable stream. The analytical rate-distortion curve is shown
as a bound, not as an implemented codec.

## 5. Distortion metrics

For every candidate, report:

```text
weight Hamming distortion
weight MSE
unweighted layer-output error energy and NMSE
Fisher-row-weighted layer-output error energy and NMSE
```

For weight error `E = W_hat - W`, task-aware PQ approximates:

```text
sum_i g_i E_i H E_i^T
```

using calibration-only `g_i` and block-diagonal submatrices of
`H = X^T X / samples`. It ignores covariance across width-16 groups and across
PQ subspaces. It must be described as a block-diagonal activation-covariance
proxy, not as a full Hessian implementation.

For synthetic controls, the real activation and Fisher metric is held fixed.
This tests source geometry under one deployment metric. A shuffled or iid
matrix is not a coherent language model, so its task NMSE is an attribution
probe rather than model-quality evidence. Report absolute error energy as well
as normalized error because the synthetic reference energy changes.

## 6. Split discipline

Use the existing sequence-disjoint task-signal artifact:

```text
calibration: fit covariance and task-aware codebooks
selection: choose the candidate under each predeclared rate target
final test: evaluate only the selected winner
```

Selection is performed independently on two tracks:

```text
weight-MSE track: isolates source representation quality
task-weighted-output track: measures deployment-metric quality
```

Candidate tables must not contain final-test metrics. A candidate selected at
several rate targets may reuse one cached final-test evaluation.

## 7. Hypotheses and contrasts

### H1: generic rate-distortion gain

At the same complete rate, VQ/PQ should produce nonzero distortion reduction on
all four sources. Similar real and matched-null curves support generic lossy
coding rather than learned source dependence.

### H2: trained-coordinate source structure

For weight-MSE PQ at a fixed rate, lower real-source weight distortion than the
null distribution indicates source dependence beyond the preserved marginal.
Each null family answers a different, overlapping question.

### H3: functional alignment

For each source realization, compute:

```text
task-aware gain = PQ final-test weighted NMSE
                - task-aware-PQ final-test weighted NMSE
```

Then compare the real gain with the null distribution. This
difference-in-differences is stronger evidence for task alignment than the
absolute task-aware score alone.

### H4: exact conditional entropy

For each base representation, compare the complete exact-residual stream with
the canonical direct lossless stream. An exact hybrid is positive only when its
complete rate is lower. A sparse-looking residual count is not sufficient.

## 8. Pilot and stopping rule

Initial pilot:

```text
projections: q_proj, k_proj, v_proj
weight crop: existing 256-row deterministic artifact
null seeds: 8 per null family
rate targets: 0.50, 0.75, 1.00, 1.25, 1.50 bpw
VQ K: 16, 64, 256
PQ K per subcodebook: 4, 8, 16, 32, 64
restarts: 1
```

Eight null seeds estimate direction and scale but cannot produce an empirical
`p < 0.05` because the smallest possible one-sided value is `1 / 9`. Expand
only a preregistered projection/method/rate contrast with `real-vs-null z <= -2`
to 32 null seeds. A scientific positive claim additionally requires the effect
to have the same direction on at least two projections. If no pilot gate fires,
stop rather than enlarging the sweep.

### Executed screening adaptation

The first resource-bounded execution used 64 deterministic rows, four null
seeds per family, VQ `K in {16, 64}`, PQ `K in {4, 16, 64}`, and four fitting
iterations. This is an exploratory screening run, not the eight-seed pilot
specified above. It cannot fire the formal expansion gate. Its purpose is to
reject broad follow-up or nominate a narrowly defined replication when an
effect has the same direction on at least two projections and survives both
the row-histogram and zero-mask controls at one actual-rate operating point.
Any reported z-score from this execution is an effect-size diagnostic, not a
significance test. The executed screen nominates only the low-rate K/V
task-aware contrast; it does not justify expanding the complete PQ grid.

## 9. Allowed conclusions

Allowed:

- generic lossy rate-distortion gain is present or absent;
- a particular real-null contrast is positive, negative, or unresolved;
- task-aware gain exceeds or does not exceed its null distribution;
- exact residual beats or fails to beat direct lossless under the measured
  stream format;
- a larger null run is or is not justified by the preregistered gate.

Not allowed from this experiment alone:

- an additive percentage decomposition of all information sources;
- full-model perplexity or downstream preservation;
- a hardware latency, area, or power claim;
- a claim that task-aware PQ is full Hessian GPTVQ;
- a claim that synthetic controls are valid trained models;
- a lossless compression claim based on an ideal entropy estimate.
