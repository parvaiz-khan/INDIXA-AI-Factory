# Project Rules

This is the documentation-facing summary. The canonical, machine-referenced source of
truth is [`ai-factory/rules/PROJECT_RULES.md`](../ai-factory/rules/PROJECT_RULES.md) —
if the two ever diverge, that file wins and this one should be updated to match.

## The 10 rules

1. **Automation First** — prefer repeatable automation over manual one-offs.
2. **Security First** — no change may weaken the security posture.
3. **Documentation First** — no feature is done until its docs are updated.
4. **Testing First** — no code merges without adequate automated test coverage.
5. **Monitoring First** — every new capability is observable.
6. **Rollback Ready** — every deploy has a tested rollback path.
7. **User First** — weigh end-user impact heavily in tradeoffs.
8. **Partner First** — partner-facing commitments get the same rigor as user-facing ones.
9. **Owner Approval Required for Critical Changes** — financial, irreversible,
   auth-boundary, or large-spend changes always route through the human Owner via the
   AI Owner Assistant.
10. **Continuous Learning** — every agent feeds structured learning events back into the
    system; the AI Learning Engine proposes improvements, which still require sign-off.

See `ai-factory/rules/PROJECT_RULES.md` for full detail and enforcement mechanisms, and
`ai-factory/rules/AGENT_ORCHESTRATION.md` for how agents apply these rules when working
together.
