-- Project: Financial Performance Analytics
-- Module: Exchange Rate Analytics
-- Layer: Mart
-- Script: create_vw_exchange_rate_daily.sql
-- Author: Rafael Silva

CREATE OR REPLACE VIEW mart.vw_exchange_rate_daily AS

SELECT
    rate_date,

    EXTRACT(YEAR FROM rate_date)::INTEGER
        AS rate_year,

    EXTRACT(MONTH FROM rate_date)::INTEGER
        AS rate_month,

    base_currency,

    target_currency,

    buy_rate,

    sell_rate,

    sell_rate AS reporting_rate,

    sell_rate - buy_rate
        AS exchange_spread,

    quotation_timestamp,

    source

FROM core.fact_exchange_rate

WHERE base_currency = 'USD'
    AND target_currency = 'BRL';


COMMENT ON VIEW mart.vw_exchange_rate_daily IS
    'Daily USD/BRL closing exchange rates for financial analytics';


COMMENT ON COLUMN mart.vw_exchange_rate_daily.reporting_rate IS
    'PTAX closing sell rate used as reporting reference';