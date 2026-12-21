# 编辑器配置解析接口草案

建议导入名为 `config_editorconfig`。以下为讨论用伪签名，未承诺 K ABI。

```text
resolve_style(out, cfg, filename) -> i64
default_style() -> Style
uses_tabs(st) -> bool
eol_bytes(st) -> const u8[:]
is_root_config(cfg) -> bool
editorconfig_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 配置层与字段声明，首个夹具使用「为编辑器配置解析构造最小有效配置层与字段声明，调用 resolve_style。对照组覆盖默认值、空文件和显式覆盖」 |
| 成功 | 返回配置结果及来源，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。同层冲突返回键路径 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
