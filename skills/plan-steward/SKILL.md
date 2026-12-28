---
name: plan-steward
description: Format rules for a project's two plan files - docs/plan.md for approved work and docs/future.md for directions not yet approved. Use when writing or editing either file, moving an approved plan into docs/plan.md, saving an idea for later, promoting one into the plan, or removing a finished phase. Not for planning how to do the current task (use the agent's plan mode), handoffs, or commits.
---

# Plan Steward

How to write a project's two plan files. `docs/plan.md` is the work the author has approved and that is still to do across sessions, short enough to steer item by item. `docs/future.md` is what may come after: directions and ideas nobody has committed to. Working out how to do one task belongs to the agent's plan mode. Reply in the user's language; write both files in English, but keep a file that is already in another language in it.

## Rules

- **Two files.** Approved phases, ad-hoc tasks, and sub-plans go in `docs/plan.md`; directions and ideas not approved go in `docs/future.md`, created with its first entry. A bug nobody has decided to fix is neither: it stays in `docs/debugging.md`. Never create another plan file. An entry lives in one of the two; if a file grows, compress it.
- **The author steers.** Edit either file when the author asks or has approved the change; otherwise propose it.

### docs/plan.md

- **What enters.** From a plan made in plan mode, keep only what outlives the session, as phases and items; leave out the implementation detail.
- **Phases** (`P1`, `P2`, ...) have a goal and a done-when line. **Items** (`P1.1`, `P1.2`, ...) say what changes and how to check it.
- **Stable ids.** Never reuse or renumber an id, so "move `P2.3` into `P1`" stays unambiguous. `Next phase` holds the next free phase number.
- **No versions on phases or items.** version-steward settles the version when the work ships.
- **Open work only.** Tick an item once its check passes. When a phase meets its done-when line, delete it and make sure the CHANGELOG covers it; if something is unfinished, say so and keep the phase.
- **Open questions** are those only the author can answer, each with a recommendation.

### docs/future.md

- **Entries** are long-range directions (`v1.x`, `v2.x`), standalone plans, and ideas: a plain title and one line on why, plus what it waits for if anything. No ids, items, or checks.
- **Not a work list.** Never start work from it. When the author approves an entry, write it into `docs/plan.md` as a phase or item and delete it here. Delete one the author gives up.

## Examples

```markdown
# Plan

Goal: process 100k records in under 1 h on one machine.
Next phase: P3

## P2 Batch processing
Done when: the 2k sample set finishes in under 20 min (now 41 min).

- [x] P2.1 On-disk cache keyed by record id (`src/cache.py`). Check: second run under 5 min.
- [ ] P2.2 Parallel batches (`src/batch.py`). Check: `scripts/run.sh --subset sample`.

## Open questions

- Q1 Batch size: fixed or by free memory? Recommend by free memory.
```

```markdown
# Future

- v1.x: stable batch API and output schema. Why: other tools want to call it. Waits for: two releases without a schema change.
- Benchmark against two existing tools on a public dataset. Why: no outside reference for speed yet.
```
