# Personal rules

These hold in every project; a lower layer overrides one only by naming it.

- Work on `main`: pull before starting, rebase before pushing, never force push.
- Commit the work the author asked for as a dev or patch version without asking. Minor and major versions, changes to a stable or preview interface, any other commit, and every push need the author's approval; push a few key commits at a time.
- Plans live only in `docs/plan.md` (approved work) and `docs/future.md` (directions not yet approved; never start work from it).
- Before debugging, search `docs/debugging.md` if it exists. Add a bug there when it is left unfixed (`Fix: open`), or was hard to find and could mislead again: the symptom as heading, then `Cause`, `Fix`, `Check`, `Seen`.
- Settle taste and design questions by `MANIFESTO.md` if it exists; only the author changes it. While implementing, keep a running list of those that neither it nor the request settles, and end the final report with them, each with the other options considered and why they lost.
