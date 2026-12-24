---
name: plan-steward
description: Format rules for docs/plan.md, a project's single long-lived plan file. Use when writing or editing docs/plan.md, moving an approved plan into it, scheduling a task for later, or removing a finished phase. Not for planning how to do the current task (use the agent's plan mode), handoffs, or commits.
---

# Plan Steward

How to write `docs/plan.md`: what is still to do across sessions, short enough for the author to steer item by item. Working out how to do one task belongs to the agent's plan mode. Reply in the user's language; write the plan in English, but keep a plan that is already in another language in it.

## Rules

- **One file.** Phases, ad-hoc tasks, and sub-plans all go in `docs/plan.md`; never create another plan file in the repository. If it grows, compress it.
- **The author steers.** Edit it when the author asks or has approved the plan; otherwise propose the change. From a plan made in plan mode, keep only what outlives the session, as phases and items; leave out the implementation detail.
- **Phases** (`P1`, `P2`, ...) have a goal and a done-when line. **Items** (`P1.1`, `P1.2`, ...) say what changes and how to check it.
- **Stable ids.** Never reuse or renumber an id, so "move `P2.3` into `P1`" stays unambiguous. `Next phase` holds the next free phase number.
- **No versions on phases or items.** version-steward settles the version when the work ships.
- **Future only.** Tick an item once its check passes. When a phase meets its done-when line, delete it and make sure the CHANGELOG covers it; if something is unfinished, say so and keep the phase.
- **Later** holds long-range directions (`v1.x`, `v2.x`) and standalone plans, with a plain title and no id until they join the sequence.
- **Open questions** are those only the author can answer, each with a recommendation.

## Example

```markdown
# Plan

Goal: process 100k records in under 1 h on one machine.
Next phase: P3

## P2 Batch processing
Done when: the 2k sample set finishes in under 20 min (now 41 min).

- [x] P2.1 On-disk cache keyed by record id (`src/cache.py`). Check: second run under 5 min.
- [ ] P2.2 Parallel batches (`src/batch.py`). Check: `scripts/run.sh --subset sample`.

## Later

- v1.x: stable batch API and output schema.
- Benchmark against two existing tools on a public dataset.

## Open questions

- Q1 Batch size: fixed or by free memory? Recommend by free memory.
```
