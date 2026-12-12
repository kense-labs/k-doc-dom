# k-doc-dom

K0247 · 文档树修改 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按从零开始的元素先序编号替换 XML 子树，保留范围外字节。分别验证原文、单元素片段和组合结果，phase 为 0、1、2，错误偏移相对对应阶段。支持转义属性、注释及 CDATA，不解析命名空间、外部实体或 DTD，非 ASCII 名称仅检查编码。

## 使用与验证

在消费项目运行 `k add kense-labs/k-doc-dom` 和 `k lock`，然后在源码中使用 `import doc_dom;`。

[实现](doc_dom.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

0–4 个子元素、七个编号、四个深度预算和两类替换树，独立生成预期字节并区分三阶段错误。另测空文档、重复属性、错配闭合、注释保留和逆向替换还原。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
