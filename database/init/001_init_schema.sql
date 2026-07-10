-- ============================================================
-- INDIXA AI Factory — Initial Schema
-- Runs automatically on first Postgres container start
-- (mounted to /docker-entrypoint-initdb.d)
-- ============================================================

CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- ---------- Core: Users & Auth ----------
CREATE TABLE IF NOT EXISTS users (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    full_name VARCHAR(255),
    role VARCHAR(50) NOT NULL DEFAULT 'user',
    is_active BOOLEAN NOT NULL DEFAULT true,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- ---------- AI Factory: Agents Registry ----------
CREATE TABLE IF NOT EXISTS ai_agents (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    agent_key VARCHAR(100) UNIQUE NOT NULL,
    display_name VARCHAR(150) NOT NULL,
    role_summary TEXT,
    model VARCHAR(100) NOT NULL DEFAULT 'claude-sonnet-4-6',
    status VARCHAR(30) NOT NULL DEFAULT 'active',
    config JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- ---------- AI Factory: Task / Workflow Runs ----------
CREATE TABLE IF NOT EXISTS ai_task_runs (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    agent_id UUID REFERENCES ai_agents(id) ON DELETE SET NULL,
    workflow_name VARCHAR(150),
    input JSONB,
    output JSONB,
    status VARCHAR(30) NOT NULL DEFAULT 'pending',
    requires_owner_approval BOOLEAN NOT NULL DEFAULT false,
    approved_by UUID REFERENCES users(id),
    approved_at TIMESTAMPTZ,
    started_at TIMESTAMPTZ,
    completed_at TIMESTAMPTZ,
    error TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- ---------- AI Factory: Evaluations ----------
CREATE TABLE IF NOT EXISTS ai_evaluations (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    task_run_id UUID REFERENCES ai_task_runs(id) ON DELETE CASCADE,
    score NUMERIC(5,2),
    criteria JSONB,
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- ---------- Owner Dashboard: Financials ----------
CREATE TABLE IF NOT EXISTS financial_records (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    record_type VARCHAR(30) NOT NULL, -- revenue | cost | profit | loss | cash_flow
    category VARCHAR(100),
    amount NUMERIC(14,2) NOT NULL,
    currency VARCHAR(10) NOT NULL DEFAULT 'USD',
    period_start DATE,
    period_end DATE,
    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- ---------- Owner Dashboard: Infrastructure & AI Cost Tracking ----------
CREATE TABLE IF NOT EXISTS cost_events (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    cost_type VARCHAR(30) NOT NULL, -- infrastructure | api | ai_model | marketing
    provider VARCHAR(100),
    amount NUMERIC(14,4) NOT NULL,
    currency VARCHAR(10) NOT NULL DEFAULT 'USD',
    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,
    recorded_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- ---------- Owner Dashboard: Users / Partners / Drivers Growth ----------
CREATE TABLE IF NOT EXISTS growth_metrics (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    metric_type VARCHAR(50) NOT NULL, -- users | partners | drivers | retention | churn
    value NUMERIC(14,2) NOT NULL,
    period_date DATE NOT NULL,
    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- ---------- Security: Audit Log ----------
CREATE TABLE IF NOT EXISTS audit_log (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    actor_type VARCHAR(30) NOT NULL, -- user | ai_agent | system
    actor_id VARCHAR(150),
    action VARCHAR(150) NOT NULL,
    resource VARCHAR(150),
    details JSONB NOT NULL DEFAULT '{}'::jsonb,
    ip_address INET,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_task_runs_status ON ai_task_runs(status);
CREATE INDEX IF NOT EXISTS idx_task_runs_agent ON ai_task_runs(agent_id);
CREATE INDEX IF NOT EXISTS idx_cost_events_type ON cost_events(cost_type);
CREATE INDEX IF NOT EXISTS idx_financial_records_type ON financial_records(record_type);
CREATE INDEX IF NOT EXISTS idx_growth_metrics_type_date ON growth_metrics(metric_type, period_date);
CREATE INDEX IF NOT EXISTS idx_audit_log_actor ON audit_log(actor_type, actor_id);
