# MySkills

Open-source agent skills for research projects: scaffolding repositories, tidying docs, and preparing commits. Browse them by purpose in the [skill index](INDEX.md).

The skills are written in English. They reply in the user's language, and the content they produce for a project (changelog entries, decisions, docs) follows the language that project uses.

## Clone and update

```sh
git clone https://github.com/zhaisilong/MySkills.git
cd MySkills
git pull --ff-only   # later updates
```

## Install skills

From the repository root:

```sh
scripts/install.sh change-steward          # one skill into ~/.agents/skills
scripts/install.sh --all                   # all skills
scripts/install.sh --dir <project>/.agents/skills change-steward   # for one project only
scripts/install.sh --update --all          # replace old copies with symlinks
```

Skills are installed as symlinks, so `git pull` updates them with no reinstall. `--update` first shows how a local copy differs from the repository and backs the old copy up to `<install dir>-backup/`, where local edits can be recovered.

In Codex CLI, type `$change-steward` to pick a skill; restart Codex if it is not listed. See the [Codex skills docs](https://learn.chatgpt.com/docs/build-skills#where-codex-loads-local-skills) for install locations.

## Conventions

- Each skill lives in `skills/<skill>/SKILL.md`, with the directory name matching `name`; scripts and resources it needs sit in the same directory.
- `agents/personal.md` is the single source of the author's personal AGENTS layer; repo-steward's `agents.sh` copies it into each repository's AGENTS.md. Edit it only here.
- Everything in this repository is written in English.
- When adding a skill or changing what one is for, update the [skill index](INDEX.md) and the [changelog](CHANGELOG.md) in the same commit.
- Changelog headings use `## vX.Y.Z - YYYY-MM-DD`, newest first.

## License

[MIT](LICENSE)
