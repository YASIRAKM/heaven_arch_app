# Advances: Needed Changes

**Module:** `lib/features/advances/`, `test/features/advances/`, `docs/features/advances/`

## 1. Handoff & Detail Display Fixes
1. **Complete Cashbook source handoffs (`advances_page.dart:165-170, 200-205, 216-219, 270-318`):**
   - `_openCashbook()` (`:165-170`) opens `/money/cashbook?returnTo=...` **without** `CashbookQuery.sourceType` (`'ClientAdvance'`), `sourceId` (`r.id`), or `from`/`to` (`r.receivedDate`).
   - `_openAdvance()` (`:284-318`) for `EmployeeAdvance` has **no `Open cashbook` action at all** (add `sourceType=EmployeeAdvance`, `sourceId=a.id`, `from/to=a.issuedDate`).
   - Success snackbars (`_record` `:200-205`, `_pay` `:216-219`) omit Cashbook link (UX §4.10 specifies linking both project credit and cashbook inflow on receipt).
2. **Inactive cash account display in detail dialog (`advances_page.dart:232-239`, `advances_queries.dart:93-96`):**
   - `cashAccountsProvider` filters `a.isActive`, so historical advances from a deactivated account show `'—'` for account name (`03-wiring.md:241-242`). Load all accounts for name lookup while filtering active accounts only in form pickers.
3. **Audit history link:**
   - No link from `AdvanceDetailDialog` to `/account/audit` for Owner/Admin.

## 2. Responsive & Test Gaps
- **Add `testLayoutMatrix` coverage:** `test/features/advances/` has **0 `testLayoutMatrix` calls**. Add `testLayoutMatrix` (`320`, `800`, `1280`, `2.0x` scale, dark mode, `300px` keyboard inset) across `ClientReceiptsView`, `EmployeeAdvancesView`, `PartyPickerDialog`, `AdvanceDetailDialog`, and the 3 `RecordFormDialog` forms.
- Unify `showProjectPicker`, `showEmployeePicker`, and detail `showDialog` calls (`advance_dialogs.dart:178,186`, `advances_page.dart:244,287`) with `showRecordFormDialog` (`useSafeArea: context.screenSizeClass != ScreenSize.compact`).

## 3. Stale Documentation & Open Questions
- **Fix stale central tracker (`docs/features/README.md:69,92-98`):** Still says Advances is `"Blocked: checks pass, awaiting money approval"`, whereas money writes were approved 2026-11-19 and re-verified 2026-11-21 (`advances/README.md:10-14`). Also remove completed query-key follow-up in `advances/03-wiring.md:191`.
- **Open Product / API Questions (B2):** Business-wide receipts/advances endpoint; `Method`/`Reference` on `EmployeeAdvanceRequest`; void/reversal endpoint for `ClientAdvance`; `payrollRunId` + partial recovery tracking on `EmployeeAdvanceDto`; archived-project receipt rule.
