---
name: Domain Modeling
description: Sharpen project terminology, maintain a glossary when one exists, and decide when a choice deserves an ADR. Use for overloaded names, domain language, or durable architectural decisions.
---

# Domain Modeling

Use the project's established vocabulary and decision-record conventions. If the project has a glossary or ADR
directory, read it before proposing changes; do not create a parallel vocabulary or record system.

## Keep language honest

- challenge terms that conflict with existing definitions;
- propose one canonical term for a vague or overloaded concept;
- test the definition against a concrete edge-case scenario;
- check code, tests, and documentation for contradictory usage;
- ask the owner to choose only when two terms are genuinely plausible and the decision is theirs.

A glossary entry should say what a project-specific term means in one or two sentences. Keep rejected synonyms under
an "Avoid" note. Do not turn the glossary into a specification or implementation notebook, and do not add general
programming terms that every project shares. Update a resolved term when it is resolved, if glossary maintenance is
part of the assignment.

## When to write an ADR

Offer an ADR only when all three conditions hold:

1. the decision is hard to reverse;
2. a future reader will find the choice surprising without context;
3. there were real alternatives and a meaningful trade-off.

Otherwise use the project's ordinary design note or a code comment. A short ADR can record context, decision, and
rationale; use the fuller project template only when compatibility, security, migration, or alternatives need it.
Accepted ADRs are immutable: supersede one with a new linked record rather than rewriting history.

## Output

Return the canonical term and edge-case check, the glossary or ADR changes made, and any terminology decision that
still needs owner input.
