# k-ml-dataset

K1681 · 样本集划分 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

1–4096 个行索引，训练、验证、测试为排列中的连续三段。种子 0 固定顺序，正种子使用 Park–Miller 与拒绝采样 Fisher–Yates。中心化只读取训练段，推理复用中心值。按行隔离，不识别重复实体、时间相关或分组泄露。

## 使用与验证

在消费项目运行 `k add kense-labs/k-ml-dataset` 和 `k lock`，然后在源码中使用 `import ml_dataset;`。

[实现](ml_dataset.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

样本量、训练数、验证数各 0–5，种子 0–2。以集合位图、固定顺序、训练常数及留出哨兵判定完整分区和拟合隔离，失败保留旧计数。端到端另将留出数据替换为 NaN 检查推理一致性。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
