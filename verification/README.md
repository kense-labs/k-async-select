# 有限域契约验证

- 实现提交 `0773870e5c8aacadbd34ca29db7435321ac19f39`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为两个异步任务竞争，取消落败方，记录首个索引和值。支持一次消费或显式取消。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 4 个，为假的有 12 个。
- 输入边界为两次提交所有 −1 至 2 的索引组合，检查落败方不能覆盖已交付结果。
- 契约文件 SHA-256 为 `fff4c772321e494eff939375cf8c8aa3d9246f7fec5d61b844c1c829991dc808`。

## 结果

```text
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `fn select_diagnostic(w: Winner&, i: i64) -> const u8[:] { if i < 0 || i > 1 { return "invalid index"; } if w.index != -1 || w.consumed { return "closed"; } return ""; }` 改为 `fn select_diagnostic(w: Winner&, i: i64) -> const u8[:] { if i < 0 || i > 1 { return "invalid index"; } if w.index < -1 || w.consumed { return "closed"; } return ""; }` 后，第 5 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
