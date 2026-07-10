-- Migration: add_ai_learning_events
-- Adds the table that backs the AI Learning Engine's continuous-improvement loop.

CREATE TABLE IF NOT EXISTS ai_learning_events (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    source_agent VARCHAR(100) NOT NULL,
    event_type VARCHAR(50) NOT NULL, -- feedback | error_pattern | success_pattern | improvement_suggestion
    payload JSONB NOT NULL DEFAULT '{}'::jsonb,
    applied BOOLEAN NOT NULL DEFAULT false,
    applied_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_learning_events_agent ON ai_learning_events(source_agent);
CREATE INDEX IF NOT EXISTS idx_learning_events_type ON ai_learning_events(event_type);
