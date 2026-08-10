# Entropy-Constrained Task-PQ: Objective, Bounds, and Applicability

## 1. Scope

This stage asks for the lowest complete executable rate that preserves a useful
fixed-model BitNet layer output. It does not seek exact source reconstruction,
and it does not claim that layer-output NMSE alone proves full-model quality.

The codec combines:

1. ternary product codebooks;
2. calibration-only task distortion;
3. entropy-constrained index assignment;
4. executable static rANS index streams;
5. sparse task-sensitive corrections;
6. selection-only operating-point choice and held-out final evaluation.

This follows the classical entropy-constrained vector-quantization separation
of distortion, quantizer cells, and index probabilities
([Chou, Lookabaugh, and Gray](https://web.stanford.edu/class/ee398a/handouts/papers/Chou%20-%20EC%20VQ.pdf)).
Modern LLM methods provide the task-aware context: GPTVQ uses a layer-output
Hessian surrogate ([GPTVQ](https://arxiv.org/abs/2402.15319)), AQLM jointly
optimizes additive codebooks with input-aware error
([AQLM](https://arxiv.org/abs/2401.06118)), and VPTQ applies second-order vector
post-training quantization ([VPTQ](https://arxiv.org/abs/2409.17066)).

## 2. Task Distortion

Let a row block be `w_b`, its ternary reconstruction be `c_i`, its calibration
activation covariance be `Sigma_g`, and its calibration-only row importance be
`a_b`. The training surrogate is

```text
d_task(w_b, c_i) = a_b (w_b - c_i)^T Sigma_g (w_b - c_i).
```

For product PQ, the vector is split into independent subspaces. Each component
uses its diagonal covariance block. Cross-component covariance is omitted, so
this is a block-diagonal task surrogate rather than a full Hessian method.

The evaluation metric uses the unapproximated activation samples:

```text
D_eval(W_hat) = sum_r a_r ||X(W_hat_r - W_r)||_2^2.
```

Calibration fits codebooks and correction rankings. Selection chooses the
operating point. Final-test samples are evaluated only after selection.

## 3. Entropy-Constrained Assignment

For codeword occupancy model `p(i)` and multiplier `lambda`, each component
optimizes the Lagrangian

```text
J = mean_b d_task(w_b, c_{i_b})
  + lambda mean_b[-log2 p(i_b)].
```

The alternating updates implement the classical necessary conditions:

```text
assignment:
    i_b = argmin_i d_task(w_b, c_i) + lambda[-log2 p(i)]

ternary centroid:
    c_i = argmin_{c in {-1,0,+1}^d}
          sum_{b:i_b=i} d_task(w_b, c)

probability model:
    p(i) = (count_i + alpha) / (B + alpha K).
```

The published experiment uses four-trit PQ components. For this dimension the
centroid update exhaustively evaluates all `3^4 = 81` ternary vectors, so the
assigned-cluster centroid step is an exact discrete argmin. The generic path
for larger subspaces iterates coordinate descent to a coordinatewise stationary
point and raises instead of silently returning if its safety cap is reached.
An experiment row is publishable only when every component stabilizes both its
assignment and codebook; component iteration counts and convergence flags are
stored in the candidate table.

For fixed codebooks and probabilities, the assignment is conditionally
optimal for every block. The discrete ternary centroid update and alternating
procedure converge only to a local fixed point. They do not prove the global
rate-distortion function.

Varying `lambda` finds supported points on the lower convex envelope of the
surrogate distortion-rate set. Nonconvex Pareto points may not be selected by
any multiplier. Therefore final operating points are chosen from all measured
candidates using complete executable rate, not the training Lagrangian alone.

## 4. Actual Index Rate

Each PQ component emits:

```text
active codebook size
exact index histogram encoded as a weak-composition rank
rANS byte length
rANS initial state and renormalization bytes.
```

The complete stream charges:

```text
R_complete =
    container and integrity fields
  + ternary codebooks
  + active-K metadata
  + index histogram models
  + rANS component framing/state/payload
  + sparse support and correction values
  + byte padding.
```

Ideal index entropy is a diagnostic:

```text
B H(I) <= practical index payload + finite-state/model overhead.
```

It is never substituted for physical stream bytes during candidate selection.
The histogram itself is target-fitted and therefore transmitted.

### 4.1 Exact lossless endpoints

Entropy-coded PQ indices are only one layer of the representation. They must
not be compared solely with `log2(K)` or with the nominal `1.58 bpw` ternary
rate. The experiment imports every verified exact codec for the identical
weight crop and places it at `D=0` on the same rate-distortion table:

```text
fixed radix-3 packing
generic zlib / Zstd / bzip2 / LZMA streams
global Huffman / arithmetic / rANS
shared-row-cluster rANS
exact per-row arithmetic / rANS
row type-class enumerative coding
zero-mask plus sign context arithmetic
```

These methods answer a different question from lossy task-PQ. They preserve
every trit and exploit marginal skew, row-wise distribution heterogeneity,
finite-order context, or repeated byte strings. They cannot move to `D>0` and
therefore cannot replace a rate-distortion experiment. Conversely, a lossy PQ
point below their rate is not an exact-compression result.

The fair exact anchor is the smallest complete executable rate on the same
source, after transmitting its model, framing, state, integrity fields, and
padding. The implementation also retains all nonwinning codecs because the
minimum-rate stream need not have the best parallel decode, random access, or
hardware table cost. Those properties are separate deployment axes.

The experiment validates `shape`, `weight_count`, the compact SHA-256 source
identifier, and the full matrix SHA-256 digest before accepting a lossless
baseline. This prevents a lower rate from a different row crop from silently
entering the comparison.

## 5. Sparse Correction Benefit

Let the current error be `E = W_hat - W`, `delta_r = X E_r`, and let correcting
entry `(r,c)` add `q = W_rc - W_hat_rc`. Its exact singleton calibration
benefit is

```text
benefit(r,c) = a_r [||delta_r||^2 - ||delta_r + q X_c||^2]
             = a_r [-2 q <delta_r, X_c> - q^2 ||X_c||^2].
```

Only positive calibration benefits are eligible. The ranking divides this
benefit by an ideal support-plus-value cost reference:

```text
estimated bits per correction = log2 C(N,m) / m + 2,
```

where `m` is the current mismatch count. Every tested prefix is then encoded
with the real Rice-gap plus 2-bit-value stream, and its actual incremental bits
and selection-split benefit are measured.

If benefits and costs were additive, sparse selection would be a 0-1 knapsack;
with equal item costs, descending benefit would be optimal. Here two effects
break that proof:

1. activation covariance creates cross terms among corrections in one output
   row;
2. Rice support length and its selected parameter depend on the complete set of
   positions.

Thus the measured prefix frontier is a feasible upper bound on required rate,
not a proof of globally minimal sparse correction. It is stronger than a
residual-magnitude heuristic because singleton benefit uses the exact
calibration output error and every prefix uses physical stream bits.

## 6. Minimum-Cost Statements

For a declared selection threshold `epsilon`, the experiment reports

```text
R_measured(epsilon) = min over tested candidates R_complete
                      subject to D_selection <= epsilon.
```

For a declared rate budget `R0`, it reports

```text
D_measured(R0) = min over tested candidates D_selection
                 subject to R_complete <= R0.
```

These are exact optima over the frozen candidate set. They are empirical upper
bounds on the unknown global optimum. The following references help interpret
the gap but are not interchangeable universal lower bounds:

- uniform iid ternary Hamming `R(D)`;
- empirical ideal PQ index entropy;
- weak-composition index-model length;
- `log2 C(N,m) + 2m` sparse support/value reference;
- the exact direct row-enumerative lossless endpoint.

There is no computable universal shortest code for one arbitrary fixed tensor.
Any stronger target-specific predictor must transmit its model and decoder
state.

## 7. Applicability Boundary

The route is favorable when all or most of the following hold:

- PQ index occupancy is sufficiently nonuniform for entropy coding to offset
  its histogram and state fields;
- there are enough blocks to amortize ternary codebooks and per-component
  models;
- activation/Fisher distortion is anisotropic, so task-aware assignment
  materially beats weight MSE;
- calibration-positive correction benefit is concentrated in a small set;
- selection gains survive the disjoint final-test split;
- the target backend can decode or fuse the selected PQ/rANS representation.

It is unfavorable when:

- indices are nearly uniform;
- layers are too small to amortize metadata;
- task covariance is close to isotropic;
- useful correction is dense or strongly interaction-dependent;
- model quality requires exact weights;
- entropy decoding costs more bandwidth, latency, or energy than it saves.

The last item requires a separate GPU or hardware implementation study. A
positive complete-rate result is not a PPA result.

## 8. Decision Rules

Strong positive:

- entropy-constrained candidates dominate lambda-zero task-PQ at the same
  complete rate;
- a small sparse prefix crosses a preregistered task threshold;
- selected gains persist on final-test data;
- total rate remains below the exact lossless endpoint by a useful margin.

Weak positive:

- only K/V or a subset of layers benefit, motivating an adaptive per-layer
  codec.

Negative:

- actual rANS model/state overhead removes the ideal-entropy gain;
- sparse correction becomes dense before task error is acceptable;
- selection improvements do not generalize to final-test data.

No outcome changes the separate fixed-model hardwired-compute question.
