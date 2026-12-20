
<h1 align="center">FINANCIAL PERFORMANCE ANALYTICS</h1>

<p align="center">
  <strong>Multi-Currency Financial Intelligence Platform</strong>
</p>

<p align="center">
  Financial Analytics · Data Engineering · Business Intelligence
</p>

<p align="center">
  <img alt="PostgreSQL" src="https://img.shields.io/badge/PostgreSQL-19-336791?style=flat-square&logo=postgresql&logoColor=white">
  <img alt="Python" src="https://img.shields.io/badge/Python-3.15-3776AB?style=flat-square&logo=python&logoColor=white">
  <img alt="Power BI" src="https://img.shields.io/badge/Power_BI-F2C811?style=flat-square&logo=powerbi&logoColor=black">
  <img alt="SQL" src="https://img.shields.io/badge/SQL-7C3AED?style=flat-square">
  <img alt="Status" src="https://img.shields.io/badge/Status-In_Development-64748B?style=flat-square">
</p>

---

## Overview

Financial Performance Analytics is an end-to-end Business
Intelligence project designed to support corporate financial
performance analysis through data engineering, relational
databases and analytical dashboards.

The solution will integrate synthetic financial information
with historical exchange rates from the Central Bank of Brazil
(BCB PTAX API), enabling multi-currency reporting in USD and BRL.

## Business Objectives

- Financial performance monitoring
- Income statement analysis
- Budget versus actual analysis
- Cost and expense monitoring
- Profitability and margin analysis
- Foreign exchange impact analysis
- Data quality and governance

## Data Architecture

```mermaid
flowchart TD
    A[BCB PTAX API] --> C[Python Ingestion]
    B[Synthetic Financial Data] --> C
    C --> D[PostgreSQL Staging]
    D --> E[PostgreSQL Core]
    E --> F[Analytical Data Mart]
    F --> G[Power BI Semantic Model]
    G --> H[Financial Dashboards]
    C -.-> I[Audit Layer]
    E -.-> I
```

## Technology Stack

| Technology | Purpose |
|---|---|
| PostgreSQL | Relational database |
| SQL | Data transformation and modeling |
| Python | Data ingestion and automation |
| BCB PTAX API | Historical exchange rates |
| Psycopg | Database connectivity |
| Pandas | Data processing |
| Pytest | Automated testing |
| Power BI | Business intelligence |
| Git and GitHub | Version control |

## Database Layers

| Schema | Responsibility |
|---|---|
| staging | Raw data ingestion |
| core | Validated business data |
| mart | Analytical models and views |
| audit | Execution logs and quality controls |

## Access Control

| Role | Responsibility |
|---|---|
| finance_admin | Project administration |
| finance_etl | Data pipeline operations |
| finance_reader | Analytical data consumption |

## Development Status

- [x] Database architecture
- [x] Database roles and schema permissions
- [x] Python environment
- [x] Database connectivity
- [ ] BCB PTAX API integration
- [ ] Exchange rate pipeline
- [ ] Synthetic financial dataset
- [ ] Financial data mart
- [ ] Power BI semantic model
- [ ] Financial dashboards
- [ ] Quality assurance
- [ ] Technical documentation
- [ ] Production release

## Data Sources

- Synthetic financial data
- Central Bank of Brazil — BCB PTAX API (planned)

## Author

**Rafael Silva**

Data Analytics & Business Intelligence

[LinkedIn](https://www.linkedin.com/in/rafaelsilva-data/)
