-- Project: Financial Performance Analytics
-- Module: Organizational Structure
-- Layer: Core
-- Script: create_dim_cost_center.sql
-- Author: Rafael Silva

CREATE TABLE IF NOT EXISTS core.dim_cost_center (

    cost_center_code VARCHAR(5) PRIMARY KEY,

    business_unit_code VARCHAR(5) NOT NULL,

    cost_center_name VARCHAR(100) NOT NULL,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_cost_center_business_unit

        FOREIGN KEY (business_unit_code)

        REFERENCES core.dim_business_unit (
            business_unit_code
        )

        ON UPDATE RESTRICT
        ON DELETE RESTRICT,

    CONSTRAINT uq_cost_center_name
        UNIQUE (
            business_unit_code,
            cost_center_name
        ),

    CONSTRAINT chk_cost_center_code
        CHECK (
            cost_center_code ~ '^CC[0-9]{3}$'
        ),

    CONSTRAINT chk_cost_center_name
        CHECK (
            LENGTH(TRIM(cost_center_name)) > 0
        )

);


CREATE INDEX IF NOT EXISTS
    idx_cost_center_business_unit

ON core.dim_cost_center (
    business_unit_code
);


COMMENT ON TABLE core.dim_cost_center IS
    'Cost center reference dimension';


COMMENT ON COLUMN
    core.dim_cost_center.business_unit_code IS
    'Business unit associated with the cost center';