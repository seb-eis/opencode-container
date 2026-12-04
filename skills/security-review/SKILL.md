---
name: Security Review
description: Threat modeling, secret scanning, dependency audit, and unsafe-code review. Use before merging security-sensitive changes or when auditing the codebase.
---

# Security Review

## Checks

- Run the project's secret-scanning and license-header checks if they exist.
- Run the project's dependency audit (for example `cargo deny`, `dotnet list package --vulnerable`, `pip-audit`).
- Review unsafe code, FFI, and platform boundaries.

## Review areas

- Secrets in code, config, or tests.
- Injection risks (SQL, command, path traversal).
- Authentication and authorisation boundaries.
- Dependency vulnerabilities and licence compliance.
- Data handling and redaction in logs and artifacts.

## Findings

- Treat any finding as blocking until resolved or explicitly accepted by the owner.
- Record findings and resolutions in the project's audit or review record.