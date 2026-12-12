# 有限域契约验证

- 实现提交 `aa7014236eed6d18dc6a9e2f210bab6a6137d95d`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为1–4096 个行索引，训练、验证、测试为排列中的连续三段。种子 0 固定顺序，正种子使用 Park–Miller 与拒绝采样 Fisher–Yates。中心化只读取训练段，推理复用中心值。按行隔离，不识别重复实体、时间相关或分组泄露。
- [独立判据及枚举](model.k) 生成 648 个观察值，期望为真的有 105 个，为假的有 543 个。
- 输入边界为样本量、训练数、验证数各 0–5，种子 0–2。以集合位图、固定顺序、训练常数及留出哨兵判定完整分区和拟合隔离，失败保留旧计数。端到端另将留出数据替换为 NaN 检查推理一致性。
- 契约文件 SHA-256 为 `d8a95643e5c16a9d7e32d8d110ef14851bbdc621d7886c9a4f9bbc5d649c4065`。

## 结果

```text
states: 1295 generated, 648 distinct, 0 left on queue, depth 2
actions (times enabled): Done=647 Evaluate=647
VERDICT: PASS
states: 1297 generated, 649 distinct, 0 left on queue, depth 2
actions (times enabled): Done=648 Evaluate=648
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if i < s.train` 改为 `if i <= s.train` 后，第 234 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
