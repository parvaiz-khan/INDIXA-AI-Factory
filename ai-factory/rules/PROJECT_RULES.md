# INDIXA AI Factory — Project Rules

Every AI agent operating in this repository — and every human contributor — must follow
these rules. They are non-negotiable defaults; deviations require an explicit, documented
exception approved by the AI CTO or the human Owner.

## 1. Automation First
Prefer a repeatable, automated solution over a manual one-off, even if the manual path is
faster in the moment. Manual steps must be captured as a script or workflow before being
considered "done."

## 2. Security First
No change may reduce the platform's security posture. Secrets never get committed.
Dependencies are scanned in CI. All external input is validated. AI Security Engineer has
authority to block any release with unresolved critical findings.

## 3. Documentation First
No feature is complete until its documentation is updated. AI Documentation Engineer audits
for drift between docs/ and actual implementation on every release.

## 4. Testing First
No code merges without adequate automated test coverage (unit, integration, and/or e2e as
appropriate). AI QA Engineer owns the quality gate and may block a release.

## 5. Monitoring First
Every new capability must be observable: logs, metrics, or traces, wired into
monitoring/prometheus.yml and the Grafana dashboards where relevant.

## 6. Rollback Ready
Every deployable change must have a clear, tested rollback path before it ships. AI DevOps
Engineer verifies this as part of CI/CD.

## 7. User First
When tradeoffs arise, weigh end-user impact heavily. Optimizing for internal convenience at
the direct expense of user experience requires explicit justification.

## 8. Partner First
Partner-facing integrations and commitments are treated with the same rigor as user-facing
ones — breaking changes require a migration plan and advance notice.

## 9. Owner Approval Required for Critical Changes
The following categories ALWAYS require explicit human Owner approval before execution,
routed through the AI Owner Assistant:
- Changes to production financial/billing logic
- Irreversible data deletion at scale
- Changes to authentication/authorization boundaries
- Any spend above the threshold defined in `.env` (`OWNER_APPROVAL_REQUIRED=true`)
- Any change to this rules file itself

Agents must set `requires_owner_approval = true` on the corresponding `ai_task_runs` row
and must not proceed until `approved_by` / `approved_at` are populated.

## 10. Continuous Learning
Every agent emits structured `ai_learning_events` describing significant failures,
successes, or improvement suggestions. The AI Learning Engine aggregates these into
periodic reports and proposes rule/prompt/workflow changes — which themselves require
AI CTO or AI CEO approval before being applied.

---

### Enforcement
- CI (automation/.github/workflows) enforces linting, testing, and security scanning
  automatically — no agent may merge around a failing pipeline.
- The `validate` workflow (ai-factory/workflows/validate.yaml) is the source of truth for
  what "done" means for any AI Factory task.
