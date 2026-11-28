# Architecture and design decisions

## Stack

| Layer | Technology | Purpose |
|---|---|---|
| Source | Synthetic SQL insert statements | No employer or customer records |
| Raw | PostgreSQL schema `raw` | Append-only order versions and lineage |
| Staging | PostgreSQL schema `staging` | Clean, deduplicate and incremental UPSERT |
| Mart | PostgreSQL schema `mart` | Current order fact + SCD2 customer dimension |
| Quality | SQL assertions, reconciliation | Integrity checks, counts and amount controls |
| Observability | PostgreSQL `audit.pipeline_runs` | Row counts and totals per successful run |
| CI | GitHub Actions + PostgreSQL service | Scheduled and manual smoke test |
| Lakehouse | Optional Databricks SQL reference | Bronze → Silver → Gold pattern |

## Data flow

```mermaid
flowchart LR
  A[Synthetic orders] --> B[Raw append-only]
  B --> C[Staging validation + latest record]
  C --> D[Customer SCD2 dimension]
  C --> E[Current order fact]
  D --> E
  E --> F[Quality checks + reconciliation]
  F --> G[Analytics / Power BI]
  B -. optional port .-> H[Databricks Bronze]
  H --> I[Silver]
  I --> J[Gold]
```

## Grain and keys

- `raw.orders_ingest`: one row per source arrival, unique `ingest_id`; multiple versions per `order_id`.
- `staging.orders_clean`: one latest **valid** row per `order_id`. Business key: `order_id`.
- `mart.dim_customer_scd2`: one row per tracked customer-name version; surrogate key: `customer_sk`, natural key: `customer_id`.
- `mart.fact_order`: one row per current order; primary key `order_id`; foreign key `customer_sk`.
- `audit.pipeline_runs`: one row per successful quality-test run.

## Incremental loading

Rows are ranked with `ROW_NUMBER()` by `updated_at DESC, ingest_id DESC`.
An `INSERT ... ON CONFLICT DO UPDATE ... WHERE` changes the current order only when the input version wins.
Reprocessing the same raw records does not duplicate fact rows. Invalid records remain in raw for investigation.

## SCD Type 2 limitation

Name changes create a new customer version and close the previous version at *load-time*. The current order fact is linked to the **current customer version**, including historical orders. This demo tracks customer attribute history but does **not** claim correct point-in-time attribution of historical facts. An event-time as-of join plus an order event fact would be the next extension.

## Security

Only fictional personal names, IDs and amounts are stored. Do not publish any employer query, medical records, private bank data or connection secrets.

## Test contract

CI starts a fresh PostgreSQL service, applies an initial batch and an incremental batch, runs the pipeline twice after the incremental batch to check rerun behavior, validates 4 orders / 450.00 and 2 SCD2 versions of C01. A real production pipeline needs explicit source watermarking, retries, alerting, atomic batch checkpoints and schema-change handling.
