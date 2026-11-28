-- Reject invalid rows without deleting source data.
-- Pick newest VALID record per business key, using ingest_id to break ties.
-- Only update staging when the incoming version is newer.
BEGIN;
WITH valid_source AS (
 SELECT *,
        amount_text::NUMERIC(14,2) AS amount
 FROM raw.orders_ingest
 WHERE order_id IS NOT NULL
   AND btrim(order_id) <> ''
   AND customer_id IS NOT NULL AND btrim(customer_id) <> ''
   AND customer_name IS NOT NULL AND btrim(customer_name) <> ''
   AND updated_at IS NOT NULL
   AND amount_text ~ '^[0-9]{1,12}(\.[0-9]{1,2})?$'
), ranked AS (
 SELECT *, ROW_NUMBER() OVER (
   PARTITION BY order_id
   ORDER BY updated_at DESC, ingest_id DESC
 ) AS rn
 FROM valid_source
)
INSERT INTO staging.orders_clean
 (order_id,customer_id,customer_name,amount,updated_at,source_ingest_id)
SELECT order_id,customer_id,customer_name,amount,updated_at,ingest_id
FROM ranked WHERE rn=1
ON CONFLICT (order_id) DO UPDATE SET
 customer_id=EXCLUDED.customer_id,
 customer_name=EXCLUDED.customer_name,
 amount=EXCLUDED.amount,
 updated_at=EXCLUDED.updated_at,
 source_ingest_id=EXCLUDED.source_ingest_id
WHERE (EXCLUDED.updated_at, EXCLUDED.source_ingest_id)
    > (staging.orders_clean.updated_at, staging.orders_clean.source_ingest_id);
COMMIT;
