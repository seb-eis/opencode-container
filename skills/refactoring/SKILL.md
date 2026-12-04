---
name: Refactoring
description: Safe, behaviour-preserving code transformations with characterization tests. Use when renaming, extracting, or restructuring code without changing observable behaviour.
---

# Refactoring

Refactoring changes structure without changing observable behaviour. If behaviour must change, use `tdd` instead.

## Preconditions

- Behaviour is covered by tests at a stable seam; if not, add characterization tests first.
- The change does not alter any public interface unless explicitly approved.
- You can run the relevant checks quickly and revert cleanly if a step fails.

## Practice

1. Make one small, reversible change at a time.
2. Run the relevant tests, type checks, and linters after each step.
3. Keep the diff reviewable; prefer many small commits over one large rewrite.
4. Use IDE-assisted renames and moves where they are reliable.
5. Do not mix refactoring with feature work or bug fixes in the same commit.
6. Update documentation and generated artifacts only through their source of truth.

## What counts as refactoring

- Renaming, extracting, inlining, moving, or reorganising code.
- Improving structure without changing observable behaviour.
- Simplifying control flow or removing duplication.
- Replacing a dependency at a seam while preserving the contract.

## What does not

- Adding features or fixing bugs (use `tdd`).
- Changing public APIs, formats, or error behaviour without approval.
- Reformatting unrelated code or making drive-by changes.
- Changing performance characteristics that callers rely on without measuring.

## If a step fails

- Stop and inspect the smallest failing change; do not continue on top of a red gate.
- Revert the step or fix it before proceeding.
- If no test covers the behaviour, add a characterization test before retrying.
- Record any seam or coverage gap that blocked safe refactoring.

## Output

Report the behaviour preserved, the steps taken, the checks run after each step, and any public API or coverage
risk.
