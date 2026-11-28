-- Newer order version + a brand-new order, both entirely synthetic.
INSERT INTO raw.orders_ingest
 (order_id,customer_id,customer_name,amount_text,updated_at,source_batch)
VALUES
 ('1001','C01','Alicia Example','120.00','2026-02-01 09:00','incremental'),
 ('1005','C03','Chris Demo','50.00','2026-02-02 10:00','incremental');
