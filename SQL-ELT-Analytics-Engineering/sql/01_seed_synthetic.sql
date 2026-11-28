-- Seed six synthetic raw records (4 valid versions + 2 invalid).
-- This file is intended for a fresh demo database.
INSERT INTO raw.orders_ingest
 (order_id,customer_id,customer_name,amount_text,updated_at,source_batch)
VALUES
 ('1001','C01','Alice Example','100.00','2026-01-01 09:00','initial'),
 ('1002','C02','Bob Sample','200.00','2026-01-02 09:00','initial'),
 ('1003','C01','Alice Example','80.00','2026-01-03 09:00','initial'),
 ('1002','C02','Bob Sample','180.00','2025-12-31 09:00','initial_old_version'),
 (NULL,'C03','Chris Demo','40.00','2026-01-04 09:00','invalid_missing_key'),
 ('1004','C04','Dana Test','not-a-number','2026-01-04 09:00','invalid_amount');
