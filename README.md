# k-ecosystem-dashboard

K2000 · 生态进度看板 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

K 生态 2000 库全景进度看板汇总器，强制 published <= verified <= total 层次守恒不变量并计算万分比完成率。

## 架构与安装

根门面 [`ecosystem_dashboard.k`](ecosystem_dashboard.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import ecosystem_dashboard;`：

```sh
k add kense-labs/k-ecosystem-dashboard --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](ecosystem_dashboard.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：总数、已验证数与已发布数层次守恒及违背不变量共 16 组进度看板验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
