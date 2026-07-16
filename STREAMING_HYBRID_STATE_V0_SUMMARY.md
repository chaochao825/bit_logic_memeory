# Streaming Hybrid State V0 Summary

## Command

```bash
PYTHONPATH=. /home/wangmeiqi/anaconda3/envs/Qwen3/bin/python \
  -m streaming_hybrid_state.evaluate \
  --root /home/spco/online_video_state_decomposition/remote_results/clip_stratified_20260717 \
  --out-dir /home/spco/online_video_state_decomposition/streaming_hybrid_state_v0/formal_results_final_20260717 \
  --layers 15,22 \
  --max-train-samples 8000 \
  --kmeans-iterations 6

PYTHONPATH=. /home/wangmeiqi/anaconda3/envs/Qwen3/bin/python \
  -m streaming_hybrid_state.analyze \
  --results-dir /home/spco/online_video_state_decomposition/streaming_hybrid_state_v0/formal_results_final_20260717

PYTHONPATH=. /home/wangmeiqi/anaconda3/envs/Qwen3/bin/python \
  -m streaming_hybrid_state.review \
  --results-dir /home/spco/online_video_state_decomposition/streaming_hybrid_state_v0/formal_results_final_20260717 \
  --source-root /home/spco/online_video_state_decomposition/streaming_hybrid_state_v0
```

## Data

- 30 frozen CLIP hidden-state clips.
- Five video-change categories, six clips each.
- Per-category split: 3 train, 1 validation, 2 test.
- Layers 15 and 22, pooled from `24 x 24` to `4 x 4` tokens.

## Key Results

- Fourier predictor: Negative; test NMSE is 280-291% worse than EMA.
- Residual VQ: Mixed; only 2/10 matched rows reduce entropy by more than 30%.
- Raw PQ4 cosine: 0.9835 / 0.9887, versus INT4 0.9038 / 0.9368.
- Hardened DLGN: Negative; 0/10 provisional MLP-Pareto checks pass.
- Combined memory representation: Mixed; only layer 22 has qualified points.
- Conditional compute: Negative; no row has encoder-required rate below 30%.
- Maximum observed cheap-predict action rate: 0%.
- End-to-end Video-LLM task quality and measured latency: unvalidated.

## Review

Independent result audit: PASS with no major or minor issues.

## Next Experiment

Use EMA plus 2-bit/4-bit product or residual VQ and a small cost-aware decision
tree on a task-level streaming benchmark. Charge both innovation and refresh
for visual-encoder work, target `encoder_required_rate < 30%`, and postpone RTL
or PPA work until that gate passes.
