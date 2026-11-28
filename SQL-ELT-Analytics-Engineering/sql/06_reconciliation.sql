-- Why did a source record not become a fact? Examples and control totals.
-- Includes older duplicate versions and invalid source records.
WITH classified AS (
 SELECT r.*,
 CASE
  WHEN r.order_id IS NULL OR btrim(coalesce(r.order_id,''))='' THEN 'MISSING_KEY'
  WHEN r.amount_text IS NULL OR r.amount_text !~ '^[0-9]{1,12}(\.[0-9]{1,2})?$' THEN 'INVALID_AMOUNT'
  WHEN r.customer_id IS NULL OR btrim(coalesce(r.customer_id,''))='' THEN 'MISSING_CUSTOMER'
  WHEN r.updated_at IS NULL THEN 'MISSING_TIMESTAMP'
  WHEN s.source_ingest_id <> r.ingest_id THEN 'SUPERSEDED_VERSION'
  WHEN f.order_id IS NULL THEN 'MISSING_IN_MART'
  ELSE 'MATCHED'
 END AS resolution
 FROM raw.orders_ingest r
 LEFT JOIN staging.orders_clean s ON s.order_id=r.order_id
 LEFT JOIN mart.fact_order f ON f.order_id=s.order_id
)
SELECT resolution,count(*) AS row_count
FROM classified GROUP BY resolution ORDER BY resolution;

SELECT 'staging' AS layer,count(*) AS rows,coalesce(sum(amount),0) AS total
FROM staging.orders_clean
UNION ALL
SELECT 'mart',count(*),coalesce(sum(amount),0)
FROM mart.fact_order;
