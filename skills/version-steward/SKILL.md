---
name: version-steward
description: Decide and check version numbers in the vmajor.minor.patch.devN scheme - project stage, released, working, and target versions, which level a change bumps, how interfaces are governed, and whether version sources agree. Use when the user asks what version a change should get, whether to bump, how to version a schema or interface, or when version numbers disagree. Not for making plans or writing CHANGELOG entries.
---

# Version Steward

Settle what the version is, what a change means for it, who decides, and whether anything may be edited yet. Reply in the user's language.

**Hard rules:**

1. The author decides every minor and major target; the agent proposes and edits version fields only after approval.
2. The agent decides dev and patch, and may edit their fields and commit without asking when all hold: version sources agree, no stable or preview interface changes, and no persisted user data or result files are affected. Otherwise report and wait. Such a commit holds only the work the user asked for, with its tests, docs, CHANGELOG entry, and version fields; other dirty files stay out, and a bump never serves to get unrequested work past approval.
3. No tags, pushes to release branches, or releases: those are the author's.
4. A stable or preview interface is protected at any version: ask before changing it.

## Format and stages

- `vmajor.minor.patch.devN`, with the `v` in docs and CHANGELOG: `v0.4.0.dev2`. `devN` counts from `dev1` and precedes its release: `v0.4.0.dev2` < `v0.4.0`.
- Package files drop the `v` and use their own syntax: `0.4.0.dev2` (PEP 440), `0.4.0-dev.2` (semver).
- Below `v1.0.0` is development: fast iteration, internal interfaces change in place. `v1.0.0` and later is stable: users rely on public interfaces. Any major above the current released major is future: goals only, kept in `docs/future.md`, until the author approves it as a target.
- `v1.0.0` is a promise to users; only the author makes it.

## Current versions

- **Released:** the latest dated CHANGELOG heading (an undated or unreleased heading is a target). **Working:** what the source declares now, possibly a dev ahead of the release. **Target:** the approved release the work leads to.
- Follow the project's declared source of truth; otherwise use the CHANGELOG and the package file. Also check derived fields (`__version__`, `VERSION`, docs), but not history, examples, dependency versions, or future targets.
- Compare by role: working `v0.4.0.dev2` over released `v0.3.2` is fine; working below released, or two working sources that differ, is a conflict to report and ask about. If the source of truth is unclear, ask. Never find-and-replace versions across the repository.

## Which level

Classify against the released version and the approved target.

| Level | For | Edit and commit |
| --- | --- | --- |
| none | inspection, planning, work inside the approved target | nothing to edit |
| dev | another iteration toward an approved target | agent, under rule 2 |
| patch | compatible corrections: bugs, docs, tests, dependencies | agent, under rule 2 |
| minor | new commands, options, formats, layouts; breaking changes before v1.0.0 | after author approval |
| major | `v1.0.0`; breaking a stable public interface | after author approval |

- A dev may lead to a patch, minor, or major target; the agent only increments `devN`, never changes or invents the target, and asks before starting a dev series when no target is approved.
- Bump the highest level reached and reset those below: `v0.3.2` plus a new command is `v0.4.0`. A bug fixed on the way to `v0.4.0` stays in it.
- Batch patch-level changes under one bump. Dev versions get no CHANGELOG heading unless the project does otherwise. Never reuse a released number.

## Interfaces

- Schemas, functions, and formats are governed by the project version; give them no version numbers of their own unless the author approves or an external standard requires it.
- Compatibility covers structure, semantics, defaults, validation, and error behavior: a changed unit breaks users even with the same signature.
- Before v1.0.0, internal interfaces keep one current form and change in place, with the break noted in the CHANGELOG; no compatibility layers, migrations, or parallel versions (`_v2`). If a change may invalidate persisted user data or result files, ask first. Stable external APIs may be adopted; model names are exempt.
- Stable (promises compatibility) and preview (promises none) interfaces need the author first, at any version: keep compatibility? migrate? deprecate first, for how long? Recommend one. Internal code is never a public interface.

## Report

For an automatic dev or patch bump, edit, commit, and tell the author in one line: from, to, and why. Example: `v0.4.0.dev2` -> `v0.4.0.dev3`: adds `--subset` toward the approved `v0.4.0`.

Otherwise change nothing; report, then wait:

- Released, working (if different), target (if approved); consistency
- Level, with a one-sentence reason
- Interface impact: none, compatible, breaking, or unknown
- Proposed version and the author decision needed

After approval, update the source of truth and derived fields. Name the CHANGELOG heading needed without writing it; a patch heading waits for the release.

Example: released `v0.3.2`, `pyproject.toml` agrees. Adds `--subset` and renames the internal `val` column to `value`: minor, breaking but below v1.0.0, so changed in place. Proposed `v0.4.0`; needs your approval.
