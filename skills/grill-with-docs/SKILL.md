---
name: grill-with-docs
description: Relentless interview that sharpens a plan or design while producing ADRs and glossary entries. Use when a plan needs stress-testing and durable decisions should be recorded.
metadata:
  opencode/autoinvoke: false
---

# Grill with Docs

Call the `skill` tool for `grilling`, then for `domain-modeling`, and combine them into one interview flow:

1. Run `grilling` frontier rounds until the decisions are settled.
2. For each durable decision, record an ADR; for each canonical term, record a glossary entry using
   `domain-modeling`.
3. Keep the records in the project's existing design, ADR, or glossary locations.
4. Return the settled decisions, the records created, and any open question with an owner.

Do not write design or implementation during the interview, and do not create a parallel record system.
