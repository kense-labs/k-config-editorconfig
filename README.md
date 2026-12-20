# k-config-editorconfig

K0217 · 编辑器配置解析 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

.editorconfig 规则匹配与样式解析，支持 [*] 与 *.ext 段匹配、indent_style/indent_size/end_of_line 覆盖及非法值校验。

## 架构与安装

根门面 [`config_editorconfig.k`](config_editorconfig.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import config_editorconfig;`：

```sh
k add kense-labs/k-config-editorconfig --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](config_editorconfig.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：覆盖不同文件扩展名、合法/非法 indent_style 与 indent_size 范围共 32 组样本。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
