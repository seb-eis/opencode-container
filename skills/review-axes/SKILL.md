---
name: Review Axes
description: Review a change on separate Standards and Spec axes, label findings without merging them, and return an evidence-backed verdict. Use for diffs, design reviews, completion audits, or cross-cutting checks.
---

# Review Axes

Pin the exact scope before reviewing: base and head commit for Git changes, or specific artifact versions otherwise.
Confirm that the scope is non-empty. Read the local instructions, request, acceptance criteria, contracts, and relevant
standards yourself rather than relying on a summary.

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
