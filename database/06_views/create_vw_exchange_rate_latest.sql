-- Project: Financial Performance Analytics
-- Module: Exchange Rate Analytics
-- Layer: Mart
-- Script: create_vw_exchange_rate_latest.sql
-- Author: Rafael Silva

CREATE OR REPLACE VIEW mart.vw_exchange_rate_latest AS

WITH ranked_rates AS (

    SELECT
        rate_date,
        base_currency,
        target_currency,
        buy_rate,
        sell_rate,
        reporting_rate,
        exchange_spread,
        quotation_timestamp,
        source,

        ROW_NUMBER() OVER (

            PARTITION BY
                base_currency,
                target_currency

            ORDER BY
                rate_date DESC,
                quotation_timestamp DESC

        ) AS row_num

    FROM mart.vw_exchange_rate_daily

)

SELECT
    rate_date,
    base_currency,
    target_currency,
    buy_rate,
    sell_rate,
    reporting_rate,
    exchange_spread,
    quotation_timestamp,
    source

FROM ranked_rates

WHERE row_num = 1;


COMMENT ON VIEW mart.vw_exchange_rate_latest IS
    'Latest available closing exchange rate by currency pair';


COMMENT ON COLUMN
    mart.vw_exchange_rate_latest.rate_date IS
    'Reference date of the latest available closing quotation';