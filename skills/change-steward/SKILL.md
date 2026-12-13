---
name: change-steward
description: Prepare Git changes before a commit or push - scope the change, check for secrets and large files, update CHANGELOG and DECISIONS, and decide whether it is ready to commit or push. Also for the first commit of a new project. Use when the user says commit, push, wrap up changes, or asks whether something is ready to commit.
---

# Change Steward

Prepare finished work for a commit or push and decide whether it is ready. Not a Git hook. Never stage, commit, push, or revert without the user's explicit confirmation.

**Language:** reply in the user's language. Write CHANGELOG and DECISIONS entries in the language the project already uses; in a new project, use the user's language.

## Workflow

1. **Locate the repository**
   - Find the root with `git rev-parse --show-toplevel`. Outside a repository, suggest `git init` at the project root plus a `CHANGELOG.md`; initialize only after the user agrees, then continue as a first commit.
   - Review `git status --short --branch`, the staged and unstaged diffs, and the contents of relevant untracked files.
   - With existing commits, check `git log --oneline -8`; with an upstream, check `git log --oneline '@{upstream}..HEAD'`.

2. **Scope**: the user's latest request and the changes already reviewed define the scope. List other dirty files separately and keep them out of this commit.

3. **Safety check** (always on a first commit)
   - Search candidate files for likely secrets, reporting only file and line, never the value:
     `grep -nIiE '(api[_-]?key|secret|token|passw(or)?d|PRIVATE KEY|AKIA[0-9A-Z]{16})' <candidate files> | cut -d: -f1,2`
   - Never commit: `.env`, key or certificate files, files over 10 MB, datasets and model weights, notebooks with outputs, or the contents of `tmp/`, `trash/`, `works/`, `modules/` (keep only `.gitkeep`). Confirm `.gitignore` covers them.
   - Any hit makes the verdict `not ready`; list the locations and let the user judge false positives.

4. **CHANGELOG and decisions**: this skill maintains only `CHANGELOG.md` and `DECISIONS.md` and edits no other docs.
   - Record user-visible changes in behavior, interfaces, workflows, or compatibility in `CHANGELOG.md`; suggest creating it if missing. Keep the existing format; for a new file use:

     ```markdown
     ## vX.Y.Z - YYYY-MM-DD

     - Added: ...
     - Changed: ...
     - Fixed: ...
     ```

     Newest version first. Describe behavior and impact, not implementation details.
   - When the change contains a decision (dropping or deprecating a feature, choosing between options, changing an interface or naming rule), draft an entry from the conversation, and after the user confirms, add it to `DECISIONS.md` at the root (create it if missing) in the same commit as the code:

     ```markdown
     ## YYYY-MM-DD Title

     - Context: ...
     - Decision: ...
     - Rejected: ...
     - Impact: ...
     ```

     Newest first; never edit existing entries.
   - When README, the plan, or other docs disagree with the change (a command changed, a plan item is done), list it in the report and leave it to the author.

5. **Version**
   - patch: fixes, docs, tests, dependency or environment tweaks.
   - minor: new workflows, commands, options, formats, or directory layouts.
   - major: ask the user first.
   - Read the version from `pyproject.toml`, `package.json`, `Cargo.toml`, or similar; without one, the latest `CHANGELOG.md` heading is the version.
   - **Commit cadence**: commit at key steps, ideally one minor or major version per commit. When the change is patch-level only, or an intermediate step toward a minor, suggest accumulating instead of committing; accumulated work goes out with the next key commit under one version entry. Suggest a standalone patch commit only when the user asks, the bug is affecting others, the user is switching task, branch, or machine, or the uncommitted diff is getting too large to review.
   - **Push cadence**: push a few key commits together rather than after every commit, unless others are waiting on the change or the user is switching machine.

6. **Consistency**: CHANGELOG, DECISIONS, version, tests, and the actual diff describe the same scope. When a check is too heavy or cannot run, say it was not run.

7. **Verdict**
   - `accumulate`: the change is fine but patch-level only or an intermediate step; suggest accumulating, list what has accumulated, and say when to commit.
   - `not ready`: unclear scope, inconsistent CHANGELOG or version, failing or missing checks, a safety hit, or unrelated files mixed in.
   - `commit ready`: files reviewed, CHANGELOG, DECISIONS, and version updated as needed, required checks passed, skipped checks listed, other doc mismatches reported.
   - `push ready`: local commits form a set of key steps worth pushing together, branch and upstream are clear, and the working tree is clean or the reason is stated.
   - End the report with a reminder when `docs/inbox/` or `trash/` is not empty, saying how many files each holds.

## Commit and push

- Stage only reviewed files within scope; never revert the user's other changes.
- Before committing, show the verdict, files to stage, commit message, and checks run or skipped, then wait for confirmation.
- Do not create tags.
- Before pushing, confirm branch, remote, commits to push, and remaining dirty files, then run
  `git push --no-follow-tags -u <remote> HEAD:<branch>`.
- Never use `--force`. Working directly on the default branch (`main` or `master`) is normal; the confirmation before pushing covers it, with no separate step.
- When repository evidence contradicts an earlier assumption, say so and trust the repository.
