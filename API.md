# 样本集划分接口草案

建议导入名为 `ml_dataset`。以下为讨论用伪签名，未承诺 K ABI。

```text
split_samples(input, options) -> Result
dataset_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 训练样本与参数，首个夹具使用「为样本集划分构造最小有效训练样本与参数，调用 split_samples。对照组覆盖固定分割和乱序训练集」 |
| 成功 | 返回模型或评测结果，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。验证集数据不得参与拟合 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
