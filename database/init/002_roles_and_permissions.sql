-- ============================================================
-- INDIXA AI Factory — Roles & Permissions
-- ============================================================

DO $$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'indixa_readonly') THEN
        CREATE ROLE indixa_readonly NOLOGIN;
    END IF;
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'indixa_app') THEN
        CREATE ROLE indixa_app NOLOGIN;
    END IF;
END
$$;

GRANT CONNECT ON DATABASE indixa TO indixa_readonly, indixa_app;
GRANT USAGE ON SCHEMA public TO indixa_readonly, indixa_app;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO indixa_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO indixa_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO indixa_app;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO indixa_readonly;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO indixa_app;
