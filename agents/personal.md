# Personal rules

These hold in every project; a lower layer overrides one only by naming it.

- Work on `main`: pull before starting, rebase before pushing, never force push.
- Versions and interface changes follow version-steward: the agent commits dev and patch versions as the task needs. Every other commit, and every push, needs the author's approval; push a few key commits at a time.
- Python dependencies: minimum versions only (`>=`), no upper bounds, pins, or lock files; prefer the newest releases. Vendored upstream repositories stay pinned to commits.
- When unsure, stop and ask; never report an unverified result as success.
- Validate what crosses a trust boundary; do not re-check what stays inside.
- Plans live only in `docs/plan.md`.
- Before v1.0.0, keep only `main` on the remote (if a tool forces another branch, say so and let the author merge) and add no CI; run checks locally.
