# Bit Logic Memory: Fixed-Model Hardwired Ternary BitNet

本仓库验证一种 fixed-model BitNet 实现：不把三值权重作为运行时 SRAM/ROM 对象读取，而是在生成硬件时把固定权重编译成加、减、跳过和直连关系。

```text
W = +1  ->  acc += x
W = -1  ->  acc -= x
W =  0  ->  no contribution
```

当前包含两个精确实现：

- **V0 Direct hardwire**：每个非零权重直接展开为加/减项，零权重不生成项。
- **V1 Exact K=2 pair fusion**：在 row tile 内寻找完全相同或完全相反的 column segment，先计算 `x_i + x_j` 或 `x_i - x_j`，再复用一个 base segment。

## 当前结论

| 维度 | 结论 |
|---|---|
| 传统 shared-decoder 压缩 | **Negative**：没有 non-raw aggregate 配置低于 `1.58 bpp` |
| V0/V1 Python bit-exact 验证 | **PASS** |
| 固化 RTL 与原始权重一致性 | **PASS**，权重哈希一致，110/110 用例通过 |
| RTL 规范/可综合子集检查 | **PASS**；当时服务器上的完整 RTL 仿真因 Verilator 版本较旧标为 PARTIAL |
| 结构复用机会 | **Positive but tile-sensitive**；短 tile 复用率高，tile 增大后快速下降 |
| 当前 16x64 crop 综合收益 | **Negative/Mixed**；pair-fusion 没有形成稳定面积或延迟优势 |

最重要的边界是：**功能验证通过不等于 PPA 获益**。Yosys 结果是 technology-light proxy；DC 虽完成库映射，但当前组合顶层约束未收敛，不能据此声称面积、功耗或时序已经改善。

## 仓库导航

- [方法与复用率定义](docs/METHOD.md)
- [完整结果梳理](docs/RESULTS.md)
- [复现实验](docs/REPRODUCIBILITY.md)
- [Review gates](docs/REVIEW_GATES.md)
- [Yosys 综合报告](docs/yosys_synthesis_analysis_report.md)
- [Design Compiler 综合摘要](docs/dc_synthesis_summary.md)
- [`scripts/`](scripts)：权重审计、pair mapping、RTL/Chisel 生成和 Yosys 分析脚本
- [`rtl/`](rtl)：当前 q_proj 16x64 crop 的 direct / pair-fused 可综合 SystemVerilog
- [`sim/`](sim)：自检 SystemVerilog testbench
- [`mapping/`](mapping)：与发布 RTL 对应的 exact COPY/NEG mapping 和权重哈希
- [`results/`](results)：功能、综合和历史 shared-decoder 结果
- [`reviews/`](reviews)：独立权重一致性、RTL 和结果审计报告

模型权重、完整全层 mapping、综合中间网表和私有 EDA 配置不进入 Git；这些内容体积大、可再生成，或包含环境相关信息。

## 快速复现

在具有 BitNet 权重、PyTorch 和 `safetensors` 的环境中：

```bash
python scripts/run_minimal_pair_fusion.py \
  --root "$PWD/work/dlg_cim" \
  --model-roots /path/to/bitnet /path/to/BitBitforward

python scripts/run_hardwired_rtl_flow.py \
  --root "$PWD/work/dlg_cim" \
  --model-roots /path/to/bitnet /path/to/BitBitforward
```

Chisel 和 Yosys 的完整命令见 [docs/REPRODUCIBILITY.md](docs/REPRODUCIBILITY.md)。

## 下一步

优先进行 representative crop / 多 tile 的 library-mapped synthesis sweep，并将 pairing 目标从“匹配列数量最大”改为“预估门成本最小”。在证明 K=2 的真实综合收益前，不应直接扩展到 K=4 或宣称 full-layer PPA 改善。

## License

仓库所有者尚未选择开源许可证；在加入正式 `LICENSE` 前，不应假定代码或结果已获得再分发授权。
