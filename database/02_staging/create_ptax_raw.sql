
-- Project: Financial Performance Analytics
-- Layer: Staging
-- Author: Rafael Silva

CREATE TABLE IF NOT EXISTS staging.ptax_raw (

    base_currency VARCHAR(3) NOT NULL,

    target_currency VARCHAR(3) NOT NULL,

    quotation_timestamp TIMESTAMP(3) NOT NULL,

    bulletin_type VARCHAR(50) NOT NULL,

    payload JSONB NOT NULL,

    source VARCHAR(50) NOT NULL DEFAULT 'BCB PTAX',

    ingested_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT pk_ptax_raw PRIMARY KEY (
        base_currency,
        target_currency,
        quotation_timestamp,
        bulletin_type
    ),

    CONSTRAINT chk_ptax_raw_currency
        CHECK (base_currency <> target_currency)

);

COMMENT ON TABLE staging.ptax_raw IS
    'Raw exchange rate records extracted from BCB PTAX API';

COMMENT ON COLUMN staging.ptax_raw.payload IS
    'Original API record stored as a JSONB document';
