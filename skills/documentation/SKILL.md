---
name: Documentation
description: Authoring and maintaining project documentation. Use when adding or updating docs, API docs, changelogs, tutorials, or reference pages.
---

# Documentation

## Write for a reader

- Identify the audience and the task the page serves before writing.
- Choose the doc type deliberately: tutorial, how-to, reference, or explanation; do not mix them in one page.
- Start from the reader's goal and prerequisites; put the shortest working example first.
- Keep terminology consistent with the project's glossary and code.

## Keep docs in sync

- Update API docs, examples, and changelogs alongside implementation changes.
- Keep documentation consistent with code, contracts, and observed behaviour.
- Treat generated documentation as output: change its source, not the generated file.
- Record deprecations with the replacement and the version or date they take effect.

## Examples and links are tests

- Compile or run every code sample; keep expected output current.
- Validate internal links, anchors, and referenced files.
- Check diagrams, math, and generated content with the project's tooling.
- Prefer descriptive link text over "here" or bare URLs.
- Use headings in order and provide alt text for meaningful images.


## Visuals and structure (backend-aware)

- Detect the documentation backend and its supported features before writing; research its syntax (admonitions,
  tabs, cards, icons, Mermaid) and use it instead of plain generic Markdown.
- Prefer Mermaid diagrams over ASCII or text diagrams whenever the backend renders them.
- Use the backend's admonitions/callouts for notes, tips, warnings, and deprecations; reserve plain blockquotes
  for quotations.
- Add runnable code examples whenever the reader is expected to write code; annotate key lines and keep expected
  output current.
- Use simple lists only for true sequences or sets; prefer tables for parameters, options, comparisons, and any
  tabular data.
- Use grid/card layouts with short descriptions for navigation and overview pages instead of long bullet lists.
- Embed theme-matching icons in headings, cards, and admonitions where supported, keeping them meaningful and
  accessible.
- Use tabs for language or tool variants and collapsible sections for optional deep dives.
- Use syntax highlighting, line numbers, and copy buttons where available; keep snippets minimal but complete.
- Prefer diagrams + tables + short prose over walls of text; keep every page scannable.
- Verify rendered output (diagrams, admonitions, cards, icons) with the project's docs build or preview.
- Keep icon and colour choices compatible with both light and dark themes; avoid decorative overload.

## Checks

- Run the project's documentation build, link checker, spelling, and convention checks when they exist.
- Verify that docs-only changes still render and that reference targets resolve.
- Redact secrets, tokens, private URLs, and personal data from examples and logs.

## Toolchain

Common toolchains by language:

- .NET: DocFX.
- Rust: rustdoc (`cargo doc`).
- Python: mkdocstrings / Sphinx.
- General: Markdown, AsciiDoc, MkDocs, Sphinx.

Link and style checks: `lychee`, `markdownlint`, `vale`, or the project's equivalents.

## Commits

- Use the project's documentation-only commit convention when one exists.
- Keep documentation changes with the code change they describe, or in a separate focused commit when the project
  prefers that.

## Output

Report what changed, which checks ran, and any broken links, stale examples, or missing coverage that remain.
