-- Project: Financial Performance Analytics
-- Module: Exchange Rate Analytics
-- Layer: Mart
-- Script: create_vw_exchange_rate_variation.sql
-- Author: Rafael Silva

CREATE OR REPLACE VIEW mart.vw_exchange_rate_variation AS

WITH historical_rates AS (

    SELECT
        month_start,
        rate_year,
        rate_month,
        base_currency,
        target_currency,
        quotation_days,
        reporting_rate,

        LAG(month_start, 1) OVER currency_window
            AS previous_month_date,

        LAG(reporting_rate, 1) OVER currency_window
            AS previous_month_rate,

        LAG(month_start, 12) OVER currency_window
            AS previous_year_date,

        LAG(reporting_rate, 12) OVER currency_window
            AS previous_year_rate

    FROM mart.vw_exchange_rate_monthly

    WINDOW currency_window AS (
        PARTITION BY
            base_currency,
            target_currency
        ORDER BY month_start
    )

)

SELECT
    month_start,
    rate_year,
    rate_month,
    base_currency,
    target_currency,
    quotation_days,
    reporting_rate,

    previous_month_rate,

    CASE
        WHEN previous_month_date =
            (month_start - INTERVAL '1 month')::DATE
        THEN ROUND(
            (
                (reporting_rate - previous_month_rate)
                / NULLIF(previous_month_rate, 0)
            ) * 100,
            6
        )
    END AS mom_variation_pct,

    previous_year_rate,

    CASE
        WHEN previous_year_date =
            (month_start - INTERVAL '1 year')::DATE
        THEN ROUND(
            (
                (reporting_rate - previous_year_rate)
                / NULLIF(previous_year_rate, 0)
            ) * 100,
            6
        )
    END AS yoy_variation_pct

FROM historical_rates;


COMMENT ON VIEW mart.vw_exchange_rate_variation IS
    'Monthly USD/BRL exchange rate variations using MoM and YoY comparisons';


COMMENT ON COLUMN
    mart.vw_exchange_rate_variation.mom_variation_pct IS
    'Percentage variation compared to the previous month';


COMMENT ON COLUMN
    mart.vw_exchange_rate_variation.yoy_variation_pct IS
    'Percentage variation compared to the same month of the previous year';