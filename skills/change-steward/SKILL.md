---
name: change-steward
description: Prepare Git changes before a commit or push - scope the change, check for secrets and large files, update CHANGELOG, record a decision, or a bug that was hard to find or is left unfixed, when there is one, and decide whether it is ready to commit or push. Also for the first commit of a new project. Use when the user says commit, push, or asks whether changes are ready to commit. Not for choosing version numbers (version-steward), session handoffs, or editing docs other than CHANGELOG, DECISIONS, and docs/debugging.md.
---

# Change Steward

Decide whether finished work is ready to commit or push, then do it within the approvals below. Reply in the user's language; write commit messages, CHANGELOG, DECISIONS, and debugging entries in English, but keep a file that is already in another language in it.

**Approval:**

- Commit: AGENTS.md and version-steward, where present, decide which commits the agent may make alone, the stricter one winning; with neither, none. Any other needs the user's approval; a request to commit is that approval.
- Push: always needs the user's approval, a few key commits at a time.
- Never force push or revert the user's other changes.

## Check

1. **Scope.** Read `git status --short --branch`, the staged and unstaged diffs, relevant untracked files, and unpushed commits. The user's request sets the scope; list other dirty files and leave them out. Outside a repository, offer `git init` and a `CHANGELOG.md`, then continue as a first commit.
2. **Safety.** Scan the candidate files and unpushed commits for secrets with `gitleaks --redact` when it is installed. Otherwise search the files, printing only file and line, never the value:

   ```bash
   grep -HnIiE '((api|access|secret|private)[_-]?key|secret|token|passw(or)?d)["'\'']?[[:space:]]*[:=]|PRIVATE KEY|AKIA[0-9A-Z]{16}|gh[pousr]_[a-z0-9]{20}|github_pat_|hf_[a-z0-9]{20}|sk-[a-z0-9_-]{20}|xox[abprs]-[a-z0-9-]{10}|AIza[a-z0-9_-]{35}|://[^/:@[:space:]]*:[^/@[:space:]]+@' <files> | cut -d: -f1,2
   ```

   Hits are leads: check each one; a real or uncertain secret blocks the commit. Also keep out `.env`, keys and certificates, files over 10 MB, datasets, model weights, notebooks with outputs, and the contents of `tmp/`, `trash/`, `works/`, `modules/` (except `.gitkeep`).
3. **Project rules.** Report diff lines that likely break AGENTS.md, with file and line; the user decides.
4. **Consistency.** CHANGELOG, version (per version-steward), tests, and diff describe the same change, and so does a new DECISIONS entry if there is one; having none is normal. Say which checks were not run. Report mismatches in other docs without editing them.

## Records

- `CHANGELOG.md`: user-visible changes, newest first, behavior and impact rather than implementation. Keep the existing format; otherwise `## vX.Y.Z - YYYY-MM-DD` with `Added`, `Changed`, `Fixed`, `Removed` entries. A target not yet released is headed `Unreleased`.
- `DECISIONS.md`: a holding area that keeps a choice from being undone by someone who does not know why it was made, until the docs carry it. Most changes add nothing.
  - **When.** Draft an entry only when all three hold: a real alternative was weighed and rejected; the choice constrains later work or is costly to reverse; and the code and CHANGELOG do not show the reason. A removal, rename, interface change, fix, or refactor does not qualify by its kind.
  - **What.** Newest first, `## YYYY-MM-DD Title`, then one line each: `Context` (what forced the choice), `Decision`, `Rejected` (the alternative and why it lost), `Impact` (what later work must respect). If `Rejected` would be empty or made up, there is no entry.
  - **How.** Show the draft in the report, add it once the user confirms, and commit it with the code. A commit the agent may make alone does not wait for it; the entry follows in a later commit.
  - **After.** Do not rewrite old entries. A reversal is a new entry that names the one it replaces. Entries are temporary: once the code follows one and no one is reconsidering it, list it in the report as ready to fold, with the doc it belongs in. doc-steward folds it there and deletes the entry.
- `docs/debugging.md`: saves the next person from finding the same cause twice, and keeps bugs left unfixed. Most fixes add nothing.
  - **When.** Add an entry for a known bug left unfixed. For a fixed one, only when all three hold: the cause was hard to find; it may come back or mislead someone again; and the code, its comments, and its tests do not show it. Create the file with its first entry.
  - **What.** Newest first, the symptom as it appears to whoever hits it as `## heading`, then one line each: `Cause`, `Fix` (or workaround), `Check` (how to tell it is this one), `Seen` (date and short sha). An unfixed bug has `Fix: open`. Mark a cause that is not confirmed.
  - **How.** Commit it with the fix; it needs no separate confirmation. Name every bug left open in the report, and propose rather than make the edits other files need: an item in `docs/plan.md` if the author wants it fixed, a README line if users will hit it. When it is fixed, update the entry, or delete it if the three conditions do not hold.

## Verdict

Start the report with one:

- `not ready`: what blocks it - unclear scope, a secret, inconsistent records, a failing check.
- `commit ready`: files to stage, commit message, checks run and skipped.
- `push ready`: remote, branch, commits to push, remaining dirty files.

Stage only the reviewed files. Before pushing, `git pull --rebase` if the remote is ahead, then `git push --no-follow-tags -u <remote> HEAD:<branch>`.
