# MySkills

我的个人技能库，用来维护可复用的工作流程和相关资源。浏览 [技能索引](INDEX.md)，按用途查找技能。

## 克隆与更新

使用有仓库访问权限的 GitHub SSH 密钥克隆仓库。

```sh
git clone git@github.com:zhaisilong/MySkills.git
cd MySkills
```

以后在 `MySkills` 仓库根目录运行 `git pull --ff-only` 更新源码。

## 安装单个技能到 Codex

在 `MySkills` 仓库根目录运行以下命令，以 `change-steward` 为例。
个人安装使用 `~/.agents/skills/`。只在某个项目使用时，将 `skills_dir` 改为目标项目根目录下的 `.agents/skills` 的绝对路径。

```sh
skills_dir="$HOME/.agents/skills"
skill_name=change-steward
destination="$skills_dir/$skill_name"

if [ -e "$destination" ] || [ -L "$destination" ]; then
  printf '技能目录已存在，请先检查安装副本：%s\n' "$destination"
else
  mkdir -p "$skills_dir" && cp -R "skills/$skill_name" "$destination"
fi
```

在 Codex CLI 中输入 `$change-steward` 选用该技能。如果列表暂未出现该技能，重新启动 Codex。安装路径和调用方式见 [Codex 技能文档](https://learn.chatgpt.com/docs/build-skills#where-codex-loads-local-skills)。

更新已安装的技能时，先更新仓库，再用 `diff -ru "$destination" "skills/$skill_name"` 比较安装副本和源码。确认并保留本地修改后，将旧副本移到技能扫描目录之外，再运行上面的安装命令复制整个目录。

## 维护约定

每个技能位于 `skills/<技能名>/`，包含 `SKILL.md`，目录名与其中的 `name` 一致。技能所需的脚本、参考资料或资源按需放在同一目录内。新增技能或调整用途时，同一提交更新 [技能索引](INDEX.md)。

`change-steward` 迁自 `bio-skills`。原始提交和 `v0.1.0` 标签保存在本仓库中，可用 `git show v0.1.0:CHANGELOG.md` 查看初版变更记录。
