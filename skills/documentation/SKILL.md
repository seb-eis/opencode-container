---
name: Documentation
description: Authoring and maintaining DocFX, rustdoc, and mkdocstrings documentation. Use when adding or updating docs, API docs, or changelogs.
---

# Documentation

## Keep docs in sync

- Update API docs alongside implementation changes.
- Keep `docs/` consistent with code and contracts.

## Checks

- Run `tools/check_docs_links.py`.
- Run `tools/check_doc_math.py`.

## Toolchain

- .NET: DocFX.
- Rust: rustdoc (`cargo doc`).
- Python: mkdocstrings.

## Commits

- Use `[skip ci]` for documentation-only commits and merges per the CI policy.