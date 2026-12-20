-- Project: Financial Performance Analytics
-- Module: Calendar Dimension
-- Layer: Validation
-- Author: Rafael Silva


-- Validate calendar coverage

SELECT
    COUNT(*) AS total_days,

    COUNT(DISTINCT calendar_date)
        AS unique_days,

    COUNT(DISTINCT year_month_key)
        AS total_months,

    MIN(calendar_date)
        AS first_date,

    MAX(calendar_date)
        AS last_date,

    (
        MAX(calendar_date)
        - MIN(calendar_date)
        + 1
    ) - COUNT(*) AS missing_days

FROM core.dim_date;


-- Validate annual distribution

SELECT
    calendar_year,

    COUNT(*) AS total_days,

    COUNT(*) FILTER (
        WHERE is_weekend
    ) AS weekend_days,

    COUNT(*) FILTER (
        WHERE NOT is_weekend
    ) AS weekdays

FROM core.dim_date

GROUP BY calendar_year

ORDER BY calendar_year;


-- Validate leap year

SELECT *
FROM core.dim_date
WHERE calendar_date = DATE '2024-02-29';


-- Validate exchange rate calendar coverage

SELECT
    COUNT(*) AS unmatched_exchange_dates

FROM core.fact_exchange_rate AS f

LEFT JOIN core.dim_date AS d

    ON f.rate_date = d.calendar_date

WHERE d.calendar_date IS NULL;


-- Validate access permissions

SELECT
    has_table_privilege(
        'finance_etl',
        'core.dim_date',
        'SELECT'
    ) AS etl_can_select,

    has_table_privilege(
        'finance_reader',
        'core.dim_date',
        'SELECT'
    ) AS reader_can_select;