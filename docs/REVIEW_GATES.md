# Review Gates

每次修改 Python/Chisel/RTL、mapping 规则、testbench、综合脚本或结果汇总，都必须经过一个独立 review agent；review 不能由实现者的自检静默替代。

## Gate A：Weight Equivalence

- 输入只包含合法三值 `{-1,0,+1}`。
- mapping 只使用权重 equality/negation，不使用 activation 或输出。
- 每个 segment 最多进入一个 K=2 pair。
- `W_recon == W`，direct/pair 的权重 SHA 与 metadata 一致。
- Python 与 RTL/Chisel 测试覆盖随机、边界、交替符号和稀疏输入。

## Gate B：RTL Quality

- design module 无 `initial`、文件 I/O、动态数组和 test-only construct。
- signed extension、二补码取负、pair `XW+1` 位宽和 accumulator wrap 语义一致。
- 顶层端口固定且工具兼容，零权重不生成计算项。
- lint、仿真、elaboration、synthesis 状态分别报告，不互相替代。
- 检查组合环、latch、越界切片、隐式位宽和未驱动信号。

## Gate C：Result/Claim Audit

- `reuse_ratio`、term proxy、Yosys proxy、DC library mapping 分栏报告。
- synthetic fallback 必须显式标记。
- 约束未收敛时不能宣称 timing improvement。
- 没有 power/layout 数据时不能声称 power/PPA 改善。
- 历史 shared-decoder aggregate 未低于 1.58 bpp，结论保持 Negative。

现有 review 证据位于 [`reviews/`](../reviews)。本次 GitHub 整理还会生成独立的 `reviews/github_sync_review.md`。
