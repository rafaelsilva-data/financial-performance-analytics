-- Project: Financial Performance Analytics
-- Module: Organizational Structure
-- Layer: Validation
-- Author: Rafael Silva


-- Validate record counts

SELECT
    'Business Units' AS entity_name,
    COUNT(*) AS total_records

FROM core.dim_business_unit

UNION ALL

SELECT
    'Cost Centers',
    COUNT(*)

FROM core.dim_cost_center;


-- Validate organizational hierarchy

SELECT
    b.business_unit_code,

    b.business_unit_name,

    COUNT(c.cost_center_code)
        AS total_cost_centers

FROM core.dim_business_unit AS b

LEFT JOIN core.dim_cost_center AS c

    ON b.business_unit_code =
        c.business_unit_code

GROUP BY
    b.business_unit_code,
    b.business_unit_name

ORDER BY b.business_unit_code;


-- Validate referential integrity

SELECT
    COUNT(*) AS orphan_cost_centers

FROM core.dim_cost_center AS c

LEFT JOIN core.dim_business_unit AS b

    ON c.business_unit_code =
        b.business_unit_code

WHERE b.business_unit_code IS NULL;


-- Inspect complete organizational hierarchy

SELECT
    b.business_unit_code,

    b.business_unit_name,

    c.cost_center_code,

    c.cost_center_name,

    c.is_active

FROM core.dim_cost_center AS c

INNER JOIN core.dim_business_unit AS b

    ON c.business_unit_code =
        b.business_unit_code

ORDER BY
    b.business_unit_code,
    c.cost_center_code;


-- Validate access permissions

SELECT

    has_table_privilege(
        'finance_etl',
        'core.dim_business_unit',
        'SELECT'
    ) AS etl_can_read_business_unit,

    has_table_privilege(
        'finance_etl',
        'core.dim_cost_center',
        'SELECT'
    ) AS etl_can_read_cost_center,

    has_table_privilege(
        'finance_reader',
        'core.dim_business_unit',
        'SELECT'
    ) AS reader_can_read_business_unit,

    has_table_privilege(
        'finance_reader',
        'core.dim_cost_center',
        'SELECT'
    ) AS reader_can_read_cost_center;