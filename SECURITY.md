# Security Policy

## Reporting a vulnerability

Please report security issues privately through GitHub Security Advisories rather than a public issue. Do not include live credentials, database contents, PII, private schemas, or customer identifiers.

## Deployment guidance

- Use a dedicated read-only database identity with least privilege.
- Load secrets at runtime from environment variables or a secret manager.
- Review generated SQL and HTML before sharing them.
- Treat generated eval artifacts as potentially sensitive business data.
- Keep `.env`, raw data, schemas, annotations, and generated evidence out of Git.
