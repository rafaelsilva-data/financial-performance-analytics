
-- Project: Financial Performance Analytics
-- Module: Security
-- Script: grant_permissions.sql
-- Author: Rafael Silva

BEGIN;

-- Database access

REVOKE ALL ON DATABASE financial_analytics FROM PUBLIC;

GRANT CONNECT ON DATABASE financial_analytics
TO finance_admin, finance_etl, finance_reader;

-- Project ownership

ALTER DATABASE financial_analytics
OWNER TO finance_admin;

ALTER SCHEMA staging OWNER TO finance_admin;
ALTER SCHEMA core OWNER TO finance_admin;
ALTER SCHEMA mart OWNER TO finance_admin;
ALTER SCHEMA audit OWNER TO finance_admin;

-- Restrict public schema access

REVOKE CREATE ON SCHEMA public FROM PUBLIC;

-- Schema access

GRANT USAGE ON SCHEMA staging, core, mart, audit
TO finance_etl;

GRANT USAGE ON SCHEMA mart
TO finance_reader;

-- Existing table permissions

GRANT SELECT, INSERT, UPDATE, DELETE
ON ALL TABLES IN SCHEMA staging, core, audit
TO finance_etl;

GRANT SELECT
ON ALL TABLES IN SCHEMA mart
TO finance_etl, finance_reader;

GRANT USAGE, SELECT
ON ALL SEQUENCES IN SCHEMA staging, core, audit
TO finance_etl;

-- Future table permissions

ALTER DEFAULT PRIVILEGES FOR ROLE finance_admin
IN SCHEMA staging, core, audit
GRANT SELECT, INSERT, UPDATE, DELETE
ON TABLES TO finance_etl;

ALTER DEFAULT PRIVILEGES FOR ROLE finance_admin
IN SCHEMA mart
GRANT SELECT ON TABLES
TO finance_etl, finance_reader;

ALTER DEFAULT PRIVILEGES FOR ROLE finance_admin
IN SCHEMA staging, core, audit
GRANT USAGE, SELECT ON SEQUENCES TO finance_etl;

COMMIT;
