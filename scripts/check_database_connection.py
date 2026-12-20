
"""
Project: Financial Performance Analytics
Module: Database Connectivity
Author: Rafael Silva
"""

import os
from pathlib import Path

import psycopg
from dotenv import load_dotenv


# Load environment variables
PROJECT_ROOT = Path(__file__).resolve().parents[1]
load_dotenv(PROJECT_ROOT / ".env")


def main():

    # Database configuration
    config = {
        "host": os.environ["DB_HOST"],
        "port": int(os.environ["DB_PORT"]),
        "dbname": os.environ["DB_NAME"],
        "user": os.environ["DB_USER"],
        "password": os.environ["DB_PASSWORD"],
        "connect_timeout": 10,
    }

    # Establish database connection
    with psycopg.connect(**config) as connection:

        with connection.cursor() as cursor:

            cursor.execute("""
                SELECT
                    current_database(),
                    current_user,
                    version(),
                    NOW();
            """)

            database, username, version, server_time = (
                cursor.fetchone()
            )

            if database != "financial_analytics":
                raise RuntimeError("Unexpected database")

            if username != "finance_etl":
                raise RuntimeError("Unexpected database user")

            print("Database connection successful.")
            print(f"Database: {database}")
            print(f"User: {username}")
            print(f"Server: {version}")
            print(f"Server datetime: {server_time}")


if __name__ == "__main__":
    main()
