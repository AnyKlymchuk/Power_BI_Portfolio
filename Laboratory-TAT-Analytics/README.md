# Laboratory Turnaround Time (TAT) Analytics

**Professional case study (anonymized) · Power BI · DAX · SQL · Operational Analytics**

## Problem

Operational teams need to understand turnaround times, delays and where process bottlenecks occur. A single average can hide long-tail delays, so distribution and service-level indicators matter.

## Approach

- Define the start and end timestamps for each stage and the complete process.
- Validate incomplete timestamps, negative durations, repeated events and local time zones.
- Calculate duration per eligible observation and filter by service, branch and reporting period.
- Design report views for overall TAT, stage-level delays and exception investigation.
- Compare results with source records before sharing business conclusions.

## Proposed analytical signals

| Metric | Definition to confirm |
|---|---|
| Median / P50 | Middle duration of eligible completed cases |
| P90 | 90th percentile of duration |
| % within SLA | Cases completed within the applicable time limit / eligible completed cases |
| Overdue count | Cases exceeding their assigned SLA |
| Stage duration | Time between validated milestone timestamps |

These are **suggested or described design metrics**, not independently verified production measures. Exact definitions, cohorts and achieved results should be validated before claiming deployment.

## Architecture (conceptual)

```mermaid
flowchart LR
  A[Synthetic process events] --> B[SQL validation and normalized timestamps]
  B --> C[Stage durations and SLA mapping]
  C --> D[Power BI semantic model]
  D --> E[Median / P90 / SLA views]
  B --> F[Data-quality exceptions]
```

## Outcome / portfolio status

The historical portfolio described TAT stages, waterfall and SLA indicators. This expanded case preserves that background and offers a structure for a reproducible public demo. **No real patient-level data or screenshots are published here.**

## Confidentiality

This is a generalized analytics case; the implementation examples and diagrams are conceptual and do not reveal internal systems or private health data.
