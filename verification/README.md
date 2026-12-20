# 有限域契约验证

- 实现提交 `0ba2d7d1b273b5d62e2421b3f1ad352f0940870a`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为.editorconfig 规则匹配与样式解析，支持 [*] 与 *.ext 段匹配、indent_style/indent_size/end_of_line 覆盖及非法值校验。
- [独立判据及枚举](model.k) 生成 32 个观察值，期望为真的有 18 个，为假的有 14 个。
- 输入边界为覆盖不同文件扩展名、合法/非法 indent_style 与 indent_size 范围共 32 组样本。
- 契约文件 SHA-256 为 `ebc7a72ebb20d8d6252c8de94187b7aa9ffa620cd39040bca04646a2978525f8`。

## 结果

```text
states: 63 generated, 32 distinct, 0 left on queue, depth 2
actions (times enabled): Done=31 Evaluate=31
VERDICT: PASS
states: 65 generated, 33 distinct, 0 left on queue, depth 2
actions (times enabled): Done=32 Evaluate=32
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if size < 1 || size > 16 {` 改为 `if size < 0 || size > 16 {` 后，第 3 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
