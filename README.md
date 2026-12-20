# k-opt-lbfgs

K1662 · 拟牛顿优化 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

BFGS 逆 Hessian 割线更新与拟牛顿下降方向计算器，严格校验曲率条件 s^T y > 0 并验证方向为下降方向。

## 架构与安装

根门面 [`opt_lbfgs.k`](opt_lbfgs.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import opt_lbfgs;`：

```sh
k add kense-labs/k-opt-lbfgs --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](opt_lbfgs.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：向量维度、曲率条件 s^T y 符号与梯度组合共 24 组状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
