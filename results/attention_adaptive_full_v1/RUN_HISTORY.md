# Attention-Adaptive Full Run History

`RUN_COMMAND.txt` is immutable provenance for the command that first created the result directory; it is not the complete execution history.

`RUN_HISTORY.jsonl` contains explicitly marked retrospective records for the three commands below. Their original wall-clock timestamps were not captured and are left `null`; subsequent runner invocations are appended as `record_type=live` with timestamps.

## 1. Successful Endpoint Probe

```bash
/home/wangmeiqi/zhuoziying/env/bitnet/bin/python \
  scripts/run_attention_adaptive_full.py \
  --protocol configs/attention_adaptive_full_v1.json \
  --output-dir results/attention_adaptive_full_v1 \
  --endpoint layer0_q_proj
```

## 2. Complete Frozen Run

```bash
/home/wangmeiqi/zhuoziying/env/bitnet/bin/python \
  scripts/run_attention_adaptive_full.py \
  --protocol configs/attention_adaptive_full_v1.json \
  --output-dir results/attention_adaptive_full_v1 \
  --workers 16 --resume
```

The successful probe result was validated and reused; the remaining endpoints and controls were completed before the final merge and gate decision.

## 3. Post-Gate Sequential Decode Benchmark

```bash
/home/wangmeiqi/zhuoziying/env/bitnet/bin/python \
  scripts/rebenchmark_attention_adaptive_decode.py \
  --result-dir results/attention_adaptive_full_v1 \
  --repetitions 5 --warmups 1
```

This single-process benchmark alternates global/adaptive decode order. It is an engineering sensitivity check and does not alter the frozen gate metrics.
