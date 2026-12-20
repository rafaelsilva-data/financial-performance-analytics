
-- Reconcile staging and core after deduplication

WITH staging_summary AS (

    SELECT

        COUNT(*) AS raw_closing_records,

        COUNT(DISTINCT (
            quotation_timestamp::DATE,
            base_currency,
            target_currency
        )) AS unique_daily_rates

    FROM staging.ptax_raw

    WHERE bulletin_type = 'Fechamento'

),

core_summary AS (

    SELECT COUNT(*) AS core_records

    FROM core.fact_exchange_rate

)

SELECT

    s.raw_closing_records,

    s.unique_daily_rates,

    s.raw_closing_records - s.unique_daily_rates
        AS redundant_closings,

    c.core_records,

    s.unique_daily_rates - c.core_records
        AS record_difference

FROM staging_summary AS s
CROSS JOIN core_summary AS c;


-- Validate selected daily closing values

WITH ranked_closings AS (

    SELECT
        quotation_timestamp::DATE AS rate_date,
        base_currency,
        target_currency,
        quotation_timestamp,

        (payload ->> 'cotacaoCompra')::NUMERIC(18,8)
            AS buy_rate,

        (payload ->> 'cotacaoVenda')::NUMERIC(18,8)
            AS sell_rate,

        ROW_NUMBER() OVER (
            PARTITION BY
                quotation_timestamp::DATE,
                base_currency,
                target_currency
            ORDER BY quotation_timestamp DESC
        ) AS row_num

    FROM staging.ptax_raw

    WHERE bulletin_type = 'Fechamento'

),

expected_rates AS (

    SELECT *
    FROM ranked_closings
    WHERE row_num = 1

)

SELECT
    COUNT(*) AS inconsistent_records

FROM expected_rates AS e

FULL OUTER JOIN core.fact_exchange_rate AS f

    ON e.rate_date = f.rate_date
    AND e.base_currency = f.base_currency
    AND e.target_currency = f.target_currency

WHERE
    e.rate_date IS NULL
    OR f.rate_date IS NULL
    OR e.buy_rate IS DISTINCT FROM f.buy_rate
    OR e.sell_rate IS DISTINCT FROM f.sell_rate
    OR e.quotation_timestamp
        IS DISTINCT FROM f.quotation_timestamp;


-- Inspect resolved occurrence

SELECT *
FROM core.fact_exchange_rate
WHERE rate_date = DATE '2025-04-23';
