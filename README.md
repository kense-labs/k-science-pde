# k-science-pde

K1627 · 偏微分网格 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

一维稳态泊松方程 -u''(x) = f 有限差分网格求解器（Dirichlet 边界 + Thomas 追赶法），验证离散残差。

## 架构与安装

根门面 [`science_pde.k`](science_pde.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import science_pde;`：

```sh
k add kense-labs/k-science-pde --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](science_pde.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：内部网格点数、区间长度与源项强度共 24 组状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
