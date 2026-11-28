-- OPTIONAL Databricks SQL / Delta Lake translation (NOT executed by GitHub Actions).
-- Uses fictional data and does not claim deployment.
CREATE SCHEMA IF NOT EXISTS demo_bronze;
CREATE SCHEMA IF NOT EXISTS demo_silver;
CREATE SCHEMA IF NOT EXISTS demo_gold;

CREATE TABLE IF NOT EXISTS demo_bronze.orders (
  order_id STRING, customer_id STRING, amount DECIMAL(14,2), updated_at TIMESTAMP
) USING DELTA;

CREATE TABLE IF NOT EXISTS demo_silver.orders (
  order_id STRING, customer_id STRING, amount DECIMAL(14,2), updated_at TIMESTAMP
) USING DELTA;

MERGE INTO demo_silver.orders AS target
USING (
  SELECT order_id, customer_id, amount, updated_at FROM (
    SELECT *, ROW_NUMBER() OVER (
      PARTITION BY order_id ORDER BY updated_at DESC
    ) AS rn
    FROM demo_bronze.orders
    WHERE order_id IS NOT NULL AND amount IS NOT NULL
  ) WHERE rn=1
) AS source
ON target.order_id = source.order_id
WHEN MATCHED AND source.updated_at > target.updated_at
 THEN UPDATE SET *
WHEN NOT MATCHED THEN INSERT *;

CREATE OR REPLACE VIEW demo_gold.daily_sales AS
SELECT CAST(updated_at AS DATE) AS order_date,
       COUNT(*) AS order_count,
       SUM(amount) AS revenue
FROM demo_silver.orders GROUP BY CAST(updated_at AS DATE);
