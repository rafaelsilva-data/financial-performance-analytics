
-- Project: Financial Performance Analytics
-- Module: Exchange Rate Pipeline
-- Layer: Staging to Core
-- Author: Rafael Silva

BEGIN;

-- Data quality validation

DO $$
BEGIN

    IF NOT EXISTS (
        SELECT 1
        FROM staging.ptax_raw
        WHERE bulletin_type = 'Fechamento'
    ) THEN

        RAISE EXCEPTION 'No closing records available';

    END IF;

    IF EXISTS (
        SELECT 1
        FROM staging.ptax_raw
        GROUP BY
            quotation_timestamp::DATE,
            base_currency,
            target_currency
        HAVING COUNT(*) FILTER (
            WHERE bulletin_type = 'Fechamento'
        ) = 0
    ) THEN

        RAISE EXCEPTION 'Missing closing bulletin';

    END IF;

    IF EXISTS (
        SELECT 1
        FROM staging.ptax_raw
        WHERE bulletin_type = 'Fechamento'
        AND (
            jsonb_typeof(payload -> 'cotacaoCompra')
                IS DISTINCT FROM 'number'
            OR
            jsonb_typeof(payload -> 'cotacaoVenda')
                IS DISTINCT FROM 'number'
        )
    ) THEN

        RAISE EXCEPTION 'Invalid exchange rate fields';

    END IF;

    IF EXISTS (
        SELECT 1
        FROM staging.ptax_raw
        WHERE bulletin_type = 'Fechamento'
        AND (
            (payload ->> 'cotacaoCompra')::NUMERIC <= 0
            OR
            (payload ->> 'cotacaoVenda')::NUMERIC <= 0
        )
    ) THEN

        RAISE EXCEPTION 'Non-positive exchange rate';

    END IF;

    IF EXISTS (
        SELECT 1
        FROM staging.ptax_raw
        WHERE bulletin_type = 'Fechamento'
        GROUP BY
            quotation_timestamp::DATE,
            base_currency,
            target_currency
        HAVING COUNT(DISTINCT (
            (payload ->> 'cotacaoCompra')::NUMERIC,
            (payload ->> 'cotacaoVenda')::NUMERIC
        )) > 1
    ) THEN

        RAISE EXCEPTION 'Conflicting daily closing rates';

    END IF;

END $$;


-- Rank closing bulletins

WITH ranked_closings AS (

    SELECT
        quotation_timestamp::DATE AS rate_date,
        base_currency,
        target_currency,

        (payload ->> 'cotacaoCompra')::NUMERIC(18,8)
            AS buy_rate,

        (payload ->> 'cotacaoVenda')::NUMERIC(18,8)
            AS sell_rate,

        quotation_timestamp,
        source,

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

closing_rates AS (

    SELECT *
    FROM ranked_closings
    WHERE row_num = 1

),

upserted_rates AS (

    INSERT INTO core.fact_exchange_rate AS target (

        rate_date,
        base_currency,
        target_currency,
        buy_rate,
        sell_rate,
        quotation_timestamp,
        source

    )

    SELECT
        rate_date,
        base_currency,
        target_currency,
        buy_rate,
        sell_rate,
        quotation_timestamp,
        source

    FROM closing_rates

    ON CONFLICT (
        rate_date,
        base_currency,
        target_currency
    )

    DO UPDATE SET

        buy_rate = EXCLUDED.buy_rate,

        sell_rate = EXCLUDED.sell_rate,

        quotation_timestamp =
            EXCLUDED.quotation_timestamp,

        source = EXCLUDED.source,

        loaded_at = NOW()

    WHERE (
        target.buy_rate,
        target.sell_rate,
        target.quotation_timestamp,
        target.source
    )

    IS DISTINCT FROM (
        EXCLUDED.buy_rate,
        EXCLUDED.sell_rate,
        EXCLUDED.quotation_timestamp,
        EXCLUDED.source
    )

    RETURNING rate_date

)

-- Register successful transformation

INSERT INTO audit.etl_execution_log (

    pipeline_name,
    status,
    finished_at,
    records_extracted,
    records_loaded

)

SELECT
    'ptax_exchange_rate_transformation',
    'SUCCESS',
    clock_timestamp(),
    (SELECT COUNT(*) FROM ranked_closings),
    (SELECT COUNT(*) FROM upserted_rates)

RETURNING
    execution_id,
    status,
    records_extracted,
    records_loaded;

COMMIT;
