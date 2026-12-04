---
name: Prototype
description: Build throwaway code to answer one design question, record the resulting decision, and discard or park the prototype. Use when a state model, interaction, or interface needs a runnable answer before design is frozen.
---

# Prototype

Name the single question first and define what observation would answer it. Choose the cheapest shape that can
produce that observation: a logic or state harness, a small script, or a few interaction variants. Ask the owner only
when the question or shape is genuinely ambiguous; otherwise state the assumption and proceed.

## Keep it throwaway

- do not add tests, abstractions, persistence, or polish unless they are the question;
- expose the state or result after every action that matters;
- use a project-approved scratch location or a clearly named throwaway branch, never the integration branch;
- keep secrets and private data out of the prototype;
- do not let prototype code silently become the implementation.

## Close the loop

Record:

```text
Question:
Assumptions:
What was built:
Observed answer:
Decision:
Prototype location:
Disposition: deleted or parked
Remaining uncertainty:
```

Use the project's existing design or ADR record when assigned; otherwise return this result directly. Then delete the
prototype or park its branch. Rewrite the validated decision through the normal design, test, and review process.

If the prototype cannot answer the question cheaply, stop and choose a different investigation method rather than
expanding it into production code.
