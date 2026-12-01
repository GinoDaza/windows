---
name: frontend-building
description: Use when planning, building, migrating or redesigning a frontend: its architecture (stack, structure, data flow, visual system, themes), rebuilding screens from an old app, adding or polishing a screen or a control, or redesigning screens and navigation with design principles.
---

# Building the frontend

This flow gives good results. It came from two failures: screens built from requirements and tests alone came out
generic and unlike the reference, and a later screen repeated the failure because the rules were read once and then
forgotten. **Reread this file at the start of every stage.** Speed requests never override it.

## 1. Architecture before any screen

Connecting to the API is the easy part; never present it as the valuable part. Plan first, researched online,
written in `docs/ARCHITECTURE.md` for the user's approval:

- **What went wrong in the old app, and the rule that prevents it** (a table).
- **Stack** with why and what was discarded. Versions pinned.
- **Structure by feature**, with feature names that mirror the backend modules. A feature never imports another
  feature's internals; shared code goes to `shared/`, which never imports features. Enforced by lint.
- **Data flow:** server data only in the query library (query factories per feature, nobody writes a query key by
  hand); navigable state (filters, page, tab, selection) in the URL, validated; a global store only for what is
  neither. Types generated from the backend contract. One error type and one place that maps it to the UI.
- **The frontend never computes business amounts:** it shows what the backend sends (decimals as text).
- **Visual architecture:** tokens (no loose colors in components), light and dark themes from day one (and any table
  themes), the shell (sidebar width and sizes taken from the reference), density set once in the theme, preferences
  applied before the first paint, responsive rules.
- **Accessibility as the test strategy:** every control has an accessible name; tests query by role and label.

## 2. The reference app

The old app gives **look and intent**, never a spec to copy and never its architecture.

- Before building any piece of UI, open the old component and take its real values: sizes, colors, spacing, texts.
  Cite `file:line`. The production site may have things the code doesn't: ask for screenshots.
- Every feature is built to a researched standard (the library's recommended API, the WAI-ARIA pattern, how Excel,
  AG Grid or the leading products do it) and improves on the old one, saying how. "No copiar por copiar".
- Never add elements the reference lacks (a top bar, a wordmark, extra sections or texts) without asking.

## 3. Per screen

1. **Capture the reference:** screenshots (light/dark, desktop/mobile) or read the JSX if it can't run.
2. **Card** in `docs/screens/<screen>/README.md`: route, reference files, requirements, endpoints, permissions,
   intent (1–2 sentences), layout with a source for each choice, states (loading, empty, error, no permission, plan
   limit, read-only), test criteria, changes from the old one, and "proposals without source".
3. **Research pass**, in parallel: context7 for each library involved; the web for the domain standard and the UX
   pattern; the requirements, the contract and the backend use cases (permissions, error codes, null semantics).
4. **Check the contract.** Anything missing becomes a backend request (below), never a workaround.
5. **Build** with `shared/ui`. When a generic piece lacks something, extend the generic piece; don't patch inside the
   screen.
6. **Look at it:** screenshots of new against reference, compared by you first (a separate build + preview port with
   mock data, so the user's dev server is untouched). Check every new control's look in the real app: a trigger
   styled with the wrong classes stacks icon, text and chevron and tests won't see it.
7. **Close:** the user approves. Tests green alone don't close a screen.

## 4. Backend requests, never workarounds

Paging, sorting or joining in the browser to cover a missing endpoint is a workaround. Instead add a row to
"Requests to the backend" (`B-NN`, request, why, what it blocks), justify it briefly, tell the user the number and the
one-paragraph ask, and continue with the rest. The user gets it done in the backend; they may say "asume que ya está".

## 5. Redesign with principles

When the reference stops being the reference for flow:

- Question every datum, button and screen: is it needed? does it belong here or elsewhere? should two screens merge
  or split? how many clicks does the task take? Walk the main journeys counting clicks, before and after.
- Sources: Nielsen's heuristics (recognition over recall, consistency, minimalism, visibility of status), NN/g on data
  tables (find, compare, view/edit, act), row actions (the most used one visible, the rest in a "⋯" menu, bulk actions
  with selection), global navigation (same everywhere, least used at the bottom) versus local navigation (tabs,
  breadcrumbs), labels in the user's words and the glossary.
- **Consistency:** one list component for every list of records, behaving the same everywhere. A page that breaks the
  shell (the sidebar disappears on one route) is a symptom of a non-regularized layout: fix it at the root.
- **Texts:** verb + noun on buttons; an error says what to do; no AI-sounding helper text (nobody shows "8 to 128
  characters, phrases allowed" under a password). Standard pieces are not optional (a confirm-password field).
- Write findings and decisions with their sources in `docs/REDESIGN.md`. If you know it is better, apply it and record
  why; don't ask the user to choose between designs.
- `docs/ui.md` holds only measured, sourced, lasting rules (tokens, contrast, grid rules). Its rules can be broken
  when it is better, never out of laziness.

## 6. Dev loop

- The user keeps the dev server running and reviews live. Don't run lint or check after every change; once before
  the commit. Don't start another dev server; don't stash under it.
- Tests: component tests with the API mocked and typed against the contract; one happy-path e2e per screen against the
  real backend, data built through the API, an axe check, no retries. Writing them: [test-writing](../../skills/test-writing/SKILL.md).
- In dev, if the e2e needs heavy setup (ports, email server), say it is written but not run, run the quick check,
  commit.
- After a step: a short summary in Spanish that lists the sources used.
