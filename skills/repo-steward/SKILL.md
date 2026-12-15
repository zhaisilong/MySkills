---
name: repo-steward
description: Scaffold a flat repository layout for a research project - a coordinating main repository, a regular module, or a vendors module that adapts upstream repositories. Creates README, ARCHITECTURE, CHANGELOG, docs/, and tmp/, trash/, works/ without overwriting existing files, and writes AGENTS.md from personal, family, and project layers. Use when starting a new project or module, initializing a repository, setting up a project skeleton, or regenerating AGENTS.md. Not for tidying docs in an existing repository.
---

# Repo Steward

Scaffold repositories for a research project. A project has one coordinating `main` repository and several module repositories; each module is a small tool that stands on its own yet works with upstream, downstream, and sibling modules.

Never overwrites existing files, runs `git init`, or commits.

**Language:** the templates are in English. Content filled into them can be in any language; follow the user.

## Repository kinds

| Kind | Purpose |
| --- | --- |
| `main` | Coordinating repository: covers the project as a whole and how modules fit together; holds no module code |
| `module` | A regular module: one self-contained tool |
| `vendors` | Named `<project>_vendors`; adapts upstream repositories maintained by others, usually installed with `pip install -e .`, with upstream sources pinned to exact commits |

## Usage

1. Confirm the kind, target directory, and name. If the target already has files, tell the user which ones will be skipped.
2. Run `<this skill's directory>/scripts/scaffold.sh <main|module|vendors> <target> [--name <name>]`.
3. Fill in the README's purpose with the user. Leave the other files as skeletons until they are needed.
4. For `main`: register modules in `modules.tsv` and link each one under `modules/`: `ln -s <local module path> modules/<module>`.
5. AGENTS.md: run `<this skill's directory>/scripts/agents.sh <target> [--personal FILE] [--family <main>/agents/family.md] [--adopt] [--check]`; see [AGENTS layers](#agents-layers).

## Layout

```
main/
  AGENTS.md          generated layers plus the project's own rules
  README.md          purpose, module map, where to start, local layout
  ARCHITECTURE.md    how modules fit together
  NOMENCLATURE.md    project-wide terms and identifier rules
  CHANGELOG.md       what changed
  DECISIONS.md       why it changed
  modules.tsv        module list: name, repo, role, depends_on, provides
  modules/           symlinks to local module checkouts, not under version control
  agents/family.md   family layer source for AGENTS.md
  docs/              guide.md, plan.md, inbox/
  tmp/ trash/ works/
module-x/
  AGENTS.md          generated layers plus this module's project rules
  README.md          purpose, quick start, entry points, features, known issues
  ARCHITECTURE.md    how this module works
  CHANGELOG.md
  docs/              guide.md, plan.md, inbox/
  tmp/ trash/ works/
  <code and tests>
```

Add when needed: a module `NOMENCLATURE.md` (module-specific terms only) and `DECISIONS.md` (at the first decision worth recording).

## Rules

- **Root** holds long-lived descriptions (README, ARCHITECTURE, NOMENCLATURE) and timelines (CHANGELOG, DECISIONS); **docs/** holds what changes often.
- **History** lives in Git and the CHANGELOG; docs describe the present. DECISIONS holds decisions not yet folded into ARCHITECTURE or other docs.
- **docs/plan.md** uses sections for status (in progress, blocked, next, dropped); finished items are removed and recorded in the CHANGELOG.
- **docs/inbox/** holds research and drafts and is under version control; a non-empty inbox is a reminder to tidy up.
- **tmp/** can be wiped at any time except `tmp/handoff/`, which keeps session handoffs; **trash/** is a holding area for deletions, emptied by the author; **works/** holds run outputs and raw results. Their contents stay out of version control.
- **NOMENCLATURE**: main defines project-wide rules; modules only add to them, never contradict them. This is the one place a module may refer upward.
- **Links**: main uses `modules/<module>/...`; modules refer to each other by GitHub URL or by name in text, never by relative path, so each module stands alone.
- **Search**: `modules/` contains symlinks, so use `rg -L` or `grep -R`.
- **Cards** (optional, not generated): when a module needs a separate description of a model, dataset, protocol, or upstream, add `cards/` with one md per item. Most projects do not need it.

## AGENTS layers

AGENTS.md holds only what an agent cannot read from the code and would get wrong. If deleting a line would not cause a mistake, delete it.

- **personal**: holds in every project. Source: `--personal FILE`, else `$AGENTS_PERSONAL`, else `agents/personal.md` in the skills repository this skill was installed from; skipped when none exists.
- **family**: `agents/family.md` in a family's `main`; shared contracts.
- **project**: the `# Project rules` section of the repository's own AGENTS.md: everything after the generated blocks.

Put each rule in the narrowest layer where it always holds; a lower layer overrides only by naming the rule. Layers are copied, not linked, because a cloud agent often sees only one repository. Edit a layer at its source, commit, and rerun `agents.sh`; it rewrites the marked blocks only and keeps the text after them. It refuses uncommitted sources, and an existing AGENTS.md without markers unless `--adopt` is given, which keeps that file as the project rules under a `# Project rules` heading. `--check` writes nothing and exits 1 with a diff when AGENTS.md is out of date, for checking several repositories after a layer changes.

## Out of scope

- No CLAUDE.md or other agent-specific files. Claude Code reads CLAUDE.md, not AGENTS.md: point it there with a CLAUDE.md holding the single line `@AGENTS.md`, added by hand; other agents that do not read AGENTS.md are pointed at it by their own settings.
- No language-specific files (pyproject.toml, package.json, and so on).
- No overwriting; when `.gitignore` exists, print the entries to merge instead.
