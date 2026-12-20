# k-test-leak

K0859 · 句柄泄漏检查 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

资源句柄泄漏检查器，对比测试前后打开与释放句柄数量，拦截过度释放（double close）并报告净泄漏数量。

## 架构与安装

根门面 [`test_leak.k`](test_leak.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import test_leak;`：

```sh
k add kense-labs/k-test-leak --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](test_leak.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：基线句柄、新申请数与释放数共 36 组泄漏核对。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
