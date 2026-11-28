# Twelve-week implementation map

This maps the training plan to project folders and deliverables. **A checked-in example is not the same as verified production experience.**

| Week | Topic | File / deliverable | Status |
|---|---|---|---|
| 1 | SQL reconciliation and joins | `sql/06_reconciliation.sql` | Example included |
| 2 | Window functions and deduplication | `sql/02_incremental_staging.sql` | Example included |
| 3 | Source vs target control totals | `sql/05_data_quality_tests.sql` | Example included |
| 4 | Power Query Merge comparison | `docs/power-query-extension.md` | Planned extension |
| 5 | Grain and star schema | `docs/architecture.md` | Documented |
| 6 | SCD Type 2 | `sql/03_build_mart.sql` | Current-state demo |
| 7 | Raw → Staging → Mart | `sql/00_schema.sql`, `02_...`, `03_...` | Example included |
| 8 | Incremental UPSERT | `sql/04_incremental_batch.sql` | Example included |
| 9 | Data quality tests | `sql/05_data_quality_tests.sql` | Example included |
| 10 | Lakehouse | `lakehouse/databricks_sql_example.sql` | Optional reference; not executed by CI |
| 11 | Automated execution | `.github/workflows/sql-elt-demo.yml` | CI config; run not verified |
| 12 | Documentation + interview | `README.md` | Draft included |

## Learning proof checklist

- Run the GitHub Actions workflow, note the URL of a successful run.
- Screenshot the reconciliation output (synthetic data).
- Explain why `ROW_NUMBER()` is better than `DISTINCT` for latest-record selection.
- Demonstrate rerunning staging/mart without changed order counts.
- Explain the current-state vs as-of SCD2 distinction.
- Add a sanitized Power BI semantic model screenshot and a B1 English explanation.
