# SQL ELT & Analytics Engineering — End-to-End Portfolio Project

**Stack:** PostgreSQL 16 · SQL · Star Schema · SCD Type 2 · Data Quality · Reconciliation · GitHub Actions · Optional Databricks / Delta Lake

**Status:** Reproducible synthetic-data project with SQL and CI workflow checked in. A successful GitHub Actions execution and a Databricks deployment have **not** been verified yet.

## Problem

Operational data arrives with duplicate order versions, missing keys, invalid amounts, and changing customer attributes. Reporting directly on raw data may inflate KPIs, hide errors, or lose history.

## Solution

Build a small, inspectable SQL-first analytics pipeline that:
1. Preserves raw order events.
2. Validates records and selects the latest valid version per order.
3. Uses incremental `INSERT ... ON CONFLICT` upserts.
4. Builds a current-order fact and SCD Type 2 customer dimension.
5. Reconciles stage vs mart and fails when data-quality tests fail.
6. Records successful run counts and totals.
7. Can be tested manually or on a schedule in GitHub Actions.
8. Includes an **optional, separate** Databricks SQL/Delta Lake pattern.

## Architecture

```text
Synthetic orders
      |
      v
PostgreSQL raw.orders_ingest  (append-only versions)
      |
      v
staging.orders_clean          (validation + ROW_NUMBER + UPSERT)
      |
      +----> mart.dim_customer_scd2  (customer history)
      |                 |
      +-----------------+----> mart.fact_order  (one row per current order)
                                  |
                                  v
                       SQL quality assertions + reconciliation
                                  |
                                  v
                          Power BI-ready mart
```

Optional conceptual lakehouse path: **Delta Bronze → Silver (MERGE) → Gold (daily aggregates)**. This optional SQL is **not** executed by the PostgreSQL workflow.

## Repository structure

```text
SQL-ELT-Analytics-Engineering/
├── README.md
├── sql/
│   ├── 00_schema.sql
│   ├── 01_seed_synthetic.sql
│   ├── 02_incremental_staging.sql
│   ├── 03_build_mart.sql
│   ├── 04_incremental_batch.sql
│   ├── 05_data_quality_tests.sql
│   └── 06_reconciliation.sql
├── docs/
│   ├── architecture.md
│   ├── 12-week-roadmap.md
│   └── power-query-extension.md
└── lakehouse/
    └── databricks_sql_example.sql

Shared automation at repo root:
.github/workflows/sql-elt-demo.yml
```

## How to run locally (PostgreSQL 15+)

Create an **empty** PostgreSQL database named `portfolio` (or use another empty demo database), then run the commands below from inside this project folder. The SQL seed script inserts demo records, so run the seed **once** per fresh database.

```bash
createdb portfolio
export PGDATABASE=portfolio
psql -v ON_ERROR_STOP=1 -f sql/00_schema.sql
psql -v ON_ERROR_STOP=1 -f sql/01_seed_synthetic.sql
psql -v ON_ERROR_STOP=1 -f sql/02_incremental_staging.sql
psql -v ON_ERROR_STOP=1 -f sql/03_build_mart.sql

# Newer order + new customer/order.
psql -v ON_ERROR_STOP=1 -f sql/04_incremental_batch.sql
psql -v ON_ERROR_STOP=1 -f sql/02_incremental_staging.sql
psql -v ON_ERROR_STOP=1 -f sql/03_build_mart.sql

# Re-run processing without new raw data to demonstrate no duplicated facts.
psql -v ON_ERROR_STOP=1 -f sql/02_incremental_staging.sql
psql -v ON_ERROR_STOP=1 -f sql/03_build_mart.sql

psql -v ON_ERROR_STOP=1 -f sql/05_data_quality_tests.sql
psql -v ON_ERROR_STOP=1 -f sql/06_reconciliation.sql
```

For Windows PowerShell, set `$env:PGDATABASE = "portfolio"` instead of `export`. PostgreSQL client utilities must be on PATH.

**Expected synthetic checks** (calculated from the included seed, not claimed from an observed CI run):

| Metric | Expected |
|---|---:|
| Accepted latest orders | 4 |
| Fact total | 450.00 |
| Invalid raw records | 2 |
| Tracked versions for customer C01 | 2 |
| Fact duplicates after rerun | 0 |

## How to run in GitHub Actions

Go to **Actions → SQL ELT Demo CI → Run workflow**. The workflow also runs on pushes affecting this project and is scheduled weekly. It creates a fresh PostgreSQL service, runs the initial and incremental samples, tests an unchanged rerun, and fails on SQL errors.

**Important:** Each CI run starts with a fresh database. Scheduled CI therefore *tests reproducibility*; it does not incrementally update a persistent production database. For a real pipeline, add persistent credentials, secure secret management, alerting and operational checkpoints.

## Key technical decisions

- **Grain:** one current row per order in `mart.fact_order`; one customer version per row in `mart.dim_customer_scd2`.
- **Latest row:** `ROW_NUMBER()` with deterministic `ingest_id` tie-breaker.
- **Incremental load:** `ON CONFLICT` only updates when the new version is later.
- **Data quality:** keys, duplicates, FK links, totals, SCD2 current version.
- **Historical nuance:** customer attribute history is preserved, but the order fact references the *current* dimension version; time-correct as-of facts are a documented future extension.
- **Confidentiality:** all example records are fictional. No company datasets, patient records, private bank transactions or credentials.

## Deliverables by learning week

See [12-week roadmap](docs/12-week-roadmap.md) for SQL reconciliation, modeling, SCD2, incremental loads, quality checks, lakehouse patterns and automation. The [architecture document](docs/architecture.md) contains the data contracts and limitations.

## Interview summary (B1)

> I built a SQL data pipeline using PostgreSQL and synthetic order data. I loaded raw records, cleaned duplicates, and used incremental updates. Then I created a fact table and a customer dimension with change history. I added quality tests, reconciliation queries, and a GitHub Actions workflow. I also documented how to move the architecture to a lakehouse.

*This is a portfolio demonstration; production deployments and independently measured performance improvements are not claimed.*
