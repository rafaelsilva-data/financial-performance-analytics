-- Project: Financial Performance Analytics
-- Module: Financial Data Modeling
-- Layer: Core
-- Script: seed_dim_account.sql
-- Author: Rafael Silva

INSERT INTO core.dim_account AS target (

    account_code,
    account_name,
    statement_group,
    normal_balance

)

VALUES

-- Net Revenue

('4101', 'Product Sales',
 'NET_REVENUE', 'CREDIT'),

('4102', 'Service Revenue',
 'NET_REVENUE', 'CREDIT'),

('4103', 'Other Operating Revenue',
 'NET_REVENUE', 'CREDIT'),

('4191', 'Sales Deductions',
 'NET_REVENUE', 'DEBIT'),


-- Cost of Goods Sold

('5101', 'Raw Materials',
 'COGS', 'DEBIT'),

('5102', 'Direct Labor',
 'COGS', 'DEBIT'),

('5103', 'Production Energy',
 'COGS', 'DEBIT'),

('5104', 'Production Maintenance',
 'COGS', 'DEBIT'),

('5105', 'Production Supplies',
 'COGS', 'DEBIT'),

('5106', 'Third-Party Production Services',
 'COGS', 'DEBIT'),


-- Operating Expenses

('6101', 'Administrative Personnel',
 'OPEX', 'DEBIT'),

('6102', 'Logistics and Freight',
 'OPEX', 'DEBIT'),

('6103', 'Marketing and Advertising',
 'OPEX', 'DEBIT'),

('6104', 'Information Technology',
 'OPEX', 'DEBIT'),

('6105', 'Facilities and Utilities',
 'OPEX', 'DEBIT'),

('6106', 'Professional Services',
 'OPEX', 'DEBIT'),

('6107', 'Travel and Training',
 'OPEX', 'DEBIT'),

('6108', 'Other Operating Expenses',
 'OPEX', 'DEBIT'),


-- Depreciation and Amortization

('7101', 'Depreciation Expense',
 'DEPRECIATION_AMORTIZATION', 'DEBIT'),

('7102', 'Amortization Expense',
 'DEPRECIATION_AMORTIZATION', 'DEBIT'),


-- Financial Result

('8101', 'Interest Income',
 'FINANCIAL_RESULT', 'CREDIT'),

('8102', 'Interest Expense',
 'FINANCIAL_RESULT', 'DEBIT'),

('8103', 'Foreign Exchange Gains',
 'FINANCIAL_RESULT', 'CREDIT'),

('8104', 'Foreign Exchange Losses',
 'FINANCIAL_RESULT', 'DEBIT'),


-- Income Taxes

('9101', 'Current Income Tax',
 'INCOME_TAXES', 'DEBIT'),

('9102', 'Deferred Income Tax Expense',
 'INCOME_TAXES', 'DEBIT')


ON CONFLICT (account_code)

DO UPDATE SET

    account_name = EXCLUDED.account_name,

    statement_group = EXCLUDED.statement_group,

    normal_balance = EXCLUDED.normal_balance

WHERE (
    target.account_name,
    target.statement_group,
    target.normal_balance
)

IS DISTINCT FROM (
    EXCLUDED.account_name,
    EXCLUDED.statement_group,
    EXCLUDED.normal_balance
);