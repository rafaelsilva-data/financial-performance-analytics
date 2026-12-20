-- Project: Financial Performance Analytics
-- Module: Organizational Structure
-- Layer: Core
-- Script: create_dim_business_unit.sql
-- Author: Rafael Silva

CREATE TABLE IF NOT EXISTS core.dim_business_unit (

    business_unit_code VARCHAR(5) PRIMARY KEY,

    business_unit_name VARCHAR(100) NOT NULL UNIQUE,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT chk_business_unit_code
        CHECK (
            business_unit_code ~ '^BU[0-9]{3}$'
        ),

    CONSTRAINT chk_business_unit_name
        CHECK (
            LENGTH(TRIM(business_unit_name)) > 0
        )

);


COMMENT ON TABLE core.dim_business_unit IS
    'Business unit reference dimension';


COMMENT ON COLUMN
    core.dim_business_unit.business_unit_code IS
    'Unique business unit identifier';