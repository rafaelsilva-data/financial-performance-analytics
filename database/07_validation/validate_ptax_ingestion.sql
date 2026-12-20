--Visualizar os registros
SELECT *
FROM staging.ptax_raw
ORDER BY quotation_timestamp
LIMIT 20;

--Validar quantidade de registros
SELECT
    COUNT(*) AS total_records,
    MIN(quotation_timestamp) AS first_quotation,
    MAX(quotation_timestamp) AS last_quotation,
    COUNT(DISTINCT quotation_timestamp::DATE)
        AS quotation_days
FROM staging.ptax_raw
WHERE quotation_timestamp >= DATE '2025-01-01'
AND quotation_timestamp < DATE '2025-02-01';

--Analisar os tipos de boletins
SELECT
    bulletin_type,
    COUNT(*) AS total_records
FROM staging.ptax_raw
GROUP BY bulletin_type
ORDER BY total_records DESC;

--Extrair valores de um campo JSONB
SELECT
    quotation_timestamp,
    bulletin_type,
    (payload ->> 'cotacaoCompra')::NUMERIC(18,8)
        AS buy_rate,
    (payload ->> 'cotacaoVenda')::NUMERIC(18,8)
        AS sell_rate
FROM staging.ptax_raw
WHERE bulletin_type = 'Fechamento'
ORDER BY quotation_timestamp;

--Validar o log de execução
SELECT
    execution_id,
    pipeline_name,
    status,
    records_extracted,
    records_loaded,
    started_at,
    finished_at,
    ROUND(
        EXTRACT(
            EPOCH FROM (finished_at - started_at)
        )::NUMERIC,
        2
    ) AS duration_seconds,
    error_message
FROM audit.etl_execution_log
ORDER BY execution_id DESC;