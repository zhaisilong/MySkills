# MySkills

Open-source agent skills for research projects: scaffolding repositories, tidying docs, and preparing commits. Browse them by purpose in the [skill index](INDEX.md).

The skills are written in English. They reply in the user's language, which the personal AGENTS layer can set, and write files and commit messages in English; a file already in another language stays in it until the user asks for a translation.

## Clone and update

```sh
git clone https://github.com/zhaisilong/MySkills.git
cd MySkills
git pull --ff-only   # later updates
```

## Install skills

Skills work in Codex, Claude Code, and Google Antigravity. They are installed as symlinks, so `git pull` updates them with no reinstall. After a pull that adds, renames, or removes a skill, run `scripts/install.sh --list`: install new ones by name, and remove a stale link with `--uninstall <skill>`. By default `install.sh` links them into the two user-level directories below, which cover all three tools:

| Tool | User-level directory | Project-level directory | Pick a skill |
| --- | --- | --- | --- |
| Codex CLI | `~/.agents/skills` | `<project>/.agents/skills` | type `$change-steward` |
| Claude Code | `~/.claude/skills` | `<project>/.claude/skills` | type `/change-steward`, or let it trigger |
| Antigravity | `~/.agents/skills`, shared with Codex | `<project>/.agents/skills`, as copies | type `/change-steward`, or let it trigger |

From the repository root:

```sh
scripts/install.sh --all                              # every skill, for all three tools
scripts/install.sh --for claude change-steward        # one skill, Claude Code only (or --for codex)
scripts/install.sh --project <project> --all          # for one project only: Codex and Claude Code
scripts/install.sh --project <project> --for antigravity --all   # the same for Antigravity, as copies
scripts/install.sh --dir <dir> change-steward         # into exactly <dir>
scripts/install.sh --list                             # what is installed where
scripts/install.sh --update --all                     # replace old copies with symlinks
scripts/install.sh --uninstall --all                  # remove the symlinks
```

`--update` first shows how a local copy differs from the repository and backs the old copy up to `<install dir>-backup/`, where local edits can be recovered. Antigravity ignores project skills that are symlinks to somewhere outside the project, so `--for antigravity` with `--project` copies them; after a `git pull`, refresh the copies with the same command plus `--update`. Reading `~/.agents/skills` needs Antigravity CLI 1.5.16 or later; check with `/skills` in the CLI, or under Settings, Customizations in the app. `--uninstall` removes only symlinks that point into this repository and, for an Antigravity project, copies you have not changed.

Restart the tool if a newly installed skill is not listed. If a skill disappears later, run `scripts/install.sh --list` and reinstall; Claude Code loads symlinked skills, but some of its updates have been reported to drop them. See the [Codex](https://developers.openai.com/codex/skills), [Claude Code](https://code.claude.com/docs/en/skills), and [Antigravity](https://antigravity.google/docs/skills/) skills docs for install locations.

## Conventions

- Each skill lives in `skills/<skill>/SKILL.md`, with the directory name matching `name`; scripts and resources it needs sit in the same directory.
- [MANIFESTO.md](MANIFESTO.md) says what this repository believes; only the author changes it.
- `agents/personal.md` is the single source of the author's personal AGENTS layer, including the map of what each file holds; repo-steward's `agents.sh` copies it into each repository's AGENTS.md by default; others can pass their own with `--personal` or `$AGENTS_PERSONAL`. Edit it only here.
- Skills can be installed one by one: a skill that leaves an approval to another says what to do when that one is missing, and picks the stricter side.
- Everything in this repository is written in English.
- When adding a skill or changing what one is for, update the [skill index](INDEX.md) and the [changelog](CHANGELOG.md) in the same commit.
- Changelog headings use `## vX.Y.Z - YYYY-MM-DD`, newest first.
- The version lives in the changelog, the only source of truth here: the latest dated heading is released, and an `Unreleased` one is the target. Dev numbers (`v1.10.0.dev3`) appear only at the end of commit subjects. `main` carries development, so a pull may include unreleased changes.
- After changing a script, a skill's name, or the index, run `tests/run.sh`.

## License

[MIT](LICENSE)
