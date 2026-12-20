-- Project: Financial Performance Analytics
-- Module: Financial Data Modeling
-- Layer: Core
-- Script: create_dim_account.sql
-- Author: Rafael Silva

CREATE TABLE IF NOT EXISTS core.dim_account (

    account_code VARCHAR(4) PRIMARY KEY,

    account_name VARCHAR(150) NOT NULL,

    statement_group VARCHAR(50) NOT NULL,

    normal_balance VARCHAR(10) NOT NULL,

    expected_sign SMALLINT
        GENERATED ALWAYS AS (
            CASE
                WHEN normal_balance = 'CREDIT'
                    THEN 1
                ELSE -1
            END
        ) STORED,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT chk_account_code
        CHECK (
            account_code ~ '^[0-9]{4}$'
        ),

    CONSTRAINT chk_account_name
        CHECK (
            LENGTH(TRIM(account_name)) > 0
        ),

    CONSTRAINT chk_account_normal_balance
        CHECK (
            normal_balance IN (
                'DEBIT',
                'CREDIT'
            )
        ),

    CONSTRAINT chk_account_statement_group
        CHECK (
            statement_group IN (
                'NET_REVENUE',
                'COGS',
                'OPEX',
                'DEPRECIATION_AMORTIZATION',
                'FINANCIAL_RESULT',
                'INCOME_TAXES'
            )
        ),

    CONSTRAINT chk_account_group_code
        CHECK (
            CASE LEFT(account_code, 1)

                WHEN '4' THEN 'NET_REVENUE'
                WHEN '5' THEN 'COGS'
                WHEN '6' THEN 'OPEX'
                WHEN '7' THEN 'DEPRECIATION_AMORTIZATION'
                WHEN '8' THEN 'FINANCIAL_RESULT'
                WHEN '9' THEN 'INCOME_TAXES'

                ELSE 'INVALID'

            END = statement_group
        )
);


COMMENT ON TABLE core.dim_account IS
    'Financial chart of accounts for management reporting';


COMMENT ON COLUMN core.dim_account.expected_sign IS
    'Expected reporting sign based on account normal balance';