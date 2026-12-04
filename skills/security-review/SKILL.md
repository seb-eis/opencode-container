---
name: Security Review
description: Threat modeling, secret scanning, dependency audit, and unsafe-code review. Use before merging security-sensitive changes or when auditing the codebase.
---

# Security Review

## Model the threat first

- Identify assets, actors, trust boundaries, entry points, and the data each path handles.
- List abuse cases or apply a lightweight framework such as STRIDE; include insider, supply-chain, and
  misconfiguration paths where relevant.
- State assumptions about deployment, authentication, network exposure, and tenancy.

## Checks

- Run the project's secret-scanning, dependency-audit, and licence-header checks when they exist.
- Examples: `gitleaks`, `trufflehog`, `osv-scanner`, `cargo deny`, `dotnet list package --vulnerable`, `pip-audit`,
  `npm audit`, `trivy`.
- Review unsafe code, FFI, and platform boundaries.
- Review CI/CD permissions, build scripts, and container images as part of the supply chain.

## Review areas

- Authentication, authorisation, session handling, and least privilege.
- Input validation and output encoding; injection (SQL, command, template, path traversal), deserialization, SSRF.
- Cryptography: correct primitives, key management, randomness, and constant-time comparisons where required.
- Secrets in code, config, tests, logs, artifacts, and error messages.
- Dependency vulnerabilities, licence compliance, and unpinned or untrusted sources.
- File and path handling, temporary files, archive extraction, and permissions.
- Logging, redaction, error handling, and data retention.
- Secure defaults and fail-closed behaviour.

## Findings

- Record location, evidence, impact, reproduction, recommended fix, and verification for each finding.
- Assign severity using the project's scale; if none exists, use critical/high/medium/low and say so.
- Treat any finding as blocking until it is resolved, accepted by the owner, or explicitly downgraded under the
  project's policy.
- Redact secrets and private data from findings, commands, and logs.
- Record findings and resolutions in the project's audit or review record when one exists; otherwise return them
  directly.
- Use `review-axes` for a full standards-and-spec verdict when the security review is part of a change review.
