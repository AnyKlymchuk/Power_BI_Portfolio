# ETL Monitoring & Data Quality

**Anonymized professional workflow · PostgreSQL · SQL Views · Power BI**

## Problem

When refresh runs, failures and missing-data conditions are not visible in one place, investigating a broken dashboard becomes harder.

## Approach

Combine process-level status fields in a reporting-friendly SQL view and visualize them in Power BI. Keep timestamps, run IDs, source names, status, duration and last-success indicators, then distinguish successful runs from stale or failed data.

## Architecture (conceptual)

```mermaid
flowchart LR
  A[Source refresh logs] --> B[SQL staging]
  B --> C[PostgreSQL monitoring view]
  C --> D[Power BI monitoring report]
  B --> E[Exceptions: failed / stale / missing]
```

## Monitoring signals

- Start/end time and total duration of each refresh
- Last successful run per data source
- Failed runs with error context
- Expected dates or partitions missing in the output
- Source count and financial-sum checks where applicable

## Result / evidence status

This folder documents the **monitoring design and professional work narrative**, not independently observed performance improvement. No claim such as “hours reduced to minutes” is included without run logs and a verified baseline. A runnable synthetic version can later be added without sharing employer infrastructure.

## Confidentiality

No company names, internal source paths, production logs, credentials or sensitive records.
