-- Seeds the ai_agents registry table with the 20 core AI Factory agents.
-- Safe to re-run (uses ON CONFLICT DO NOTHING keyed on agent_key).

INSERT INTO ai_agents (agent_key, display_name, role_summary, model) VALUES
  ('ai-ceo',            'AI CEO',                  'Sets vision, prioritizes strategic tradeoffs, approves major direction changes.', 'claude-sonnet-4-6'),
  ('ai-coo',            'AI COO',                  'Owns operational execution, cross-team coordination, and process health.', 'claude-sonnet-4-6'),
  ('ai-cto',            'AI CTO',                  'Owns technical strategy, architecture standards, and engineering quality bar.', 'claude-sonnet-4-6'),
  ('ai-product-manager','AI Product Manager',      'Owns roadmap, requirements, and prioritization of product work.', 'claude-sonnet-4-6'),
  ('ai-architect',      'AI Architect',             'Designs system architecture, service boundaries, and technical standards.', 'claude-sonnet-4-6'),
  ('ai-backend-engineer','AI Backend Engineer',     'Implements backend services, APIs, and business logic.', 'claude-sonnet-4-6'),
  ('ai-frontend-engineer','AI Frontend Engineer',   'Implements web frontend applications and UI components.', 'claude-sonnet-4-6'),
  ('ai-flutter-engineer','AI Flutter Engineer',     'Implements cross-platform mobile apps in Flutter.', 'claude-sonnet-4-6'),
  ('ai-database-engineer','AI Database Engineer',   'Owns schema design, migrations, performance, and data integrity.', 'claude-sonnet-4-6'),
  ('ai-devops-engineer','AI DevOps Engineer',       'Owns CI/CD, infrastructure, deployments, and environment health.', 'claude-sonnet-4-6'),
  ('ai-qa-engineer',    'AI QA Engineer',           'Owns test strategy, test authoring, and release quality gates.', 'claude-sonnet-4-6'),
  ('ai-security-engineer','AI Security Engineer',   'Owns threat modeling, security review, and vulnerability response.', 'claude-sonnet-4-6'),
  ('ai-documentation-engineer','AI Documentation Engineer', 'Owns technical documentation accuracy and completeness.', 'claude-sonnet-4-6'),
  ('ai-marketing-manager','AI Marketing Manager',   'Owns positioning, campaigns, and growth messaging.', 'claude-sonnet-4-6'),
  ('ai-finance-manager','AI Finance Manager',       'Owns financial tracking, cost oversight, and reporting.', 'claude-sonnet-4-6'),
  ('ai-analytics-manager','AI Analytics Manager',   'Owns metrics definitions, dashboards, and data insight generation.', 'claude-sonnet-4-6'),
  ('ai-growth-manager', 'AI Growth Manager',        'Owns growth experiments, funnels, and retention strategy.', 'claude-sonnet-4-6'),
  ('ai-operations-manager','AI Operations Manager', 'Owns day-to-day operational processes and SLAs.', 'claude-sonnet-4-6'),
  ('ai-learning-engine','AI Learning Engine',       'Aggregates outcomes across agents and proposes system improvements.', 'claude-sonnet-4-6'),
  ('ai-owner-assistant','AI Owner Assistant',       'Primary interface to the human owner; summarizes state, requests approvals.', 'claude-sonnet-4-6')
ON CONFLICT (agent_key) DO NOTHING;
