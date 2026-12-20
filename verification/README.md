# 有限域契约验证

- 实现提交 `5cc4d20de2c02b39d39614f4a376381ec1b3fddd`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为套餐额度校验与软告警判定，检查 used + request <= limit 并计算剩余额度与 80% 预警标志，拒绝负额度参数。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 7 个，为假的有 9 个。
- 输入边界为额度上限、已用与请求增量组合共 16 组套餐额度验证。
- 契约文件 SHA-256 为 `1685fda978628c777d79c282bb3c8bbc5d53759d784a21248d7640066637eee2`。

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

在临时副本把 `    let allowed = used + req <= limit;` 改为 `    let allowed = used + req < limit;` 后，第 12 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
