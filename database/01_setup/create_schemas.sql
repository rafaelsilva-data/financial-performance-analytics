
-- Project: Financial Performance Analytics
-- Module: Database Setup
-- Script: create_schemas.sql
-- Author: Rafael Silva

BEGIN;

CREATE SCHEMA IF NOT EXISTS staging;

CREATE SCHEMA IF NOT EXISTS core;

CREATE SCHEMA IF NOT EXISTS mart;

CREATE SCHEMA IF NOT EXISTS audit;

COMMENT ON SCHEMA staging IS
    'Raw data ingestion layer';

COMMENT ON SCHEMA core IS
    'Processed and validated business data';

COMMENT ON SCHEMA mart IS
    'Analytical data and business intelligence views';

COMMENT ON SCHEMA audit IS
    'ETL execution logs and data quality controls';

COMMIT;
