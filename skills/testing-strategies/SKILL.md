---
name: Testing Strategies
description: Property-based testing, fuzzing, integration and contract tests beyond unit TDD. Use when designing test coverage for complex or scientific behaviour.
---

# Testing Strategies

This page covers test layers beyond unit TDD. The red-green loop itself lives in
the `tdd` skill; test tiers, doubles, and parity rules live in the project's
quality strategy document.

## Choose the layer

- **Unit** — pure logic, fast, deterministic.
- **Property-based** — invariants over generated inputs (Hypothesis, proptest).
- **Fuzzing** — parsers and untrusted input (cargo-fuzz, atheris).
- **Integration** — real boundaries, files, and processes.
- **Parity** — scientific results against reference implementations.

## Tiers

Declare the tier for every test: `PR-fast`, `PR-medium`, `nightly`, or `release`. PR-fast tests must not depend on
nightly assets.

## Determinism

- Tests must be deterministic and fast where tiered as PR-fast.
- Use fixed seeds and reference fixtures for statistical or scientific behaviour.