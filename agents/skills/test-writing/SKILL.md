---
name: test-writing
description: Use when adding or fixing tests, writing a test for a bug, characterizing legacy code before a refactor, building a test suite as a safety net, writing e2e tests against the real app, or applying fixes from a test audit.
---

# Writing tests

Adapted from obra/superpowers TDD (MIT) and the test skills of earlier projects. Language-agnostic; the project's
test README holds the harness (how to run, builders, mocks, fixtures).

## Iron rules

1. **Expected values come from the rule, never from the code's output.** Compute them by hand, read them from the
   schema, or take them from the contract or the requirement's numeric case. If the code disagrees, stop: either your
   rule is wrong (say why) or it is a bug (rule 3).
2. **Watch it fail.** A new test is seen failing for the expected reason: written before the fix, or, for existing
   code, break the behavior once (a one-line mutation, then revert it) and confirm the test catches it.
3. **Never assert a bug as correct.** A confirmed bug gets an entry `KI-NNN` in `docs/known-issues.md` and a strict
   expected-failure test asserting the correct behavior. Doubtful current behavior is pinned with a `QUIRK:` comment; a
   business question becomes `Q-NNN` and its current behavior stays pinned.
4. **Never weaken an assertion to make a run green.** Change it only with the reason in the commit or a comment.

## Choosing the kind

| Situation | Kind |
|---|---|
| Pure logic (formulas, parsing, formatting) | unit, no framework, no database |
| Use case, endpoint, query | integration with the real database |
| Legacy code about to be refactored | characterization of the current behavior |
| Bug fix | failing test first, then the fix |
| A screen or component | component test with the API mocked and typed against the contract |
| A user journey | e2e against the real backend |

## How

- **Test behavior at the public edges** (HTTP contract, use cases, components through roles and labels, pure
  functions), not internals or the current file layout, so the tests survive a refactor.
- **Arrange** with builders that satisfy the real constraints; seed only what the test needs; each test builds its own
  data and never depends on another test, on order, or on data left by a previous run.
- **Act** through the real entry point.
- **Assert exactly:** the result (exact values, exact error code and message) and the side effects (rows written, files,
  emails); for denials and validation errors, that nothing was written.
- **Mock only the edges:** external AI, email, time, network. Never mock your own code to make a test pass and never add
  test-only methods to production code.
- **Control time and ids:** no assertions on generated ids; freeze or compare dates explicitly.
- One behavior per test, named in English after the behavior (or the rule id); readable parameter ids.
- **UI:** query by role, then label, then text; a test id only when nothing else exists, with its reason. Every region
  and control has an accessible name.
- **e2e:** against the real backend on its own ports and its own user, never the user's session or data; one login per
  run saved as state; emails read from a local mail catcher; no retries (a flaky test is a bug); an axe check per page.
  Never reset the user's local database for tests.
- Coverage is a map of what is missing, never a goal.

## Done when

- [ ] Each new test was seen failing for the right reason.
- [ ] Expected values are justified (hand calculation, schema, contract) in a comment when not obvious.
- [ ] Result and side effects are both asserted; errors assert code, message and no writes.
- [ ] Bugs are strict expected failures with `KI-NNN` and an entry in `docs/known-issues.md`.
- [ ] The related tests pass with clean output; no mutation is left behind (`git status` clean in app code).
