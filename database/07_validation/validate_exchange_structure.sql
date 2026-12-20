
-- Validate exchange rate pipeline structure

SELECT
    table_schema,
    table_name,
    table_type
FROM information_schema.tables
WHERE (table_schema, table_name) IN (
    ('staging', 'ptax_raw'),
    ('core', 'dim_currency'),
    ('core', 'fact_exchange_rate'),
    ('audit', 'etl_execution_log')
)
ORDER BY table_schema, table_name;


-- Validate currency dimension

SELECT *
FROM core.dim_currency
ORDER BY currency_code;


-- Validate table permissions

SELECT
    has_table_privilege(
        'finance_etl',
        'staging.ptax_raw',
        'INSERT'
    ) AS etl_can_insert,

    has_table_privilege(
        'finance_etl',
        'core.fact_exchange_rate',
        'UPDATE'
    ) AS etl_can_update,

    has_table_privilege(
        'finance_reader',
        'core.fact_exchange_rate',
        'SELECT'
    ) AS reader_can_access_core;
