# Bank Account Reconciliation — Analytics Workflow

> **Portfolio topic / workflow outline** · Financial data quality & reconciliation  
> This page documents the analytical approach. It does **not** claim that a complete production implementation or public dataset is available.

## Business question

How can we compare bank statement transactions with accounting records, identify unmatched items, and explain differences without altering source amounts?

## Reconciliation workflow

1. **Extract source records:** bank statement and accounting ledger for the same account and period.
2. **Standardize fields:** transaction date, value date, reference, currency, signed amount and account identifier.
3. **Preserve originals:** keep raw source amounts and identifiers alongside normalized fields.
4. **Match records:** first by reliable bank/ledger reference; then review date/amount/counterparty candidates separately.
5. **Classify exceptions:** missing in ledger, missing in bank, amount mismatch, duplicates, timing difference and FX difference.
6. **Aggregate control totals:** opening balance + inflows − outflows = closing balance; compare sums by account, currency and period.
7. **Report outstanding items:** unmatched count, unmatched amounts, aging, and explanation or resolution status.
8. **Audit changes:** retain reconciliation date, rule used, source file and reviewer.

## Suggested outputs

| Output | Purpose |
| --- | --- |
| Matched transactions | Verified bank-to-ledger pairs |
| Unmatched bank items | Transactions not found in ledger |
| Unmatched ledger items | Accounting entries not found in bank statement |
| Exceptions | Duplicates, FX, timing and amount differences |
| Control totals | Source sums vs reconciled sums |

## Skills demonstrated by this analytical approach

Financial reconciliation · Data Quality · SQL joins · Power Query · Audit trails · Root-cause analysis

## Confidentiality and project status

No bank credentials, statements, customer account numbers, internal accounting exports, or confidential details are published. This README is a structured case outline, ready to be complemented with an anonymized example and verified implementation details.
