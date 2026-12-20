# k-industry-can

K1843 · 总线帧解码 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

CAN 2.0A/2.0B 工业总线帧解码，校验标准 11 位与扩展 29 位仲裁 ID、DLC (0..8) 与负载字节完整性。

## 架构与安装

根门面 [`industry_can.k`](industry_can.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import industry_can;`：

```sh
k add kense-labs/k-industry-can --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](industry_can.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：标准/扩展帧 ID、DLC 边界 0..9 与截断负载共 24 组 CAN 帧验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
