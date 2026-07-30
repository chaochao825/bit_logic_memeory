# Random-Looking Ternary Weights: What PQ/VQ Can Still Exploit

## Executive Answer

A weight matrix that looks random along the hidden-channel order is not
automatically incompressible. It rules out one particular prior, such as local
smoothness or a sparse channel-frequency spectrum. Product quantization (PQ)
and vector quantization (VQ) do not require that prior. They can exploit the
source distribution of short vectors, approximate geometric concentration,
task-weighted error tolerance, and codebook amortization across many vectors.

The distinction is decisive for ternary BitNet weights:

- Exact storage of an i.i.d. uniform ternary source needs asymptotically
  `log2(3) = 1.58496` bit/weight. No lossless codec can systematically beat
  that entropy limit.
- Lossy VQ can operate below the entropy limit because it pays nonzero
  distortion. The relevant question is whether that distortion matters to the
  model, not whether the reconstructed matrix is entrywise exact.
- A fixed ternary layer can always be compiled into add, subtract, and skip
  connections. Randomness limits reusable structure; it does not make direct
  hardwiring impossible.
- Exact COPY/NEG or common-subexpression reuse is exponentially unlikely as
  segment length grows for an independent source. It is therefore a local,
  adaptive opportunity rather than a reliable global compression principle.

## 1. Three Different Meanings of Redundancy

Let `W` be a ternary matrix and let `E = W - W_hat`.

### 1.1 Source redundancy

Source coding asks how many bits are needed to recover `W` exactly. If the trit
probabilities are `p_-`, `p_0`, and `p_+`, the ideal independent-symbol rate is

```text
H(W_ij) = -sum_t p_t log2(p_t).
```

Skewed ternary histograms can have entropy below `log2(3)`. Correlation between
positions can reduce the conditional entropy further. A channel FFT detects
only a narrow class of such correlation.

### 1.2 Geometric or rate-distortion redundancy

VQ replaces a vector with the index of a nearby codeword. It does not require
two source vectors to be identical. For a uniform ternary source under Hamming
distortion, the rate-distortion function is

```text
R(D) = log2(3) - H2(D) - D,    0 <= D <= 2/3.
```

Thus `R(0) = log2(3)`, while every allowed nonzero distortion lowers the
required rate. This is the information-theoretic opening used by approximate
PQ/VQ even when the source samples are independent.

### 1.3 Functional redundancy

The model does not observe the Frobenius error directly. For calibration
activations `X`, layer-output distortion is

```text
D_X(E) = ||X E^T||_F^2
       = tr(E X^T X E^T).
```

With an output-row importance matrix `G`, a task-weighted approximation is

```text
D_task(E) = tr(G E X^T X E^T).
```

The input covariance and task sensitivity make this metric anisotropic. Large
entrywise errors can be cheap in insensitive directions, while a small error in
a salient direction can be expensive. GPTQ, GPTVQ, AWQ, AQLM, SqueezeLLM,
SpQR, CALDERA, and QERA exploit variants of this observation.

## 2. What PQ/VQ Uses When the Matrix Looks Random

PQ/VQ can use five forms of information that are independent of channel-order
smoothness.

1. **Marginal distribution.** A nonuniform trit distribution changes optimal
   codeword occupancy and entropy coding.
2. **Short-vector dependencies.** A length-8 or length-16 block can have a
   nonuniform joint distribution even when long-range channel correlation and
   FFT concentration are absent.
3. **Typical-set geometry.** VQ covers high-probability regions with finite
   cells. Exact duplicates are unnecessary; nearest-codeword distortion is the
   objective.
4. **Task anisotropy.** Activation/Hessian/Fisher weighting changes distance
   from Euclidean or Hamming distance to a model-relevant metric.
5. **Amortization.** A codebook is paid once and reused by many blocks. PQ uses
   several small sub-codebooks so their combinations provide a much larger
   implicit set of representable vectors without storing that Cartesian product.

Incoherence transforms such as randomized Hadamard rotations can make vector
distributions easier to quantize. For a fixed ternary hardwired fabric, however,
such a transform is not free: it generally destroys ternarity unless it can be
folded into adjacent activation or output transforms. Hardware cost must be
included before adopting it.

## 3. Why Exact Differential Reuse Decays Quickly

Consider two independent length-`d` ternary column segments whose coordinates
are iid draws from the same ternary marginal. Their exact COPY and exact NEG
probabilities are

```text
P_copy(d) = (p_-^2 + p_0^2 + p_+^2)^d
P_neg(d)  = (2 p_- p_+ + p_0^2)^d.
```

COPY and NEG overlap only when both segments are all zero, so

```text
P_copy_or_neg(d)
  = P_copy(d) + P_neg(d) - p_0^(2d).
```

For uniform trits this becomes

```text
P_copy_or_neg(d) = 2 * 3^(-d) - 3^(-2d).
```

The probability therefore decays exponentially with tile height. The expected
number of candidate relations is this probability multiplied by the number of
column pairs, but a legal disjoint pair matching, routing locality, fanout, and
adder cost reduce the realizable benefit further.

For row- or position-dependent marginals, replace each power by a product of
the corresponding per-coordinate collision terms. Exponential decay still
holds when those terms remain uniformly below one, but the simple powers above
must not be applied blindly to heterogeneous coordinates.

This explains why a smaller tile can expose exact relations while 16-row and
larger segments often look structurally random. A high count of candidate
relations also does not imply lower mapped area: preadders, selectors, wider
intermediates, fanout buffers, and routing can cost more than the removed terms.

## 4. Is Differential Logic Storage Theoretically Impossible?

No. Four claims need to be separated.

### Direct hardwired ternary compute

This is always functionally possible for a fixed matrix:

```text
+1 -> add x
-1 -> subtract x
 0 -> omit the path.
```

Prior fixed-network work has already demonstrated weights embedded in routing,
and recent ternary ROM work synthesizes ternary contents into standard-cell
logic. The open question is cost and scalability, not existence.

### Exact COPY/NEG pair fusion

This is exact and useful when a tile contains repeated or sign-flipped segments.
For an i.i.d.-like source, the probability above gives no favorable large-tile
asymptotic guarantee. It remains valid as an adaptive local optimization.

### General exact logic compression

An exact decoder for a random-looking truth table has little regular structure
for synthesis to factor. Lossless coding cannot beat the source entropy on
average, and circuit implementation adds decoder and interconnect costs. A
universal claim that random ternary layers compress below 1.58 bit/weight by
logic is therefore unsupported.

### Approximate codebook plus correction

This remains theoretically and empirically viable because it is a
rate-distortion method. It can recover exactness with a residual, but complete
residual positions, values, codebooks, selectors, and metadata must all be
charged. Exactness can erase the approximate-rate gain.

## 5. Evidence From the Current BitNet Experiments

The frozen six-projection layer-0 experiment gives the following bounded result.

- Only the complete exact hybrid `k_proj` stream is below 1.58 bit/weight
  (`1.54644`), and it remains larger than its direct lossless ternary stream
  (`1.37995`). All six exact hybrids lose to direct lossless coding, so exact
  compression is Negative relative to the strongest measured baseline.
- At selection output NMSE below `1e-3`, task-sensitive sparse correction adds
  about `0.0714`, `0.0604`, and `0.0703` bit/weight for Q, K, and V. Only K
  passes the rate gate and is the only correction candidate evaluated on
  final-test sequences, reaching `6.31e-4` NMSE at `1.5252 bit/weight`. The six
  fixed, predeclared VQ bases are reported once on final test but do not use
  those metrics for route or correction selection.
- Weighted low-rank correction needs rank 96 for Q and V and rank 64 for K,
  costing `3.24`, `3.24`, and `2.16` bit/weight before a complete low-rank
  container is counted. Dense `UV^T` is not economical for these residuals.
- In non-overlapping `16x128` windows, any exact route occurs in 97.0%, 90.5%,
  and 95.25% of Q, K, and V windows, but the exact structural term proxy is
  positive in only 0.5%, 3.0%, and 3.5%. Relation count is not a hardware
  benefit metric.
- Verified V4 standard-cell synthesis maps the no-route O control identically to
  direct, maps Up to `+0.149%` area despite equal Yosys generic-cell count, and
  maps K to `+17.941%` area because exact residual cancellation is not fully
  folded. Q is nearly neutral at `+0.080%`. The selected V crop maps to
  `-17.298%` area with essentially unchanged path even though it contains 574
  more mapped cells, because the mapper selects a smaller-cell Boolean
  decomposition. The opportunity is localized and sensitive to constants,
  register removal, fanout, cell sizing, and synthesis context.
  Both K and V percentages are selected `16x128` SCC28 pre-layout crop
  estimates, not projection-wide or full-layer PPA.

These results support a Mixed conclusion: approximate task-aware representation
has useful functional redundancy, while exact differential reuse has only
localized mapped-hardware value.

## 6. Lossless Entropy Boundary

The original base3+zlib stream was not the strongest direct lossless baseline.
A bit-exact comparison of 18 executable codecs on the same layer-0 Q/K/V crops
finds that per-row enumerative coding reaches `1.258086`, `1.167188`, and
`1.183008 bpw`. These streams include row-count models, padding, container
headers, source SHA-256, and encoded-stream SHA-256, and sit only
`0.0050-0.0054 bpw` above the complete per-row type-class bound.

This gain does not contradict the near-random column-order result. Exact
per-row shuffle leaves enumerative and rANS rates unchanged, while a global
matched-marginal shuffle removes `0.220-0.331 bpw`. The exploitable lossless
information is heterogeneous row marginals. Order-1/order-2 KT and executable
zero/sign context models do not beat order 0 after their model redundancy, so
there is no measured horizontal grammar for a richer context coder to exploit.

Rebaselining all exact VQ/PQ residual streams against the strongest direct
codec strengthens the Negative result: `0/1365` candidates win. On real Q/K/V,
the closest exact candidates remain `0.1409`, `0.1639`, and `0.1730 bpw` above
best direct. This does not change approximate VQ/PQ's rate-distortion value;
it requires entropy-coded indices and task-quality validation instead.

The storage-rate winner and deployment winner differ. Full-row enumerative is
the rate diagnostic. On the crop-stage controls, a measured 16-table
row-cluster rANS stream reaches
`1.275625`, `1.185273`, and `1.201055 bpw` on Q/K/V, only
`0.0175-0.0181 bpw` above enumerative and slightly below 64-table per-row rANS.
On full `3200x3200` projections it reaches `1.299523`, `1.264202`, and
`1.276494 bpw`; the single-threaded Python decoder reaches only about
`0.00283-0.00286 Gtrit/s`. It is therefore the leading accelerated-deployment
candidate, but still needs a compiled CPU/GPU or fused-decode benchmark. See
[the full boundary analysis](docs/LOSSLESS_ENTROPY_CODEC_BOUNDARIES.md).

## 7. Entropy-Constrained Task-PQ Result

The next targeted implementation now closes the ideal-entropy gap. It trains
task-aware ternary PQ with an ECVQ assignment penalty, stores every component
index sequence in a self-contained static rANS stream, and adds calibration
benefit-per-bit sparse corrections. All 405 Q/K/V candidate streams decode and
pass physical byte accounting. Actual index-model, framing, and rANS overhead
is only `0.002771-0.007314 bpw` above plug-in index entropy, so measured
rate changes are not artifacts of free entropy estimates.
The four-trit centroid update exhaustively evaluates all 81 ternary vectors;
all 45 K/lambda fits converge in every component, with at most 27 iterations.

The result is nevertheless bounded. At about `0.5 bpw`, final-test weighted
output NMSE is `0.2655`, `0.2240`, and `0.0706` for selected Q/K/V points. Near
the upper tested lossy range, selected points reach `1.1355/0.0493`,
`1.1202/0.0145`, and `1.0496/0.0283` in `(bpw, final-test weighted NMSE)`.
No projection reaches the preregistered `1e-2` selection threshold. Therefore
entropy-constrained PQ demonstrates a real layer-output rate-distortion curve,
especially for V at low rate and K near the exact endpoint, but it does not yet
establish acceptable full-model quality.
The 405-stream follow-up uses real sources only; it does not rerun matched-iid
or shuffle controls. Its result is an executable rate-distortion measurement,
not a new causal attribution of the gain to trained-coordinate structure.

The preregistered full-projection transfer has now completed. Zero-correction
Q/K/V candidates reach `1.037651`, `1.085555`, and `1.093246 bpw`. V-only
passes the frozen 1% PPL gate on Wikitext-2 and C4 (`+0.587%/+0.273%`), while
Q-only, K-only, and joint QKV fail. The result is therefore Mixed and
projection-specific: it supports V-only multi-layer follow-up on new untouched
quality data, not a general task-PQ success claim.

Sparse correction is useful when sensitivity is concentrated: selected V
points add only `0.0021-0.0040 bpw` for 32-64 corrections and reduce their own
base selection NMSE by `6.4-14.7%`. K obtains up to `17.4%` reduction but can
spend `0.1025 bpw` and 2048 corrections. This supports a budgeted regional
correction, not a dense exact residual. See the
[executable result audit](results/entropy_constrained_task_pq_v2_20260730/ENTROPY_TASK_PQ_RESULT_AUDIT.md).

## 8. Recommended Research Mainline

The evidence supports three orthogonal routes rather than one aggregate hybrid
score:

1. **Exact storage:** use per-row enumerative as the near-bound rate anchor and
   row-cluster rANS/tANS as the deployment candidate.
2. **Task-aware lossy coding:** optimize
   `D_task + lambda_i R_actual_index + lambda_s R_actual_sparse + lambda_c R_codebook`,
   then extend the passing V-only operating point across layers using a new
   untouched quality suite; stop the current Q/K/joint operating points.
3. **Fixed-model hardwired compute:** study constant propagation, zero-term
   elimination, add/sub network fusion, and avoided scalar-weight reads under
   mapped and system-level measurements.

These routes may later coexist in an adaptive deployment, but their accounting
must remain separate. A runtime-coded region pays its stream and decoder; a
hardwired region pays its mapped circuit; a direct fallback pays its own
implementation cost. A weighted sum of storage rate, mapped area, and delay is
not meaningful until the target system supplies explicit conversion weights
and a common boundary.

For the current lossy V2, fitting uses the ECVQ occupancy proxy
`-log2 p(i)`, not the physical rANS byte count. The transmitted histogram,
framing, rANS state/payload, codebook size, and sparse prefixes are then
physically charged, swept, and selected on the measured complete-rate
frontier. Joint optimization of all three physical rate terms remains open.
For hardwired routing, the seven-pair exploratory synthesis surrogate does not
transfer, so unsynthesized regions default to direct RTL or enter a
synthesis-in-the-loop shortlist rather than being accepted from term count.

See [the research mainline](docs/RESEARCH_MAINLINE.md) for the release gates.

## Conclusion

Near-random ternary weights invalidate smoothness-based and broad exact-reuse
assumptions. They do not invalidate PQ/VQ, because PQ/VQ exploits lossy
rate-distortion geometry and model sensitivity rather than exact spatial
predictability. They also do not invalidate hardwired ternary compute, which is
always constructible. What they invalidate is the stronger expectation that a
single exact differential-logic representation will reliably reduce storage or
mapped area across a full BitNet layer.

The strongest current positive signals are row-wise statistical heterogeneity
for exact storage and task-distortion anisotropy for lossy coding. Therefore
substantial representation-rate reduction should prioritize
entropy-constrained task-aware VQ/PQ, while exact hardwiring remains a separate
fixed-model implementation study.
