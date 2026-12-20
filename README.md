# k-etl-quality

K0753 · 数据质量检查 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

数据质量门禁校验器，检测批记录值域 [lo, hi] 违规数并在超过 max_errors 时阻断批次提交。

## 架构与安装

根门面 [`etl_quality.k`](etl_quality.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import etl_quality;`：

```sh
k add kense-labs/k-etl-quality --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](etl_quality.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：允许最大错误数 0..2 与 3 行有效/越界组合共 24 组质量门禁。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
