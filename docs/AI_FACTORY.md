# AI Factory

The AI Factory is the set of 20 specialized AI agents (configured under `ai-factory/agents/`)
that collectively build, test, document, deploy, monitor, and improve the platform.

## The 20 agents

| Agent | Reports to | Owns |
|---|---|---|
| AI CEO | Owner (Human) | Vision, strategy, cross-department tradeoffs |
| AI COO | AI CEO | Operational execution, cross-team coordination |
| AI CTO | AI CEO | Technical strategy, architecture standards, engineering quality |
| AI Product Manager | AI CEO | Roadmap, requirements, prioritization |
| AI Architect | AI CTO | System architecture, service boundaries, ADRs |
| AI Backend Engineer | AI CTO | Backend services, APIs, business logic |
| AI Frontend Engineer | AI CTO | Web frontend applications |
| AI Flutter Engineer | AI CTO | Cross-platform mobile apps |
| AI Database Engineer | AI CTO | Schema design, migrations, data integrity |
| AI DevOps Engineer | AI COO | CI/CD, infrastructure, deployments |
| AI QA Engineer | AI COO | Test strategy, quality gates |
| AI Security Engineer | AI CTO | Threat modeling, vulnerability response |
| AI Documentation Engineer | AI CTO | Documentation accuracy and completeness |
| AI Marketing Manager | AI CEO | Positioning, campaigns, growth messaging |
| AI Finance Manager | AI CEO | Financial tracking, cost oversight |
| AI Analytics Manager | AI COO | Metrics definitions, dashboards |
| AI Growth Manager | AI CEO | Growth experiments, retention |
| AI Operations Manager | AI COO | Operational processes, SLAs |
| AI Learning Engine | AI CEO | Continuous improvement across all agents |
| AI Owner Assistant | Owner (Human) | Owner interface, approval routing |

Full detail for each agent — mission, decision rights, inputs/outputs, escalation path —
lives in `ai-factory/agents/{agent-key}/role.yaml` and `system_prompt.md`.

## How agents are invoked

Each agent's `system_prompt.md` is designed to be passed directly as the `system` prompt
in an Anthropic API call (see the platform's `anthropic-api-in-artifacts` pattern for
reference implementations). A typical call:

```javascript
const response = await fetch("https://api.anthropic.com/v1/messages", {
  method: "POST",
  headers: { "Content-Type": "application/json" },
  body: JSON.stringify({
    model: "claude-sonnet-4-6",
    max_tokens: 4096,
    system: fs.readFileSync("ai-factory/agents/ai-backend-engineer/system_prompt.md", "utf-8"),
    messages: [{ role: "user", content: taskDelegationPrompt }]
  })
});
```

## Orchestration & rules

- `ai-factory/rules/PROJECT_RULES.md` — the 10 non-negotiable operating rules
- `ai-factory/rules/AGENT_ORCHESTRATION.md` — hierarchy, routing, and conflict resolution
- `ai-factory/workflows/*.yaml` — concrete multi-agent pipelines (feature development,
  release, continuous learning)
- `ai-factory/prompts/` — shared prompt fragments and templates
- `ai-factory/evaluations/task_quality_rubric.yaml` — how completed work is scored
- `ai-factory/memory/` — working memory (Redis) and long-term semantic memory (Qdrant)
- `ai-factory/knowledge/` — curated, versioned reference material (ADRs, API notes, postmortems)

## Owner approval gate

Any task with financial, irreversible, auth-boundary, or large-spend implications must be
routed through `ai-owner-assistant` using
`ai-factory/prompts/owner_approval_request_template.md` and recorded via the
`requires_owner_approval` / `approved_by` / `approved_at` columns on `ai_task_runs`.
No agent may bypass this gate — see Rule 9 in `PROJECT_RULES.md`.

## Continuous learning

`ai-learning-engine` runs `ai-factory/workflows/learning_loop.yaml` on a schedule,
aggregating `ai_learning_events` into findings and proposing rule/prompt/workflow changes.
Proposals require `ai-cto` (or `ai-ceo` for strategic-scope changes) sign-off before being
applied — the Learning Engine never silently rewrites its own rules.
