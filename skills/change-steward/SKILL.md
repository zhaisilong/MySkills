---
name: change-steward
description: Prepare a project for its first Git commit, or review existing changes for commit or push. Use to define commit scope, assess changelog and version impact, and report readiness.
---

# Change Steward

Use this skill as a repository-local change curator after implementation work.
Collect, organize, and explain the finished changes, then decide whether the
repository is ready for commit or push. Do not use this skill as a git hook, and
do not stage, commit, push, or revert work without explicit user confirmation.

## Workflow

1. Identify the worktree with `git rev-parse --is-inside-work-tree`.
   - If Git reports that the project is outside a repository, recommend
     `git init` at the project root and the changelog practice in step 4.
     Stop there unless the user explicitly requests initialization. After
     initialization, continue with the first-commit review.
   - If the command returns `false` or reports another error, identify the
     worktree or resolve the error before assessing readiness.
   - When it returns `true`, review from the root found by
     `git rev-parse --show-toplevel`. Inspect `git status --short --branch`,
     staged and unstaged diffs, and the contents of relevant untracked files.
   - If `git rev-parse --verify --quiet HEAD` succeeds, inspect recent history
     with `git log --oneline -8` and, when an upstream exists, the outgoing
     commits with `git log --oneline '@{upstream}..HEAD'`. For the first
     commit, assess the proposed files directly and skip history comparisons.
2. Identify the intended change set:
   - Treat the user's latest request and already-reviewed edits as the primary
     scope.
   - Use dirty files as evidence, not as automatic scope expansion.
   - Keep unrelated dirty files separate and call them out instead of mixing
     them into the proposed commit.
3. Group changes by intent:
   - user-facing behavior, public API, or public contract
   - CLI, configuration, schema, generated output, or directory layout
   - runtime, infrastructure, dependency, environment, or reproducibility
   - tests, validation, fixtures, benchmark, or smoke evidence
   - documentation, release notes, examples, or internal refactor
4. Decide documentation work:
   - Recommend maintaining a changelog for every project. Use the existing
     changelog or release notes and their format. If neither exists, suggest
     creating `CHANGELOG.md`. Its absence blocks readiness only when the
     project requires it.
   - Record changes to user-visible behavior, public contracts, workflows,
     compatibility, or important validation in the project's change record
     when it has one.
   - Update debugging or operations notes only when a reproducibility,
     environment, dependency, runtime, or validation incident has a concrete
     symptom, cause, fix, and validation trail worth preserving.
   - Update task-specific docs when commands, schemas, layouts, setup,
     examples, or test policy changed.
5. Decide version impact when the repository has versioned releases:
   - Patch for fixes, documentation/test stabilization, reproducibility fixes,
     dependency/runtime fixes, or small compatibility adjustments.
   - Minor for new public workflows, commands, options, schemas, layouts,
     integrations, backends, or validation capabilities.
   - Major only after asking the user.
   - Detect version sources from existing project conventions, such as
     `pyproject.toml`, `package.json`, `Cargo.toml`, `go.mod`, or obvious
     project version files. Do not invent a versioning scheme for an
     unversioned repository.
6. Verify consistency:
   - Check that docs, changelog/release notes, version files, tests, and final
     changed files describe the same scope.
   - If checks are too heavy or unavailable, report that explicitly instead of
     implying they passed.
7. Report readiness:
   - `not ready`: scope unclear, docs/version state inconsistent, checks
     failed or required checks are missing, unrelated dirty files would be
     mixed in, or generated artifacts are unreviewed.
   - `commit ready`: intended files are reviewed, documented as needed,
     versioned as needed, required checks pass, and any skipped optional checks
     are identified.
   - `push ready`: intended commits exist locally, branch/upstream are
     understood, the dirty state is clean or intentionally explained, and no
     required local validation remains.

## Commit And Push Rules

- Never revert unrelated user changes.
- Never stage, commit, or push without explicit user confirmation.
- Stage only reviewed files that belong to the explained change set.
- Before committing, show the readiness state, files to stage, proposed commit
  message, checks run, and checks skipped.
- Tags are never required for readiness. Leave commits untagged, including
  first commits and version bumps.
- Before pushing, confirm the branch, destination, outgoing commits, and any
  remaining dirty files. Push only the intended branch with
  `git push --no-follow-tags <remote> HEAD:refs/heads/<target-branch>`.
  This also suppresses automatic tag pushes when `push.followTags` is enabled.

## Writing Rules

- Write changelog or release bullets about behavior, contracts, workflows, and
  operational impact, not implementation noise.
- Prefer focused documentation updates over broad rewrites.
- Keep debugging notes practical: symptom, cause, fix, and validation.
- If repository evidence conflicts with helper output or prior assumptions,
  explain the conflict and make the final judgment from repository evidence.
