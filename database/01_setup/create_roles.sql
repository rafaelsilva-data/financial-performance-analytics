
-- Project: Financial Performance Analytics
-- Module: Security
-- Script: create_roles.sql
-- Author: Rafael Silva

BEGIN;

CREATE ROLE finance_admin
    WITH LOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOREPLICATION;

CREATE ROLE finance_etl
    WITH LOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOREPLICATION;

CREATE ROLE finance_reader
    WITH LOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOREPLICATION;

COMMENT ON ROLE finance_admin IS
    'Financial Analytics project administrator';

COMMENT ON ROLE finance_etl IS
    'Financial data pipeline service account';

COMMENT ON ROLE finance_reader IS
    'Read-only business intelligence account';

COMMIT;
