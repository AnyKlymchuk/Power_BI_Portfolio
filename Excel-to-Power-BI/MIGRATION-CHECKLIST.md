# Excel-to-Power-BI Migration and Validation Checklist

This is a reusable delivery checklist based on my reporting workflow. It is not a claim that a new migration has been executed or tested in this repository.

## 1. Agree on the reporting scope

- Identify report users, decisions, refresh frequency, and required history.
- Inventory workbooks, sheets, named tables, formulas, manual adjustments, and dependencies.
- Document the grain: what exactly one source row represents.
- Agree on business definitions, currencies, dates, exclusions, and exception rules.
- Capture control totals from an agreed source version.

## 2. Prepare and transform

- Preserve source files and record their reporting period and origin.
- Check column names, data types, date formats, decimal formats, and null values.
- Define keys and investigate duplicates before removing any records.
- Append compatible tables; merge lookup tables only after checking key uniqueness.
- Verify row counts and totals before and after each significant merge.
- Identify unmatched keys and record how exceptions are handled.
- Separate transformation logic from presentation.

## 3. Model and calculate

- Define fact and dimension tables and the grain of each fact.
- Check dimension-key uniqueness and relationship cardinality.
- Review filter direction and date relationships.
- Keep budget and actual at compatible comparison levels.
- Implement agreed measures and test totals as well as detail rows.
- Document currency conversion, signs, rounding, and special business rules.

## 4. Reconcile the output

| Check | Acceptance evidence |
| --- | --- |
| Completeness | Expected files, periods, and records are present. |
| Uniqueness | Duplicate keys are investigated at the agreed grain. |
| Join behavior | No unexplained multiplication of rows or amounts. |
| Financial totals | Source and model totals agree within an explicitly agreed tolerance. |
| Exceptions | Missing mappings, invalid values, and exclusions are explainable. |
| Filters | Period, customer, branch, and channel selections produce expected results. |
| Business rules | Representative normal and exception records match agreed calculations. |
| Refresh | Required stages finish in the correct order using the intended sources. |

Record the source version, filter context, expected result, actual result, difference, and resolution. A matching grand total alone is insufficient: offsetting errors may still exist.

## 5. Automate and hand over

- Confirm credentials and gateway requirements in the target environment.
- Schedule dependent stages in the required order.
- Record last successful refresh and the data period delivered.
- Define where failures are visible and who investigates them.
- Document recovery steps and known source/schema dependencies.
- Have a colleague follow the handover instructions.
- Measure performance on comparable data volumes and refresh types before claiming an improvement.

## Public portfolio evidence

Only publish approved, anonymized screenshots or synthetic examples. For this documentation project, no production workbook, PBIX, refresh log, or migration test execution is included.
