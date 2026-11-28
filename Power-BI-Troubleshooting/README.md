# Power BI Troubleshooting & Error Fixing — Case Library

**Power BI · Power Query (M) · DAX · SQL · Data Quality · Root-Cause Analysis**

A collection of reporting bugs, diagnostic approaches, and outcomes. Individual cases can later be expanded with anonymized screenshots, original vs. corrected code, tests, and GitHub commit links.

**Evidence labels:** **Reported** = described by the project owner; **Portfolio-documented** = documented in the existing portfolio website; **To verify** = root cause or exact patch not yet available. The use of ChatGPT as a troubleshooting assistant does not replace reviewing code and validating the corrected numbers.

## 01 — Report did not change when selecting a different year

**Status:** Reported outcome; exact root cause and code patch **to verify**.

- **Problem:** A report did not change as expected when the year selection changed.
- **Observed after debugging:** The report started responding to year changes.
- **Diagnostic investigation to document:** Date-table relationship; slicer field; calendar coverage; DAX filter context (including `ALL` and `REMOVEFILTERS`); visual interactions; measure evaluation by selected year.
- **Validation to document:** Select at least two different years; check that expected visuals and totals change correctly; compare against source totals for each year.
- **Still needed for a public completed case:** Before/after screenshots, exact DAX/relationship fix, and proof of test results.

> Do not present any suggested diagnostic check as the confirmed root cause until the actual fix is identified.

## 02 — Agents Performance Dashboard: broken Power Query inputs

**Status:** Portfolio-documented; see the [existing website case](../index.html).

- **Problems:** `FactSales.DateKey` locale/date parsing, missing `StoreKey` due to CSV delimiter interpretation, and `DimEmployee.EmployeeKey` schema/load errors.
- **Documented fixes:** Standardized keys and headers; delimiter detection and explicit date parsing; more resilient type conversion for schema differences.
- **Reported result:** Restored working report after troubleshooting the queries.
- **Evidence to add:** Before/after Power Query code and anonymized refresh checks.

## 03 — Refresh failed / incorrect category prices

**Status:** Portfolio-documented; see the [existing error-fixing case](../index.html).

- **Problems:** A dataflow produced incorrect prices for an analysis category; a separate model failed with missing-table and null-to-text errors.
- **Documented causes:** Incorrect list/table reference in branch lookup; DAX measure referencing a renamed/missing table; cleaning logic that did not handle null values.
- **Documented fixes:** Correct reference, repair missing-table dependency, and add safe null handling.
- **Reported result:** Category pricing restored and refresh issues resolved; order-level validation described in the portfolio.
- **Evidence to add:** Redacted M/DAX before-and-after snippets, test data and expected/actual results.

## 04 — SQL / ETL: missing and duplicate records

**Status:** Portfolio-documented as troubleshooting work; individual incident details **to verify**.

- **Problem:** Missing, incorrect or duplicated rows following data loading.
- **Approach documented on the website:** Trace source mapping and joins, inspect SQL/ETL transformations, compare input counts and totals with target tables, check business-key duplicates.
- **Validation:** Missing/duplicate row counts, financial control totals, rejected-row log and repeat-run behavior.
- **Companion demo:** [Python → PostgreSQL ETL Pipeline](../Python-PostgreSQL-ETL-Pipeline/) illustrates validation, quarantine, upserts and run logs using synthetic data.

## How ChatGPT-assisted debugging fits the workflow

1. **Describe the observable issue** with the report, error text and reproducible steps.
2. **Inspect the current model/query** and isolate a likely failing step.
3. **Ask ChatGPT for hypotheses** and candidate fixes, not a guaranteed diagnosis.
4. **Review every proposed change** for business rules, privacy and side effects.
5. **Test before/after** using several filters, dates, source record counts and reconciled totals.
6. **Document the verified root cause, applied change and evidence**; mark unresolved claims clearly.

Avoid uploading company or patient-level sensitive data, passwords, credentials, and internal infrastructure details to a public repository.

## Template for the next incident

```markdown
# Case NN — [Short problem statement]
Status: Reported / Verified / Demo
Tools:
Problem / visible symptom:
Expected behavior:
Root cause: (only when confirmed)
What I changed:
Before: (sanitized code or screenshot)
After: (sanitized code or screenshot)
How I tested: (filters, dates, record totals, data checks)
Outcome:
Role of ChatGPT: hypotheses / code review / explanation / none
Links to evidence / commit:
```

## Upwork presentation

**Service:** I troubleshoot Power BI reports that show incorrect numbers, do not respond to filters, or fail to refresh. I inspect Power Query, DAX, data model relationships, and source data; apply targeted fixes; and verify the results against expected values.

This is a case library, not a claim that all incident patches or source PBIX files are publicly available.
