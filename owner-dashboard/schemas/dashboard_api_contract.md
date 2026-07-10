# Owner Dashboard — API Contract

Backend endpoints (implemented under `backend/`) that the dashboard frontend consumes.
All endpoints require an authenticated Owner-role session.

## GET /api/dashboard/financials
```json
{
  "revenue_by_month": [{ "month": "2026-06-01", "total_revenue": 128500.00 }],
  "profit_loss_summary": { "revenue": 128500.00, "cost": 84200.00, "profit": 44300.00 },
  "cash_flow_trend": [{ "week": "2026-06-30", "net_cash_flow": 12000.00 }]
}
```

## GET /api/dashboard/costs
```json
{
  "breakdown": [
    { "cost_type": "infrastructure", "provider": "aws", "total_cost": 3200.00 },
    { "cost_type": "ai_model", "provider": "anthropic", "total_cost": 1850.00 }
  ]
}
```

## GET /api/dashboard/growth
```json
{
  "users": [{ "period_date": "2026-07-01", "value": 14210 }],
  "partners": [{ "period_date": "2026-07-01", "value": 342 }],
  "drivers": [{ "period_date": "2026-07-01", "value": 987 }]
}
```

## GET /api/dashboard/security
```json
{
  "recent_events": [
    { "actor_type": "ai_agent", "action": "deploy", "event_count": 12 }
  ]
}
```

## GET /api/dashboard/analytics
Returns whatever curated metrics `ai-analytics-manager` has defined as canonical for the
current reporting period — shape is intentionally flexible and versioned.

---

All endpoints back onto the read queries in `dashboard_queries.sql` and never accept
raw SQL or unsanitized filters from the client.
