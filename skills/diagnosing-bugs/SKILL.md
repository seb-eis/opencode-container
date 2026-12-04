---
name: Diagnosing Bugs
description: Diagnose a hard bug or performance regression by building a red-capable feedback loop before forming a theory, then minimizing, testing falsifiable hypotheses, and adding a regression test.
---

# Diagnosing Bugs

The first job is a signal that goes red on the user's exact symptom and green when it is fixed. Do not begin by reading
code to form a theory. Read the local glossary, contracts, and relevant decisions only as needed to understand the
symptom, and redact secrets from every command, log, trace, and artifact.

## Build a red-capable loop

Choose the cheapest reliable reproduction, roughly in this order:

1. a failing test at a seam that reaches the bug;
2. an HTTP or CLI script against a running development environment;
3. a browser script for a UI symptom;
4. replay of a redacted request, payload, trace, or event log;
5. a throwaway harness for the bug path;
6. a property, fuzz, bisection, or differential loop for intermittent or comparative failures.

Tighten the loop until it is fast, sharp, and deterministic: narrow setup, assert the exact wrong output or error,
control time and randomness, and isolate filesystem or network state. For intermittent bugs, raise the reproduction
rate until it is debuggable rather than waiting for a perfect repro.

If no loop can be built, stop. Report what you tried and ask for a redacted artifact, access to the reproducing
environment, or permission for temporary instrumentation. Do not proceed to hypotheses without a signal.

## Reproduce and minimize

Confirm that the loop produces the user's symptom rather than a nearby failure. Capture the exact error, wrong
output, or timing. Remove one element at a time, rerunning after every cut, until only load-bearing elements remain.

## Rank hypotheses

Before testing any theory, write three to five falsifiable hypotheses in this form:

> If `<cause>` is true, then `<change>` will make the bug disappear or get worse.

Rank them by explanatory power and cost to test. Show the ranking to the owner when their domain knowledge could
help, but do not block if they are away. Discard or sharpen any hypothesis without a prediction.

## Probe one variable at a time

Prefer a debugger or focused boundary observation over broad logging. Tag temporary output with a unique prefix so
cleanup is one search. For a performance regression, establish a baseline measurement first, then profile or bisect
instead of starting with logs; use `performance` for the measurement protocol.

## Fix and lock it down

- turn the minimized reproduction into a failing regression test at a correct seam;
- watch it fail, apply the fix, and watch it pass;
- rerun the original, unminimized reproduction;
- if no correct seam exists, record the architectural gap and explain the alternative evidence;
- remove all instrumentation and delete or clearly park throwaway probes outside the shared working branch;
- state the confirmed hypothesis in the project record or final report.

Do not close a bug without a regression test or a recorded reason one cannot be written.

## Attribution

Adapted for OpenCode V2 from Matt Pocock's upstream [diagnosing-bugs skill](https://github.com/mattpocock/skills/tree/main/skills/engineering/diagnosing-bugs).
Copyright (c) 2026 Matt Pocock. Licensed under MIT; see [LICENSE](./LICENSE).
