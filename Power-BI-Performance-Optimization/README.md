# ⚡ Dashboard Performance Optimization

**Tools:** Power BI · Databricks · Data Modeling (Star Schema)

> **Professional case study — anonymized**

## Problem

A sales dashboard used **four separate fact tables**: Sales Product, Plan-Fact, Channels and Network. The tables had overlapping columns, such as orders and dates. The data model was heavy, and the **refresh took approximately 8 hours**.

## Solution

- I **combined the four fact tables into one** fact table.
- I **created dimension tables** for descriptive data such as services, clients and channels.
- We **moved the data model to the database (Databricks)** so that more processing happened upstream rather than in the reporting layer.
- We **removed unused columns** and moved descriptive columns to the dimension tables.
- The model **became a star schema**: one fact table connected to several dimension tables.

### Before → After

**Before:** Four overlapping fact tables → complex Power BI model → ~8-hour refresh

**After:** Databricks / database processing → one fact table + dimension tables (star schema) → Power BI → ~30-minute refresh

## Result

| Outcome | Before | After |
| --- | --- | --- |
| Refresh time | ~8 hours | **~30 minutes** |
| Fact tables | Four | **One consolidated fact table** |
| Model structure | Heavy, repeated attributes | **Smaller, cleaner star schema** |
| Refresh improvement | — | **~16× faster (~93.75% less time)** |

The resulting model became easier to maintain and support.

## My role and team contributions

**I:** Combined four fact tables and created dimension tables.

**We:** Moved the model to Databricks, removed unused columns and moved descriptive attributes into dimensions.

## Interview summary (B1 English)

> We had a Power BI report with four fact tables: Sales Product, Plan-Fact, Channels and Network. The refresh took eight hours. I combined the four fact tables into one fact table and created dimension tables. Then we moved the data model to Databricks and removed unused columns. As a result, the refresh time went down to about thirty minutes.

## Confidentiality

Data and company names are not shown for confidentiality reasons. This is a professional experience summary, not a public demo with company source code or datasets. Refresh timings are reported project outcomes; production logs are not published.
