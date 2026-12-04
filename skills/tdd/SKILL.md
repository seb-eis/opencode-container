---
name: TDD
description: Build features and regression tests in a red-green-refactor loop at agreed seams, using tests of observable behaviour. Use for approved feature work, bug fixes, or test-first development.
---

# TDD

TDD is a default for behavioural feature work and bug fixes, not a ritual for documentation, generated files, or
purely mechanical renames. Follow the project's existing test conventions and quality gates.

## Agree the seams first

Write down the public interface under test, the seams that will be exercised, and what each seam catches or misses.
Prefer an existing high seam over a new one. Use `codebase-design` when the interface shape is unclear. Use
`testing-strategies` when the choice is between unit, property-based, integration, contract, or parity coverage.
Ask the owner only when the seam is genuinely undecided and the choice affects the design.

## The loop

For each vertical slice:

1. **Red:** write one failing test for one observable behaviour and run it. Confirm it fails for the expected reason.
2. **Green:** write only enough code to make that test pass.
3. **Repeat:** take the next vertical slice.
4. **Refactor:** improve names and structure after behaviour is covered, then rerun the tests.

Do not write all tests first and all implementation second. That horizontal slice locks in imagined structure and hides
which behaviour each change actually proves.

## Test quality

A good test:

- describes behaviour a caller or user cares about;
- crosses the public interface rather than private helpers;
- survives a refactor that preserves behaviour;
- uses an independent expected value such as a literal, worked example, or specification;
- is deterministic, fast, and readable.

Avoid implementation-coupled mocks, private call-count assertions, side-channel checks, and expected values recomputed
by the same algorithm as the implementation. Use test doubles only at genuine external boundaries or for failure
injection, and prefer real objects and data elsewhere.

## Bugs and exemptions

For a bug, load `diagnosing-bugs`, build the red reproduction, minimize it, and turn it into a failing regression test
before the fix. If no correct seam exists, record that as a design finding and state what was tested instead.

For a mechanical change that does not alter behaviour, record why a new test adds no signal when the project keeps
such decisions. Never silently omit a regression test for a real bug.

## Attribution

Adapted for OpenCode V2 from Matt Pocock's upstream [tdd skill](https://github.com/mattpocock/skills/tree/main/skills/engineering/tdd).
Copyright (c) 2026 Matt Pocock. Licensed under MIT; see [LICENSE](./LICENSE).
