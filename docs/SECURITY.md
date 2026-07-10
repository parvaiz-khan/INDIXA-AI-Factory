# Security Policy

## Reporting a vulnerability
Do not open a public issue for security vulnerabilities. Instead, email the security
contact configured for this repository (see organization security policy) with:
- A description of the vulnerability and its potential impact
- Steps to reproduce
- Any relevant logs or proof-of-concept (redact secrets)

You should receive an acknowledgment within 2 business days. `ai-security-engineer`
triages every report and coordinates remediation with the relevant owning agent/team.

## Supported versions
Only the `main` branch (latest production release) receives security fixes.

## Security practices in this repository
- Secrets are never committed; `.env` is gitignored and `.env.example` contains only
  placeholder values.
- Dependency and container vulnerability scanning runs in CI on every PR
  (`.github/workflows/ci.yml`, Trivy + Dependency Review).
- Database roles follow least privilege (`indixa_readonly` vs `indixa_app`, see
  `database/init/002_roles_and_permissions.sql`).
- All Owner-Approval-Required categories (auth-boundary changes, large spend,
  irreversible deletion, financial logic) are gated per
  `ai-factory/rules/PROJECT_RULES.md` Rule 9.
- Every agent action is logged to `audit_log` for traceability.
- `security/policies/` holds detailed policy documents (access control, data retention,
  incident response) maintained by `ai-security-engineer`.

## Disclosure policy
We ask that you give us reasonable time to address a reported vulnerability before any
public disclosure. Coordinated disclosure timelines will be agreed on a case-by-case basis
depending on severity.
