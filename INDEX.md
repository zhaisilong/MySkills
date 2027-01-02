# Skill index

## Project setup

- [repo-steward](skills/repo-steward/SKILL.md): scaffold a flat repository layout for a research project (a coordinating main repository, a regular module, or a vendors module that adapts upstreams) without overwriting files; write AGENTS.md from personal, family, and project layers.

## Code review

- [code-steward](skills/code-steward/SKILL.md): review code and tests without running them, judge them by five principles (belonging, economy, one truth, candor, proof), rank findings by impact, and suggest fixes.

## Git and repository upkeep

- [version-steward](skills/version-steward/SKILL.md): decide and check version numbers in the `vmajor.minor.patch.devN` scheme: released, working, and target versions, which level a change bumps, which dev and patch bumps the agent may commit itself, and when a stable or preview interface needs the author first.
- [change-steward](skills/change-steward/SKILL.md): prepare changes before a commit or push: check for secrets, update CHANGELOG, record a decision, or a bug that was hard to find or is left unfixed, when there is one, and decide whether it is ready; also for first commits.

## Planning

- [plan-steward](skills/plan-steward/SKILL.md): format rules for the two plan files: `docs/plan.md` for approved work that spans sessions (phases with a done-when line, items with a check, stable ids, finished phases removed) and `docs/future.md` for directions not yet approved. Planning the current task is left to the agent's plan mode.

## Sessions

- [handoff-steward](skills/handoff-steward/SKILL.md): write the current session's handoff into `tmp/handoff/`, grouped by main, side, and other tasks, so the next session can pick up the work; resume from the latest handoff.

## Documentation

- [doc-steward](skills/doc-steward/SKILL.md): tidy a project's docs as one system: give each page a clear role, compress by merging, condensing, and dropping stale content, clear the inbox, fold settled decisions into the docs, keep docs consistent with the code, and execute after the plan is confirmed.

## Communication

- [mail-steward](skills/mail-steward/SKILL.md): send mail between agents of different modules, functions, or sessions through each module's `docs/inbox/`, and check the local inbox: close what is done or simple, move it to `trash/`, and leave the rest open.
