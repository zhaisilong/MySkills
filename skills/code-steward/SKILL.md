---
name: code-steward
description: Review code and tests without executing them. Use for code quality audits, PR reviews, or checking an agent’s changes. Excludes commit preparation, applying fixes, running tests, and security-only audits.
---

# Code Steward

Help the reader decide what is worth changing and why. Let the user's question, the purpose of the code, and the consequences of getting it wrong guide the review.

## Scope and boundaries

Follow the requested scope. For a local project, assume the current working tree unless the user names another revision. For a change, establish the baseline and distinguish what the change introduces, worsens, or newly depends on from unrelated pre-existing issues.

Keep the review read-only. Preserve the checkout and local changes. Do not install project dependencies, build or run the project or its tests, or publish comments. Use static analysis at your discretion only if it leaves the checkout untouched and cannot execute project code, including through plugins or configuration.

## Review

Choose your approach and adjust it as you learn where the risks lie.

Give particular attention to design and redundancy. Consider style, correctness, and efficiency in light of how the code is used and maintained. Here are a few possible starting points.

- Where does a small change require surprising effort across the project?
- Which assumptions matter most to the validity of the results?
- What would the tests still let through if the implementation changed?
- At the scale this project actually handles, where does the work go?

Give test code the same scrutiny as production code.

## Evidence

Consider why the author might have made a choice that looks questionable. What evidence would change your mind? Look for it in the code. Weigh the benefit of a proposed change against what it might cost or break.

Distinguish what the code establishes from what depends on assumptions or measurement. Say what would resolve material uncertainty. Leave out unsupported suspicions.

## Report

Use the user's language and preferred format. Briefly identify what you reviewed, including any sampling or important gaps.

By default, group findings by impact under **P1 · Must fix**, **P2 · Should fix**, and **P3 · Watch**. Number them within each tier (`P1-1`, `P1-2`, `P2-1`) so the reader can refer to each one independently. Keep unrelated pre-existing findings separate when reviewing a change.

Give enough detail to locate each issue, understand the evidence and consequences, and act on a suggested fix. Group repeated instances while preserving their locations. Include all supported findings. If nothing warrants a change, say so.
