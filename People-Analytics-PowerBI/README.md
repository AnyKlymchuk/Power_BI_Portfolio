# People Analytics — Power BI starter

Independent AI-assisted portfolio practice project inspired by the [DataDNA December 2026 Wealdmere Group challenge](https://datadna.onyxdata.co.uk/challenges/december-2026-datadna-wealdmere-group-people-analytics-challenge/). The dataset is synthetic, not the official competition data. No real employees or verified business outcomes.

## Business objectives
Evaluate store rota and pay changes, employee retention, recruitment, absence, engagement and pay gaps. Compare January 2024–March 2025 against April 2025–September 2026, with non-store locations as a comparison group. Before/after comparisons do not establish causality.

## Data and implementation
Run `python generate.py` with pandas and numpy installed to create nine CSV source tables in data/. Five dimensions: date, employee, location, grade and job. Four facts: monthly headcount (employee/month), recruitment (requisition), absence (event), engagement (anonymous response). Pay is GBP. Seed 42.

Open Power BI Desktop, import CSVs, apply appropriate date, numeric and text types, mark date table and configure one-to-many single-direction relationships. Date filters snapshot date, filled date, absence date and survey date; employee hire/leave date links stay inactive. Location, grade and job filter employee; employee filters headcount and absence; location and job directly filter recruitment; location filters survey. Avoid redundant paths.

## Report specification
| Page | Business question | Visuals |
|---|---|---|
| Overview | What is happening? | Headcount, turnover, absence, engagement trends |
| Reset impact | Did the reset coincide with improvement? | Store/non-store monthly trends, before/after comparisons |
| Retention | Why do people leave? | Age, reasons, recruitment source, tenure |
| Recruitment | How efficient is hiring? | Time to fill and offer acceptance |
| Absence | Where are working days lost? | Monthly trends and site/shift matrix |
| Pay gap | How does pay vary? | Median hourly pay by gender and grade |
| Recommendations | What should management investigate? | Action, owner and success metrics |

## Limitations and validation
Synthetic initial hires, static locations, approximate scheduled workdays, closing snapshots, filled requisitions only. Suppress survey groups below ten responses. Check unique keys, referential integrity, date coverage and employee/month grain. Use full months for annualised turnover and a single month for median pay. First-year share is not cohort risk. This is a starter specification, not a tested PBIX/PBIT or completed challenge entry. Official data must be acquired separately and mapped to its actual schema. AI-assisted code requires review and testing before publication as a completed implementation.
