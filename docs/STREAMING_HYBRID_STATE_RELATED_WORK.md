# Streaming Hybrid State: Related-Work Positioning

This comparison is current as of 2026-07-17. Reported numbers are taken from
the linked primary paper pages. They are not placed in one numerical ranking
because the models, datasets, tasks, and cost boundaries differ.

## Comparison Table

| Work | Main mechanism | Published evidence | Relation to this V0 probe |
|---|---|---|---|
| [Fourier-VLM](https://arxiv.org/abs/2508.06038) | 2D DCT low-pass compression of spatial vision tokens | Up to 83.8% inference-FLOP reduction and 31.2% generation-speed improvement | Supports frequency structure on the spatial token grid. It does not validate our temporal hidden-state extrapolator, which loses badly to EMA. |
| [V-JEPA 2](https://arxiv.org/abs/2506.09985) | Large-scale learned latent prediction | Strong motion, anticipation, VideoQA, and planning results | Shows that latent prediction can be powerful when learned at scale. Our fixed short-window Fourier model is far weaker and should not be presented as comparable. |
| [StreamingTOM](https://openaccess.thecvf.com/content/CVPR2026/html/Chen_StreamingTOM_Streaming_Token_Compression_for_Efficient_Video_Understanding_CVPR_2026_paper.html) | Causal token reduction plus 4-bit online quantized memory | 15.7x KV-cache compression, 1.2x lower peak memory, 2x faster TTFT, task accuracy reported | Closest 4-bit streaming-memory reference. Our PQ4 result has representation quality only, with no task, cache, or latency evidence. |
| [STC](https://openaccess.thecvf.com/content/CVPR2026/html/Wang_Accelerating_Streaming_Video_Large_Language_Models_via_Hierarchical_Token_Compression_CVPR_2026_paper.html) | Frame-feature caching plus token pruning | Up to 99% retained accuracy, 24.5% lower ViT latency, 45.3% lower prefill latency | Directly measures the compute axes our method has not passed. Our best encoder skip is 36.2% and has no latency measurement. |
| [Unified Spatiotemporal Token Compression](https://openaccess.thecvf.com/content/CVPR2026/html/Du_Unified_Spatiotemporal_Token_Compression_for_Video-LLMs_at_Ultra-Low_Retention_CVPR_2026_paper.html) | Global spatiotemporal allocation, clustering, and text-aware merging | About 2% token retention preserves 90.1% of baseline performance at roughly 2.6% FLOPs | Strong task-level token-compression baseline. Our method preserves a bounded latent state rather than selecting task-relevant tokens, so direct quality claims are not available. |
| [MuKV](https://openaccess.thecvf.com/content/CVPR2026/html/Xiao_MuKV_Multi-Grained_KV_Cache_Compression_for_Long_Streaming_Video_Question-Answering_CVPR_2026_paper.html) | Patch/frame/segment KV memory with attention and frequency guidance | Long-streaming VideoQA gains with memory and online-efficiency evidence | Demonstrates that frequency is useful as one importance signal within multi-grained task-aware memory. Our frequency predictor is not competitive and has no retrieval path. |
| [DeltaQuant](https://openaccess.thecvf.com/content/CVPR2026/html/Li_DeltaQuant_4-bit_Video_Diffusion_Models_with_Spatiotemporal_Delta_Smoothing_CVPR_2026_paper.html) | Core tokens plus 4-bit spatiotemporal activation deltas | 2.9x model-size and 2.3x memory reductions, with an efficient kernel | Supports the general use of local delta quantization. It targets video diffusion activations and includes kernel evidence; our residual PQ is a frozen-representation probe. |
| [Deep Differentiable Logic Gate Networks](https://arxiv.org/abs/2210.08277) | Learned networks of discretized Boolean gates | Very high CPU inference throughput on classification tasks | Establishes the hardware appeal of hardened logic networks, but not their value for streaming policy control. |
| [Mind the Gap](https://openreview.net/forum?id=chYXaetMmz) | Gumbel noise and straight-through hardened DLGN training | 4.5x faster training, 98% smaller discretization gap, no unused gates | Sets a stronger training standard than our minimal fixed-wiring DLGN. Our negative result should motivate this recipe, not a universal logic-network rejection. |

## What Is Actually Competitive

The strongest V0 result is not a new end-to-end streaming system. It is the
observation that product VQ gives a much better 4-bit frozen-state
reconstruction than per-token INT4 on both tested layers:

```text
layer 15: PQ4 cosine 0.9835 versus INT4 0.9038
layer 22: PQ4 cosine 0.9887 versus INT4 0.9368
```

The 2-bit residual-PQ class also gives useful held-out rate-quality points.
These results justify carrying multi-bit PQ into a task-level experiment.

## Where It Is Not Competitive

Published streaming systems report task retention, end-to-end latency, cache
memory, or token/FLOP reduction. V0 reports none of those. Its best learned
policy still needs the current visual hidden state on at least 63.7% of frames,
and the simple decision-tree points need it on about 79.4% of frames.

Consequently, statements such as the following are not supported:

```text
faster than StreamingTOM or STC
better task retention than token compression
lower end-to-end memory than MuKV
hardware-efficient because the controller is a DLGN
```

## Defensible Research Position

A defensible next-paper hypothesis is narrower:

> A causal, fixed-size hidden state using multi-bit product/residual VQ and a
> cost-aware discrete update controller may offer a useful rate-quality and
> encoder-call trade-off for streaming Video-LLMs.

To become competitive, the next experiment must use the same class of evidence
as the related work:

1. task-level streaming VideoQA or assistant quality;
2. actual visual-encoder call rate and measured latency;
3. bounded memory over long streams;
4. comparisons against INT4 memory, token caching/pruning, and residual/delta
   quantization;
5. a learned logic controller only if it enters the MLP/tree Pareto set after
   hardening.
