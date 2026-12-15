---
name: handoff-steward
description: Write a handoff for the current session into tmp/handoff/ so the next session - another agent, machine, or day - can pick up the work, or resume from the latest handoff there. Use when the user asks for a handoff, wants to pause or end a session, is about to switch agent or machine, or asks to continue or resume earlier work. Not for commit preparation or project docs.
---

# Handoff Steward

Carry a session's work over to the next one. Two modes: **write** a handoff at the end of a session, and **resume** from the latest one at the start of the next.

**Language:** write in the user's language.

## Where

- Directory: `tmp/handoff/` at the repository root (`git rev-parse --show-toplevel`); outside a repository, under the working directory. Create it if missing.
- File: `handoff-<YYYYMMDD-HHMM>.md`, local time. Never overwrite: if the name exists, add seconds (`-HHMMSS`).
- `tmp/handoff/` is kept when the rest of `tmp/` is cleaned, and stays out of version control. If `git check-ignore -q tmp/handoff/x.md` fails, warn the user that the file could be committed; do not edit `.gitignore`.

## Write

1. **Gather facts first**, so the current state comes from the repository rather than memory. In a Git repository:
   - `git status --short --branch`, `git log --oneline -10`, `git stash list`
   - with an upstream: `git log --oneline '@{upstream}..HEAD'`
   - anything still running that the session started: job ids, process ids, where the output goes
2. **Find the previous handoff** in `tmp/handoff/`; if there is one, link it on the first line (`Previous: handoff-....md`) and carry over only what is still open.
3. **Write the file** as described in [Content](#content).
4. **Check it**: could an agent that never saw this conversation take the first next step within five minutes? If not, add what is missing.
5. Tell the user the path. Write only this file: no commits, no edits to anything else.

## Content

Open with a two- or three-sentence overall summary: what happened, where it stopped, and what to do first.

Then group by task:

- **Main task**: the goal the session was working toward.
- **Side tasks**: work done along the way that serves the main task or will matter again.
- **Other**: loose ends, observations, and ideas worth keeping.

Leave out a group with nothing in it. Under each task, cover what is worth carrying over, using these themes as a guide rather than a form; skip any with nothing to say, and order and size them as the task needs:

- **Summary**: the task in a sentence or two.
- **Background**: what the next session must know to make sense of it.
- **Significance**: why it matters and what depends on it.
- **History**: the path so far in brief, including dead ends and why they failed.
- **Current state**: where it stands now: branch, short HEAD sha, uncommitted files, running jobs, key paths, data and model versions.
- **Conclusions**: what was settled, and on what evidence.
- **Discussion**: open questions, trade-offs, and decisions waiting on the user.
- **Future**: next steps in order; write the first one as something that can be run or done directly.

## Rules

- Record what the files and history do not show; point to commits, files, and paths instead of copying diffs or logs.
- Use absolute dates and commit hashes, not "just now" or "recently".
- Mark what was verified in this session and what is assumed.
- Never write secret values; name the environment variable instead.
- Aim for one page. Length is not quality; a handoff that cannot be read in two minutes will be skimmed.

## Resume

When the user asks to continue earlier work:

1. Read the newest file in `tmp/handoff/` (or the one the user names), and the ones it links to only if needed.
2. Compare it with the repository now: branch, HEAD, uncommitted files, whether running jobs have finished.
3. Report in a few lines what the handoff says, what has changed since, and what you will do first; then continue from the main task's next steps unless the user redirects.
4. Trust the repository over the handoff where they disagree, and say so.

## Example

```markdown
Previous: handoff-20261210-1830.md

Scoring now runs end to end on the 2k validation set; the cache layer is half done. Next: finish `cache.py` and rerun `scripts/score.sh --subset val2k` to compare timings.

## Main task: batch scoring with cache

- **Current state**: branch `main`, HEAD `a1b2c3d`, uncommitted `src/cache.py`. Job 48121 (full set, no cache) running, output in `works/score-full/`, expected done 2026-12-14 08:00.
- **History**: an in-memory cache ran out of memory above 200k molecules; switched to an on-disk LMDB cache.
- **Conclusions**: without cache, 2k molecules take 41 min (verified, run of 2026-12-13); the cache is expected to halve that (assumed, not measured).
- **Discussion**: whether cache keys should use InChIKey or canonical SMILES; waiting on the user.
- **Future**: 1. finish `cache.py` get/put; 2. `scripts/score.sh --subset val2k`; 3. compare with the 41 min baseline.

## Other

- `data/raw/` has 312 duplicate InChIKeys; not yet investigated.
```
