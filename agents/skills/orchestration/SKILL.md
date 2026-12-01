---
name: orchestration
description: Use when the user asks for long autonomous work ("avanza todo lo posible", overnight, "actúa como orquestador") with subagents, or when deciding whether to delegate work to subagents at all.
---

# Orchestrating agents

## Whether to delegate

- Delegate only when the user asks, or when the work is mechanical and isolated (applying a known pattern, cross-checking
  documents for contradictions). Work you already have the context for is cheaper to do yourself.
- Small model for mechanical work (Sonnet, medium effort); a stronger one only where judgment matters. Two at a time at
  most, one is better when the tasks can't be cleanly isolated.
- Big parallel rounds hit the user's usage limits: ask before launching them. Stop an agent when the user says so.

## What worked

- **One developer agent at a time in the shared tree.** Parallel developers break each other's checks, e2e runs and
  commits; worktrees miss git-excluded docs.
- **Read-only agents in parallel:** planners, reviewers, document cross-checkers.
- **A review agent and then a fix agent** after each milestone.
- **A common brief** in the scratchpad that every agent reads first.

## What failed

An overnight run produced screens that passed every test and looked generic and unlike the reference app. The brief
said "copy the layout from the old app" but had no step that forced looking at it, and "done" meant green checks. The
orchestrator never looked at the result between tasks. So:

- The brief carries the verification rules, not only the coding rules: the reference with `file:line` values, the
  research pass, screenshots of new against reference before reporting "done".
- Architecture (and, for UI, the visual architecture) is settled and approved **before** launching builders.
- The orchestrator checks each result against the reference (screenshots, the contract, the requirement) before
  launching the next task. A wrong base multiplies across every task that follows.

## The brief

```markdown
# Brief for every agent (read fully before starting)

You build one task of <project> in <path>. Finish it end to end (code + tests + green checks + commit) and report back.

## Read first
- AGENTS.md / CLAUDE.md, ARCHITECTURE.md, TESTING.md, the state file and its "Deviations" (decisions already taken).
- The existing code as the style reference: <a feature folder>, shared/, test helpers.
- Behavior from the requirements <path>; names from the glossary <path>; the contract <path>.
- Reference app <path> (read only): take its real values with file:line.

## Hard rules
- Read-only paths: <list>. Never touch the user's running servers or data.
- <project invariants: e.g. the client never computes amounts; accessible names; language rules>
- Missing in the contract: add a numbered request to <doc>; don't invent it.
- context7 for every library API you use; cite sources for non-obvious choices.

## Tests
- <minimum per task: component tests for states, one happy-path e2e, axe>. No skips, no retries.

## Finish
1. Quick check green (and the e2e of this task).
2. Screenshots of new against reference, compared, saved to <scratch path>.
3. Update the state file (status + deviations with today's date). Never `git add -f` excluded docs.
4. Conventional commit in English, no push.
5. Report in ≤ 15 lines: what was built, decisions and deviations, what is left, requests to other repos.
```
