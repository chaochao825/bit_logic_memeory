# Row-Conditioned PQ/VQ Index Prior: Validation and Novelty Assessment

## Executive conclusion

The fixed-index hypothesis is supported on layer-0 `q_proj`, `k_proj`, and
`v_proj` of `bitnet_b1_58-3B`.

At the locally pre-specified operating point (`K=16` row classes), replacing the global
ETPQ index model with `p(index | row_class)` reduces the complete executable
ETPQ rate by `0.1218046875` bits per weight over 30,720,000 ternary weights.
The original aggregate rate is `1.07215078125 bpw`; the row-conditioned rate is
`0.95034609375 bpw`, an 11.36% reduction of the complete ETPQ stream.

This is a lossless recoding of the already selected lossy PQ representation.
The codebooks, PQ indices, sparse corrections, reconstructed ternary weights,
distortion, and model behavior are unchanged. It is not a new quantizer and it
does not improve perplexity by itself.

The empirical effect is strong. The primitive idea is not fundamentally new:
conditional entropy coding of VQ/PQ indices predates modern neural networks.
The potentially publishable contribution is the specific BitNet conditioning
signal, complete executable accounting, and evidence that it predicts
task-aware PQ indices across full projection rows.

## Hypothesis and codec

For ternary row `r`, define a three-value histogram:

```text
h_r = [count(-1), count(0), count(+1)]
C_r = row_histogram_cluster(h_r)
```

For each of four product-quantizer components, the old ETPQ model uses one
global static distribution:

```text
p(z_m)
```

The tested replacement uses:

```text
p(z_m | C_r)
```

Row classes are fitted on a fixed 50% row split. Held-out rows are assigned
with frozen smoothed ternary-histogram models. The decoder does not receive the
histogram models for free: every row-class ID is stored in the bitstream. Each
conditional occupancy model, byte padding, stream length, and rANS state is
also stored and charged.

`RCETPQ01` is a complete executable format. It retains the original ETPQ
header fields, codebooks, and sparse-correction payload, replaces only the
global index section, and reconstructs the same canonical PQ representation.
Its physical file length equals:

```text
original_etpq_bits - original_index_bits + conditional_index_bits
```

No estimated compression ratio is used for the primary result.

## Full-projection results

| Projection | Original ETPQ | K=16 ETPQ | Gain | Held-out gain | Null q95 |
|---|---:|---:|---:|---:|---:|
| q_proj | 1.037651 | 0.899105 | 0.138545 | 0.143842 | -0.002590 |
| k_proj | 1.085555 | 0.946209 | 0.139347 | 0.146181 | -0.002562 |
| v_proj | 1.093246 | 1.005724 | 0.087522 | 0.089218 | -0.002944 |
| Aggregate | 1.072151 | 0.950346 | 0.121805 | 0.126414 | -0.002771 |

All rate columns are bits per original ternary weight. `Null q95` is the 95th
percentile over 16 deterministic permutations of the row-class labels. A null
permutation preserves the exact class sizes and therefore the class-ID and
model-family overhead, but destroys the relationship between a row's ternary
histogram class and its PQ indices.

The locally pre-specified decision gate required all of the following:

```text
complete physical gain >= 0.01 bpw
held-out cross-entropy gain > 0
real-label physical gain > permuted-label null q95
full projection rather than crop scope
```

All four conditions pass.

This protocol was frozen locally before these output directories were created,
but it was not committed to an immutable public registry. With 16 permutations,
the aggregate randomized upper-tail value is `1/17 = 0.0588235`, which is also
the smallest resolvable value. The null gate is therefore useful evidence
against a random class-label explanation, but it is not a claim of conventional
`p < 0.05` statistical significance.

## Code-size ablation

| K | q_proj gain | k_proj gain | v_proj gain |
|---:|---:|---:|---:|
| 2 | 0.108985 | 0.103344 | 0.066059 |
| 4 | 0.132086 | 0.132351 | 0.083227 |
| 8 | 0.138081 | 0.138784 | 0.087347 |
| 16 | **0.138545** | **0.139347** | **0.087522** |
| 32 | 0.136796 | 0.137560 | 0.085520 |

The ideal conditional entropy and held-out prediction generally continue to
improve or saturate at `K=32`, but the transmitted class IDs and 128
class-component models make the executable rate worse. `K=16` is the physical
optimum on all three projections. This agreement was observed after freezing
`K=16` as the primary point; it was not used to redefine the gate.

For `K=16`, each projection stores 3,200 four-bit class IDs (`12,800 bits`).
The conditional occupancy models cost about `23 Kbits` and framing costs
`2,048 bits`. These costs are much smaller than the 0.90-1.43 Mbit reduction
in rANS index payload. Random labels produce no payload reduction and therefore
lose roughly `0.003 bpw` after overhead.

## Why the signal exists

The rows are not being reused exactly. The row class predicts the mixture of
local four-trit patterns seen by PQ:

```text
row zero ratio / sign balance
        -> frequency of local ternary subvectors
        -> frequency of selected codewords
        -> lower H(index | row_class)
```

At `K=16`, the measured mutual information is 2.276, 2.289, and 1.459 bits per
16-weight PQ block for q, k, and v. The four PQ components each contribute a
positive amount. The held-out gains are close to the full-data mutual
information gains, so the effect is not explained by fitting many occupancy
tables to the same rows.

This does not contradict the earlier observation that exact COPY/NEG reuse is
rare. Exact logic reuse asks whether long ternary segments are identical.
The row prior asks only whether the distribution over lossy VQ indices changes
with a low-dimensional row statistic. The second condition is much weaker and
can hold even when every long segment is unique.

## Novelty assessment

### What is not new

- Entropy-constrained VQ is a classical rate-distortion method.
- Product-code VQ with independent and conditional feature-index entropy codes
  was already described in 1994.
- Learned or autoregressive priors over discrete VQ codes are standard in
  VQ-VAE and neural compression.
- Modern LLM quantizers already treat codebook indices and index overhead as
  first-class parts of a compressed representation.

Therefore, a claim such as "conditioning VQ indices reduces entropy" would not
be novel.

### What may be new enough to develop

- The context is derived from the ternary output-channel histogram rather than
  spatial neighbors, activations, or a learned hyperprior.
- It is tested on fixed task-aware PQ indices for BitNet ternary weights, with
  no retraining and no change to distortion.
- The evaluation uses executable rANS streams, complete metadata accounting,
  a single-file decoder, held-out rows, and class-size-preserving nulls.
- The gain is large enough (`0.1218 bpw`) to matter relative to an approximately
  one-bit ETPQ representation.

This supports **medium method/application novelty**, not a strong foundational
novelty claim. A paper claim should be framed as a context model for ternary
weight-code indices, then differentiated experimentally from stronger context
models.

Relevant prior art makes that boundary fairly sharp:

- Entropy-constrained product-code VQ already considered independent and
  conditional feature-index entropy codes in 1994: [Nasrabadi and King,
  1994](https://pure.psu.edu/en/publications/entropy-constrained-product-code-vector-quantization-with-applica/).
- VQ-VAE established learned priors over discrete latent codes:
  [van den Oord et al., 2017](https://arxiv.org/abs/1711.00937).
- Conditional probability models are a standard mechanism in learned entropy
  coding: [Mentzer et al., 2018](https://openaccess.thecvf.com/content_cvpr_2018/papers/Mentzer_Conditional_Probability_Models_CVPR_2018_paper.pdf).
- Recent LLM vector quantizers such as [AQLM](https://arxiv.org/abs/2401.06118),
  [VPTQ](https://arxiv.org/abs/2409.17066), and
  [ICQuant](https://arxiv.org/abs/2505.00850) reinforce that code indices and
  their rates are part of the representation design, although they do not by
  themselves establish this exact ternary row-histogram context.

Accordingly, the result supports a useful new conditioning signal and codec
instantiation. It does not establish that conditional index modeling itself is
new, nor does this limited literature comparison prove first publication of
the exact row-histogram construction.

## Provenance and recovery audit

The 210 server accepted TCP connections through the 169 host but did not return
an SSH banner during this run. No remote command was executed. Work continued
without changing the experiment identity:

1. The public `1bitLLM/bitnet_b1_58-3B` safetensors shard was read with strict
   HTTP byte ranges for only layer-0 q/k/v tensors.
2. Ternarized q/k/v tensors matched the archived full-weight manifest hashes,
   ternary counts, and complete ETPQ source SHA-256 values.
3. The original ETPQ candidates were rebuilt with the archived task signals,
   split, seed, and hyperparameters.
4. All three rebuilt ETPQ streams matched the archived original stream SHA-256
   exactly, including reconstruction SHA, index bits, and fit iteration traces.

The full experiment therefore uses the same fixed representations as the 210
run, not substitute retraining outcomes.

## Claim limits

- One BitNet model, one layer, and three attention projections were tested.
- No FFN, `o_proj`, multi-layer, or multi-model generalization is established.
- No decoder throughput, random-access behavior, hardware area, power, or
  timing was measured.
- The result does not establish a lower perplexity; exact recoding preserves
  the previous reconstruction.
- The null test isolates label-index association, but does not prove that row
  histograms are the best or only useful context.

## Recommended next experiment

Keep the quantizer and physical coder fixed and compare these priors at equal
complete rate:

```text
global p(z_m)
fixed row-position buckets
zero-ratio-only classes
full {-1,0,+1} histogram classes
p(z_m | class, z_<m) component-autoregressive prior
p(z_g | class, z_{g-1}) local-group context
small decision-tree context
oracle per-row model lower bound
```

Run the comparison over all attention and FFN projections in several layers,
with cross-layer transfer of the row classifier. If the histogram context
survives those controls, jointly optimize the PQ assignment with the
conditional rate term. That conditional ECVQ step is the higher-potential
algorithmic contribution; the current fixed-index result supplies the evidence
needed to justify it.

## Reproducible artifacts

- Full executable results:
  `results/row_conditioned_index_prior_v1_full_validated/`
- Crop screening results:
  `results/row_conditioned_index_prior_v1_crop_executable/`
- Frozen protocol:
  `configs/row_conditioned_index_prior_v1.json`
- Conditional/index and integrated ETPQ codec:
  `scripts/row_conditioned_index_prior.py`
- Experiment runner:
  `scripts/run_row_conditioned_index_prior.py`
- Projection-result merger:
  `scripts/merge_row_conditioned_index_prior.py`
- Range-checked source recovery utility:
  `scripts/fetch_hf_safetensor_ranges.py`
- Independent review and post-fix disposition:
  `reviews/row_conditioned_index_prior_review.md`
