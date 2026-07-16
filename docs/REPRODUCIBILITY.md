# 复现实验

## 1. 依赖

- Python 3.10+
- 当前 hardwire flow：`pip install -r requirements.txt`
- 历史 shared-decoder 全功能复现：`pip install -r requirements-legacy.txt`
- 可选：Verilator、sbt/Scala/Chisel、Yosys
- 外部 BitNet checkpoint；模型权重不包含在仓库中

原实验在远程 conda 环境中执行。公开仓库不固化服务器账号或绝对路径；请设置自己的环境和两个模型搜索根目录：

```text
/path/to/bitnet
/path/to/BitBitforward
```

其他机器请替换为自己的路径并显式传入 `--model-roots`。

## 2. V0/V1 扫描与 Python 验证

```bash
conda activate /path/to/bitnet-env

REPO="$PWD"
OUT="$REPO/work/dlg_cim"

python "$REPO/scripts/run_minimal_pair_fusion.py" \
  --root "$OUT" \
  --model-roots \
    /path/to/bitnet \
    /path/to/BitBitforward \
  --tile-m-list 8 16 32 64 128 \
  --x-width 8 \
  --acc-width 32 \
  --rtl-m 32 \
  --rtl-n 64 \
  --rtl-tile-m 16
```

脚本会生成权重统计、全层 mapping、equivalence CSV、gate proxy、RTL 和报告。若真实权重加载失败，脚本会降级到 deterministic synthetic 数据；发布结果中 `fallback_used=False`，复现时也必须检查该字段。

## 3. 固化 SystemVerilog

```bash
python "$REPO/scripts/run_hardwired_rtl_flow.py" \
  --root "$OUT" \
  --model-roots \
    /path/to/bitnet \
    /path/to/BitBitforward \
  --layer q_proj \
  --tile-m 16 \
  --n-limit 64 \
  --x-width 8 \
  --acc-width 32
```

核对输出 mapping、metadata、direct RTL 三者的 `weight_sha256`。发布 crop 的期望哈希是：

```text
8619235c7c3f4fcad2f927f20804fa6f9687dbcd8a0823feb66417c342004278
```

## 4. Chisel 与基础 Testbench

```bash
python "$REPO/scripts/run_chisel_hardwire_flow.py" \
  --root "$OUT" \
  --model-roots \
    /path/to/bitnet \
    /path/to/BitBitforward \
  --layer q_proj \
  --tile-m 16 \
  --n-limit 64 \
  --x-width 8 \
  --acc-width 32 \
  --run-sbt
```

该脚本生成完整 sbt 工程、Scala-time 固定权重、direct/pair modules 和 ChiselSim tests。权重是 elaboration-time 常量，不应形成 runtime weight ROM/SRAM 接口。

仓库同时保留生成的 SystemVerilog 自检 testbench。Verilator 5 可按本机安装方式编译；旧版本缺少 `--binary` 时应明确记录为 PARTIAL，而不是把 lint PASS 当作 simulation PASS。

## 5. Yosys

```bash
python "$REPO/scripts/run_yosys_hardwire_synth.py" \
  --root "$OUT" \
  --yosys "$(command -v yosys)" \
  --mappers cmos_balanced \
  --timeout 360
```

默认分析已知 q_proj crop。其他生成文件可用重复的参数显式传入：

```bash
--design NAME,FAMILY,direct,TOP_DIRECT,rtl_hardwire/direct.sv \
--design NAME_PAIR,FAMILY,pair_fused,TOP_PAIR,rtl_hardwire/pair.sv
```

同一 direct/pair crop 应使用相同且唯一的 `FAMILY`，以便计算成对 delta；`--no-include-chisel` 可关闭 Chisel 设计发现。

没有 Liberty/SDC 时，只能将 cell count、`stat -tech cmos` transistor estimate 和 longest topological path 作为相对 proxy。不要把这些字段写成硅后面积、功耗或真实时延。

## 6. Design Compiler

DC 数据来自私有 EDA wrapper，仓库只发布精简结果，不发布服务器认证、库路径和环境配置。复跑时必须保证：

- 每次连接后先初始化 EDA 环境。
- synthesis flist 只包含当前设计 RTL。
- Tcl `TOP_MODULE` 与被综合模块名一致。
- direct/pair 使用同一库、同一约束和同一报告解析规则。
- 归档原始报告后再比较，任何 timing violation 都保留在结论中。
