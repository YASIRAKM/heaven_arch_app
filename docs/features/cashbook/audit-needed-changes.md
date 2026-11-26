# Cashbook: Needed Changes

**Module:** `lib/features/cashbook/`, `test/features/cashbook/`, `docs/features/cashbook/`

## 1. Functional, Form & Wiring Gaps
1. **Add optional `Project` picker on `CashEntryForm` (`cash_entry_form.dart:64-70`, `cashbook_dialogs.dart:93-104`):**
   - `ManualCashEntryRequest` (`CashbookContracts.cs:41`), `ManualCashEntryDraft`, and `ManualCashEntryRequestModel` all support optional `projectId`, but `CashEntryForm` has no project picker and `showCashEntryDialog` always sends `projectId: null` (bind `ProjectsRepository` via `feature_bindings.dart` per F15).
2. **External senders not yet passing `?sourceType=&sourceId=` (`04-linked-movements.md:88,140-147`):**
   - `vendors`, `payroll`, and `advances` (plus `fleet` / `equipment` if desired) need to pass `CashbookQuery.sourceType`, `sourceId`, `from`, `to`, and `ReturnContext` when linking to Cashbook.
3. **Out-of-range handoff UX (`cashbook_page.dart:104-106`, `03-wiring.md:186`):**
   - When `?sourceType=&sourceId=` is outside the loaded date range, `CashbookPage` shows a transient `SnackBar` rather than a persistent inline info `Callout`.
4. **Audit history link:**
   - No link from `CashEntryDetailsView` to `/account/audit` for Owner/Admin.

## 2. Responsive & Test Gaps
- Add `testLayoutMatrix` coverage for `CashEntryForm`, `CashTransferForm`, and `CashAccountForm` dialogs (`CashbookDaybookView`, `CashAccountsView`, `CashbookBalancePanel`, and `CashEntryDetailsView` already pass `testLayoutMatrix`).

## 3. Stale Documentation & Open Questions
- Update `docs/features/cashbook/README.md:37`: remove outdated claim that "the projects domain does not exist yet".
- **Open Product / API Questions (B11):** No void/reversal endpoint for manual entries or transfers; reconciliation has no statement balance, variance, or notes (`ReconcileRequest` is boolean only); no `Party`, `Reference`, or `Method` fields on `CashbookEntryDto`; `GET /cashbook` is unpaged; source drill-down beyond `projectId` (`VendorId`, `PayrollRunId`, etc.) not carried on `CashbookEntryDto`.
