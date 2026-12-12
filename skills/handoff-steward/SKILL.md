---
name: handoff-steward
description: Save a handoff for the current session as a timestamped markdown file in the working directory, so the next session - another agent, machine, or day - can pick up the work. Use when the user asks for a handoff, wants to wrap up or pause a session, or is about to switch agent or machine.
---

# Handoff Steward

Write the session's handoff into a file. Write it the way you would summarize the session anyway; this skill only fixes where it goes and a few rules.

**Language:** write in the user's language.

## Output

- Path: `handoff-<YYYYMMDD-HHMM>.md` in the session's working directory, using local time.
- Never overwrite: if the name exists, add seconds (`-HHMMSS`).
- Tell the user the path when done.

## Rules

- Make sure the handoff covers the goal, where work stopped (for a Git repository: branch, short HEAD sha, uncommitted files), next steps, dead ends tried, and open questions. Skip any that are empty.
- Record what the files and history do not show; point to commits and files instead of copying diffs or logs.
- Use absolute dates and commit hashes, not "just now" or "recently".
- Mark what was verified in this session and what is assumed.
- Never write secret values; name the environment variable instead.
- Write only this file: no commits, no edits to anything else.
