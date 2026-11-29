# From Excel to Power BI — Automated Reporting Systems

**Anna Klymchuk · BI Engineer / Power BI Developer**  
**Tools:** Excel · Power Query (M) · Power BI · DAX · SQL · PostgreSQL · Dataflows · SharePoint / OneDrive

I help businesses turn manual Excel reporting into accurate, maintainable Power BI reporting systems. My work covers the full process: understanding business rules, connecting sources, preparing data, building the model, validating calculations, and making refreshes repeatable.

This project brings together my professional experience in Excel-to-Power-BI migration, reporting automation, troubleshooting, and data quality across finance and healthcare.

> **Project status:** An anonymized professional experience case study. It summarizes work across several engagements rather than presenting every activity as one client implementation. This folder contains documentation; production workbooks, PBIX files, source code, screenshots, and employer data are not included.

## The business problem

Manual reporting often depends on separate Excel files, repeated copying, formulas maintained in several places, and one person knowing how to make everything work. As reporting grows, different totals, missing records, slow refreshes, and broken dependencies become harder to investigate.

My role is to understand both the business meaning of the numbers and the technical process that produces them.

## What I do

| Area | My contribution |
| --- | --- |
| Reporting assessment | Review existing workbooks, calculations, sources, dependencies, and reporting requirements. |
| Data integration | Connect Excel, CSV, SQL/PostgreSQL, and SharePoint/OneDrive sources; work with ERP extracts such as SAP and 1C/BAS. |
| Power Query | Clean and standardize data, set types, reshape tables, append files, merge dictionaries, and handle conversion errors. |
| SQL and ETL | Prepare reporting datasets using SQL views and transformation logic; investigate joins, duplicates, missing records, and loading issues. |
| Data modeling | Define fact-table grain and dimension keys, reduce repeated attributes, and build relationships that support reliable filtering. |
| DAX | Build and troubleshoot KPI measures, period comparisons, and plan-versus-actual calculations. |
| Reconciliation | Compare source and report totals, check row counts and keys, and investigate differences before accepting results. |
| Automation and support | Work with Dataflows, scheduled refresh, operational status reporting, and documented recovery actions. |

## From spreadsheet to reporting system

The stages below describe my migration approach. The exact architecture depends on the source systems and reporting requirements.

1. **Understand the current report.** Identify the decisions it supports, the source of each figure, the required detail, and the rules behind exceptions.
2. **Prepare the sources.** Standardize columns, dates, keys, and types. Keep source provenance so differences can be traced.
3. **Build repeatable transformations.** Replace recurring manual preparation with Power Query, Dataflows, or SQL.
4. **Design the semantic model.** Separate facts and dimensions, define relationships, and avoid joins that unexpectedly multiply records.
5. **Implement business calculations.** Translate agreed reporting rules into reusable measures and documented transformations.
6. **Validate against the original report.** Compare equivalent periods, filters, currencies, and aggregation levels.
7. **Automate and hand over.** Establish refresh dependencies, document failures and recovery, and make the process supportable by colleagues.

See the [migration and validation checklist](MIGRATION-CHECKLIST.md) for the detailed review steps.

## My broader professional experience

My background combines **more than 15 years in finance and accounting** with dedicated BI and analytics work. That business experience helps me investigate reporting discrepancies and translate financial and operational requirements into technical rules.

My professional work includes:

- Financial reporting, reconciliations, budgeting, and management reporting.
- Excel and Power Query automation and migration to Power BI.
- Power BI dashboards, semantic models, DAX measures, and refresh troubleshooting.
- SQL/PostgreSQL preparation, Dataflows, ETL support, and data-quality investigations.
- Healthcare reporting involving sales, services, channels, plan-versus-actual analysis, and laboratory turnaround time.
- Documentation of business logic, exceptions, validation checks, and operational handover.

Read the [full professional experience overview](PROFESSIONAL-EXPERIENCE.md).

## Related performance result: approximately 8 hours to 30 minutes

In a separate reporting optimization engagement, I consolidated four overlapping fact tables into one and created dimension tables. The team moved model processing to Databricks, removed unused columns, and moved descriptive attributes into dimensions.

The reported full-refresh duration improved from approximately **8 hours to 30 minutes**: about **16 times faster**, or **93.75% less time**.

This is a related professional result, not a benchmark for every Excel migration or for the documentation in this folder. Production timing logs are not published.

[Read the performance optimization case](../Power-BI-Performance-Optimization/).

## Related portfolio work

- [Power BI Troubleshooting & Error Fixing](../Power-BI-Troubleshooting/)
- [Business Performance Dashboard](../Business-Performance-Dashboard-PowerBI/)
- [Plan-Fact Reconciliation](../Plan-Fact-Reconciliation/)
- [Bank Account Reconciliation](../Bank-Account-Reconciliation/)
- [ETL Monitoring & Data Quality](../ETL-Monitoring-Data-Quality/)
- [Laboratory TAT Analytics](../Laboratory-TAT-Analytics/)
- [Python + PostgreSQL ETL Pipeline](../Python-PostgreSQL-ETL-Pipeline/)
- [SQL ELT & Analytics Engineering Demo](../SQL-ELT-Analytics-Engineering/)

## Short professional introduction

> I build automated reporting systems with Excel, Power BI, SQL, Power Query, and Dataflows. I connect data sources, prepare and validate data, design models, and troubleshoot reporting problems. My finance and accounting background helps me understand why numbers differ and how to make reporting reliable. My goal is a reporting process that runs every day and can be supported without depending on my manual involvement.

[View my full portfolio](https://anyklymchuk.github.io/Power_BI_Portfolio/)
