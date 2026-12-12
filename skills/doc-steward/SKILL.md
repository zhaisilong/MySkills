---
name: doc-steward
description: Tidy a project's documentation - classify content, rename and relocate files to match it, merge duplicates, drop stale content, fold settled decisions into the docs, and unify the writing style; back up and execute after the plan is confirmed. Use when docs are messy, duplicated, misnamed, or need restructuring or a consistent style. Not for polishing a single page or adding API comments.
---

# Doc Steward

Tidy a project's docs so file names match their content and the docs read cleanly. Not for polishing a single page or adding API comments.

**Language:** reply in the user's language. Keep each document in the language it is written in unless the user asks otherwise.

**Hard rules:**

1. Change no files before the user confirms the plan.
2. Before executing, back up every document you will touch to `tmp/docs-backup-<YYYYMMDD>/` (`tmp/` is not under version control).
3. Fix inbound links before moving or deleting a page.

## Principles

- **Readers who follow the doc should succeed.** That matters more than every sentence being correct.
- **One page, one purpose**, and the file name says what that purpose is.
- **Docs describe the present.** History belongs to Git and the CHANGELOG.
- **Each fact lives in one place**; everywhere else links to it.
- **Less is more.** Drop unimportant, stale, or duplicated content; keep one page where one page will do; never create empty files.

## Common files

The default matches repo-steward's layout. A project may keep a better-suited name; give the reason in the plan.

- `README.md`: what it is, how to use it, features and limitations
- `ARCHITECTURE.md`: how it works, key trade-offs
- `NOMENCLATURE.md`: terms and naming rules
- `CHANGELOG.md`: what changed (maintained by change-steward; do not edit here)
- `docs/guide.md`: how to get a task done
- `docs/plan.md`: what is planned and how far it has got
- `docs/inbox/`: research, notes, drafts, and content that does not fit yet

Leave conventional files such as `LICENSE` and `AGENTS.md`, and tool-generated docs, as they are.

**Decision records**: for decisions in `DECISIONS.md` that have settled, write the conclusion (with a one-line reason if needed) into the key trade-offs in ARCHITECTURE or the relevant doc, then remove the entry. Once all are folded in, the file can go; change-steward recreates it when a new decision comes up.

## Workflow

1. **Inventory.** List all docs and decide, by content rather than file name, where each part belongs and whether it is worth keeping; one file may split across several destinations.
2. **Diagnose.** Find what will mislead readers: steps that fail, conflicting statements, numbers without a source, a front page that reads like a dev log, finished items still in the plan.
3. **Propose, then stop.** List each file's destination (rename, merge, split, move to inbox, delete, keep), the content to drop, and the most important findings; wait for confirmation.
4. **Execute and verify.** After confirmation, do the whole job: back up first, then rename and move (`git mv` keeps history), then merge and rewrite. Check links and confirm nothing meant to be kept was lost. Leave the commit to change-steward.

## Merging and dropping

- Two pages answering the same question: merge them. Two pages mentioning the same fact: keep the fact in one place and link from the other.
- Drop stale, duplicated, or useless content and list it in the plan; the backup and Git history keep it.
- Before deleting a file, find its inbound links: `grep -rn '<file name>' --include='*.md' .`

## Writing style

A project's own style guide takes precedence.

- **Lead with the point**: open each page by saying who it is for and what they can do after reading; conclusion first, details after.
- **One idea per sentence**: clear subject, active voice, short sentences.
- **Imperative steps**: state prerequisites and the expected result; put warnings before the action.
- **Be concrete**: commands, paths, numbers. Avoid filler verbs and vague words, and avoid marketing language.
- **Consistent terms**: one word per concept, as defined in NOMENCLATURE.
- **No relative time**: replace "recently" or "currently" with a date or version; give the source of every number.
- **Restrained formatting**: lists for parallel items, tables for comparisons, at most one bold phrase per paragraph.
- **Conclusions only**: reduce "we tried X, then switched to Y" to the conclusion plus a one-line reason.
- **Follow the document's language conventions**: for example, in CJK text use full-width punctuation and be consistent about spacing between CJK and Latin characters.

## Plan and report

- Open with a two- or three-sentence overall judgment.
- One table of destinations: original file, content, action, destination; list dropped content separately.
- For each finding give the location, what happens if a reader follows the current text, and the fix; separate verified findings from inferences.
- Keep only the most important findings; where there is a trade-off, give options and a recommendation.

## Other

- `tmp/`, `trash/`, and `works/` are not docs. Raw results stay in `works/`; only key conclusions go into the docs, overwritten when rerun.
- Modules link only to each other's public docs; the main repository links to modules through `modules/<module>/...`.
- When a model, dataset, or upstream needs its own description, a `cards/` folder can hold it. Most projects do not need one.

## Common mistakes

- Diagnosing without restructuring, so the problems remain.
- Refusing to delete, so the docs end up longer than before.
- Mixing renames, merges, and rewrites in one commit, which makes review and rollback hard.
- Creating empty files just to complete the set.

## Examples

**A finding:**

> **The success rate on the front page cannot be traced** (misleads). `README.md` says "87% success rate" with no source; the sample output in `docs/guide.md` shows 81% (commit a1b2c3, data v3). Readers will quote 87% as the current result. Fix: add the source to the front page, or link to the one place that states the number.

**Sentence rewrites:**

| Before | After |
| --- | --- |
| The module leverages a robust pipeline to facilitate efficient data loading. | The module reads data with polars; a 100,000-row CSV loads in about 2 s. |
| The config file is automatically read by the script, so care should be taken with paths. | Put the config at `configs/local.yaml` before running; the script reads only that path. |
| A powerful new batch-scoring feature was recently added. | v0.3.0 adds batch scoring, up to 10,000 molecules per run. |
