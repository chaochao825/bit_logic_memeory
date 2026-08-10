# Multi-Layer Context Prior and Conditional ECVQ Protocol

## Decision Gate

The experiment asks whether a probability model over fixed ternary PQ indices
generalizes beyond layer-0 q/k/v strongly enough to justify changing the PQ
assignment objective itself.

The work is intentionally split into two gates:

1. Compare executable fixed-index context models on attention, `o_proj`, and FFN
   projections across multiple layers.
2. Open conditional ECVQ only after the fixed-index effect passes the full-matrix
   gate.

No result from the crop stage can by itself open the joint-optimization gate.

## Fixed Representation

Every endpoint uses one deterministic ternary product quantizer:

```text
vector width       = 16
subvector width    = 4
product components = 4
requested K        = 32 per component
distortion         = weight MSE
entropy lambda     = 0
```

All context candidates receive the same canonical codebooks, indices, and
reconstruction. They may only replace the lossless probability model used to
encode the indices.

## Context Candidates

| Method | Context | Side information |
|---|---|---|
| Global | `p(z_m)` | none |
| Row histogram | `p(z_m | C_row)` | entropy-coded row class |
| Component AR(1) | `p(z_m | z_{m-1})` | causal, none |
| Local group AR(1) | `p(z_{g,m} | z_{g-1,m})` | causal, none |
| Decision tree | row-histogram tree leaf | entropy-coded leaf ID |
| Learned hyperprior | learned row index-histogram latent | entropy-coded latent ID |

All normalized frequency tables, side models, side streams, rANS states,
headers, codebooks, and framing are physically stored and charged. The primary
rate is the actual byte length of a decoder-tested `CTXPQ` file.

## Development and Confirmation

- Development: layers 0 and 10.
- Confirmation: layers 20 and 25.
- Projection set: q/k/v/o/up/down.
- Endpoint source: the existing deterministic 256-row crops.
- Fit/held-out split: 50/50 rows with a frozen seed.

The crop stage compares all six methods. It selects at most one context for the
full-matrix gate and remains explicitly crop-scoped evidence.

## Permutation Test

The three side-context models use 999 deterministic permutations. For each
endpoint and replicate, one row permutation is shared by all three candidates
and applied separately inside fit and held-out rows. This preserves class sizes,
side-label rate, and the candidates' joint dependence while destroying
label-index association.

The primary statistic is the maximum confirmation aggregate held-out net gain
across the three side-context candidates. Comparing it with the corresponding
permutation maximum implements a maxT family-wise test, so selecting the best
of the three methods is included in the null distribution.

With 999 permutations, the smallest empirical upper-tail value is `1/1000`.

## Gate to Full Matrices

The crop gate passes only when:

```text
all complete streams decode exactly
best confirmation physical gain >= 0.01 bpw
positive physical gain on at least 2/3 of confirmation endpoints
positive aggregate gain for attention and FFN
positive aggregate gain in both confirmation layers
positive aggregate held-out net gain
maxT permutation p <= 0.01
```

The full stage then freezes that winner and evaluates layer 0/10/20/25
`o_proj`, `gate_proj`, `up_proj`, and `down_proj` matrices. Synthetic weights
are not permitted.

## Gate to Conditional ECVQ

Conditional ECVQ remains closed until the full stage passes. If opened, only
the PQ assignment objective may change:

```text
assignment cost = distortion + lambda * conditional_code_length
```

The comparison must use complete executable rate at equal distortion against:

```text
fixed PQ + global prior
fixed PQ + winning conditional prior
global entropy-constrained PQ
conditional entropy-constrained PQ
```

The machine-readable authority is
`configs/context_prior_multilayer_v1.json`.

## Protocol Amendment

Post-review, the maxT implementation was corrected to share one row
permutation across candidates for each endpoint and replicate. The original
candidate set, real statistics, thresholds, data split, and physical streams
were unchanged. A full replay produced the same `p=0.001` decision and is
stored in `results/context_prior_multilayer_v1_crop_syncmaxt`. This amendment is
recorded in the machine-readable configuration rather than described as part of
the original pre-specification.
