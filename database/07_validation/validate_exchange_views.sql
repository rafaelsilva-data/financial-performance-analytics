-- Project: Financial Performance Analytics
-- Module: Exchange Rate Analytics
-- Layer: Validation
-- Script: validate_exchange_views.sql
-- Author: Rafael Silva


-- Validate view record counts

SELECT
    'vw_exchange_rate_daily' AS view_name,
    COUNT(*) AS total_records
FROM mart.vw_exchange_rate_daily

UNION ALL

SELECT
    'vw_exchange_rate_monthly',
    COUNT(*)
FROM mart.vw_exchange_rate_monthly

UNION ALL

SELECT
    'vw_exchange_rate_variation',
    COUNT(*)
FROM mart.vw_exchange_rate_variation

UNION ALL

SELECT
    'vw_exchange_rate_latest',
    COUNT(*)
FROM mart.vw_exchange_rate_latest;


-- Reconcile daily and monthly records

SELECT
    (
        SELECT COUNT(*)
        FROM mart.vw_exchange_rate_daily
    ) AS daily_records,

    (
        SELECT SUM(quotation_days)
        FROM mart.vw_exchange_rate_monthly
    ) AS monthly_quotation_days,

    (
        SELECT COUNT(*)
        FROM mart.vw_exchange_rate_daily
    ) -
    (
        SELECT SUM(quotation_days)
        FROM mart.vw_exchange_rate_monthly
    ) AS record_difference;


-- Validate access permissions

SELECT
    table_name AS view_name,

    has_table_privilege(
        'finance_reader',
        format('%I.%I', table_schema, table_name),
        'SELECT'
    ) AS reader_can_select

FROM information_schema.views

WHERE table_schema = 'mart'

AND table_name IN (
    'vw_exchange_rate_daily',
    'vw_exchange_rate_monthly',
    'vw_exchange_rate_variation',
    'vw_exchange_rate_latest'
)

ORDER BY table_name;