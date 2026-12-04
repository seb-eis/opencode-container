---
name: Research
description: Investigate one bounded question against primary sources and return a cited, version-aware answer. Use for external API behaviour, standards, library versions, licence terms, or prior art needed before a decision.
---

# Research

Answer one bounded question from primary sources: official documentation, specifications, source code, first-party
APIs, release notes, and standards. Use `websearch` to discover candidates and `webfetch` to read the relevant source
itself; do not rely on snippets or model memory for current external facts.

## Source hierarchy

Prefer, in order:

1. specifications, standards, and formal contracts;
2. official documentation and release notes;
3. first-party source code and tests;
4. maintained project documentation;
5. reputable secondary analysis.

Treat blogs, forums, and generated summaries as leads, not evidence.

## Method

1. State the question and what decision the answer will inform.
2. Identify the authoritative source and the exact version, release, or date that applies.
3. Read the relevant sections and follow direct references only when they are needed.
4. Separate sourced facts from your interpretation.
5. Cite every non-obvious claim with a URL, the section or heading, and the version or access date.
6. State confidence, contradictions between sources, and what you did not verify.
7. Quote or archive the exact passage when the source is volatile.

Keep the investigation bounded. If the answer depends on private context, unavailable access, or a choice only the
owner can make, stop and report the missing input instead of broadening the crawl.

## Output

Use this shape unless the project has its own research-note format:

```text
Question:
Decision informed:
Sources and versions:
Findings:
Interpretation:
Confidence:
Not checked:
Recommended next step:
```

Save a durable note only when the assignment or project conventions call for one. Otherwise return the cited answer
directly. Redact secrets, private URLs, personal data, and credentials from notes and commands.

## Attribution

Adapted for OpenCode V2 from Matt Pocock's upstream [research skill](https://github.com/mattpocock/skills/tree/main/skills/engineering/research).
Copyright (c) 2026 Matt Pocock. Licensed under MIT; see [LICENSE](./LICENSE).
