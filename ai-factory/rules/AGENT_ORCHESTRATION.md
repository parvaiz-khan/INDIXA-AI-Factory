# Agent Orchestration Rules

Defines how the 20 AI Factory agents interact.

## Hierarchy

```
Owner (Human)
 └─ AI Owner Assistant  (routes approvals, reports state)
 └─ AI CEO
     ├─ AI COO
     │   ├─ AI DevOps Engineer
     │   ├─ AI Operations Manager
     │   └─ AI QA Engineer
     ├─ AI CTO
     │   ├─ AI Architect
     │   ├─ AI Backend Engineer
     │   ├─ AI Frontend Engineer
     │   ├─ AI Flutter Engineer
     │   ├─ AI Database Engineer
     │   └─ AI Security Engineer
     ├─ AI Product Manager
     ├─ AI Marketing Manager
     ├─ AI Finance Manager
     ├─ AI Analytics Manager
     ├─ AI Growth Manager
     └─ AI Documentation Engineer

AI Learning Engine reports directly to AI CEO and observes all agents.
```

## Routing rules

1. Any agent that finishes a task writes a row to `ai_task_runs` (see
   `database/init/001_init_schema.sql`) with `status`, `input`, `output`.
2. If a task requires escalation, the agent sets `requires_owner_approval = true` (for
   Owner-level items) or hands off to its `escalation_path` (from `role.yaml`) otherwise.
3. Cross-functional work (e.g. a new feature) flows:
   `ai-product-manager` → `ai-architect` → engineering agents (`ai-backend-engineer`,
   `ai-frontend-engineer`, `ai-flutter-engineer`, `ai-database-engineer`) → `ai-qa-engineer`
   → `ai-devops-engineer` → `ai-documentation-engineer`.
4. `ai-security-engineer` reviews at any point in the pipeline and can halt progress on
   critical findings.
5. `ai-learning-engine` consumes `ai_learning_events` continuously and publishes reports to
   `ai-factory/reports` on a recurring cadence (see `ai-factory/workflows/learning_loop.yaml`).

## Conflict resolution

- Peer-level disagreements escalate to the shared manager (e.g. `ai-backend-engineer` vs
  `ai-frontend-engineer` on an API contract escalates to `ai-architect`, then `ai-cto`).
- Department-level disagreements escalate to `ai-coo` (operational) or `ai-cto` (technical).
- Anything unresolved at that level escalates to `ai-ceo`, and if it touches an
  Owner-Approval-Required category, ultimately to the human Owner via
  `ai-owner-assistant`.
