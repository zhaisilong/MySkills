# Changelog

Format: `## vX.Y.Z - YYYY-MM-DD`, newest first. Start each entry with Added, Changed, Fixed, or Removed, and describe behavior and impact rather than implementation details.

## v1.10.0 - Unreleased

- Added: mail-steward lets agents of different modules, functions, or sessions send mail through each module's `docs/inbox/`. A mail has a fixed head (typed title, sender, optional `Re`, one-line conclusion) and a free body. Requests and questions expect a reply; notices do not. Checking mail reports every mail, closes only those already done or simple enough to finish at once, moves closed mail to `trash/`, and marks the rest with a `Waiting` line. Mail is left uncommitted: it is readable at once on the same machine, and elsewhere only after the user has it committed and pushed.
- Changed: version-steward lets the agent edit and commit dev and patch versions without prior approval when version sources agree, no stable or preview interface changes, and no persisted user data or result files are affected; otherwise it reports and waits. Minor and major still need the author, the agent never changes or invents a dev target, tags, release-branch pushes, and releases stay with the author, and each automatic bump is reported in one line (from, to, why).
- Changed: the personal AGENTS layer keeps only a few short rules and no longer depends on version-steward: work on `main`; what the agent may commit alone (requested work as a dev or patch version) and what needs approval; what to record in `docs/debugging.md`; settle taste and design questions by `MANIFESTO.md`, ending a report with those that neither it nor the request settles, each with the options considered; and talk like a teammate, in plain words. The rules on Python dependencies, on work before v1.0.0, on writing code, and on asking when unsure are gone.
- Changed: what each file holds is described once, under `Where things go` in the personal AGENTS layer, so agents see it in every session without a skill being triggered. repo-steward keeps the layout of each kind of repository, and doc-steward falls back to typical roles where the map is missing.
- Changed: plan-steward is now only the format rules for the plan files; planning the current task is left to the agent's plan mode. The four modes (new plan, adjust, checkout, clear) and the Done section are gone: a finished phase is deleted once the CHANGELOG covers it, a `Next phase` line keeps ids from being reused, and an edit the author asked for or approved needs no second confirmation. Versions and interface questions are left to version-steward. The plan is split in two: `docs/plan.md` holds approved work, and only its phases and items get ids; `docs/future.md` holds long-range directions such as `v1.x` or `v2.x`, standalone plans, and ideas, which agents never start on their own. handoff-steward and version-steward send unapproved ideas and major-version goals to `docs/future.md`. To migrate, move a plan's Later section there. The repo-steward plan template says the same.
- Changed: handoff-steward is about half as long. A handoff fixes only its head (`Previous` when an earlier handoff exists, a one- or two-line summary, and one runnable `Next` step); the body is free, grouped by task. The per-task theme list, per-task Future, and full example are gone.
- Changed: code-steward fixes its report format: a `Scope` line, then findings numbered per tier (`P1-1`) with a one-line conclusion and location, and pre-existing issues in a change review as `E-1`; the body of each finding is free. Each tier has a one-line definition (unsure goes one tier lower), every finding is confirmed in the code, unmeasured costs are marked `estimated`, cleared suspicions get one closing line, research and ML code gets leakage, seed, metric, and method checks, and static analysis stays outside the repository with declarative configs only.
- Changed: code-steward judges code by five principles instead of leaving the standard implicit: belonging, economy, one truth, candor, and proof. They are a lens, not a checklist: a finding still has to name what the problem costs in this code, and the reviewer looks for the author's reason before calling a choice wrong.
- Changed: change-steward is about half as long and leaves version levels, dev rules, and tags to version-steward, and which commits the agent makes alone to AGENTS.md and version-steward. A request to commit now counts as approval, with no second confirmation; every push still needs approval. The `accumulate` verdict and the inbox and trash reminder are gone, unreleased targets are headed `Unreleased`, and a push rebases first when the remote is ahead.
- Fixed: the ARCHITECTURE templates no longer ask for links to DECISIONS entries, which broke once a settled entry was removed. ARCHITECTURE now states each conclusion with a one-line reason, and the repo-steward template and doc-steward describe DECISIONS the same way: a holding area, with full entries kept in Git history.
- Fixed: change-steward no longer drafts a DECISIONS entry for ordinary changes. An entry needs a real rejected alternative, a lasting constraint or costly reversal, and a reason the code and CHANGELOG do not show; having no entry is normal, each field is one line, a reversal is a new entry that names the old one, and a commit the agent may make alone does not wait for an entry. The repo-steward DECISIONS template says the same.
- Changed: doc-steward defines a settled decision (the code follows it and no one is reconsidering it) and drops DECISIONS entries that rejected no real alternative, constrain nothing later, or were replaced.
- Fixed: the change-steward secret check no longer prints the matched line when it searches a single file, matches fewer harmless names such as `tokenizer`, and recognizes GitHub, Hugging Face, and `sk-` tokens. Hits are leads to check instead of an automatic `not ready`.
- Fixed: repo-steward's `agents.sh` no longer silently drops text written above or between the generated blocks of AGENTS.md. It refuses, lists the lines, and asks to move them below the last block; a block that is never closed is refused too.
- Fixed: change-steward works without version-steward, such as in a single-skill install or a cloud session: AGENTS.md then decides which commits the agent may make alone, and with neither it makes none. Where both are present the stricter one wins.
- Fixed: version-steward says what a dev or patch commit made without asking may contain: the work the user asked for, with its tests, docs, CHANGELOG entry, and version fields, and nothing else.
- Fixed: doc-steward leaves `mail-*.md` in `docs/inbox/` to mail-steward instead of deleting it as sorted material.
- Fixed: handoff-steward no longer implies that a handoff file reaches another machine. `tmp/handoff/` is not in Git, so when the next session runs elsewhere it also prints the handoff in the reply and lists the work that will not travel; resuming accepts a pasted handoff and asks when there is none.
- Fixed: the change-steward secret check also finds `SECRET_KEY`, `PRIVATE_KEY`, Slack and Google keys, and passwords inside URLs, and uses `gitleaks` when it is installed.
- Fixed: `agents.sh --check` no longer reports drift when only the clone's directory name or a shallow history differs, and a rerun with unchanged text leaves the file alone. repo-steward gives the order for a new project: scaffold, commit, then generate AGENTS.md.
- Fixed: `install.sh --list` shows links left behind by skills that were renamed or removed, and `--uninstall --all` removes them. The README says that new skills need an install after `git pull`.
- Changed: examples in the skills and templates use domain-neutral names, so the skills read as general-purpose.
- Added: `tests/run.sh` checks `install.sh`, `agents.sh`, `scaffold.sh`, the change-steward secret pattern, and that every skill's name matches its directory and is listed in the index.
- Changed: the README says where this repository's version lives and that `main` may carry unreleased changes.
- Changed: skills write files and commit messages in English instead of following the project's language, and still reply in the user's language. A file already in another language stays in it until the user asks for a translation.
- Added: `docs/debugging.md`, a file for bugs that are left unfixed, or were hard to find and could mislead again, listed by symptom with cause, fix, check, and when it was seen. It is created with its first entry, not scaffolded. The personal AGENTS layer tells agents to search it before debugging and when to add to it, change-steward adds entries with the fix and marks unfixed bugs `Fix: open`, handoff-steward points lasting causes to it, doc-steward drops entries that can no longer happen, and code-steward looks there before calling a choice wrong.
- Changed: DECISIONS entries no longer wait for someone to remember them. change-steward lists settled ones as ready to fold, with the doc each belongs in, and a doc-steward pass leaves only unsettled ones. code-steward also looks in ARCHITECTURE for the reason behind a choice, since that is where folded decisions go.
- Added: `MANIFESTO.md`, about five beliefs that give a project its character and settle its trade-offs; only the author changes it. repo-steward scaffolds it for main, and a module may have its own. The personal AGENTS layer and code-steward go by it, and doc-steward proposes lasting preferences for it. An existing main gets one by rerunning `scaffold.sh`, which skips every file already there. This repository now has one too.
- Fixed: version-steward no longer lists work inside the approved target under both `none` and `dev`; it is `dev`. code-steward reports the bugs it finds without writing them to `docs/debugging.md`.
- Added: Google Antigravity support. User-level installs already reach it, because it reads `~/.agents/skills` like Codex. For one project, `install.sh --project DIR --for antigravity` copies the skills, since Antigravity ignores project symlinks that lead outside the project; `--update` refreshes copies, and `--uninstall` removes unchanged ones. `--list` now says whether a copy matches the repository.
- Changed: the personal AGENTS layer sets the author's languages: talk, technical discussion, and plans shown for approval in Chinese with technical terms in English; everything that goes into a file or a commit in English. A project that differs, such as a manuscript drafted in Chinese, overrides this by naming it.
- Changed: doc-steward can be asked just to fold settled DECISIONS entries into the docs. It lists where each one goes, or why it stays, and touches nothing else.

## v1.9.1 - 2026-12-17

- Changed: the personal AGENTS layer merges its three version rules into one short line (author decides minor and major, no tags or releases, ask before changing stable or preview interfaces, change our own interfaces in place before v1.0.0) and leaves the details to version-steward.

## v1.9.0 - 2026-12-17

- Added: plan-steward keeps a project's plan in one file, `docs/plan.md`, with four modes: write a new plan, adjust it, check out a finished phase, or clear checked-out phases. Phases and items use stable ids (`P1`, `P1.1`); a version is proposed only when a phase is checked out, and the author decides minor and major ones.
- Changed: the personal AGENTS layer keeps plans only in `docs/plan.md` and forbids other plan files.
- Changed: the `docs/plan.md` template numbers phases and items with ids (`P1`, `P1.1`) instead of versions.

## v1.8.2 - 2026-12-16

- Changed: repo-steward is shorter and principle-level: hard rules (never overwrite existing files, no `git init` or commits, confirm kind, target, and name first), the repository kinds and layout, how main, modules, root files, docs/, and scratch folders fit together, and the AGENTS layers; the step-by-step usage, the `cards/` note, and the long `agents.sh` description are gone.
- Changed: the `docs/plan.md` template is the single plan file: future work only, phases and items numbered `vmajor.minor.patch.devN`, never other plan files; README templates no longer title features with feature ids.
- Changed: the NOMENCLATURE template replaces the long model-name example and regex with a one-line hint.

## v1.8.1 - 2026-12-16

- Changed: doc-steward treats the docs as one system and leaves more to the agent's judgment: fewer procedural steps, with principles for clear page roles, one home per fact, present tense, and agreement with the code (checked by reading, unconfirmed items marked inferred).
- Changed: doc-steward makes compression a first-class goal, so each pass should leave the docs smaller and tighter, and deletes inbox items once they are folded into the docs or no longer needed.
- Changed: doc-steward backs up only docs that Git cannot restore, numbers findings `D1`, `D2`, ..., does not commit but suggests a commit split, and is not for code review or CHANGELOG entries.

## v1.8.0 - 2026-12-16

- Added: version-steward decides and checks version numbers in the `vmajor.minor.patch.devN` scheme. It separates released, working, and target versions, classifies a change as none, dev, patch, minor, or major, lets the author decide every minor and major target, and asks before changing a stable or preview interface at any version.
- Changed: change-steward knows the none and dev levels, treats a dev working version ahead of the latest released CHANGELOG heading as consistent, and records dev versions under their target instead of giving them their own heading.
- Changed: the personal AGENTS layer writes "before v1.0.0", and asks the author before changing a schema, function, or format that the docs mark stable or preview, even before v1.0.0.

## v1.7.0 - 2026-12-15

- Added: code-steward reviews code and tests without running them. It ranks findings by impact, suggests fixes, and separates issues introduced by a change from unrelated pre-existing problems.

## v1.6.0 - 2026-12-15

- Changed: the personal AGENTS layer sets the dev-stage rules before 1.0: the author decides minor and major bumps while the agent may commit batched patch fixes; every push needs the author's approval; only `main` is kept on the remote; Python dependencies declare minimum versions only; no CI; our own schemas, functions, and formats stay unversioned and change in place, with model names exempt.
- Changed: change-steward follows those rules: it may choose a patch bump but only proposes minor and major ones, may commit without asking where the repository's AGENTS.md allows it, needs approval for every push, and reports diff lines that likely break the AGENTS.md rules.
- Changed: `agents.sh --adopt` adds a `# Project rules` heading when the adopted file has none.
- Changed: repo-steward's docs list AGENTS.md in the `main` layout, show all `agents.sh` options, and explain pointing Claude Code at AGENTS.md with a one-line CLAUDE.md (`@AGENTS.md`).
- Changed: skill descriptions no longer share the "wrap up" trigger, and each says what it is not for.

## v1.5.0 - 2026-12-13

- Added: repo-steward's `agents.sh` takes the personal layer from `--personal FILE` or `$AGENTS_PERSONAL`, and skips it with a note when no source exists, so the skill works when installed outside this repository.
- Added: `agents.sh --adopt` keeps an existing hand-written AGENTS.md as the project rules; `--check` writes nothing and exits 1 with a diff when AGENTS.md is out of date.
- Changed: `agents.sh` options can come in any order, and each generated block names its source file path as well as the repository and commit.
- Changed: `scripts/install.sh` links skills for both Codex (`~/.agents/skills`) and Claude Code (`~/.claude/skills`) by default; `--for codex|claude` picks one, `--project DIR` installs into a project's directories, and `--dir` still installs into exactly one directory.
- Added: `install.sh --list` shows what is installed where, and `--uninstall` removes symlinks that point into this repository.
- Changed: the README's install section covers both tools in one table.

## v1.4.0 - 2026-12-13

- Changed: the personal AGENTS layer commits at key steps, ideally one minor version per commit, and pushes a few key commits together.
- Changed: change-steward follows that cadence: `accumulate` also covers intermediate steps toward a minor, `push ready` waits for a set of key commits, and pushing to `main` needs no confirmation beyond the usual one before a push.

## v1.3.0 - 2026-12-13

- Changed: handoff-steward writes to `tmp/handoff/` at the repository root instead of the working directory, and warns when that path is not ignored by Git.
- Changed: a handoff opens with an overall summary and is grouped into main task, side tasks, and other, each described with guiding themes (summary, background, significance, history, current state, conclusions, discussion, future) rather than a fixed form; it gathers Git state before writing and links the previous handoff.
- Added: handoff-steward's resume mode reads the latest handoff, reports what changed in the repository since, and continues from the main task's next steps.
- Changed: repo-steward's layout keeps `tmp/handoff/` when the rest of `tmp/` is wiped.

## v1.2.0 - 2026-12-12

- Added: the `handoff-steward` skill, which saves the current session's handoff as `handoff-<YYYYMMDD-HHMM>.md` in the working directory without overwriting, committing, or editing other files.
- Changed: skills no longer refer to each other; each one works on its own.

## v1.1.0 - 2026-12-12

- Added: `agents/personal.md`, the single source of the author's personal AGENTS layer: four short rules that hold in every project.
- Added: repo-steward's `agents.sh` writes AGENTS.md from the personal layer, an optional family layer, and a hand-written project section, refusing uncommitted sources; `main` scaffolds include an `agents/family.md` template.
- Changed: repo-steward no longer leaves AGENTS.md out of scope; CLAUDE.md and other agent-specific files still are.

## v1.0.0 - 2026-12-12

- Changed: the whole repository is now developed in English - skills, templates, scripts, and repository docs. Skills reply in the user's language, and the content they write into a project follows that project's language.
- Changed: doc-steward's writing style is language-neutral, with a note to follow each document's own language conventions; the rewrite examples are in English.
- Changed: the changelog history below was translated into English.

## v0.5.0 - 2026-12-09

- Changed: doc-steward was trimmed to tidying docs by content: renaming and relocating files, merging and splitting, and dropping unimportant or duplicated content, backing up to `tmp/` before executing a confirmed plan; its defaults match repo-steward's layout.
- Changed: DECISIONS.md became a holding area; once a decision settles, doc-steward folds it into ARCHITECTURE or other docs and removes it.
- Changed: change-steward suggests committing in minor or major units; with patch-level changes only, it returns `accumulate` and suggests shipping them with the next minor.

## v0.4.0 - 2026-12-09

- Added: the `repo-steward` skill, whose `scaffold.sh` generates a flat skeleton for a coordinating main repository, a regular module, or a vendors module, including NOMENCLATURE, DECISIONS, `modules/` symlinks, and `tmp/`, `trash/`, `works/`, without overwriting existing files.
- Changed: change-steward maintains only CHANGELOG and DECISIONS, drafting decision entries for confirmation; other doc mismatches are only reported. It keeps `tmp/`, `trash/`, `works/`, and `modules/` contents out of commits and reminds the user about a non-empty inbox or trash.
- Changed: doc-steward adopted the flat reference layout and added writing-style guidance with rewrite examples; cards and upstreams shrank to an optional overview; experiment conclusions carry their source and are overwritten when rerun.
- Changed: the repository went public under the MIT license, and the README switched to an HTTPS clone URL.

## v0.3.0 - 2026-12-09

- Added: doc-steward sections on merging and deleting and on writing, with a sample finding and before/after rewrites.
- Changed: doc-steward listed three hard rules (no edits before confirmation, keep records, fix inbound links first); its report states conclusion, evidence, impact, and fix, and separates verified findings from inferences; experiment result pages must give data and model versions, random seeds, and metric definitions.

## v0.2.0 - 2026-12-08

- Added: the `doc-steward` skill, which reviews and restructures a project's docs, proposing a report and order of changes before making small, confirmed edits.

## v0.1.0 - 2026-12-08

- Added: `scripts/install.sh`, which installs skills as symlinks; `--update` backs up old copies and replaces them with symlinks.
- Added: change-steward checks for secrets and large files before committing, always on a first commit.
- Changed: change-steward was rewritten in Chinese and trimmed; pushes set an upstream, force pushes are forbidden, and pushing to the default branch needs confirmation.
- Changed: this repository started keeping a `CHANGELOG.md`.
