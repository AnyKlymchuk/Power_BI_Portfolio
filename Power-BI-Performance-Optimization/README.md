# Power BI Performance Optimization — From 8 Hours to 30 Minutes

> **Professional case study · Anonymized**  
> **Role:** Power BI Developer / BI Engineer  
> **Focus:** Data modeling, ETL optimization, refresh performance, reporting reliability

## Business problem

A business reporting solution was built around four fact tables:

- Sales Product
- Plan-Fact
- Channels
- Network

The reporting model was difficult to maintain and slow to refresh. A full refresh took approximately **8 hours**, limiting how quickly the team could work with updated data.

## My contribution

1. **Consolidated the reporting facts.** I combined four fact-table flows into one consolidated fact table, organized around reusable dimension tables.
2. **Helped streamline the data model.** We moved the modeling logic toward a cleaner fact-and-dimension structure and organized data preparation upstream, reducing unnecessary work in the Power BI reporting layer.
3. **Reduced model width.** We removed unused columns and moved descriptive attributes (such as names and classifications) into dimension tables where appropriate.
4. **Improved maintainability.** The simplified model made relationships and calculations easier to trace and troubleshoot.

## Architecture overview

**Before**

`Sales Product + Plan-Fact + Channels + Network → complex reporting model → slow Power BI refresh`

**After**

`Source data → upstream data preparation → consolidated fact table + dimension tables → Power BI semantic model → dashboards`

The architecture shown is conceptual. It does not reveal company data, credentials, internal infrastructure, or production code.

## Result

| Metric | Before | After |
| --- | ---: | ---: |
| Full report refresh | ~8 hours | ~30 minutes |
| Time reduction | — | ~93.75% |
| Relative refresh speed | 1× | ~16× |

**Impact:** Fresher reporting data, a leaner model, and less time spent waiting for refreshes.

*The timing is a reported project outcome; this public portfolio does not include production refresh logs. Measurements should be compared using the same refresh scope and environment.*

## Skills demonstrated

- Power BI performance optimization
- Fact and dimension modeling (star schema principles)
- ETL and data preparation
- Data model simplification
- Removing unused columns
- Reporting maintenance and troubleshooting
- Collaboration on data model improvements

## Interview summary (B1 English)

> We had a Power BI report with four fact tables: Sales Product, Plan-Fact, Channels, and Network. The refresh took around eight hours. I combined the four fact tables into one fact table with dimension tables. Then we improved the data model and removed unnecessary columns. As a result, the refresh time went down to around thirty minutes.

## Confidentiality

This is an anonymized professional experience summary. No employer data, patient data, internal queries, or confidential files are published. Specific database platforms are intentionally omitted unless verified.
