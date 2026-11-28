-- Fail CI with a PostgreSQL exception when a test fails.
DO $checks$
DECLARE
  v_bad BIGINT;
  v_rows BIGINT;
  v_total NUMERIC(14,2);
BEGIN
 SELECT count(*) INTO v_bad FROM staging.orders_clean
 WHERE order_id IS NULL OR customer_id IS NULL OR amount IS NULL
    OR amount < 0 OR updated_at IS NULL;
 IF v_bad <> 0 THEN RAISE EXCEPTION 'DQ: invalid staging rows=%',v_bad; END IF;

 SELECT count(*) INTO v_bad FROM (
    SELECT order_id FROM staging.orders_clean GROUP BY order_id HAVING count(*) > 1
 ) t;
 IF v_bad <> 0 THEN RAISE EXCEPTION 'DQ: duplicate order keys=%',v_bad; END IF;

 SELECT count(*) INTO v_bad FROM mart.fact_order f
 LEFT JOIN mart.dim_customer_scd2 d ON d.customer_sk=f.customer_sk
 WHERE d.customer_sk IS NULL;
 IF v_bad <> 0 THEN RAISE EXCEPTION 'DQ: orphan facts=%',v_bad; END IF;

 SELECT count(*) INTO v_bad FROM (
 SELECT customer_id FROM mart.dim_customer_scd2
 WHERE is_current GROUP BY customer_id HAVING count(*) <> 1
 ) t;
 IF v_bad <> 0 THEN RAISE EXCEPTION 'DQ: duplicate active customers=%',v_bad; END IF;

 SELECT count(*) INTO v_bad FROM staging.orders_clean o
 LEFT JOIN mart.fact_order f ON f.order_id=o.order_id
 WHERE f.order_id IS NULL OR f.amount IS DISTINCT FROM o.amount
    OR f.source_ingest_id IS DISTINCT FROM o.source_ingest_id;
 IF v_bad <> 0 THEN RAISE EXCEPTION 'DQ: staging/fact mismatches=%',v_bad; END IF;

 SELECT count(*),coalesce(sum(amount),0) INTO v_rows,v_total FROM mart.fact_order;
 IF v_rows <> 4 OR v_total <> 450.00 THEN
    RAISE EXCEPTION 'DQ: expected 4 orders and 450.00, got % / %',v_rows,v_total;
 END IF;

 SELECT count(*) INTO v_bad FROM mart.dim_customer_scd2
 WHERE customer_id='C01';
 IF v_bad <> 2 THEN RAISE EXCEPTION 'DQ: expected two C01 SCD2 versions, got %',v_bad; END IF;

 SELECT count(*) INTO v_bad FROM mart.dim_customer_scd2
 WHERE customer_id='C01' AND is_current AND customer_name='Alicia Example';
 IF v_bad <> 1 THEN RAISE EXCEPTION 'DQ: C01 current name not updated'; END IF;
END $checks$;

-- Populate a simple audit record for the successful execution.
INSERT INTO audit.pipeline_runs(raw_rows,accepted_orders,rejected_rows,fact_orders,fact_amount)
SELECT
 (SELECT count(*) FROM raw.orders_ingest),
 (SELECT count(*) FROM staging.orders_clean),
 (SELECT count(*) FROM raw.orders_ingest r
  WHERE r.order_id IS NULL OR btrim(coalesce(r.order_id,''))=''
     OR r.customer_id IS NULL OR btrim(coalesce(r.customer_id,''))=''
     OR r.customer_name IS NULL OR btrim(coalesce(r.customer_name,''))=''
     OR r.updated_at IS NULL
     OR r.amount_text IS NULL
     OR r.amount_text !~ '^[0-9]{1,12}(\.[0-9]{1,2})?$'),
 count(*),coalesce(sum(amount),0)
FROM mart.fact_order;
