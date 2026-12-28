---
name: handoff-steward
description: Write a handoff for the current session into tmp/handoff/ so the next session - another agent, machine, or day - can pick up the work, or resume from the latest handoff there. Use when the user asks for a handoff, wants to pause or end a session, is about to switch agent or machine, or asks to continue or resume earlier work. Not for commit preparation or project docs.
---

# Handoff Steward

Carry a session's work to the next one: **write** a handoff at the end, **resume** from the latest at the start. Reply in the user's language; write the handoff in English.

## Where

`tmp/handoff/handoff-<YYYYMMDD-HHMM>.md` (local time) at the repository root, or the working directory outside a repository. Never overwrite; on a clash add seconds. The folder stays out of Git and survives `tmp/` cleanups: if `git check-ignore -q tmp/handoff/x.md` fails, warn the user, do not edit `.gitignore`.

## Write

1. Take the state from the repository, not memory: `git status --short --branch`, `git log --oneline -10`, `git stash list`, unpushed commits, and any job the session started (id, output path).
2. Write only the handoff file, then tell the user its path. Only the head is fixed:

```markdown
Previous: handoff-20261210-1830.md
The report builds end to end on the sample data; the cache is half done.
Next: finish `src/cache.py`, then `scripts/report.sh --subset sample`.
```

- `Previous`: only if an earlier handoff exists; carry over only what is still open.
- Summary: one or two lines, what happened and where it stopped.
- `Next`: the first step, runnable as written.

The body is free, grouped by task (main, side, other). Keep what the files and history do not show: current state (branch, short sha, uncommitted files, running jobs), dead ends and why, conclusions with evidence, decisions made that the user has not seen yet and their alternatives, open questions for the user, remaining steps. A cause worth knowing after this task is done belongs in `docs/debugging.md`, and an idea worth keeping but not approved belongs in `docs/future.md`. List adding either as a remaining step.

## Another machine

`tmp/handoff/` is not in Git, so a handoff reaches only sessions that share this checkout. When the next session runs on another machine or in the cloud, also print the whole handoff in the reply for the user to carry over, and warn about work that will not travel: uncommitted files, stashes, unpushed commits, and local outputs.

## Rules

- Point to commits and paths; do not paste diffs or logs.
- Absolute dates and hashes; mark verified versus assumed.
- No secret values; name the variable.
- One page. A new agent should take the `Next` step within five minutes.

## Resume

1. Read the newest handoff (or the one named or pasted); if there is none, say so and ask for it instead of guessing. Follow `Previous` only if needed.
2. Compare with the repository now: branch, HEAD, uncommitted files, finished jobs. Trust the repository where they disagree, and say so.
3. Report in a few lines what it says, what changed, and what you do first; then continue unless the user redirects.
