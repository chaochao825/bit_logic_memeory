# Multi-Layer Row-Conditioned PQ Prior: Gate Closure

## Decision

The frozen 256-row crop gate did **not** pass. The experiment therefore stops
before full-matrix evaluation and before conditional entropy-constrained PQ
(conditional ECVQ), exactly as specified in
`configs/context_prior_multilayer_v1.json`.

```text
fixed-index context evidence: statistically real but projection-dependent
broad multi-projection support: not established
full-matrix gate: not opened
conditional ECVQ: not started
```

This is a boundary result rather than a null result. Row-conditioned coding
captures reproducible information in q/k/v PQ indices, but its model and side
information overhead is not recovered on `o_proj`, `up_proj`, or `down_proj`.

## Scope and Controls

- Source: real ternary weights from `1bitLLM/bitnet_b1_58-3B`; synthetic
  fallback was forbidden.
- Endpoints: layers 0, 10, 20, and 25; q/k/v/o/up/down projections; 24
  deterministic 256-row crops.
- Representation: fixed MSE product quantizer, vector width 16, four
  components of width 4, requested K=32.
- Candidates: global, row histogram, component AR(1), local-group AR(1),
  decision tree, and learned row hyperprior.
- All candidates used byte-identical canonical codebooks, indices, and ternary
  reconstruction for an endpoint. Only the lossless probability model changed.
- Primary physical rate: actual decoder-tested `CTXPQ` byte length, including
  headers, codebooks, normalized frequency tables, side models, side streams,
  rANS states, framing, and padding.
- Statistical test: 999 label permutations with maxT correction over the three
  side-context candidates. Labels were permuted separately in fit and held-out
  rows, preserving class sizes and side-label rate.

## Confirmation Results

The learned hyperprior won the frozen held-out selection metric on layers 20
and 25.

| Metric | Result |
|---|---:|
| Global complete stream | 1.160714 bpw |
| Learned-hyperprior complete stream | 1.141997 bpw |
| Physical saving | 0.018717 bpw |
| Relative complete-stream reduction | 1.61% |
| Held-out net gain | 0.044572 bpw |
| Positive endpoints | 6 / 12 |
| maxT permutation p-value | 0.001 |
| Exact complete-stream roundtrips | 144 / 144 |

The physical reduction is 236,128 bits over 12,615,680 confirmation weights.
The index payload became shorter, but the conditional model added 393,216 bits
of context tables, 3,072 bits of side models, and 9,424 bits of side-label
payload. These costs are included above.

### Projection breakdown

| Projection | Learned-hyperprior physical gain (bpw) |
|---|---:|
| q_proj | +0.095688 |
| k_proj | +0.106128 |
| v_proj | +0.040771 |
| o_proj | -0.031138 |
| up_proj | -0.032627 |
| down_proj | -0.012853 |

The same sign pattern appears in the development layers: q/k/v have positive
aggregate gains, while o/up/down are negative. This supports a new,
projection-selective hypothesis, but that dispatch rule was not a candidate in
the frozen gate and is not promoted to a decision-bearing result here. As an
exploratory upper bound, choosing the learned prior only for the six positive
q/k/v confirmation endpoints would save 0.031505 bpw over the global codec
across all confirmation weights (0.031499 bpw after charging a conservative
three-bit method tag per endpoint). It requires a separately frozen full-matrix
test.

## What the Probability Model Learns

The learned hyperprior is a finite row-mixture model, not a deep neural
hypernetwork. For each row, it forms per-component histograms of the fixed PQ
indices, clusters rows deterministically, entropy-codes the row class, and uses
a class-specific categorical distribution for each PQ component:

```text
h_r = cluster(histogram(z[r, :, :]))
p(z[r, g, m] | h_r, m)
```

It is useful when rows have different codeword-usage distributions and the
reduction in conditional index entropy exceeds both the row-label cost and the
extra probability-table cost. It is harmful when row distributions are too
similar, classes are data-starved, or the index stream is too short to amortize
the additional tables. The q/k/v versus o/FFN split in this experiment is an
empirical instance of that trade-off; it is not yet a mechanistic explanation.

The component-AR and local-group AR models achieved positive held-out
cross-entropy gains in aggregate, but their executable streams were larger than
the global baseline (-0.020746 and -0.030543 bpw, respectively). Dense context
tables outweighed their predictive gain.

## Novelty Assessment

Row-conditioned entropy modeling alone is **not** a strong algorithmic novelty.
Context-adaptive arithmetic coding for neural-network parameters is established
in DeepCABAC, and entropy coding is part of the ISO Neural Network Coding
toolbox. Hierarchical side latents and autoregressive priors are also standard
learned-compression ideas. Entropy-constrained and rate-aware quantization
jointly optimizing assignments and code length predates this experiment.

The defensible contribution at the current stage is narrower:

1. A BitNet-specific attribution experiment over fixed ternary PQ indices.
2. Executable, decoder-tested complete bitstreams with all side information and
   probability tables charged.
3. A held-out, 999-permutation maxT test of row-index association that controls
   selection among the three side-context candidates. Complete physical file
   sizes separately determine whether that association amortizes coding
   overhead.
4. Evidence that the effect is projection-dependent rather than a universal
   property of BitNet weights.

These are useful methodology and empirical findings, but fixed-index recoding
is best described as an evaluation framework or codec ablation, not yet a new
compression algorithm.

Stronger algorithmic novelty would require joint optimization such as

```text
a[r,g,m] = argmin_k D(w[r,g,m], c[m,k])
                    + lambda * -log2 p_theta(k | h_r, causal_context)
```

with the hyperlatent rate, probability-model rate, codebooks, and complete
bitstream all in the objective. A task-aware distortion could replace MSE, but
must be compared at matched executable rate and matched model quality. The
current broad gate does not justify running that optimization globally. A new
pre-specified attention-only or adaptive-dispatch protocol is the supported
next step.

## Literature Position

- DeepCABAC introduced context-adaptive arithmetic coding and rate-distortion
  quantization for neural-network parameters:
  https://arxiv.org/abs/1905.08318
- Learned hierarchical and autoregressive priors are established entropy-model
  designs:
  https://proceedings.neurips.cc/paper/2018/hash/53edebc543333dfbf7c5933af792c9c4-Abstract.html
- Learned probability models and entropy penalties have been jointly optimized
  for neural-network weight representations:
  https://arxiv.org/abs/1906.06624
- Neural Network Coding explicitly standardizes parameter quantization and
  entropy coding:
  https://www.iso.org/standard/85545.html
- Recent post-training work continues to couple rate estimates with quantizer
  decisions rather than only recoding fixed indices:
  https://arxiv.org/abs/2505.18758
- Entropy-constrained VQ has jointly optimized distortion and variable code
  length since the classical ECVQ formulation:
  https://web.stanford.edu/class/ee398a/handouts/papers/Chou%20-%20EC%20VQ.pdf

## Reproducibility and Audit

Decision run:

```powershell
python scripts\run_multilayer_context_priors.py `
  --output-dir results\context_prior_multilayer_v1_crop_syncmaxt_final
```

Verified after the run:

- 241 repository tests passed; one unrelated test was skipped.
- All 144 `CTXPQ` streams independently decoded.
- All 24 endpoints had one source, fixed-index, and fixed-reconstruction digest
  across all six methods.
- Every result row matched the physical file size and recomputed gain.
- All 247 artifact-manifest entries matched size and SHA-256.
- The permutation file contained 999 unique seeds; the recomputed upper-tail
  p-value was 1/1000.

Authoritative outputs are under
`results/context_prior_multilayer_v1_crop_syncmaxt_final/`. This replay
supersedes the earlier `context_prior_multilayer_v1_crop` and intermediate
`context_prior_multilayer_v1_crop_syncmaxt` directories by applying one shared
row permutation across all maxT candidates for an endpoint and recording that
post-review amendment in its protocol snapshot. The corrected null mean is
-0.008578 bpw, its 95th percentile is -0.006241 bpw, and the decision remains
`p=0.001` with the same failed broad gate. The gate decision is
`crop_gate.json`; no full-matrix or conditional-ECVQ result exists because the
frozen prerequisites were not met.
