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

Consider two independent length-`d` ternary column segments. Their exact COPY
and exact NEG probabilities are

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

## 6. Recommended Method

The most defensible next architecture is an adaptive hybrid, not a global
differential decoder:

```text
W_hat = W_VQ + S_sensitive + U V^T_optional + W_direct_fallback.
```

Use the terms as follows:

- `W_VQ`: activation/Hessian-aware short-vector codebooks fitted on calibration
  sequences, selected on disjoint selection sequences, and evaluated on final
  test only after selection, with complete-stream accounting.
- `S_sensitive`: sparse exact correction selected only from calibration task
  sensitivity. This is the current default correction.
- `UV^T_optional`: enable only after a regional singular-value and hardware-cost
  gate; current cross-projection data rejects it as a global default.
- `W_direct_fallback`: exact direct add/sub/skip logic for every region whose
  selector, residual, fanout, or predicted mapped cost is uncertain.

The route objective should be joint:

```text
min D_task + lambda * R_complete + mu * Area_mapped + nu * Delay_mapped
```

subject to bit-exact reconstruction for exact routes and a declared task-quality
gate for approximate routes. Since the seven-pair exploratory V3 synthesis
surrogate does not transfer, unsynthesized regions should default to direct RTL
or enter a synthesis-in-the-loop shortlist rather than being accepted from a
term-count proxy.

## Conclusion

Near-random ternary weights invalidate smoothness-based and broad exact-reuse
assumptions. They do not invalidate PQ/VQ, because PQ/VQ exploits lossy
rate-distortion geometry and model sensitivity rather than exact spatial
predictability. They also do not invalidate hardwired ternary compute, which is
always constructible. What they invalidate is the stronger expectation that a
single exact differential-logic representation will reliably reduce storage or
mapped area across a full BitNet layer.
