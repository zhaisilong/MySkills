---
name: repo-steward
description: Scaffold a flat repository layout for a research project - a coordinating main repository, a regular module, or a vendors module that adapts upstream repositories - without overwriting existing files, and write AGENTS.md from personal, family, and project layers. Use when starting a new project or module, initializing a repository, or regenerating AGENTS.md. Not for tidying docs in an existing repository.
---

# Repo Steward

Give a research project a small, predictable shape. Reply in the user's language; the templates, and what you fill in, are in English.

**Hard rules:**

1. Never overwrite an existing file. When `.gitignore` exists, print the entries to merge instead.
2. No `git init`, no commits.
3. Confirm the kind, target, and name first, and say which existing files will be skipped.

## The system

A project is one coordinating `main` repository plus module repositories. Each module is a self-contained tool that also works with its upstream, downstream, and sibling modules.

| Kind | Purpose |
| --- | --- |
| `main` | Covers the project as a whole and how modules fit together; holds no module code |
| `module` | A regular module: one self-contained tool |
| `vendors` | Named `<project>_vendors`; adapts upstream repositories maintained by others, installed with `pip install -e .` and pinned to exact commits |

```
main/
  AGENTS.md          generated layers plus the project's own rules
  README.md          purpose, module map, where to start, local layout
  MANIFESTO.md       the project's character in about five beliefs
  ARCHITECTURE.md    how modules fit together
  NOMENCLATURE.md    project-wide terms and identifier rules
  CHANGELOG.md       what changed
  DECISIONS.md       choices with a rejected alternative, until folded into the docs
  modules.tsv        module list: name, repo, role, depends_on, provides
  modules/           symlinks to local module checkouts, not committed
  agents/family.md   family layer source for AGENTS.md
  docs/              guide.md, plan.md, inbox/; future.md, debugging.md once needed
  tmp/ trash/ works/
module-x/
  AGENTS.md          generated layers plus this module's project rules
  README.md          purpose, quick start, entry points, features, known issues
  ARCHITECTURE.md    how this module works
  CHANGELOG.md
  docs/              guide.md, plan.md, inbox/; future.md, debugging.md once needed
  tmp/ trash/ works/
  <code and tests>
```

- **main** links local module checkouts under `modules/`: `ln -s <path> modules/<module>`; search with `rg -L`.
- **Modules stand alone.** They refer to each other by GitHub URL or name, never by relative path. The one upward reference: a module's NOMENCLATURE only adds to main's.
- **Root files are long-lived; docs/ changes often.** MANIFESTO says what the project believes and so how it settles a trade-off, and only the author changes it; README, ARCHITECTURE, NOMENCLATURE describe what is true now; CHANGELOG is the timeline; DECISIONS holds decisions only until they settle into those docs. `docs/plan.md` holds approved work and `docs/future.md` directions not yet approved, and there are no other plan files; `docs/inbox/` holds unsorted material and mail between agents (`mail-*.md`). `docs/debugging.md` holds bugs that are still open, or were hard to find and could mislead again, by symptom: a module's own in that module, those between modules in main.
- **Scratch stays out of Git.** `tmp/` can be wiped (except `tmp/handoff/`), `trash/` holds deletions until the author empties it, `works/` holds run outputs.

Scaffold only what is needed now: fill in the README's purpose and main's MANIFESTO with the user, never inventing a belief, and leave the rest as skeletons. Add a module MANIFESTO, NOMENCLATURE, or DECISIONS, or any `docs/future.md` or `docs/debugging.md`, only when there is something to put in it.

## Scaffold

```sh
<skill dir>/scripts/scaffold.sh <main|module|vendors> <target> [--name NAME]
```

## AGENTS.md

AGENTS.md holds only what an agent cannot read from the code and would get wrong; if deleting a line would cause no mistake, delete it. It stacks three layers, each rule in the narrowest one where it always holds:

- **personal**: holds in every project (`--personal FILE`, `$AGENTS_PERSONAL`, or `agents/personal.md` in this skills repository).
- **family**: shared contracts of one project, from `<main>/agents/family.md`. A MANIFESTO belief every module must act on goes here too, as one rule, because a module's agent does not see main.
- **project**: the repository's own `# Project rules`, after the generated blocks.

```sh
<skill dir>/scripts/agents.sh <target> [--personal FILE] [--family FILE] [--adopt] [--check]
```

Layers are copied, not linked, because a cloud agent often sees one repository. Edit a layer at its source, commit, and rerun; only the generated blocks are rewritten. Project rules go below the last block; the script refuses to run when text sits above or between them. `--adopt` keeps a hand-written AGENTS.md as the project rules; `--check` reports drift without writing; only the text counts, not the commit named in a block.

Sources must be committed, so in a new project the order is: scaffold main, let the user run `git init` and commit it, then run `agents.sh` for main and each module with `--family <main>/agents/family.md`.

Out of scope: language-specific files (pyproject.toml, package.json), and CLAUDE.md or other agent files. For Claude Code, the user can add a CLAUDE.md with the single line `@AGENTS.md`.
