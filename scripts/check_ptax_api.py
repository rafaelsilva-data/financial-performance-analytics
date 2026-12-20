
"""
Project: Financial Performance Analytics
Module: Exchange Rate Pipeline
Script: PTAX API connectivity check
Author: Rafael Silva
"""

import os
import json
from pathlib import Path

import requests
from dotenv import load_dotenv


# Load environment variables
PROJECT_ROOT = Path(__file__).resolve().parents[1]
load_dotenv(PROJECT_ROOT / ".env")


def main():

    # API configuration
    base_url = os.environ["PTAX_BASE_URL"]
    currency = os.environ["BASE_CURRENCY"]

    endpoint = (
        f"{base_url}/CotacaoMoedaPeriodo"
        "(moeda=@moeda,dataInicial=@dataInicial,"
        "dataFinalCotacao=@dataFinalCotacao)"
    )

    # Request parameters
    params = {
        "@moeda": f"'{currency}'",
        "@dataInicial": "'01-01-2025'",
        "@dataFinalCotacao": "'01-31-2025'",
        "$format": "json",
        "$top": 1000,
    }

    print("Connecting to BCB PTAX API...")

    # HTTP request
    response = requests.get(
        endpoint,
        params=params,
        timeout=30,
    )

    response.raise_for_status()

    # Parse JSON response
    payload = response.json()
    records = payload["value"]

    if not records:
        raise RuntimeError("No exchange rate records returned.")

    if payload.get("@odata.nextLink") or len(records) >= 1000:
        raise RuntimeError("Additional API pagination required.")

    # Identify closing bulletins
    closing_records = [
        record
        for record in records
        if record.get("tipoBoletim") == "Fechamento"
    ]

    if not closing_records:
        raise RuntimeError("No closing bulletins returned.")

    # Save raw API response locally
    output_path = (
        PROJECT_ROOT / "data" / "raw" /
        "ptax_usd_2025_01.json"
    )

    output_path.parent.mkdir(
        parents=True,
        exist_ok=True,
    )

    output_path.write_bytes(response.content)

    # Display results
    print("API connection successful.")
    print(f"HTTP Status: {response.status_code}")
    print(f"Currency: {currency}")
    print(f"Total records: {len(records)}")
    print(f"Closing records: {len(closing_records)}")

    print("\nFirst closing record:")

    print(
        json.dumps(
            closing_records[0],
            indent=4,
            ensure_ascii=False,
        )
    )

    print(f"\nRaw data saved to: {output_path}")


if __name__ == "__main__":
    main()
