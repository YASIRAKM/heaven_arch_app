# Payroll: Needed Changes

**Module:** `lib/features/payroll/`, `test/features/payroll/`, `docs/features/payroll/`

## 1. Handoffs, Pickers & Filtering Fixes
1. **Honor `ReturnContext` (`returnTo`, `returnLabel`) on `PayrollPage` (`payroll_page.dart:41-73, 108-111`):**
   - `Attendance` (`Review payroll`) and `People` (`Open payroll`) pass `returnTo`/`returnLabel`, which `PayrollPage` and `PayrollRunsListView` currently ignore. Also preserve `returnTo` when navigating into `PayrollRunDetailPage` after Generate.
2. **Pass Cashbook source query params on `View cashbook` (`payroll_run_detail_page.dart:84-85`):**
   - Currently calls `handoffLocation(AppRoutes.cashbook, returnTo: here)` without `CashbookQuery.sourceType` (`'PayrollPayment'`), `sourceId` (`payment.id`), or `from`/`to` (`payment.paidDate`), so Cashbook cannot auto-open the payment's cash movement.
3. **>200 employee picker cap (`payroll_lookup_providers.dart:24-29`):**
   - `payrollEmployeeOptionsProvider` loads only page 1 (`pageSize: 200`) for Generate and Deduction forms; upgrade to a searchable/paged picker.
4. **Deductions list filtering (`payroll_deductions_controller.dart`):**
   - `PayrollRemoteDataSource.listDeductions` already supports `employeeId`, `from`, `to`, but UI/controller only exposes `page`.
5. **Audit history link:**
   - No link from `PayrollRunDetailView` / `PayrollPaymentLineView` to `/account/audit?entityType=PayrollRun&entityId=...`.

## 2. Responsive & Test Gaps
- Add `testLayoutMatrix` coverage in `test/features/payroll/presentation/widgets/payroll_views_test.dart` for `PayrollDeductionDetailView` and `PayrollRunPdfResultView` (and verify `PayrollActionFormDialog` / `PayrollActionConfirmDialog` under `testLayoutMatrix`).

## 3. Stale Documentation & Open Questions
- Update `docs/features/payroll/03-wiring.md:92` (remove stale R2 note — fixed by F13) and `docs/features/README.md:71,92-98` (Q1 approved 2026-11-19).
- **Open Product / API Questions (B10):** Single-batch payout (UX §4.12) vs per-employee `mark-paid`; `projectName` missing on `LaborAllocationDto` (`PayrollPaymentLineView:237` shows `'Project 1'`, `'Project 2'`); no `search` param on `GET /payroll/weeks`; default `isApproved` on new deductions; multi-employee generate.
