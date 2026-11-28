-- PostgreSQL 15+. Synthetic portfolio demo only.
CREATE SCHEMA IF NOT EXISTS raw;
CREATE SCHEMA IF NOT EXISTS staging;
CREATE SCHEMA IF NOT EXISTS mart;
CREATE SCHEMA IF NOT EXISTS audit;

CREATE TABLE IF NOT EXISTS raw.orders_ingest (
    ingest_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id TEXT,
    customer_id TEXT,
    customer_name TEXT,
    amount_text TEXT,
    updated_at TIMESTAMP,
    source_batch TEXT NOT NULL,
    ingested_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_orders_raw_version
 ON raw.orders_ingest(order_id, updated_at DESC, ingest_id DESC);

CREATE TABLE IF NOT EXISTS staging.orders_clean (
    order_id TEXT PRIMARY KEY,
    customer_id TEXT NOT NULL,
    customer_name TEXT NOT NULL,
    amount NUMERIC(14,2) NOT NULL CHECK (amount >= 0),
    updated_at TIMESTAMP NOT NULL,
    source_ingest_id BIGINT NOT NULL UNIQUE
);
CREATE TABLE IF NOT EXISTS mart.dim_customer_scd2 (
    customer_sk BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id TEXT NOT NULL,
    customer_name TEXT NOT NULL,
    valid_from TIMESTAMPTZ NOT NULL,
    valid_to TIMESTAMPTZ,
    is_current BOOLEAN NOT NULL DEFAULT true,
    CONSTRAINT ck_customer_range CHECK (valid_to IS NULL OR valid_to >= valid_from)
);
CREATE UNIQUE INDEX IF NOT EXISTS ux_current_customer
 ON mart.dim_customer_scd2(customer_id) WHERE is_current;
CREATE TABLE IF NOT EXISTS mart.fact_order (
    order_id TEXT PRIMARY KEY,
    customer_sk BIGINT NOT NULL REFERENCES mart.dim_customer_scd2(customer_sk),
    amount NUMERIC(14,2) NOT NULL,
    updated_at TIMESTAMP NOT NULL,
    source_ingest_id BIGINT NOT NULL
);
CREATE TABLE IF NOT EXISTS audit.pipeline_runs (
    run_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    run_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    raw_rows BIGINT NOT NULL,
    accepted_orders BIGINT NOT NULL,
    rejected_rows BIGINT NOT NULL,
    fact_orders BIGINT NOT NULL,
    fact_amount NUMERIC(18,2) NOT NULL
);
