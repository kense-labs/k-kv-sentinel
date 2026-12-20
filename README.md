# k-kv-sentinel

K0633 · 故障切换发现 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Redis Sentinel 主节点故障切换发现器，按最高有效纪元(epoch)与法定人数(quorum)裁决主节点，拒绝裂脑或不足法定人数结果。

## 架构与安装

根门面 [`kv_sentinel.k`](kv_sentinel.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import kv_sentinel;`：

```sh
k add kense-labs/k-kv-sentinel --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](kv_sentinel.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：法定人数 1..3 与 3 哨兵投票组合共 54 组主节点发现场景。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
