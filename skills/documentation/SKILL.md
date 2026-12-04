---
name: Documentation
description: Authoring and maintaining project documentation. Use when adding or updating docs, API docs, or changelogs.
---

# Documentation

## Keep docs in sync

- Update API docs alongside implementation changes.
- Keep documentation consistent with code and contracts.

## Checks

- Run the project's documentation link and convention checks if they exist.
- Validate any math, diagram, or generated content with the project's tooling.

## Toolchain

Common toolchains by language:

- .NET: DocFX.
- Rust: rustdoc (`cargo doc`).
- Python: mkdocstrings / Sphinx.
- General: Markdown, AsciiDoc.

## Commits

- Use the project's documentation-only commit convention when one exists.