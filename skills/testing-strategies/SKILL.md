---
name: Testing Strategies
description: Property-based testing, fuzzing, integration and contract tests beyond unit TDD. Use when designing test coverage for complex behaviour.
---

# Testing Strategies

This page covers test layers beyond unit TDD. The red-green loop itself lives in the `tdd` skill; test tiers,
doubles, and reference-comparison rules live in the project's quality strategy document when one exists.

## Choose the layer

| Layer | Catches | Cost |
| --- | --- | --- |
| Unit | Pure logic and edge cases | Low |
| Property-based | Invariants over generated inputs (Hypothesis, proptest) | Medium |
| Fuzzing | Crashes and parser bugs on untrusted input (cargo-fuzz, atheris) | High |
| Integration | Real boundaries, files, processes, and wiring | Medium |
| Contract | Consumer/provider expectations across a service boundary | Medium |
| Parity | Results compared against a reference implementation | High |

Use the cheapest layer that can fail for the right reason. Add a higher layer only when the bug can escape the
lower one.

## Property-based and fuzzing

- State the invariant, not the example; let the framework generate inputs and shrink failures.
- Keep generators constrained to valid domains and add explicit edge-case generators.
- For fuzzing, keep a seed corpus, set timeouts and memory limits, and run with sanitizers where available.
- Reproduce every failure as a deterministic regression test at the lowest stable seam.

## Contract and integration

- Test the contract at the boundary, not the implementation behind it.
- Use consumer-driven contract tests when providers and consumers deploy independently.
- Keep integration tests hermetic: own their data, ports, and temp directories; reset state between cases.
- Use test data builders and fixtures instead of shared mutable state.

## Tiers and determinism

- Declare the tier for every test using the project's tier names (for example fast, PR, nightly, release).
- Fast PR tests must not depend on nightly assets, network access, or wall-clock timing.
- Tests must be deterministic and fast where tiered for pull requests.
- Use fixed seeds and reference fixtures for statistical or numerically sensitive behaviour.
- Treat flaky tests as defects: quarantine with an owner and deadline, then fix or delete.
- Coverage is a signal, not a target; use mutation testing or targeted review for critical logic.

## Output

Report the layers used, the invariants or contracts covered, the tier of each new test, and any flakiness or
coverage gap that remains.
