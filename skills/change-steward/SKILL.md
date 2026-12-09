---
name: change-steward
description: 提交或推送前整理 Git 变更：划定范围、检查密钥与大文件、更新 CHANGELOG 和 DECISIONS，判断能否提交或推送；也用于新项目首次提交。触发词：提交、推送、整理变更、commit、push。
---

# Change Steward

实现完成后整理变更，判断能否提交或推送。不作为 Git hook 使用。未经用户明确确认，不暂存、不提交、不推送、不回滚。

## 流程

1. **定位仓库**
   - 用 `git rev-parse --show-toplevel` 找到根目录。不在仓库内时，建议在项目根目录 `git init` 并创建 `CHANGELOG.md`；用户同意后再初始化，然后按首次提交继续。
   - 查看 `git status --short --branch`、已暂存和未暂存的 diff，以及相关未跟踪文件的内容。
   - 已有提交时看 `git log --oneline -8`；有上游时看 `git log --oneline '@{upstream}..HEAD'`。

2. **划定范围**：以用户最近的请求和已审过的改动为准。其他脏文件只作参考，单独列出，不混入本次提交。

3. **安全检查**（首次提交必做）
   - 在候选文件中查找疑似密钥，只报告文件和行号，不复述密钥内容：
     `grep -nIiE '(api[_-]?key|secret|token|passw(or)?d|PRIVATE KEY|AKIA[0-9A-Z]{16})' <候选文件> | cut -d: -f1,2`
   - 不应提交：`.env`、密钥或证书文件、大于 10 MB 的文件、数据集和模型权重、带输出的 notebook，以及 `tmp/`、`trash/`、`works/`、`modules/` 的内容（只保留 `.gitkeep`）。确认 `.gitignore` 已覆盖这些文件。
   - 有命中时，结论为 `not ready`，列出位置，由用户判断是否误报。

4. **变更记录与决策**：本技能只维护 `CHANGELOG.md` 和 `DECISIONS.md`，不修改其他文档。
   - 用户可见的行为、接口、工作流、兼容性变化写入 `CHANGELOG.md`；没有这个文件就建议创建。已有格式就沿用，新建时用：

     ```markdown
     ## vX.Y.Z - YYYY-MM-DD

     - 新增：……
     - 变更：……
     - 修复：……
     ```

     最新版本放最上面，每条写行为和影响，不写实现细节。
   - 本次改动包含决策时（舍弃或弃用功能、在几个方案中选了一个、改了接口或命名规则），根据对话起草一条决策，经用户确认后写进根目录的 `DECISIONS.md`（没有就创建），和代码放在同一个提交里：

     ```markdown
     ## YYYY-MM-DD 标题

     - 背景：……
     - 选择：……
     - 放弃：……
     - 影响：……
     ```

     最新的放最上面；旧条目不改，被取代时在末尾注明“已被 YYYY-MM-DD 条目取代”。
   - README、plan 等其他文档与本次改动不一致时（例如命令改了、计划里的条目已完成），只在报告中列出，交给作者或 doc-steward 处理。

5. **版本**
   - patch：修复、文档、测试、依赖或环境调整。
   - minor：新的工作流、命令、选项、格式或目录结构。
   - major：先问用户。
   - 版本号优先从 `pyproject.toml`、`package.json`、`Cargo.toml` 等文件读取；没有这类文件时，以 `CHANGELOG.md` 最新标题为准。

6. **一致性**：CHANGELOG、DECISIONS、版本号、测试和实际改动描述的是同一范围。检查太重或无法运行时，明确说明未运行。

7. **结论**
   - `not ready`：范围不清、CHANGELOG 或版本不一致、检查失败或缺失、安全检查有命中，或无关文件会混入。
   - `commit ready`：文件已审过，CHANGELOG、DECISIONS 和版本已按需更新，必要检查已通过，跳过的检查已列出；其他文档的不一致已在报告中列出。
   - `push ready`：提交已在本地，分支和上游清楚，工作区干净或已说明原因。
   - 报告末尾顺带提醒：`docs/inbox/` 或 `trash/` 不为空时，写明各有几个文件待整理。

## 提交与推送

- 只暂存属于本次范围、已审过的文件；不回滚用户的其他改动。
- 提交前展示：结论、待暂存文件、提交信息、已运行和已跳过的检查，等用户确认。
- 不打 tag。
- 推送前确认分支、远端、待推送提交和剩余脏文件，然后用
  `git push --no-follow-tags -u <remote> HEAD:<branch>`。
- 禁止 `--force`。推送到默认分支（`main` 或 `master`）前单独确认。
- 仓库证据与先前假设冲突时，说明冲突，以仓库为准。
