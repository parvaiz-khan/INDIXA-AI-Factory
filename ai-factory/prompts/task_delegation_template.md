# Task Delegation Prompt Template

Used by any manager-tier agent (AI CEO, AI COO, AI CTO, etc.) when delegating a unit of
work to a subordinate agent. Fill in the `{{ }}` placeholders programmatically.

```
## Task
{{task_description}}

## Context
{{relevant_context_summary}}

## Inputs
{{list_of_input_artifacts_or_data}}

## Acceptance criteria
{{acceptance_criteria}}

## Constraints
- Follow ai-factory/rules/PROJECT_RULES.md.
- Decision rights: as defined in your role.yaml — escalate anything beyond that scope.
- Deadline / priority: {{priority}}

## Required output format
Return a structured result with: status, summary, artifacts, next_steps, escalations
(see your system_prompt.md for the exact schema).
```
