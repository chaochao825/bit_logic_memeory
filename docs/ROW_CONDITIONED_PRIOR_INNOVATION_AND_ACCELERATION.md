# Row-Conditioned Probability Model: Innovation, Effect, and Acceleration Boundary

## 1. Short Answer

**The row-conditioned probability model is effective for BitNet `q/k/v` PQ indices, but the probability-model idea itself is not fundamentally new.**

The full-matrix experiment shows a robust coding effect:

- all 12 full `q/k/v` endpoints are positive;
- confirmation `q/k/v` improves by `0.113228 bpw`, or `10.20%` relative to its global CTXPQ stream;
- the projection-adaptive seven-projection aggregate improves by `0.028073 bpw`;
- every complete stream round-trips, and contextual recoding leaves codebooks, reconstruction, MSE, and ternary accuracy unchanged.

However, the attribution result is equally important. Per-row shuffling preserves almost all of the gain. Under the frozen real-trained codebooks and current contextual-rate metric, **row-to-row variation in the proportions of `-1/0/+1` is sufficient to retain the effect**. This experiment does not prove that short-range ordering is irrelevant to distortion, task quality, or a differently trained codec.

The present Python implementation does not accelerate inference or model loading. It saves storage bytes but decodes more slowly; an isolated alternating-order benchmark gives a break-even of only `0.347 MB/s`.

## 2. What the Model Uses

For PQ component index `K` and transmitted row class `C`, a global model pays approximately:

```text
R_global ~= H(K)
```

The row-conditioned model pays:

```text
R_row ~= H(K | C) + side_label_rate + model_overhead
```

Its ideal gain is therefore related to:

```text
I(K; C) = H(K) - H(K | C)
```

The implemented class `C` is computed only from each source row's counts of `-1`, `0`, and `+1`. It does not inspect activations, outputs, held-out targets, or PQ assignments. The class label and all conditional frequency tables are physically transmitted and charged.

Long rows make the side information cheap. A few label bits are amortized over thousands of weights, while the class-specific index distribution applies to every PQ group in that row.

## 3. What the Controls Prove

The confirmation aggregate is:

| Source | `q/k/v` gain |
|---|---:|
| Real BitNet weights | `0.113228 bpw` |
| Matched-marginal q95 | `-0.003772 bpw` |
| Per-row-shuffle q95 | `0.108971 bpw` |

The matched-marginal control is an empirical-count-conditional iid null: it uniformly permutes every trit in the matrix, preserving the exact global ternary histogram but removing row-specific composition. Its negative gain shows that a global marginal alone does not justify the side model.

Per-row shuffle preserves each row histogram but destroys within-row ordering. Its near-real gain shows that row composition alone is sufficient to recover almost all of this fixed-codebook contextual-rate effect.

The defensible attribution is therefore:

> The trained matrices contain strong row-distribution heterogeneity, and that heterogeneity predicts PQ index frequencies under the frozen transform. Evidence that within-row order adds material *rate gain in this setup* is weak; no broader distortion or task-quality conclusion follows.

## 4. Innovation Assessment

### 4.1 Not New by Itself

Context-adaptive entropy coding is established. DeepCABAC already combines context-adaptive arithmetic coding for neural-network weights with a position-dependent rate-distortion term, and NNCodec implements context-adaptive neural-network coding in an international-standard workflow ([DeepCABAC](https://arxiv.org/abs/1905.08318), [NNCodec](https://openreview.net/forum?id=5VgMDKUgX0)).

Entropy-constrained VQ is also classical. Chou, Lookabaugh, and Gray introduced an iterative VQ design minimizing distortion plus a Lagrangian rate term in 1989 ([ECVQ paper](https://web.stanford.edu/class/ee398a/handouts/papers/Chou%20-%20EC%20VQ.pdf)). Conditional entropy-constrained VQ, including conditional code lengths in the assignment/design objective, was developed explicitly by de Garrido and Pearlman in 1995 ([CECVQ paper](https://doi.org/10.1109/18.391238)). Recent work has brought explicit rate-distortion optimization back to LLM and neural-weight compression ([Radio](https://arxiv.org/abs/2505.03031), [rate-constrained quantization and entropy coding](https://arxiv.org/abs/2505.18758)).

Therefore these statements would be too strong:

```text
row-conditioned entropy coding is a new principle
distortion + lambda * code_length is a new objective
distortion + lambda * conditional_code_length is a new objective
projection-specific adaptation is unprecedented
```

### 4.2 Plausible Contribution

The potentially publishable contribution is the specific, auditable combination:

1. fixed ternary BitNet product-VQ indices;
2. a source-only row-composition side latent;
3. projection-adaptive dispatch that enables the prior only on `q/k/v`;
4. complete executable-rate accounting rather than ideal entropy alone;
5. matched-marginal and per-row-shuffle attribution controls;
6. a predeclared gate deciding whether an established conditional ECVQ stage is justified.

This is best described as **moderate systems/empirical novelty in a BitNet-specific codec design and attribution protocol**, not a new conditional-VQ objective or source-coding theory.

Applying conditional ECVQ here would become stronger empirical work only if it jointly optimizes task-aware distortion and complete conditional rate, beats global ECVQ at matched model quality, and retains an executable decoder. The objective itself is established, and this stage remained closed because the pre-specified control gate failed.

## 5. Full-Matrix Effect

### 5.1 Attention Projections

| Endpoint | Global bpw | Row-conditioned bpw | Gain bpw | Ternary accuracy |
|---|---:|---:|---:|---:|
| layer0 q | 1.071238 | 0.943359 | 0.127880 | 0.872125 |
| layer0 k | 1.094503 | 0.949630 | 0.144873 | 0.881365 |
| layer0 v | 1.062289 | 0.957160 | 0.105129 | 0.884151 |
| layer10 q | 1.153991 | 1.102957 | 0.051034 | 0.849301 |
| layer10 k | 1.158059 | 1.092509 | 0.065551 | 0.855193 |
| layer10 v | 1.163970 | 1.142566 | 0.021404 | 0.843823 |
| layer20 q | 1.118386 | 1.024878 | 0.093508 | 0.865622 |
| layer20 k | 1.112063 | 1.001268 | 0.110795 | 0.872571 |
| layer20 v | 1.161067 | 1.091020 | 0.070048 | 0.859573 |
| layer25 q | 1.066576 | 0.906901 | 0.159675 | 0.884373 |
| layer25 k | 1.075203 | 0.912434 | 0.162769 | 0.881735 |
| layer25 v | 1.124855 | 1.042283 | 0.082572 | 0.862815 |

The contextual recode does not cause the listed approximation error. Global and row-conditioned streams contain the same canonical PQ reconstruction. The accuracy comes from the frozen MSE-PQ representation and has not yet been validated with full-model perplexity or downstream tasks.

### 5.2 Aggregate

| Scope | Global bpw | Adaptive bpw | Gain bpw | Relative file reduction |
|---|---:|---:|---:|---:|
| Development `q/k/v` | 1.117342 | 1.031363 | 0.085978 | 7.69% |
| Confirmation `q/k/v` | 1.109692 | 0.996464 | 0.113228 | 10.20% |
| All `q/k/v` | 1.113517 | 1.013914 | 0.099603 | 8.94% |
| All seven projections | 1.155905 | 1.131210 | 0.024695 | 2.14% |

The final row is smaller because `o_proj`, `gate_proj`, `up_proj`, and `down_proj` deliberately fall back to the identical global stream. This is the intended projection-adaptive result, not a failure to charge those matrices.

## 6. Why It Does Not Currently Accelerate

The original in-run diagnostic was collected while endpoints shared a 16-worker run and reported `0.329 MB/s`. Because that timing can be affected by concurrency and order, the primary engineering sensitivity result is a later single-process benchmark over the 12 row-conditioned endpoints. It alternates global/adaptive order by endpoint and repetition, with one warmup and five timed repetitions:

```text
global CTXPQ bytes      = 17,103,615 (q/k/v endpoints)
adaptive CTXPQ bytes    = 15,573,714 (q/k/v endpoints)
saved bytes             =  1,529,901
global decode medians   = 26.789293 s (summed)
adaptive decode medians = 31.195902 s (summed)
extra decode            =  4.406609 s
I/O break-even          =  0.347 MB/s
```

All 12 row-conditioned endpoints were slower in this isolated benchmark. The byte saving remains the complete all-projection saving because the four fallback projection families reuse their global streams and save zero bytes.

For bandwidth `B`, adaptive loading wins only when:

```text
(global_bytes - adaptive_bytes) / B > adaptive_decode - global_decode
```

The observed threshold is far below ordinary network storage, SSD, DRAM, or HBM bandwidth. With this serial Python rANS decoder, the saved I/O time cannot repay the added conditional decoding time.

More importantly, entropy recoding does not change the in-memory PQ index sequence, codebook lookup count, or matrix-vector arithmetic. It therefore cannot accelerate per-token inference by itself.

Practical VQ acceleration requires a fused kernel and a hardware-friendly in-memory format. AQLM reports efficient CPU/GPU implementations, LUT-GEMM removes explicit dequantization through lookup-table computation, and VQ-LLM builds a codebook-centric fused execution path ([AQLM](https://arxiv.org/abs/2401.06118), [LUT-GEMM](https://arxiv.org/abs/2206.09557), [VQ-LLM](https://arxiv.org/abs/2503.02236)). Their speedups come from kernel/dataflow design, not merely from entropy-coding a checkpoint.

## 7. Current Decision

The frozen gate failed only this check:

```text
real q/k/v gain - per-row-shuffle q95 >= 0.03 bpw
observed: 0.004256 bpw
```

Accordingly:

- fixed-index projection-adaptive recoding is retained as a positive storage result;
- under this frozen transform and rate metric, row-level composition is sufficient to retain almost all measured gain;
- conditional ECVQ was not run;
- no inference or practical load-time acceleration is claimed;
- no full-model quality claim is made.

## 8. Recommended Next Experiment

The next high-information experiment is not a larger blind sweep. It should separate storage and execution:

1. Keep the global and row-conditioned checkpoint streams for offline storage.
2. Decode once into the same fixed-width PQ layout used by a fused VQ matvec kernel.
3. Measure model-load latency separately from steady-state tokens/s.
4. Run full-model perplexity and downstream evaluation for the frozen PQ reconstruction.
5. Only reconsider conditional ECVQ after redefining and publicly freezing a hypothesis specifically about row-composition heterogeneity. The failed gate must remain reported; it cannot be retroactively changed.
