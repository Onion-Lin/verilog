# Verilog 教学示例

目录结构：

- `stdcells.v`：模拟简单标准单元（基础门模块）。
- `behavioral/`：行为级实现（可读性高，便于理解）。
- `gatelevel/`：基于标准单元的门级实现（便于与行为级对照）。
- `tb/`：测试平台（testbench）。

快速仿真（需安装 Icarus Verilog）：

```bash
# 在本目录的上级目录（lecture）运行：
iverilog -o alu_tb verilog_teach/stdcells.v \
  verilog_teach/behavioral/half_adder.v \
  verilog_teach/behavioral/full_adder.v \
  verilog_teach/behavioral/adder4.v \
  verilog_teach/behavioral/alu.v \
  verilog_teach/gatelevel/half_adder_gate.v \
  verilog_teach/gatelevel/full_adder_gate.v \
  verilog_teach/gatelevel/adder4_gate.v \
  verilog_teach/gatelevel/alu_gate.v \
  verilog_teach/tb/alu_tb.v
vvp alu_tb
```

说明：
- 行为级实现用于教学功能与测试；门级实现基于 `stdcells.v` 所定义的标准单元进行组合，便于对照（类似使用标准单元库的流程）。
- 你可以把 `stdcells.v` 替换为目标 PDK 或厂商提供的网表（命名匹配），然后在 EDA 工具中综合/布局布线验证差异。

扩展建议：
- 增加更复杂的 ALU 操作（移位、比较等）。
- 添加约束脚本并用综合器（例如 Yosys）综合，比较门级网表。
