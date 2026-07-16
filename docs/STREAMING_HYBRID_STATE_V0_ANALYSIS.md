# Streaming Hybrid State V0: Component and Combination Analysis

## Executive Summary

This experiment evaluates the proposed spectral predictor, residual VQ, logic
controller, and their open-loop combination on one shared causal corpus.

| Question | Verdict |
|---|---|
| Experiment and accounting integrity | PASS |
| Fourier predictor versus simple causal predictors | Negative |
| Prediction-residual VQ | Mixed |
| Hardened DLGN controller | Negative |
| Combined bounded-state representation | Mixed |
| Conditional visual compute | Negative |
| End-to-end Video-LLM competitiveness | Unvalidated |

The recommended V1 core is:

```text
EMA state predictor
+ multi-bit residual PQ
+ small decision-tree controller
```

The current Fourier predictor and DLGN should not remain core contributions.
The next gate is task-level streaming quality and a true encoder-required rate
below 30%, not a return to a mandatory 1.0 or 1.58 bit target.

## Protocol

- Corpus: 30 frozen CLIP visual-hidden clips, 16 frames per clip.
- Categories: camera motion, high change, object motion, scene cut, static.
- Split per category: 3 train, 1 validation, 2 test clips.
- Layers: 15 and 22.
- Hidden tensor: `24 x 24 x 1024`, pooled to `4 x 4` tokens per frame.
- Predictor selection: validation NMSE; final metrics use held-out clips.
- PQ codebooks: trained only on train clips.
- Controller input: seven current/previous RGB summary statistics.
- Combined evaluation: open-loop decoded history, not target hidden history.
- Rate accounting: payload, bitmap, scale, action, codebook, and controller
  description bits.
- Any codebook value, scalar scale, tree threshold, or DLGN threshold charged
  as FP16 is actually rounded through FP16 before held-out evaluation.

This is a representation-level probe. It does not measure Video-LLM task
accuracy, ViT latency, LLM prefill latency, area, power, or timing.

## Predictor Result

Simple EMA predictors decisively beat the tested Fourier extrapolators.

| Layer | Best simple | Test NMSE | Best Fourier | Test NMSE | Fourier NMSE change |
|---:|---|---:|---|---:|---:|
| 15 | EMA, alpha 0.50 | 0.3291 | Fourier H8/K2 | 1.2851 | +290.5% |
| 22 | EMA, alpha 0.75 | 0.3250 | Fourier H8/K2 | 1.2361 | +280.3% |

The selected EMA residual also became more temporally spectrally entropic:

| Layer | Raw entropy | EMA residual entropy | Change |
|---:|---:|---:|---:|
| 15 | 0.3749 | 0.6700 | +78.7% |
| 22 | 0.3616 | 0.6935 | +91.8% |

Therefore, this probe does not support the proposed claim that a short-window
Fourier model isolates a cheaper slow state. This does not contradict spatial
DCT token compression or learned latent world models; it rejects this specific
temporal extrapolator on these frozen hidden trajectories.

## Multi-Bit Quantization

Allowing 2-bit and 4-bit operating points is useful. At nominal 4 bit/scalar,
raw product VQ substantially outperforms per-token INT4 scalar quantization:

| Layer | Raw PQ4 cosine | INT4 cosine | Raw PQ4 effective bps | INT4 effective bps |
|---:|---:|---:|---:|---:|
| 15 | 0.9835 | 0.9038 | 4.003 | 4.016 |
| 22 | 0.9887 | 0.9368 | 4.003 | 4.016 |

Residual PQ improves low-rate reconstruction, but the actual stream rate must
be read rather than the nominal index rate. For example, the nominal 0.5-bit
residual point uses about 0.721 effective bit/scalar after the first-frame
refresh and metadata.

| Layer | Point | Effective bps | Cosine |
|---:|---|---:|---:|
| 15 | raw PQ0.5 | 0.501 | 0.6483 |
| 15 | residual PQ0.5 | 0.721 | 0.7704 |
| 22 | raw PQ0.5 | 0.501 | 0.6105 |
| 22 | residual PQ0.5 | 0.721 | 0.7390 |
| 15 | raw PQ2 | 2.006 | 0.9464 |
| 15 | residual PQ2 | 2.132 | 0.9648 |
| 22 | raw PQ2 | 2.006 | 0.9467 |
| 22 | residual PQ2 | 2.132 | 0.9593 |

Only 2 of 10 matched codebook rows reduce index entropy by more than 30%.
Both are the smallest `K=16, d=8` operating points. The reduction shrinks to
roughly 5-8% for the 2-bit and 4-bit codebooks. Residual VQ is consequently
Mixed: useful at low rate, but not a universal event-symbolization result.

## Controller Result

The small hardened DLGN contains 128 logic gates and a 2,256-bit static
description, versus 9,792 bits for the 2-layer MLP. That compactness did not
translate into reliable algorithmic quality:

- DLGN passed 0 of 10 provisional MLP-Pareto checks.
- Mean test balanced accuracy: MLP 0.542, DLGN 0.453.
- Validation soft/hard disagreement was large and unstable on most rows.
- The decision tree averaged 0.495 balanced accuracy using only 72-210 static
  bits and is the better current hardware-friendly controller candidate.

The DLGN result is Negative for this implementation, not a universal rejection
of logic gate networks. A future logic controller would need a mature
Gumbel/straight-through recipe and possibly learnable connectivity.

## Combined Result

Layer 22 contains rate-quality Pareto points, while layer 15 does not meet the
0.95 cosine gate and its best learned policies are dominated by raw PQ2.

| Layer | Budget | Controller | Cosine | Effective bps | Encoder required | Encoder skip |
|---:|---:|---|---:|---:|---:|---:|
| 22 | 2.0 | decision tree | 0.9542 | 2.010 | 79.4% | 20.6% |
| 22 | 2.0 | DLGN | 0.9551 | 2.048 | 81.2% | 18.8% |
| 22 | 4.0 | decision tree | 0.9700 | 3.179 | 79.4% | 20.6% |
| 22 | 4.0 | DLGN | 0.9703 | 3.255 | 81.2% | 18.8% |

The distinction between refresh and encoder work is essential:

```text
encoder_required_rate = innovation_rate + refresh_rate
encoder_skip_rate     = reuse_rate + predict_rate
```

Innovation coding still needs the current hidden state. The best learned MLP
reaches only 36.2% encoder skip, and no row reaches the required
`encoder_required_rate < 30%`. Furthermore, the learned predictor action is
never selected: its maximum observed rate is 0.0. The proposed four-action
state machine therefore collapses to reuse, innovation, and refresh.

The combined representation is Mixed because layer 22 provides useful
rate-quality trade-offs. Conditional visual compute is Negative.

## Competitive Position

The current experiment is competitive only on a narrow internal axis:

- causal and open-loop evaluation;
- bounded current-state memory;
- explicit 0.5 to 4 bit/scalar accounting;
- strong PQ4 representation quality;
- tiny decision-tree control.

It is not yet competitive with published streaming Video-LLM systems on their
reported axes:

- no task accuracy;
- no measured ViT or prefill latency;
- no demonstrated long-stream memory retrieval;
- no encoder-required rate below 30%;
- no end-to-end memory or TTFT measurement.

See [the related-work comparison](STREAMING_HYBRID_STATE_RELATED_WORK.md) for
the exact claim boundary.

## Recommendation

1. Remove Fourier from V1 and retain EMA as the causal predictor baseline.
2. Retain raw PQ4 as the high-quality representation upper bound.
3. Retain residual PQ around the 2-bit class as the main low-rate candidate.
4. Use a small decision tree before investing further in DLGN training.
5. Redefine controller labels with encoder cost: innovation and refresh must
   both be expensive.
6. Evaluate the selected points on a streaming VideoQA task and measure actual
   ViT calls, task retention, memory, and latency.
7. Begin RTL/PPA only if the task-level and encoder-required gates pass.

The machine-readable evidence and independent review are under
`results/streaming_hybrid_state_v0_20260717/`.
