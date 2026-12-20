
-- Check missing closing bulletins

SELECT
    quotation_timestamp::DATE AS rate_date,
    base_currency,
    target_currency,
    COUNT(*) AS total_bulletins

FROM staging.ptax_raw

GROUP BY
    quotation_timestamp::DATE,
    base_currency,
    target_currency

HAVING COUNT(*) FILTER (
    WHERE bulletin_type = 'Fechamento'
) = 0;


-- Check invalid or missing rate fields

SELECT
    quotation_timestamp,
    payload

FROM staging.ptax_raw

WHERE bulletin_type = 'Fechamento'
AND (
    jsonb_typeof(payload -> 'cotacaoCompra')
        IS DISTINCT FROM 'number'
    OR
    jsonb_typeof(payload -> 'cotacaoVenda')
        IS DISTINCT FROM 'number'
);


-- Check conflicting closing rates

SELECT
    quotation_timestamp::DATE AS rate_date,
    base_currency,
    target_currency,

    COUNT(*) AS closing_count,

    COUNT(DISTINCT (
        (payload ->> 'cotacaoCompra')::NUMERIC,
        (payload ->> 'cotacaoVenda')::NUMERIC
    )) AS distinct_rate_pairs

FROM staging.ptax_raw

WHERE bulletin_type = 'Fechamento'

GROUP BY
    quotation_timestamp::DATE,
    base_currency,
    target_currency

HAVING COUNT(DISTINCT (
    (payload ->> 'cotacaoCompra')::NUMERIC,
    (payload ->> 'cotacaoVenda')::NUMERIC
)) > 1;
