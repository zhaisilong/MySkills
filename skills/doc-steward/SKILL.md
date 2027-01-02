---
name: doc-steward
description: Tidy a project's documentation as one system - decide what each page is for, compress them by merging, condensing, and dropping stale content so every fact has one home, keep the docs consistent with each other and with the code, and unify the writing style; execute after the plan is confirmed. Use when docs are messy, duplicated, misnamed, out of date with the code, or need restructuring or a consistent style. Also use to fold settled decisions from DECISIONS.md into the docs. Not for polishing a single page, adding API comments, reviewing code, or writing CHANGELOG entries.
---

# Doc Steward

Make a project's docs work as one system: a reader finds each answer in one obvious place, and what they read is true of the code today. Reply in the user's language; write new pages in English, and translate an existing one only when asked. When merging pages in different languages, propose the language in the plan.

**Hard rules:**

1. Change no files before the user confirms the plan.
2. Before executing, back up the docs you will touch that Git cannot restore (uncommitted, or outside Git) to `tmp/docs-backup-<YYYYMMDD>/`.
3. A move or delete updates every inbound link in the same pass.
4. Do not commit; suggest a commit split in the report.

## The system

Read the docs as a whole before judging any page. Aim for:

- **Clear roles.** Each page has one purpose its name states, and together the pages cover what readers need without overlap. Follow `Where things go` in AGENTS.md when it is there. Otherwise typical roles are: front page (README), how it works (ARCHITECTURE), terms (NOMENCLATURE), tasks (docs/guide), plans (docs/plan), unsorted material (docs/inbox); a project may name them differently.
- **One home per fact.** Everywhere else links to it. A decision is settled once the code follows it and no one is reconsidering it; it then moves out of DECISIONS into the doc it shapes, as the conclusion plus a one-line reason. A lasting preference may belong in the MANIFESTO, which only the author changes: propose it separately, and sharpen or replace a line rather than grow past about five. Entries that rejected no real alternative, constrain nothing later, or were replaced by a newer one are dropped. Nothing links to a DECISIONS entry, and after a pass only unsettled ones remain.
- **The present tense.** Docs describe what is true now; history belongs to Git and the CHANGELOG, which, with LICENSE, AGENTS.md, and generated docs, you leave as they are.
- **Live debugging notes.** An entry in docs/debugging stays while the problem can still happen. Drop it once the cause is gone or a test guards it, and merge entries that share a cause.
- **Agreement with the code.** Commands, paths, options, config keys, and names in the docs exist in the code. Check by reading, not running; mark what you cannot confirm as inferred.
- **An empty inbox.** docs/inbox holds material waiting to be sorted, not an archive. Once an item is folded into the docs or no longer needed, delete it. Leave `mail-*.md` where it is: it is mail between agents, and mail-steward closes it.

Find what most misleads a reader, decide where each piece of content belongs (one file may split across several homes), then propose.

When asked only to fold decisions, touch only DECISIONS and the docs they move into. List each entry with where it goes, or why it stays, and wait for the user to confirm.

## Compress

Each pass should leave the docs smaller and tighter unless there is a reason not to. Cut stale, duplicated, and unimportant content and the history of how things came to be; condense long pages to their conclusions; merge pages that answer the same question; never create a page just to fill a slot. Git keeps what you drop; list it in the plan.

## Writing

A project's own style guide takes precedence. Otherwise: lead with the point, be concrete (commands, paths, numbers with sources, dates or versions instead of "recently"), use one term per concept, state conclusions rather than the history of how you got there, and follow the language's own conventions.

## Plan and report

Open with a short overall judgment. Show where each file's content goes and what is dropped. Number findings `D1`, `D2`, ... by importance, each with location, consequence for the reader, fix, and whether it is verified or inferred. After executing, report broken links found and fixed, what was backed up, and the suggested commit split.

## Example

> **D1. The front-page success rate cannot be traced** (verified). `README.md` says "87% success rate" with no source; `docs/guide.md` shows 81% (commit a1b2c3, data v3). Readers will quote 87%. Fix: state the number once, with its source, and link to it.
