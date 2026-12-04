---
name: Security Review
description: Threat modeling, secret scanning, dependency audit, and unsafe-code review. Use before merging security-sensitive changes or when auditing the codebase.
---

# Security Review

## Checks

- Run `tools/check-no-secrets.py`.
- Run `cargo deny --manifest-path src/rust/Cargo.toml check`.
- Run `tools/check-license-headers.py`.
- Review unsafe Rust, P/Invoke boundaries, and FFI.

## Review areas

- Secrets in code, config, or tests.
- Injection risks (SQL, command, path traversal).
- Authentication and authorisation boundaries.
- Dependency vulnerabilities and licence compliance.
- Data handling and redaction in logs and artifacts.

## Findings

- Treat any finding as blocking until resolved or explicitly accepted by the owner.
- Record findings and resolutions in the audit or review record.