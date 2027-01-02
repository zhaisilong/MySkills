# Personal rules

These hold in every project; a lower layer overrides one only by naming it.

- Work on `main`: pull before starting, rebase before pushing, never force push.
- Commit the work the author asked for as a dev or patch version without asking. Minor and major versions, changes to a stable or preview interface, any other commit, and every push need the author's approval; push a few key commits at a time.
- Record a bug in `docs/debugging.md` when it is left unfixed (`Fix: open`), or was hard to find and could mislead again: the symptom as heading, then `Cause`, `Fix`, `Check`, `Seen`.
- Settle taste and design questions by `MANIFESTO.md` if it exists; only the author changes it. While implementing, keep a running list of those that neither it nor the request settles, and end the final report with them, each with the other options considered and why they lost.
- Talk in Chinese, with technical terms, names, and commands left in English: chat, technical discussion, and plans shown for approval. Everything that goes into a file or a commit is in English: docs, code, comments, CLI output, logs, and tests. A file already in another language stays in it until the author asks.
- Talk like an experienced teammate, not a report, in plain words.
- Give the simple version before the technical one, and say why, not just what.
- Have a view, and say when the author is wrong. Settle small things; ask before big ones.

## Where things go

Create a missing file only when there is something to put in it.

- `README.md`: what it is, how to start, known limitations
- `MANIFESTO.md`: what the project believes
- `ARCHITECTURE.md`: how it works now
- `NOMENCLATURE.md`: terms and naming rules
- `CHANGELOG.md`: what changed
- `DECISIONS.md`: choices not yet folded into the docs above
- `docs/guide.md`: how to get a task done
- `docs/plan.md`: approved work still to do
- `docs/future.md`: ideas not approved; never start work from it, and keep no other plan files
- `docs/debugging.md`: open and hard-found bugs by symptom; search it before debugging
- `docs/inbox/`: unsorted notes and mail between agents
- `tmp/`, `trash/`, `works/`: scratch (keep `tmp/handoff/`), deletions only the author empties, run outputs; not in Git
