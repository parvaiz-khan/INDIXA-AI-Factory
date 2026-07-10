-- ============================================================
-- Owner Dashboard — read queries backing each panel
-- ============================================================

-- Revenue by month
-- :panel = revenue_by_month
SELECT date_trunc('month', period_start) AS month,
       SUM(amount) AS total_revenue
FROM financial_records
WHERE record_type = 'revenue'
GROUP BY 1
ORDER BY 1 DESC;

-- Profit & Loss summary for a given period
-- :panel = profit_loss_summary
SELECT record_type, SUM(amount) AS total
FROM financial_records
WHERE record_type IN ('revenue', 'cost', 'profit', 'loss')
  AND period_start >= $1 AND period_end <= $2
GROUP BY record_type;

-- Cash flow trend
-- :panel = cash_flow_trend
SELECT date_trunc('week', period_start) AS week,
       SUM(amount) AS net_cash_flow
FROM financial_records
WHERE record_type = 'cash_flow'
GROUP BY 1
ORDER BY 1;

-- Infrastructure + API + AI model cost breakdown (last 30 days)
-- :panel = cost_breakdown
SELECT cost_type, provider, SUM(amount) AS total_cost
FROM cost_events
WHERE recorded_at >= now() - interval '30 days'
GROUP BY cost_type, provider
ORDER BY total_cost DESC;

-- Growth: users / partners / drivers over time
-- :panel = growth_trend
SELECT metric_type, period_date, value
FROM growth_metrics
WHERE metric_type IN ('users', 'partners', 'drivers')
  AND period_date >= now() - interval '90 days'
ORDER BY period_date;

-- Security: recent audit events by actor type
-- :panel = security_overview
SELECT actor_type, action, COUNT(*) AS event_count
FROM audit_log
WHERE created_at >= now() - interval '7 days'
GROUP BY actor_type, action
ORDER BY event_count DESC
LIMIT 50;
