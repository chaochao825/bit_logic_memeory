# Unified Entropy and Task-Aware Codec Protocol

## 1. Question

For a fixed ternary BitNet weight matrix, separate three independent questions:

1. How many bits are needed to reconstruct every trit exactly?
2. At a declared nonzero distortion, how much task quality can a scalar, VQ,
   or PQ representation retain at the same complete rate?
3. If the model is fixed in hardware, what system cost follows from replacing
   a runtime weight stream with a hardwired compute topology?

The first question is lossless source coding, the second is rate-distortion
coding, and the third is hardware implementation. A positive result on one
axis is not evidence for a positive result on another.

## 2. Exact-Storage Baselines

Every lossless method must emit a self-contained stream and pass bit-exact
decode plus source-digest verification.

| Class | Model | Engine or representation | Role |
|---|---|---|---|
| Raw | Equiprobable ternary | `log2(3)` reference and radix-3 packing | Fixed-rate anchor |
| Generic byte codec | Learned byte/LZ context | zlib, Zstd, bzip2, LZMA | Off-the-shelf storage baseline |
| Global order-0 | One ternary histogram per tensor | Huffman, arithmetic, rANS | Marginal-distribution attribution |
| Shared row model | 2/4/8/16 row-histogram clusters | Independent-row rANS | Rate versus decoder-table sweep |
| Exact row model | One ternary histogram per row | Arithmetic, rANS | Row-heterogeneity attribution |
| Row type class | Exact row composition | Enumerative rank/unrank | Near-bound rate diagnostic |
| Binary factorization | Zero mask plus nonzero sign | Adaptive arithmetic order 0/1/2 | Chain-rule and context diagnostic |
| Universal context bound | Finite ternary or binary contexts | KT order 0/1/2 | Diagnostic only unless executable |

The row-cluster model is fitted to the target, so cluster IDs and cluster
histograms are transmitted. Its complete rate includes independent rANS state
and row framing. It is useful only if the reduction in probability tables or
decoder complexity justifies its rate gap to exact per-row models.

This decomposition is consistent with prior neural-network coding work.
[DeepCABAC](https://arxiv.org/abs/1905.08318) separates rate-distortion-aware
weight quantization from context-adaptive binary arithmetic coding, while the
[MPEG Neural Network Compression](https://www.mpeg.org/standards/MPEG-7/17/)
framework treats parameter reduction, quantization/transformation, and entropy
coding as composable stages. [ZipNN](https://arxiv.org/abs/2411.05239) is a
useful lossless checkpoint baseline for floating-point formats, but much of its
advantage comes from dtype-field structure that is absent after weights have
already become packed ternary symbols. Parallel rANS work such as
[Recoil](https://arxiv.org/abs/2306.12141) motivates reporting independent-state
and partition metadata rather than treating GPU parallelism as free.

## 3. Lossy Methods

Evaluate the following at equal complete stream rate:

- scalar ternary reconstruction;
- weight-MSE VQ;
- product VQ;
- task-aware product VQ;
- entropy-constrained task-aware VQ/PQ;
- entropy-constrained task-aware VQ/PQ plus sparse sensitive correction.

The target objective is

```text
D_task
+ lambda_index    * R_actual_index
+ lambda_sparse   * R_actual_sparse
+ lambda_codebook * R_codebook.
```

`R_actual_index` must come from a decodable index stream, not only a plug-in
entropy estimate. Sparse correction must charge positions, corrected values,
row pointers or equivalent framing, probability models, byte padding, and
integrity metadata.

## 4. Complete-Stream Accounting

For every executable stream report:

```text
total_bits =
    container_header
  + source/provenance integrity fields
  + probability or cluster models
  + codebooks
  + assignments or indices
  + residual/correction positions and values
  + independent-stream states and lengths
  + padding and termination.
```

Also report ideal entropy and payload-only rates as diagnostics, but never use
them to select a winner against a complete executable rate.

## 5. Source Attribution

Run each exact codec on the same four source families:

1. real ternary weights;
2. matched-marginal iid permutation;
3. independent per-row shuffle;
4. zero-mask-preserving sign shuffle.

Interpretation:

- real versus matched-marginal isolates row and positional structure;
- invariance to per-row shuffle attributes gain to row histograms rather than
  horizontal order;
- real versus zero-mask/sign shuffle tests sign-order structure after fixing
  sparsity locations;
- a context codec must beat its corresponding shuffle distribution before a
  sequential-dependence claim is allowed.

## 6. Comparison Rules

1. Exact VQ/PQ plus residual competes against the best complete direct
   lossless stream, not against raw `1.58 bpw` alone.
2. Approximate methods compete at matched complete rate and are ranked by
   held-out task distortion, PPL, or downstream quality.
3. The lossless codecs appear as the `D=0` endpoints of rate-distortion plots.
4. Codecs with different random-access or parallel-decode properties report
   those properties separately; rate alone does not establish deployment
   superiority.
5. Hardwired RTL reports synthesis/system metrics separately and makes no
   storage-compression claim.

## 7. Execution Gates

### Gate A: exact storage

- All streams decode bit-exactly.
- Full accounting sums to physical stream bytes.
- Real and null sources preserve their declared invariants.
- Best rate and best deployment candidate are reported separately.

### Gate B: entropy-constrained lossy pilot

- Use frozen Q/K/V artifacts and sequence-disjoint calibration, selection, and
  final-test task signals.
- Train index priors only on calibration/training data or transmit the fitted
  model in the stream.
- Select lambda, codebook size, and correction budget on selection data.
- Evaluate the selected candidate on final-test data once.

### Gate C: scale-up

- Replicate only preregistered low-rate K/V contrasts that pass Gate B.
- Add full-model PPL/downstream evaluation before a model-quality claim.
- Benchmark row-cluster rANS/tANS throughput before naming a deployment winner.

## 8. Current Boundary

The exact-storage experiment establishes row-wise ternary histogram
heterogeneity as the dominant measured lossless signal and finds no exact
VQ/PQ-residual win over direct entropy coding. V3 adds executable 2/4/8/16-table
row-cluster rANS streams.

The entropy-task-PQ V2 stage has now crossed the earlier implementation gate:
all 405 candidate containers carry executable rANS indices and complete
codebook/model/correction accounting, and all 45 ECVQ fits converge. Its
measured result remains Weak Positive / Mixed because no tested lossy point
reaches weighted-output NMSE `1e-2`.

The preregistered full-projection screening has now completed. V-only passes
the frozen Wikitext-2/C4 PPL gate; Q-only, K-only, and joint QKV fail. The next
lossy gate is therefore V-only multi-layer validation on a new untouched
quality suite, with no retuning on the completed PPL sequences. A
single-threaded Python row-cluster decode baseline is also complete, but it is
not deployable throughput; compiled CPU/GPU rANS/tANS and fused consumption
remain a separate gate. Fixed-model hardwired compute remains a third
independent system experiment, as defined in
[RESEARCH_MAINLINE.md](RESEARCH_MAINLINE.md).
