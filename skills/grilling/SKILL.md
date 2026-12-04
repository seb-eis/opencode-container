---
name: Grilling
description: Turn an ambiguous request into settled decisions through frontier rounds with recommended answers. Use before design or implementation when scope, behaviour, contracts, or priorities are unclear.
---

# Grilling

Discovery is not design or implementation. Its output is a set of settled decisions, testable acceptance evidence,
and an explicit list of remaining uncertainty.

## When to use it

Run a discovery round when more than one reasonable interpretation exists, a public contract or user-visible
behaviour is affected, plausible designs compete, non-goals are missing, or progress would require guessing a
priority. Skip it for small, unambiguous work and record why if the project keeps planning records.

## Work the frontier

A question belongs to the current frontier when every decision it depends on is already settled.

For each round:

1. Ask the whole current frontier together.
2. Give each question options, consequences, and a recommended answer.
3. Word the recommendation so a simple acceptance confirms it.
4. Wait for the answers before computing the next frontier.
5. Ask only for decisions or facts the owner uniquely holds; find repository facts yourself.

Prefer OpenCode's `question` tool. Put the recommended option first and mark it "(Recommended)". Allow a typed
answer. Use numbered text only when the tool is unavailable or the question needs a long free-form explanation.

Keep small projects lightweight: roughly five to eight independent questions in a first round is often enough. Run
another round only when the answers genuinely unblock new decisions. Stop when the frontier is empty or the
remaining uncertainty is recorded as an open decision with an owner.

## Output

Record durable results, not a transcript:

- goal, scope, and non-goals;
- observable acceptance criteria and the evidence that will prove them;
- resolved domain terms, using `domain-modeling`;
- irreversible or surprising decisions, using the project's ADR convention when one exists;
- unresolved questions, assumptions, and owners.

Use the project's existing request, planning, or decision records when assigned. Otherwise return the settled
decisions directly. Do not write the design, implement the change, or approve the result as part of the interview.

## Attribution

Adapted for OpenCode V2 from Matt Pocock's upstream [grilling skill](https://github.com/mattpocock/skills/tree/main/skills/productivity/grilling).
Copyright (c) 2026 Matt Pocock. Licensed under MIT; see [LICENSE](./LICENSE).
