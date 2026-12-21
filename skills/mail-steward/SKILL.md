---
name: mail-steward
description: Send mail between agents through each module's docs/inbox/, or check the local inbox and close what is done. Use when the user says send mail, write to another module or session, check mail, or clear the inbox. Not for email to people, handoffs, or plans.
---

# Mail Steward

Agents working on different modules, functions, or sessions talk through mail: a Markdown file in the recipient's `docs/inbox/`. Reply to the user in their language; write mail in the language the recipient's docs use.

## Send

Write one file into the recipient's `docs/inbox/` (from main, through `modules/<module>/docs/inbox/`):

- Name: `mail-<YYYYMMDD-HHMM>-<from>-<slug>.md`, local time.
- Head, the only fixed part:

  ```markdown
  # Request: switch the cache key to InChIKey
  From: main, 2026-12-21
  Re: mail-20261220-1600-score-api.md
  Conclusion: main merges results by InChIKey, so score output must use it too.
  ```

  The title starts with `Request`, `Question`, `Notice`, or `Reply`. `Re` appears only when answering a mail. `Conclusion` says in one line what the sender wants or has found.
- Body: free.

## Check mail

1. List `docs/inbox/mail-*.md`, oldest first, and report each one in a line: title, sender, conclusion.
2. Close a mail only when it is already done or simple enough to finish now: do it, write a `Reply` to the sender if it expects one, then move the mail to `./trash/`.
3. Leave everything else in the inbox and say what it waits on. Do not start larger work from mail without the user.

## Lifecycle

`docs/inbox/` → closed → `./trash/` (`mv`, never delete). The inbox should end up empty; the author empties `trash/`. Git, the plan, and the CHANGELOG keep the history.
