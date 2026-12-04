---
name: Domain Modeling
description: Sharpen project terminology, maintain a glossary when one exists, and decide when a choice deserves an ADR. Use for overloaded names, domain language, or durable architectural decisions.
---

# Domain Modeling

Use the project's established vocabulary and decision-record conventions. If the project has a glossary or ADR
directory, read it before proposing changes; do not create a parallel vocabulary or record system. "Owner" means
the human requester or designated maintainer.

## Keep language honest

- challenge terms that conflict with existing definitions;
- propose one canonical term for a vague or overloaded concept;
- test the definition against a concrete edge-case scenario;
- check code, tests, and documentation for contradictory usage;
- ask the owner to choose only when two terms are genuinely plausible and the decision is theirs.

## Glossary entries

Use the project's glossary file and format when one exists; otherwise use a short entry:

```text
Term:
Definition: one or two sentences, in the project's language.
Avoid: rejected synonyms, if useful.
```

Keep entries specific to the project. Do not add general programming terms or turn the glossary into a
specification or implementation notebook. Update a resolved term when it is resolved, if glossary maintenance is
part of the assignment.

## When to write an ADR

Offer an ADR only when all three conditions hold:

1. the decision is hard to reverse;
2. a future reader will find the choice surprising without context;
3. there were real alternatives and a meaningful trade-off.

Otherwise use the project's ordinary design note or a code comment. A short ADR can record:

```text
Context:
Decision:
Consequences:
Alternatives considered:
```

Use the fuller project template when compatibility, security, migration, or alternatives need it. Accepted ADRs are
immutable: supersede one with a new linked record rather than rewriting history. If the project keeps a decision
log, add the new record there and link it from the affected design or code.

## Output

Return the canonical term and edge-case check, the glossary or ADR changes made, and any terminology decision that
still needs owner input.

## Attribution

Adapted for OpenCode V2 from Matt Pocock's upstream [domain-modeling skill](https://github.com/mattpocock/skills/tree/main/skills/engineering/domain-modeling).
Copyright (c) 2026 Matt Pocock. Licensed under MIT; see [LICENSE](./LICENSE).
