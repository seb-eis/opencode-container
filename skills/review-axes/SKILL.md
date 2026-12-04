---
name: Review Axes
description: Review a change on separate Standards and Spec axes, label findings without merging them, and return an evidence-backed verdict. Use for diffs, design reviews, completion audits, or cross-cutting checks.
---

# Review Axes

Pin the exact scope before reviewing: base and head commit for Git changes, or specific artifact versions otherwise.
Confirm that the scope is non-empty. Verify the caller's brief against the pinned artifacts rather than relying on a
summary; read the local instructions and only the standards the change touches.

## Scope and proportionality

Review the pinned diff and the artifacts it changes, not the whole repository. A pre-existing defect is in scope
only when the change depends on it or makes it worse. Match the depth to the change: a gate, checker, hook,
permission rule set, or security control gets adversarial cases, a patched copy to prove a new test fails without its
guard, and at most one live probe where static evidence cannot settle a permission question; a prose or instruction
change to an agent definition is a standard review, and only a change to its permission rules is deep. Ordinary code
and docs get the diff, the changed tests, the changed statements, and one gate run. A Minor or Note needs a location
and the rule, not a scratch reproduction. Stop when no Blocker or Major remains; finish the findings already open,
but do not open a new line of investigation for a Note.

Use one review context and two passes.

## Pass 1: Spec

Check whether the change implements the requested behaviour and satisfies:

- the agreed goal, scope, and non-goals;
- observable acceptance criteria;
- public contracts, formats, and compatibility promises;
- security, failure, and operational requirements that are part of the spec.

For a design review, also answer the design questions from `codebase-design`: module and hidden behaviour, caller
needs, seam placement, dependency categories, interface-level test, deletion test, and whether the abstraction is
real rather than speculative. Do not spend a design round on prose polish or bookkeeping unless the project makes
them acceptance criteria.

## Pass 2: Standards

Check the change against the repository's documented conventions and quality rules:

- code structure, naming, and local style;
- tests at meaningful seams with independent expected values;
- error handling, security, and secret handling;
- documentation and generated-artifact freshness;
- build, lint, type, and test results required by the project.

For security-sensitive changes, run `security-review` as a focused pass and keep its findings on the appropriate
axis.

Where no standard is documented, use established engineering judgment and label it as such. Do not invent a
repository policy.

## Findings and verdict

Label every finding **Spec** or **Standards**. Do not merge the two axes into one ranked list. Within each axis, order
findings by severity and include the location, evidence, impact, and recommended direction. Keep one overall verdict
that reflects the worst unresolved outcome across both axes.

If the spec or acceptance criteria are missing, report that as a Spec finding and continue with the available
evidence. Do not invent a spec. Do not fix findings, change request scope, approve a gate, merge, tag, or push.

For a cross-cutting review, use the project's repository-wide checklist when one exists and apply the two axes only
where they fit. Run validation commands when your permissions allow them; otherwise ask the caller to run them and
inspect the supplied outputs. Return the reviewed scope, exact checks and results, findings by axis, verdict, and
review limits.

## Attribution

Adapted for OpenCode V2 from Matt Pocock's upstream [code-review skill](https://github.com/mattpocock/skills/tree/main/skills/engineering/code-review).
Copyright (c) 2026 Matt Pocock. Licensed under MIT; see [LICENSE](./LICENSE).
