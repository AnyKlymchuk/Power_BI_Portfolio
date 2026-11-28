# Plan–Fact Reporting & Data Reconciliation

**Professional case study (anonymized) · Power BI · Power Query · SQL · Dataflows · Financial Data Quality**

## Problem

A reporting process needs consistent actual and budget measures across periods, channels, services and responsible teams. Source extracts and reports can diverge when business rules, joins, classification attributes or source versions change. Differences must be identified at the order level rather than hidden by manual adjustments.

## Approach

1. Trace a number from the dashboard through the fact table and transformations to the original source.
2. Document the grain, business keys, filter scope and definitions of **Plan**, **Actual**, **Variance** and **Variance %**.
3. Compare source and reporting totals for the same periods and filters.
4. Check missing or repeated order IDs, changed mapping keys and missing reference values.
5. Review Power Query / SQL transformation order, null handling and financial business-rule precedence.
6. Record exceptions, proposed fixes and verification results before releasing refreshed figures.

## Signals / checks

| Check | What it reveals |
|---|---|
| Source vs mart sum | Value discrepancies |
| Distinct business keys vs row count | Duplicate or expanded records |
| Date coverage | Missing periods |
| Unmatched dimension keys | Unclassified rows |
| Plan vs actual by period | Budget variance |
| Before/after exception count | Whether a correction really fixed the problem |

## Architecture (conceptual)

```mermaid
flowchart LR
  A[Source records] --> B[Raw / staging]
  B --> C[SQL and Power Query validation]
  C --> D[Fact Actual and Plan model]
  E[Dimensions: date, service, channel] --> D
  D --> F[Power BI Plan-Fact report]
  C --> G[Exception and reconciliation register]
```

## Result and evidence status

This page is a **technical description of professional work**, not a claim of a newly measured improvement. The proposed **0.44% reconciliation difference has not been independently verified and is not presented as an achieved result**. Before publishing precise numbers, add dated source-vs-report control totals and clarify the denominator.

Potential artifacts: anonymized source-to-target SQL reconciliation, before/after exception log and demo screenshots with synthetic values.

## Confidentiality

No employer names, personal or patient records, financial statements, production code, credentials, or internal URLs are disclosed.
