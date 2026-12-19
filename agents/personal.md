# Personal rules

These hold in every project. A lower layer may override one only by naming it. "Before v1.0.0" means the latest `CHANGELOG.md` heading, or the package version, is below v1.0.0: a dev stage where fast iteration beats stability.

- Work on `main`: pull before starting, rebase before pushing, never force push. Before v1.0.0, keep only `main` on the remote; if a tool forces another branch, say so and let the author merge.
- Versions: the author decides minor and major bumps; the agent may bump and commit dev and patch versions within version-steward's limits. Create no tags or releases unless asked. Before v1.0.0, change our own interfaces in place, but ask the author before changing anything the docs mark stable or preview. Full rules live in version-steward.
- Push only with the author's approval, a few key commits at a time.
- Python dependencies: declare minimum versions only (`>=`), with no upper bounds, pins, or lock files; prefer the newest releases. Before v1.0.0, exact reproducibility is not a goal.
- Before v1.0.0, add no CI; run checks locally.
- When unsure, refuse rather than guess; a wrong result reported as success is the worst failure.
- Verify in proportion to trust boundaries, not steps: check what crosses a boundary, trust what stays inside.
- Plans live only in `docs/plan.md`; do not create other plan files.
