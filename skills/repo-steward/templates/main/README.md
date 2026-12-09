# {{name}}

<!-- 项目立意：要解决什么科研问题，整体怎么分工。 -->

## 模块

模块清单见 [modules.tsv](modules.tsv)。<!-- 可用一两句话说明模块之间如何配合，细节写在 ARCHITECTURE.md。 -->

## 从哪开始

<!-- 新人的第一步：看哪份指南，跑哪个流程。 -->

## 本地布局

每个模块是独立的仓库。在 `modules/` 下为每个模块建一个软链接，本仓库的文档统一用 `modules/<模块名>/...` 引用模块：

```sh
ln -s /path/to/<模块仓库> modules/<模块名>
```

`modules/` 里的软链接不进版本库，每人按自己的路径建立。全局搜索时要跟随软链接：用 `rg -L`，或 `grep -R`。

## 文档

[架构](ARCHITECTURE.md) · [命名法](NOMENCLATURE.md) · [指南](docs/guide.md) · [计划](docs/plan.md) · [变更记录](CHANGELOG.md) · [决策记录](DECISIONS.md)
