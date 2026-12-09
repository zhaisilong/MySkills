# 变更记录

格式：`## vX.Y.Z - YYYY-MM-DD`，最新版本在最上面。每条以“新增 / 变更 / 修复 / 移除”开头，写行为和影响，不写实现细节。

## v0.5.0 - 2026-12-09

- 变更：doc-steward 精简，改为按内容整理文档：调整文件名和位置、合并拆分、丢弃不重要或重复的内容，确认方案后先备份到 `tmp/` 再完整执行；默认与 repo-steward 的目录一致。
- 变更：DECISIONS.md 改为暂存区，决策定下来后由 doc-steward 融入 ARCHITECTURE 等文档并移除。
- 变更：change-steward 以 minor 或 major 为单位建议提交；只有 patch 级改动时给出 `accumulate` 结论，建议累积后随下一个 minor 一起提交。

## v0.4.0 - 2026-12-09

- 新增：`repo-steward` 技能，用 `scaffold.sh` 生成协调仓库 main、普通模块或 vendors 模块的扁平骨架，含 NOMENCLATURE、DECISIONS、modules/ 软链接与 tmp/、trash/、works/，不覆盖已有文件。
- 变更：change-steward 只维护 CHANGELOG 和 DECISIONS：起草决策记录并经确认写入；其他文档的不一致只在报告中列出；不提交 tmp/、trash/、works/、modules/ 的内容，并提醒 inbox 与 trash 待整理。
- 变更：doc-steward 改用扁平参考布局，新增完整的写作风格建议和句子改写范例；卡片与上游缩为可选简介；实验结论注明出处、重跑后覆盖，只有决策记录保持不改。
- 变更：仓库公开，采用 MIT 许可证，README 改用 HTTPS 克隆。

## v0.3.0 - 2026-12-09

- 新增：doc-steward 增加“合并与删除”“写法”两节，以及诊断结论和改写前后的范例。
- 变更：doc-steward 单列三条硬规则（确认前不改、记录不删、先修入链）；审阅报告按“结论、证据、后果、建议”论述并区分验证程度；实验结果页须写数据、模型版本、随机种子和指标定义。

## v0.2.0 - 2026-12-08

- 新增：`doc-steward` 技能，审阅并重构项目文档体系，先出报告和改动顺序，确认后再小步修改。

## v0.1.0 - 2026-12-08

- 新增：`scripts/install.sh`，以软链接安装技能；`--update` 将旧的复制副本备份后改为软链接。
- 新增：change-steward 提交前检查密钥和大文件，首次提交必做。
- 变更：change-steward 改为中文并精简；推送时设置上游，禁止强制推送，推送默认分支前须确认。
- 变更：开始在本仓库维护 `CHANGELOG.md`。
