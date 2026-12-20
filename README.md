# k-ml-dataset

K1681 · 样本集划分 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

1–4096 个行索引，训练、验证、测试为排列中的连续三段。种子 0 固定顺序，正种子使用 Park–Miller 与拒绝采样 Fisher–Yates。中心化只读取训练段，推理复用中心值。按行隔离，不识别重复实体、时间相关或分组泄露。

## 架构与安装

公开接口与实现位于 [`ml_dataset.k`](ml_dataset.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import ml_dataset;`：

```sh
k add kense-labs/k-ml-dataset --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](ml_dataset.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：样本量、训练数、验证数各 0–5，种子 0–2。以集合位图、固定顺序、训练常数及留出哨兵判定完整分区和拟合隔离，失败保留旧计数。端到端另将留出数据替换为 NaN 检查推理一致性。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
