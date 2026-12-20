
-- Project: Financial Performance Analytics
-- Layer: Core
-- Author: Rafael Silva

CREATE TABLE IF NOT EXISTS core.fact_exchange_rate (

    rate_date DATE NOT NULL,

    base_currency VARCHAR(3) NOT NULL,

    target_currency VARCHAR(3) NOT NULL,

    buy_rate NUMERIC(18,8) NOT NULL,

    sell_rate NUMERIC(18,8) NOT NULL,

    quotation_timestamp TIMESTAMP(3) NOT NULL,

    source VARCHAR(50) NOT NULL DEFAULT 'BCB PTAX',

    loaded_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT pk_fact_exchange_rate PRIMARY KEY (
        rate_date,
        base_currency,
        target_currency
    ),

    CONSTRAINT fk_exchange_base_currency
        FOREIGN KEY (base_currency)
        REFERENCES core.dim_currency(currency_code),

    CONSTRAINT fk_exchange_target_currency
        FOREIGN KEY (target_currency)
        REFERENCES core.dim_currency(currency_code),

    CONSTRAINT chk_exchange_buy_rate
        CHECK (buy_rate > 0),

    CONSTRAINT chk_exchange_sell_rate
        CHECK (sell_rate > 0),

    CONSTRAINT chk_exchange_currency
        CHECK (base_currency <> target_currency),

    CONSTRAINT chk_exchange_rate_date
        CHECK (
            rate_date = quotation_timestamp::DATE
        )

);

COMMENT ON TABLE core.fact_exchange_rate IS
    'Daily closing exchange rates by currency pair';

COMMENT ON COLUMN core.fact_exchange_rate.sell_rate IS
    'Closing sell rate used as management reporting reference';
