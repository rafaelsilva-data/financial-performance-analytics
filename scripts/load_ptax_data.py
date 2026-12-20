
"""
Project: Financial Performance Analytics
Module: Exchange Rate Pipeline
Script: PTAX data ingestion
Author: Rafael Silva
"""

import argparse
import calendar
import os

from datetime import date, datetime, timedelta
from pathlib import Path
from zoneinfo import ZoneInfo

import psycopg
import requests

from dotenv import load_dotenv
from psycopg.types.json import Jsonb
from requests.adapters import HTTPAdapter
from urllib3.util.retry import Retry


# Project configuration
PROJECT_ROOT = Path(__file__).resolve().parents[1]
load_dotenv(PROJECT_ROOT / ".env")

RAW_PATH = PROJECT_ROOT / "data" / "raw"

PIPELINE_NAME = "ptax_exchange_rate_ingestion"


def get_db_config():

    return {
        "host": os.environ["DB_HOST"],
        "port": int(os.environ["DB_PORT"]),
        "dbname": os.environ["DB_NAME"],
        "user": os.environ["DB_USER"],
        "password": os.environ["DB_PASSWORD"],
        "connect_timeout": 10,
    }


def get_monthly_periods(start_date, end_date):

    current_date = start_date

    while current_date <= end_date:

        last_day = calendar.monthrange(
            current_date.year,
            current_date.month,
        )[1]

        month_end = date(
            current_date.year,
            current_date.month,
            last_day,
        )

        period_end = min(month_end, end_date)

        yield current_date, period_end

        current_date = period_end + timedelta(days=1)


def create_http_session():

    retry = Retry(
        total=3,
        backoff_factor=1,
        status_forcelist=[429, 500, 502, 503, 504],
        allowed_methods=["GET"],
    )

    session = requests.Session()

    session.mount(
        "https://",
        HTTPAdapter(max_retries=retry),
    )

    return session


def extract_ptax(session, start_date, end_date):

    base_currency = os.environ["BASE_CURRENCY"]
    target_currency = os.environ["TARGET_CURRENCY"]

    if (base_currency, target_currency) != ("USD", "BRL"):
        raise ValueError("Expected USD/BRL currency pair.")

    endpoint = (
        f"{os.environ['PTAX_BASE_URL']}/CotacaoMoedaPeriodo"
        "(moeda=@moeda,dataInicial=@dataInicial,"
        "dataFinalCotacao=@dataFinalCotacao)"
    )

    params = {
        "@moeda": f"'{base_currency}'",
        "@dataInicial": f"'{start_date:%m-%d-%Y}'",
        "@dataFinalCotacao": f"'{end_date:%m-%d-%Y}'",
        "$format": "json",
        "$top": 1000,
    }

    response = session.get(
        endpoint,
        params=params,
        timeout=30,
    )

    response.raise_for_status()

    payload = response.json()
    records = payload["value"]

    if payload.get("@odata.nextLink") or len(records) >= 1000:
        raise RuntimeError("API pagination required.")

    rows = []
    keys = set()

    for record in records:

        quotation_timestamp = datetime.fromisoformat(
            record["dataHoraCotacao"]
        )

        bulletin_type = record["tipoBoletim"]

        if not (
            start_date
            <= quotation_timestamp.date()
            <= end_date
        ):
            raise ValueError("Quotation outside requested period.")

        key = (
            base_currency,
            target_currency,
            quotation_timestamp,
            bulletin_type,
        )

        if key in keys:
            raise ValueError("Duplicate quotation in API response.")

        keys.add(key)

        rows.append((
            *key,
            Jsonb(record),
        ))

    RAW_PATH.mkdir(
        parents=True,
        exist_ok=True,
    )

    filename = (
        f"ptax_{base_currency.lower()}_"
        f"{start_date}_{end_date}.json"
    )

    output_path = RAW_PATH / filename
    output_path.write_bytes(response.content)

    print(
        f"Extracted {start_date} to {end_date}: "
        f"{len(rows)} records"
    )

    return rows


UPSERT_SQL = """
    INSERT INTO staging.ptax_raw AS raw (
        base_currency,
        target_currency,
        quotation_timestamp,
        bulletin_type,
        payload
    )
    VALUES (%s, %s, %s, %s, %s)

    ON CONFLICT (
        base_currency,
        target_currency,
        quotation_timestamp,
        bulletin_type
    )
    DO UPDATE SET
        payload = EXCLUDED.payload,
        ingested_at = NOW()

    WHERE raw.payload IS DISTINCT FROM EXCLUDED.payload;
"""


def run_pipeline(start_date, end_date):

    rows = []

    with psycopg.connect(
        **get_db_config(),
        autocommit=True,
    ) as connection:

        execution_id = connection.execute(
            """
            INSERT INTO audit.etl_execution_log (
                pipeline_name
            )
            VALUES (%s)
            RETURNING execution_id;
            """,
            (PIPELINE_NAME,),
        ).fetchone()[0]

        try:

            with create_http_session() as session:

                for period_start, period_end in get_monthly_periods(
                    start_date,
                    end_date,
                ):

                    batch = extract_ptax(
                        session,
                        period_start,
                        period_end,
                    )

                    rows.extend(batch)

            if not rows:
                raise RuntimeError("No records extracted.")

            with connection.transaction():

                with connection.cursor() as cursor:

                    cursor.executemany(
                        UPSERT_SQL,
                        rows,
                    )

                    records_loaded = cursor.rowcount

                    cursor.execute(
                        """
                        UPDATE audit.etl_execution_log
                        SET
                            status = 'SUCCESS',
                            finished_at = NOW(),
                            records_extracted = %s,
                            records_loaded = %s
                        WHERE execution_id = %s;
                        """,
                        (
                            len(rows),
                            records_loaded,
                            execution_id,
                        ),
                    )

            print("\nPipeline completed successfully.")
            print(f"Execution ID: {execution_id}")
            print(f"Records extracted: {len(rows)}")
            print(f"Records inserted or updated: {records_loaded}")

        except Exception as error:

            connection.execute(
                """
                UPDATE audit.etl_execution_log
                SET
                    status = 'FAILED',
                    finished_at = NOW(),
                    records_extracted = %s,
                    records_loaded = 0,
                    error_message = %s
                WHERE execution_id = %s;
                """,
                (
                    len(rows),
                    str(error)[:1000],
                    execution_id,
                ),
            )

            raise


def main():

    yesterday = (
        datetime.now(ZoneInfo("America/Sao_Paulo")).date()
        - timedelta(days=1)
    )

    parser = argparse.ArgumentParser()

    parser.add_argument(
        "--start",
        type=date.fromisoformat,
        default=date.fromisoformat(
            os.environ["PTAX_START_DATE"]
        ),
    )

    parser.add_argument(
        "--end",
        type=date.fromisoformat,
        default=yesterday,
    )

    args = parser.parse_args()

    if args.start > args.end:
        parser.error("Start date must precede end date.")

    if args.end > yesterday:
        parser.error("End date must not exceed yesterday.")

    print("Starting BCB PTAX pipeline...")
    print(f"Start date: {args.start}")
    print(f"End date: {args.end}")

    run_pipeline(args.start, args.end)


if __name__ == "__main__":
    main()
