# k-ecosystem-quality

K1995 · 发布质量门槛 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 生态发布质量总门槛评估器，强制审计、测试、双界 TLC 验证、消费者安装与零逃生舱 (escape_hatches == 0) 五项全绿。

## 架构与安装

根门面 [`ecosystem_quality.k`](ecosystem_quality.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import ecosystem_quality;`：

```sh
k add kense-labs/k-ecosystem-quality --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](ecosystem_quality.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：测试/TLC/消费者安装与逃生舱计数共 16 组发布质量门槛验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
