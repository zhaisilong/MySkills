---
name: mail-steward
description: Send mail between agents through each module's docs/inbox/, or check the local inbox and close what is done. Use when the user says send mail, write to another module or session, check mail, or clear the inbox. Not for email to people, handoffs, or plans.
---

# Mail Steward

Agents of different modules, functions, or sessions talk by mail: a Markdown file in the recipient's `docs/inbox/`. Reply to the user in their language; write mail in the recipient's docs language.

## Send

Write `mail-<YYYYMMDD-HHMM>-<from>-<slug>.md` (local time) into the recipient's `docs/inbox/`; from main, via `modules/<module>/`; from a module, via the main checkout's `modules/` if you know where it is. If you cannot find the recipient's checkout, ask for its path. Only the head is fixed:

```markdown
# Request: switch the cache key to record_id
From: main, 2026-12-21
Re: mail-20261220-1600-export-api.md
Conclusion: main merges by record_id, so export output must use it too.
```

- Title type: `Request` or `Question` (expects a `Reply`), `Notice` (no reply), or `Reply`.
- `Re`: only when answering.
- `Conclusion`: one line, the ask or the finding.

The body is free.

Do not commit mail; tell the user the path. An agent on the same machine can read it at once; one elsewhere sees it only after the user has it committed and pushed in the recipient's repository.

## Check mail

1. List `docs/inbox/mail-*.md`, oldest first: title, sender, conclusion.
2. Close only mail that is done or trivial: finish it, reply to every `Request` and `Question`, move it to `./trash/`.
3. Leave the rest open, appending `Waiting: <what>, <YYYY-MM-DD>` (update it if present). Start no larger work from mail without the user.

## Lifecycle

`docs/inbox/` → closed → `./trash/` (`mv`, never delete). The inbox ends empty; the author empties `trash/`.
