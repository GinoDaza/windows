---
name: test-audit
description: Use when asked to audit, review or judge the quality of tests (a file, a folder or the whole suite), before trusting a suite for a refactor, or when a test change needs review. Read-only by default; it reports and proposes fixes, it does not write tests.
---

# Test audit

A passing test proves nothing until you know it can fail for the right reason. The audit answers one question per
test: **if the behavior it names broke, would this test fail?**

Adapted from obra/superpowers (MIT: testing anti-patterns, TDD), community test-review skills and the audit gate model
(coverage, mutation, escape scan).

## Iron rules

1. Never weaken a test to make it pass. An expected value changes only with a written reason: a domain rule, the
   schema, the contract, or a confirmed bug (then `KI-NNN` + strict expected failure).
2. Evidence over opinion. A finding says how it was checked (read, run, mutated) and what happened.
3. Read-only: the audit edits no test and no app code. Mutations are temporary and reverted; `git status` of the app
   code is clean before and after.

## Phases

### 1. Map (cheap)

List test files and tests per module, run the suite once and record passed / expected failures / skipped. Map which
modules have tests and which don't. Ask before adding a dependency (a coverage tool).

### 2. Per-test review

Record only failures, with `file:line`.

| # | Check | Typical defect |
|---|---|---|
| T1 | Asserts the observable outcome | only "no exception", or only "some error" |
| T2 | Assertions are exact | `contains`, truthiness, `length > 0` where the value is known |
| T3 | Expected values come from the rule | numbers copied from the output |
| T4 | Cannot pass vacuously | a mock of a function no longer on the path; a loop over an empty list; an `if` in the test; a fixture that never creates the case |
| T5 | Writes checked on both sides | response checked but not the rows (or the reverse); denials don't prove nothing was written |
| T6 | Errors assert the exact code/message and no side effects | a generic error check passes for the wrong error |
| T7 | Mocks only at the edges | mocking our own code; asserting mock calls instead of behavior; test-only methods in production code |
| T8 | Isolation | depends on order, ids, today's date, or data left by another test |
| T9 | Harness fit | data that violates real constraints; reference data assumed but not loaded |
| T10 | Bug bookkeeping | a confirmed bug not marked; a `QUIRK` that is really a bug; a bug asserted as correct |
| T11 | One behavior, clear name | the name says one thing, the body checks another |
| T12 | UI tests query like a user | CSS selectors or DOM structure instead of role/label |

### 3. Suite-level gates

- **Mutation sample** (the real test of the tests): in each critical module (calculations, authorization, writes, jobs)
  introduce 3–6 one-line bugs a user would notice (wrong constant, dropped filter, inverted condition, ignored
  argument). Run the suite. Each survivor is a missing test, or an equivalent mutant with the reason.
- **Order and repetition:** run twice, and in random or reverse order if possible; any difference is an isolation
  finding.
- **Escape scan** of the diff under review: deleted or skipped tests, loosened assertions, expected failures without a
  `KI-NNN`, changed expected values without a reason, added retries.

### 4. Report

Per finding: id, severity, `file:line`, check, evidence, proposed fix.

- **P0:** the test can pass while the behavior is broken.
- **P1:** weak or brittle (inexact assertion, missing side-effect check, missing important case, isolation risk).
- **P2:** clarity.

End with totals by severity, the mutation score (killed / non-equivalent), untested modules, and the fix plan ordered by
severity. App bugs found go to `docs/known-issues.md` with a test, through [test-writing](../test-writing/SKILL.md).
