# MySkills

个人技能库，维护可复用的工作流程。按用途浏览见 [技能索引](INDEX.md)。

## 克隆与更新

```sh
git clone git@github.com:zhaisilong/MySkills.git
cd MySkills
git pull --ff-only   # 以后更新
```

## 安装技能

在仓库根目录运行：

```sh
scripts/install.sh change-steward          # 安装单个技能到 ~/.agents/skills
scripts/install.sh --all                   # 安装全部技能
scripts/install.sh --dir <项目>/.agents/skills change-steward   # 只给某个项目用
scripts/install.sh --update --all          # 把旧的复制副本换成软链接
```

技能以软链接安装，`git pull` 后即生效，无需重装。`--update` 会先显示本地副本与仓库的差异，并把旧副本备份到 `<安装目录>-backup/`，本地改动可从那里找回。

在 Codex CLI 中输入 `$change-steward` 选用技能；列表里没有时，重启 Codex。安装路径见 [Codex 技能文档](https://learn.chatgpt.com/docs/build-skills#where-codex-loads-local-skills)。

## 维护约定

- 每个技能位于 `skills/<技能名>/SKILL.md`，目录名与 `name` 一致；所需脚本和资料放在同一目录。
- 新增技能或调整用途时，在同一提交中更新 [技能索引](INDEX.md) 和 [CHANGELOG](CHANGELOG.md)。
- CHANGELOG 标题格式为 `## vX.Y.Z - YYYY-MM-DD`，最新版本在最上面。
