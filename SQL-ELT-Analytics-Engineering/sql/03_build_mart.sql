-- Customer grain: one SCD2 version per customer and recorded name change.
-- Fact grain: one current accepted version per order_id.
-- The fact references the CURRENT dimension version (current-state analytics).
-- For historical as-of slicing, implement event-time SCD2 linkage separately.
BEGIN;
CREATE TEMP TABLE customer_snapshot ON COMMIT DROP AS
SELECT DISTINCT ON (customer_id)
 customer_id, customer_name
FROM staging.orders_clean
ORDER BY customer_id, updated_at DESC, source_ingest_id DESC;

-- Both statements use a single transaction timestamp for nonoverlapping versions.
UPDATE mart.dim_customer_scd2 AS d
SET is_current=false, valid_to=transaction_timestamp()
FROM customer_snapshot s
WHERE d.customer_id=s.customer_id AND d.is_current
  AND d.customer_name IS DISTINCT FROM s.customer_name;

INSERT INTO mart.dim_customer_scd2
 (customer_id,customer_name,valid_from,valid_to,is_current)
SELECT s.customer_id,s.customer_name,transaction_timestamp(),NULL,true
FROM customer_snapshot s
WHERE NOT EXISTS (
 SELECT 1 FROM mart.dim_customer_scd2 d
 WHERE d.customer_id=s.customer_id AND d.is_current
);

INSERT INTO mart.fact_order
 (order_id,customer_sk,amount,updated_at,source_ingest_id)
SELECT o.order_id,d.customer_sk,o.amount,o.updated_at,o.source_ingest_id
FROM staging.orders_clean o
JOIN mart.dim_customer_scd2 d
 ON d.customer_id=o.customer_id AND d.is_current
ON CONFLICT (order_id) DO UPDATE SET
 customer_sk=EXCLUDED.customer_sk,
 amount=EXCLUDED.amount,
 updated_at=EXCLUDED.updated_at,
 source_ingest_id=EXCLUDED.source_ingest_id
WHERE mart.fact_order.customer_sk IS DISTINCT FROM EXCLUDED.customer_sk
 OR (EXCLUDED.updated_at, EXCLUDED.source_ingest_id)
  > (mart.fact_order.updated_at,mart.fact_order.source_ingest_id);
COMMIT;
