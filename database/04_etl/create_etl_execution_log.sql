
-- Project: Financial Performance Analytics
-- Layer: Audit
-- Author: Rafael Silva

CREATE TABLE IF NOT EXISTS audit.etl_execution_log (

    execution_id BIGINT GENERATED ALWAYS AS IDENTITY
        PRIMARY KEY,

    pipeline_name VARCHAR(100) NOT NULL,

    status VARCHAR(20) NOT NULL DEFAULT 'RUNNING',

    started_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    finished_at TIMESTAMPTZ,

    records_extracted INTEGER NOT NULL DEFAULT 0,

    records_loaded INTEGER NOT NULL DEFAULT 0,

    error_message TEXT,

    CONSTRAINT chk_etl_status
        CHECK (
            status IN ('RUNNING', 'SUCCESS', 'FAILED')
        ),

    CONSTRAINT chk_etl_record_counts
        CHECK (
            records_extracted >= 0
            AND records_loaded >= 0
        ),

    CONSTRAINT chk_etl_execution_time
        CHECK (
            finished_at IS NULL
            OR finished_at >= started_at
        ),

    CONSTRAINT chk_etl_completion
        CHECK (
            (status = 'RUNNING' AND finished_at IS NULL)
            OR
            (status IN ('SUCCESS', 'FAILED')
             AND finished_at IS NOT NULL)
        )

);

COMMENT ON TABLE audit.etl_execution_log IS
    'Execution history and monitoring of ETL pipelines';
