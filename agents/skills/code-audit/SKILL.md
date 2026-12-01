---
name: code-audit
description: Use when asked to audit or review a codebase's architecture and maintainability (module by module, code smells, duplication, design patterns, file size, standard practices), to compare a rewrite against the old system's features or endpoints, or to check that a built system respected its architecture.
---

# Code audit

Judge whether the code will hurt later, not whether it matches a textbook. Strict only where it has a reason.

## Before starting

- Read memory, the architecture doc and the decisions the code was supposed to follow.
- If the method isn't obvious, look up once how this kind of audit is done and adapt it. Propose the plan in a few
  lines (usually module by module) and start.

## What to check, per module

| Check | Question |
|---|---|
| Architecture | Are the module boundaries and the enforced rules respected? Any workaround that bypasses them? |
| Standard practice | Does it use each library's documented mechanism, or clever global hooks and hand-made tricks? |
| Duplication | The same logic or query in several places, when one shared piece would do? |
| Code smells | Long methods, god classes, flags that switch behavior, primitive obsession, feature envy, dead code |
| Size | Files near 1 000 lines: justified (one cohesive unit) or split along a natural seam? |
| Patterns | Is there a well-known pattern that would remove the pain here (strategy, policy object, value object…)? Only where it would. |
| Consistency | One way to do each thing (entry points, writes, errors, lists)? |
| Tests | Do the tests protect the behavior a refactor would touch? (deep version: [test-audit](../test-audit/SKILL.md)) |

Don't force changes: a finding needs a concrete future cost. Each finding has `file:line`, evidence, severity and the
proposed fix. Present the module's findings briefly, apply what the user approves ("vale"), commit, move to the next.

## Comparing a rewrite with the old system

- List the old endpoints or screens and map each to the new one. Fewer endpoints are fine when the intent is covered.
- For what is missing, check whether it was a working, used feature (the old database, read-only, tells usage) or
  something broken nobody used. Recommend adding only what is worth it.
- Answer the user's real question at the end in two lines: are we fine, is anything needed.

## Reviewing a plan instead of code

See "Reviews" in [project-planning](../project-planning/SKILL.md): contradictions, overcomplication, defense against
flexibility, product gaps, ranked, with a dated review file.
