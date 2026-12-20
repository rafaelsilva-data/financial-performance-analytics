
-- Project: Financial Performance Analytics
-- Layer: Core
-- Author: Rafael Silva

CREATE TABLE IF NOT EXISTS core.dim_currency (

    currency_code VARCHAR(3) PRIMARY KEY,

    currency_name VARCHAR(100) NOT NULL,

    currency_symbol VARCHAR(10) NOT NULL,

    decimal_places SMALLINT NOT NULL DEFAULT 2,

    CONSTRAINT chk_currency_code
        CHECK (currency_code ~ '^[A-Z]{3}$'),

    CONSTRAINT chk_currency_decimal_places
        CHECK (decimal_places BETWEEN 0 AND 8)

);

INSERT INTO core.dim_currency (
    currency_code,
    currency_name,
    currency_symbol,
    decimal_places
)
VALUES
    ('USD', 'US Dollar', '$', 2),
    ('BRL', 'Brazilian Real', 'R$', 2)

ON CONFLICT (currency_code)
DO UPDATE SET
    currency_name = EXCLUDED.currency_name,
    currency_symbol = EXCLUDED.currency_symbol,
    decimal_places = EXCLUDED.decimal_places;

COMMENT ON TABLE core.dim_currency IS
    'Currency reference dimension';
