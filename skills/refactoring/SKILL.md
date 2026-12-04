---
name: Refactoring
description: Safe, behaviour-preserving code transformations with characterization tests. Use when renaming, extracting, or restructuring code without changing observable behaviour.
---

# Refactoring

## Preconditions

- Behaviour is covered by tests at a stable seam.
- The change does not alter any public interface unless explicitly approved.

## Practice

1. Make one small change at a time.
2. Run the relevant checks after each step.
3. Keep the diff reviewable; prefer many small commits.
4. Do not mix refactoring with feature work or bug fixes in the same commit.

## What counts as refactoring

- Renaming, extracting, inlining, moving code.
- Improving structure without changing observable behaviour.
- Simplifying control flow.

## What does not

- Adding features or fixing bugs (use TDD).
- Changing public APIs without approval.
- Reformatting unrelated code.