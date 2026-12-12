# 有限域契约验证

- 实现提交 `c53fe328cfe95a9b0a8ea0eed4e93b099419bd69`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为按从零开始的元素先序编号替换 XML 子树，保留范围外字节。分别验证原文、单元素片段和组合结果，phase 为 0、1、2，错误偏移相对对应阶段。支持转义属性、注释及 CDATA，不解析命名空间、外部实体或 DTD，非 ASCII 名称仅检查编码。
- [独立判据及枚举](model.k) 生成 280 个观察值，期望为真的有 51 个，为假的有 229 个。
- 输入边界为0–4 个子元素、七个编号、四个深度预算和两类替换树，独立生成预期字节并区分三阶段错误。另测空文档、重复属性、错配闭合、注释保留和逆向替换还原。
- 契约文件 SHA-256 为 `4f0139e9d6efc51509db29dc6bdac3dda9d383cdce4b6170d8757969a2d7ec1a`。

## 结果

```text
states: 559 generated, 280 distinct, 0 left on queue, depth 2
actions (times enabled): Done=279 Evaluate=279
VERDICT: PASS
states: 561 generated, 281 distinct, 0 left on queue, depth 2
actions (times enabled): Done=280 Evaluate=280
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `buf.append(src[n.stop..src.len])` 改为 `buf.append(src[n.start..src.len])` 后，第 3 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
