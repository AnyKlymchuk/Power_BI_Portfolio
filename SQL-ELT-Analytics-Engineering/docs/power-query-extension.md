# Power Query Merge extension (planned)

This extension is intentionally documentation-only; no PBIX or M query is claimed as implemented.

1. Load `mart.fact_order` and a synthetic orders control extract.
2. Merge using `order_id`; use Left Anti to find source-only orders and Right Anti for target-only orders.
3. Group each side by month; compare order counts and total amount.
4. Check calendar relationships and confirm that changing the year slicer changes expected visuals.
5. Publish anonymized before/after screenshots and exact M code only after testing.
