# Portfolio Project Register — Anna Klymchuk

**Snapshot:** 28 November 2026  
**Repository:** https://github.com/AnyKlymchuk/Power_BI_Portfolio  
**Live website:** https://anyklymchuk.github.io/Power_BI_Portfolio/

This register preserves **all 15 distinct project/case entries currently displayed on the portfolio site's Projects section**, including restored historical entries and newly added cases. It does not delete, replace, or merge the underlying projects.

## Project inventory

| # | Project / case | Category | What it demonstrates | Repository documentation / status |
|---|---|---|---|---|
| 15 | [SQL ELT & Analytics Engineering — End-to-End](SQL-ELT-Analytics-Engineering/) | SQL / Data Engineering | Synthetic raw → staging → mart, UPSERT, SCD2, DQ, reconciliation, GitHub Actions, optional Databricks reference | **README and SQL files verified; CI success not yet verified** |
| 01 | [Power BI Error Fixing — Real Debugging Cases](Power-BI-Troubleshooting/) | Troubleshooting | Year-filter issue, Power Query fixes, refresh errors, SQL/ETL diagnostics; distinguishes reported from verified details | **README verified** |
| 02 | [Dashboard Performance Optimization — 8h → 30min](Power-BI-Performance-Optimization/) | Performance | Consolidation of four fact tables, dimensions, Databricks architecture, faster refresh | **README verified** |
| 03 | ETL Monitoring & Data Quality | ETL / Monitoring | Refresh states, last successful run, duration and missing-data signals | **Website description only**; dedicated README not established |
| 04 | [Python → PostgreSQL ETL Pipeline](Python-PostgreSQL-ETL-Pipeline/) | Data Engineering | Validation, quarantine, idempotent upsert, logging (synthetic data demo) | **README verified** |
| 05 | [Bank Account Reconciliation](Bank-Account-Reconciliation/) | Finance / Reconciliation | Bank vs ledger reconciliation and exception analysis | **README verified**; workflow outline, not a completed production demo |
| 06 | [Business Performance Dashboard](Business-Performance-Dashboard-PowerBI/) | Business Intelligence | Star schema, sales KPIs, DAX and SQL | **README verified** |
| 07 | Agents Performance Dashboard | Power BI Debugging | DateKey parsing, CSV StoreKey delimiter, EmployeeKey schema fixes | **Website description exists**; previously linked folder `Agents-Performance-Dashboard/` README not found |
| 08 | Row-Level Security (RLS) — Static & Dynamic Access | Security | User-to-region permissions, roles and filters | **Website description exists**; previously linked folder `Power-BI-Row-Level-Security/` README not found |
| 09 | Error Search & Fixing in Power BI / Power Query | Troubleshooting | Incorrect prices, missing table references, null-to-text refresh problems | **Detailed website description exists**; no separate folder verified |
| 10 | Database Troubleshooting & Data Validation | SQL / ETL | Missing or duplicate records, SQL loading issues, reconciliation | **Website description exists**; no separate folder verified |
| 11 | Financial Reporting & Automation | Finance | Excel, Power Query, cash flow / P&L / balance-sheet reporting | **Website description exists**; no separate folder verified |
| 12 | Monthly Cash Flow Template | Financial Reporting | Formula-driven cash flow template and monthly balances | **Website description exists**; previously linked `projects/financial-reporting-automation/` README not found |
| 13 | Executive Sales Dashboard | Dashboard | KPIs, budget/actual, field parameters and what-if forecast | **Website description exists**; linked `ceo-dashboard.html` was not found |
| 14 | Laboratory TAT Dashboard | Healthcare Analytics | Turnaround time, delays, SLA and process bottlenecks | **Website description exists**; no dedicated folder verified |

**Status clarification:** “README not found” means the particular checked path is unavailable. It does **not** prove that all project assets have been deleted. They may be in another path or historical commit. The website descriptions were preserved.

## Troubleshooting cases (subcases of 01 and 09, not additional counted projects)

- Dashboard did not respond to changes in the selected year — reported fixed; exact DAX or relationship change not yet documented
- Agents Performance: date parsing, CSV delimiter and employee key schema issues
- Wrong prices in a dataflow: list/table references and business-rule verification
- Refresh failures: missing table dependencies and null-to-text conversion
- SQL / ETL loading: missing rows, duplicates and data-validation checks

These cases can be turned into separately named GitHub folders with sanitized before/after code, reproductions and tested outcomes.

## Preservation rules for future edits

1. **Add a new project in its own folder**, e.g. `Project-Name/README.md`.
2. Add a **new card** to `index.html` without replacing or deleting existing cards.
3. Add the project to this register with a verified link and an accurate status.
4. Keep employer / patient / bank data and credentials out of public repositories.
5. For error-fixing cases, separate reported outcomes from verified root causes and evidence.
6. Before updating the homepage, compare the project headings with this register and ensure none disappeared.

## Other previously discussed portfolio topics — awaiting repository verification

Earlier work discussions also named Sales & Loyalty, HR, Warehouse, P&L, Forecast, CEO / Plan-Fact, Channel, SEO, Sales by Channel, Sales Product and Network Difference reports. **Their names are retained here as a recovery checklist, not counted in the 15 current website cards** because individual published files or locations have not been verified during this audit.

## Next restoration work

Locate older assets through repository history and reinstate missing linked files **without overwriting current work**. For all documented cases, add evidence, anonymized screenshots, before/after code and QA checks only when those materials are available.

## Added 29 November 2026 — From Excel to Power BI

| Project / case | Category | What it demonstrates | Repository documentation / status |
| --- | --- | --- | --- |
| [From Excel to Power BI — Automated Reporting Systems](Excel-to-Power-BI/) | Migration / Reporting Automation | Excel, Power Query, SQL/PostgreSQL, Dataflows, modeling, DAX, reconciliation, refresh and handover; broader professional experience | README, professional experience overview and migration checklist added; documentation case study, no PBIX or production dataset included |

Added a new homepage project card and root README link. The earlier 28 November inventory remains a historical snapshot; all existing homepage project headings were preserved in this update.


## People Analytics — Workforce & Retention
- Project: [People-Analytics-PowerBI](People-Analytics-PowerBI/)
- Status: AI-assisted practice starter; synthetic source generator, M, DAX, model and report specification committed. Native Power BI report and validation pending.
