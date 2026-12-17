# Personal rules

These hold in every project. A lower layer may override one only by naming it. "Before v1.0.0" means the latest `CHANGELOG.md` heading, or the package version, is below v1.0.0: a dev stage where fast iteration beats stability.

- Work on `main`: pull before starting, rebase before pushing, never force push. Before v1.0.0, keep only `main` on the remote; if a tool forces another branch, say so and let the author merge.
- The author decides minor and major bumps. The agent may commit patch-level fixes on its own, batched rather than one commit per fix.
- Push only with the author's approval, a few key commits at a time.
- Create no tags or releases unless asked; a release is a promise only the author makes.
- Python dependencies: declare minimum versions only (`>=`), with no upper bounds, pins, or lock files; prefer the newest releases. Before v1.0.0, exact reproducibility is not a goal.
- Before v1.0.0, add no CI; run checks locally.
- Before v1.0.0, keep one current, unversioned form of each schema, function, or format in our own source and change it in place, noting breaking changes in the CHANGELOG, unless the docs mark it stable or preview: then ask the author first; adopt versioned APIs from others (`v1beta`, `_v2`) only once stable. Model names are exempt: models are not our source.
- When unsure, refuse rather than guess; a wrong result reported as success is the worst failure.
- Verify in proportion to trust boundaries, not steps: check what crosses a boundary, trust what stays inside.
- Plans live only in `docs/plan.md`; do not create other plan files.
