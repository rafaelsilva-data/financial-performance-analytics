-- Project: Financial Performance Analytics
-- Module: Calendar Dimension
-- Layer: Core
-- Script: create_dim_date.sql
-- Author: Rafael Silva

CREATE TABLE IF NOT EXISTS core.dim_date (

    calendar_date DATE PRIMARY KEY,

    calendar_year SMALLINT NOT NULL,

    calendar_semester SMALLINT NOT NULL,

    calendar_quarter SMALLINT NOT NULL,

    month_number SMALLINT NOT NULL,

    month_name VARCHAR(10) NOT NULL,

    month_short_name VARCHAR(3) NOT NULL,

    year_month VARCHAR(7) NOT NULL,

    year_month_key INTEGER NOT NULL,

    month_start DATE NOT NULL,

    month_end DATE NOT NULL,

    day_of_month SMALLINT NOT NULL,

    day_of_week SMALLINT NOT NULL,

    day_name VARCHAR(10) NOT NULL,

    iso_week SMALLINT NOT NULL,

    iso_year SMALLINT NOT NULL,

    is_weekend BOOLEAN NOT NULL,

    CONSTRAINT chk_calendar_semester
        CHECK (
            calendar_semester BETWEEN 1 AND 2
        ),

    CONSTRAINT chk_calendar_quarter
        CHECK (
            calendar_quarter BETWEEN 1 AND 4
        ),

    CONSTRAINT chk_calendar_month
        CHECK (
            month_number BETWEEN 1 AND 12
        ),

    CONSTRAINT chk_calendar_day
        CHECK (
            day_of_month BETWEEN 1 AND 31
        ),

    CONSTRAINT chk_calendar_day_of_week
        CHECK (
            day_of_week BETWEEN 1 AND 7
        ),

    CONSTRAINT chk_calendar_iso_week
        CHECK (
            iso_week BETWEEN 1 AND 53
        ),

    CONSTRAINT chk_calendar_month_range
        CHECK (
            calendar_date BETWEEN month_start
                AND month_end
        )

);


COMMENT ON TABLE core.dim_date IS
    'Calendar dimension for financial and exchange rate analytics';


COMMENT ON COLUMN core.dim_date.year_month_key IS
    'Numeric YYYYMM key for chronological sorting';


COMMENT ON COLUMN core.dim_date.day_of_week IS
    'ISO weekday number: Monday 1 through Sunday 7';