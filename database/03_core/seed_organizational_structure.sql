-- Project: Financial Performance Analytics
-- Module: Organizational Structure
-- Layer: Core
-- Script: seed_organizational_structure.sql
-- Author: Rafael Silva

BEGIN;


-- Seed Business Units

INSERT INTO core.dim_business_unit AS target (

    business_unit_code,
    business_unit_name

)

VALUES

    ('BU001', 'Industrial Operations'),

    ('BU002', 'Logistics & Distribution'),

    ('BU003', 'Commercial & Services'),

    ('BU004', 'Corporate Services')

ON CONFLICT (business_unit_code)

DO UPDATE SET

    business_unit_name =
        EXCLUDED.business_unit_name

WHERE target.business_unit_name

IS DISTINCT FROM EXCLUDED.business_unit_name;


-- Seed Cost Centers

INSERT INTO core.dim_cost_center AS target (

    cost_center_code,
    business_unit_code,
    cost_center_name

)

VALUES

-- Industrial Operations

    ('CC101', 'BU001', 'Production'),

    ('CC102', 'BU001', 'Maintenance'),

    ('CC103', 'BU001', 'Engineering'),

    ('CC104', 'BU001', 'Quality'),


-- Logistics & Distribution

    ('CC201', 'BU002', 'Transportation'),

    ('CC202', 'BU002', 'Warehousing'),

    ('CC203', 'BU002', 'Distribution'),

    ('CC204', 'BU002', 'Fleet Management'),


-- Commercial & Services

    ('CC301', 'BU003', 'Sales'),

    ('CC302', 'BU003', 'Marketing'),

    ('CC303', 'BU003', 'Customer Service'),

    ('CC304', 'BU003', 'Technical Services'),


-- Corporate Services

    ('CC401', 'BU004', 'Finance'),

    ('CC402', 'BU004', 'Human Resources'),

    ('CC403', 'BU004', 'Information Technology'),

    ('CC404', 'BU004', 'Administration')


ON CONFLICT (cost_center_code)

DO UPDATE SET

    business_unit_code =
        EXCLUDED.business_unit_code,

    cost_center_name =
        EXCLUDED.cost_center_name

WHERE (

    target.business_unit_code,

    target.cost_center_name

)

IS DISTINCT FROM (

    EXCLUDED.business_unit_code,

    EXCLUDED.cost_center_name

);


COMMIT;