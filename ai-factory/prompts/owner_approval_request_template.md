# Owner Approval Request Template

Used by AI Owner Assistant when routing a `requires_owner_approval` task to the human
Owner. Keep it short and decision-oriented — the Owner should be able to approve/reject
in under a minute of reading.

```
## Approval needed: {{short_title}}

**Requested by:** {{originating_agent}}
**Category:** {{ one of: financial | data-deletion | auth-boundary | spend-threshold | rules-change }}
**Risk if approved:** {{one_line_risk_summary}}
**Risk if rejected/delayed:** {{one_line_risk_summary}}

### What's being proposed
{{plain_language_description}}

### Reversibility
{{ Fully reversible | Partially reversible | Irreversible }} — {{brief_explanation}}

### Recommendation
{{originating_agent}} recommends: {{approve | reject | owner_discretion}}

Reply APPROVE or REJECT (optionally with a note) to proceed.
```
