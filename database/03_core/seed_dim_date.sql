-- Project: Financial Performance Analytics
-- Module: Calendar Dimension
-- Layer: Core
-- Script: seed_dim_date.sql
-- Author: Rafael Silva

WITH calendar_dates AS (

    SELECT
        DATE '2024-01-01' + day_offset
            AS calendar_date

    FROM GENERATE_SERIES(

        0,

        DATE '2026-12-31' - DATE '2024-01-01'

    ) AS series(day_offset)

),

calendar_attributes AS (

    SELECT
        calendar_date,

        EXTRACT(YEAR FROM calendar_date)::INTEGER
            AS calendar_year,

        EXTRACT(QUARTER FROM calendar_date)::INTEGER
            AS calendar_quarter,

        EXTRACT(MONTH FROM calendar_date)::INTEGER
            AS month_number,

        EXTRACT(DAY FROM calendar_date)::INTEGER
            AS day_of_month,

        EXTRACT(ISODOW FROM calendar_date)::INTEGER
            AS day_of_week,

        EXTRACT(WEEK FROM calendar_date)::INTEGER
            AS iso_week,

        EXTRACT(ISOYEAR FROM calendar_date)::INTEGER
            AS iso_year

    FROM calendar_dates

)

INSERT INTO core.dim_date (

    calendar_date,
    calendar_year,
    calendar_semester,
    calendar_quarter,
    month_number,
    month_name,
    month_short_name,
    year_month,
    year_month_key,
    month_start,
    month_end,
    day_of_month,
    day_of_week,
    day_name,
    iso_week,
    iso_year,
    is_weekend

)

SELECT
    calendar_date,

    calendar_year,

    CASE
        WHEN month_number <= 6 THEN 1
        ELSE 2
    END AS calendar_semester,

    calendar_quarter,

    month_number,

    (ARRAY[
        'January', 'February', 'March',
        'April', 'May', 'June',
        'July', 'August', 'September',
        'October', 'November', 'December'
    ])[month_number] AS month_name,

    (ARRAY[
        'Jan', 'Feb', 'Mar',
        'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep',
        'Oct', 'Nov', 'Dec'
    ])[month_number] AS month_short_name,

    TO_CHAR(calendar_date, 'YYYY-MM')
        AS year_month,

    calendar_year * 100 + month_number
        AS year_month_key,

    DATE_TRUNC('month', calendar_date)::DATE
        AS month_start,

    (
        DATE_TRUNC('month', calendar_date)
        + INTERVAL '1 month'
        - INTERVAL '1 day'
    )::DATE AS month_end,

    day_of_month,

    day_of_week,

    (ARRAY[
        'Monday', 'Tuesday', 'Wednesday',
        'Thursday', 'Friday',
        'Saturday', 'Sunday'
    ])[day_of_week] AS day_name,

    iso_week,

    iso_year,

    day_of_week IN (6, 7)
        AS is_weekend

FROM calendar_attributes

ON CONFLICT (calendar_date)

DO NOTHING;