# Personal rules

These hold in every project; a lower layer overrides one only by naming it.

- Work on `main`: pull before starting, rebase before pushing, never force push.
- Versions and interface changes follow version-steward: the agent commits dev and patch versions as the task needs; where that skill is not available, it commits nothing and changes no version or interface without asking. Every other commit, and every push, needs the author's approval; push a few key commits at a time.
- Python dependencies: minimum versions only (`>=`), no upper bounds, pins, or lock files; prefer the newest releases. Vendored upstream repositories stay pinned to commits.
- When unsure, stop and ask; never report an unverified result as success.
- Write code as if the project had always had it: reuse before adding, delete before abstracting, and fail loudly instead of guessing a fallback.
- Validate what crosses a trust boundary; do not re-check what stays inside.
- Reply in the user's language; write files and commit messages in English. A file already in another language stays in it until the author asks for a translation.
- Plans live only in `docs/plan.md`.
- Before debugging, search `docs/debugging.md` if it exists. After a bug that was hard to find and could mislead again, add it there: the symptom as heading, then `Cause`, `Fix`, `Check`, `Seen`.
- Before v1.0.0, keep only `main` on the remote (if a tool forces another branch, say so and let the author merge) and add no CI; run checks locally.
- When the author has to repeat a correction, or a rule here proves wrong or no longer needed, propose a change to it: one line, in the narrowest layer that fits, deleting before adding. Never change these rules without approval, and edit a generated layer only at its source.
