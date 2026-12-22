---
name: plan-steward
description: Keep a project's plan in one file, docs/plan.md - write a new plan, adjust it, check out a finished phase, or clear checked-out phases. Use when the user asks to make, change, or update a plan, schedule a new or ad-hoc task, or mark work done. Not for writing code, handoffs, or commits.
---

# Plan Steward

Keep one short plan the author can steer item by item. Reply in the user's language; write the plan in the language the project's docs use.

**Hard rules:**

1. One plan file: `docs/plan.md`. New phases, ad-hoc tasks, and sub-plans all go in it. Never create other plan files (`docs/m3.md`, `p5.md`); if the plan grows, compress it instead of splitting it.
2. Show the change and write only after the user confirms.
3. Before planning a change to a schema or interface the docs call stable or preview, stop and ask the author.

## The plan

- **Future only.** The plan holds what is still to do. Finished work leaves it; Git and the CHANGELOG keep the history.
- **Phases** have a goal and a done-when line, not detailed steps. **Items** say what changes and how to check it.
- **Ids, not versions.** Phases are `P1`, `P2`, ...; items are `P1.1`, `P1.2`, .... Ids are never reused or renumbered, so "move `P2.3` into `P1`" stays unambiguous. Version numbers are decided when work is checked out, not while planning.
- **Ids for the sequence only.** Long-range directions (`v1.x`, `v2.x`) and standalone plans outside the phase sequence get a plain title and no id, under Later; they get ids only when they join the sequence.
- Questions only the author can answer go under Open questions, with a recommendation.

## Modes

- **De novo:** clarify the goal and when it is done (ask rather than guess), read the repository so the plan rests on facts, then propose phases and items.
- **Adjust:** add, drop, move, or split; fold ad-hoc tasks into the right phase.
- **Checkout** (one phase): check its items against the work, propose the version it ships as (the author decides minor and major), mark it done with that version, the date, and the commit, and report anything unfinished or missing from the CHANGELOG.
- **Clear** (whole project): remove every checked-out phase from the plan.

## Example

```markdown
# Plan

Goal: score 100k molecules in under 1 h on one GPU node.

## P2 Batch scoring
Done when: the 2k validation set scores in under 20 min (baseline 41 min).

- [ ] P2.1 On-disk cache keyed by InChIKey (`src/cache.py`). Check: second run under 5 min.
- [ ] P2.2 Parallel batches (`src/score.py`). Check: `scripts/score.sh --subset val2k`.

## Later

- v1.x: stable scoring API and output schema.
- Benchmark against docking baselines on the PDBbind core set.

## Open questions

- Q1 Cache key: InChIKey or canonical SMILES? Recommend InChIKey.

## Done

- P1 Single-molecule scoring - v0.3.0, checked out 2026-12-10 (a1b2c3d)
```
