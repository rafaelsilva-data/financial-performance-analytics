-- Project: Financial Performance Analytics
-- Module: Exchange Rate Analytics
-- Layer: Mart
-- Script: create_vw_exchange_rate_monthly.sql
-- Author: Rafael Silva

CREATE OR REPLACE VIEW mart.vw_exchange_rate_monthly AS

SELECT
    DATE_TRUNC('month', rate_date)::DATE
        AS month_start,

    rate_year,

    rate_month,

    base_currency,

    target_currency,

    COUNT(*) AS quotation_days,

    MIN(rate_date)
        AS first_quotation_date,

    MAX(rate_date)
        AS last_quotation_date,

    AVG(buy_rate)::NUMERIC(18,8)
        AS avg_buy_rate,

    AVG(sell_rate)::NUMERIC(18,8)
        AS avg_sell_rate,

    MIN(sell_rate)
        AS min_sell_rate,

    MAX(sell_rate)
        AS max_sell_rate,

    AVG(reporting_rate)::NUMERIC(18,8)
        AS reporting_rate,

    AVG(exchange_spread)::NUMERIC(18,8)
        AS avg_exchange_spread

FROM mart.vw_exchange_rate_daily

GROUP BY
    DATE_TRUNC('month', rate_date)::DATE,
    rate_year,
    rate_month,
    base_currency,
    target_currency;


COMMENT ON VIEW mart.vw_exchange_rate_monthly IS
    'Monthly USD/BRL exchange rate aggregation for financial reporting';


COMMENT ON COLUMN mart.vw_exchange_rate_monthly.reporting_rate IS
    'Average monthly PTAX closing sell rate used for currency conversion';