# k-doc-dom

K0247 · 文档树修改 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按从零开始的元素先序编号替换 XML 子树，保留范围外字节。分别验证原文、单元素片段和组合结果，phase 为 0、1、2，错误偏移相对对应阶段。支持转义属性、注释及 CDATA，不解析命名空间、外部实体或 DTD，非 ASCII 名称仅检查编码。

## 架构与安装

根门面 [`doc_dom.k`](doc_dom.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import doc_dom;`：

```sh
k add kense-labs/k-doc-dom --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](doc_dom.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：0–4 个子元素、七个编号、四个深度预算和两类替换树，独立生成预期字节并区分三阶段错误。另测空文档、重复属性、错配闭合、注释保留和逆向替换还原。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
