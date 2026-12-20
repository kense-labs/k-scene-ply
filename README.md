# k-scene-ply

K1484 · 点面文件读取 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K PLY 点云/网格文件头解析器，校验 ply 魔数与 end_header 闭合、点/面元素计数与二进制字节步长。

## 架构与安装

根门面 [`scene_ply.k`](scene_ply.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import scene_ply;`：

```sh
k add kense-labs/k-scene-ply --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](scene_ply.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：头完整度、顶点数(0..100)、属性宽度与面数共 24 组 PLY 验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
