---
name: repo-steward
description: 为科研项目初始化扁平的仓库骨架：协调仓库 main、普通模块、适配上游的 vendors 模块。生成 README、ARCHITECTURE、CHANGELOG、docs/ 和 tmp/、trash/、works/ 等目录，不覆盖已有文件。触发词：新建项目、初始化仓库、搭建目录、项目骨架、scaffold。
---

# Repo Steward

为科研项目搭建仓库骨架。一个项目由一个协调仓库 main 和若干模块仓库组成；每个模块是一个尽量独立的小工具，又能与上下游和平级模块交互。

不覆盖已有文件，不执行 `git init`，不提交。提交交给 change-steward，文档的后续维护交给 doc-steward。

## 三种仓库

| 类型 | 用途 |
| --- | --- |
| `main` | 协调仓库：只讲整个项目和模块之间的事，不放模块代码 |
| `module` | 普通模块：一个独立的小工具 |
| `vendors` | 命名为 `<项目>_vendors`，适配他人维护的上游仓库，通常用 `pip install -e .` 安装，上游源码固定到具体提交 |

## 用法

1. 确认类型、目标目录和名称。目标目录已有文件时，先告诉用户哪些会被跳过。
2. 运行 `<本技能目录>/scripts/scaffold.sh <main|module|vendors> <目标目录> [--name 名称]`。
3. 和用户一起填写 README 的立意与用途。其余文件保持骨架，用到时再填。
4. 如果是 main：在 `modules.tsv` 登记模块，并在 `modules/` 下建软链接：`ln -s <模块本地路径> modules/<模块名>`。

## 目录约定

```
main/
  README.md          项目立意、模块地图、从哪开始、本地布局
  ARCHITECTURE.md    模块之间怎么配合
  NOMENCLATURE.md    全项目的术语与标识符规则
  CHANGELOG.md       改了什么
  DECISIONS.md       为什么这么改
  modules.tsv        模块清单：name、repo、role、depends_on、provides
  modules/           指向各模块本地仓库的软链接，不进版本库
  docs/              guide.md、plan.md、inbox/
  tmp/ trash/ works/
module-x/
  README.md          立意与用途、快速使用、命令入口、Features、已知问题
  ARCHITECTURE.md    本模块怎么工作
  CHANGELOG.md
  docs/              guide.md、plan.md、inbox/
  tmp/ trash/ works/
  <代码与测试>
```

用到时再加：模块的 `NOMENCLATURE.md`（只写本模块特有的）、`DECISIONS.md`（出现第一条决策时由 change-steward 创建）。

## 规则

- **根目录**放长期有效的说明（README、ARCHITECTURE、NOMENCLATURE）和时间线（CHANGELOG、DECISIONS）；**docs/** 放会变的东西。
- **历史**靠 Git 和 CHANGELOG，文档只反映现在。DECISIONS 暂存还没融入文档的决策，由 doc-steward 定期整理进 ARCHITECTURE 等文档。
- **docs/plan.md** 用小节表示状态（进行中、阻塞、下一轮、已放弃），完成的条目删除并写进 CHANGELOG。
- **docs/inbox/** 放背景调查和草稿，进版本库；不为空就提醒作者整理。
- **tmp/** 随时可删；**trash/** 是待删除区，删除前先移到这里，由作者清空；**works/** 放运行产物和原始实验结果。三者的内容不进版本库。
- **NOMENCLATURE**：main 定义全项目规则；模块只补充，不冲突。这是模块唯一可以引用上层的地方。
- **链接**：main 里用 `modules/<模块名>/...`；模块之间用 GitHub 网址或文字引用，不用相对路径，保证模块可以单独存在。
- **搜索**：`modules/` 是软链接，`rg` 要加 `-L`，`grep` 要用 `-R`。
- **卡片**（可选，模板不生成）：模块复杂到需要单独说明某个模型、数据集、协议或上游时，可以建 `cards/`，每个对象一个 md。大多数项目用不到，写法见 doc-steward。

## 不做的事

- 不生成 AGENTS.md 或 CLAUDE.md，留给各自的 agent 决定。
- 不生成语言相关文件（pyproject.toml、package.json 等）。
- 不覆盖已有文件；`.gitignore` 已存在时，只提示需要合并的条目。
