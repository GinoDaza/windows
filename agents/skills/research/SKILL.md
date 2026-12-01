---
name: research
description: Use before writing code that uses a library, before designing a feature, screen or decision that likely has an industry standard, when a claim needs a source, or when a doc of researched facts is about to be edited. Covers context7, web standards, verifying library behavior and citing sources.
---

# Research before building

Research is not for copying a solution. It is for knowing how to make it maintainable and for avoiding mistakes others
already made. Do it without being asked, in proportion: when the answer isn't obvious, when a standard probably exists,
or when there is a security risk. No research for its own sake.

## The pass (short, in parallel)

1. **context7** for the API of every library the change touches. Before relying on memory for any framework API.
2. **Web** for the standard: the spec or RFC, the accessibility pattern (WAI-ARIA), how established products in the
   domain do it, and the UX pattern for the interaction.
3. **The project:** requirements, decisions (ADRs), the API contract, the backend's rules (permissions, error codes,
   null semantics).

Ask first "what is this thing called?": the name of the pattern finds the standard.

## Verify, don't assume

- Check library behavior in its source (or bytecode) or with a quick test in the scratchpad before building on it.
- Experiments run in the scratchpad, never in project files.
- Validate formulas and rules against citable sources and a worked numeric case that can be recomputed, never against
  "someone's expert judgment".

## Cite

- Every non-obvious choice names its source (link, `file:line` of the reference app, requirement id, a lookup done
  this session). Without one, it is a **proposal** and goes under "proposals without source".
- Never write "as X does it" in code, comments or docs without a link or a lookup done now.
- Unsourced numbers (thresholds, margins) are marked **opinion**.
- After a step, the summary lists the sources used.

## Unreachable sources

If a page or PDF can't be opened, don't drop it or replace it with something unverified: keep going and list its
links at the end of the reply under "Links I couldn't open". The user downloads them (HTML or PDF) and they get
reviewed together; store them in `docs/sources/<id>/` with a README.

## Docs of facts

A doc that holds researched, verified information (a contract guide, UI rules) stays like that: read it whole before
editing, keep its format, add only verified facts, no implementation details the code already shows. When in doubt,
leave it out.
