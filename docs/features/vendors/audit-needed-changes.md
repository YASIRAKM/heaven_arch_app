# Vendors: Needed Changes

**Module:** `lib/features/vendors/`, `test/features/vendors/`, `docs/features/vendors/`

## 1. Handoff & Money-Safety Fixes
1. **Add Vendors → Cashbook payment handoff (`vendor_payments_tab.dart`, `vendor_statement_tab.dart`, `vendor_detail_page.dart`):**
   - `routes.dart:308-310` and `cashbook/04-linked-movements.md:88,141-142` specify handing off from vendor payments to `/money/cashbook?sourceType=VendorPayment&sourceId=<payment.id>&from=<date>&to=<date>&accountId=<cashAccountId>&returnTo=...&returnLabel=...`. Neither `VendorPaymentsTab` nor `VendorStatementTab` currently links to Cashbook.
2. **Money-blocking `.NET` API defect on 2nd opening-balance correction (`VendorService.cs:81-85`):**
   - `VendorService.UpdateAsync` reverses only `SourceId == v.Id`, then posts corrections with `Guid.NewGuid()`, causing a **second correction to double-count the opening payable**.
   - Flutter currently warns in `vendor_dialogs.dart:104-123` via `vendorOpeningAlreadyCorrectedProvider` while leaving opening balance fields editable. Decide whether to lock opening balance fields after 1 correction in Flutter until the `.NET` API bug is fixed.
3. **Audit history link:**
   - No link from `VendorDetailView` / `VendorProfileTab` to `/account/audit?entityType=Vendor&entityId=...` for Owner/Admin.

## 2. Responsive & Test Gaps
- **Add `testLayoutMatrix` coverage:** `test/features/vendors/` has **0 `testLayoutMatrix` calls**. Add `testLayoutMatrix` (`320`, `800`, `1280`, `2.0x` scale, dark mode, `300px` keyboard inset) across `VendorDirectoryView`, `VendorDetailView`, `VendorStatementTab`, `VendorPaymentsTab`, `VendorFormFields`, and `VendorPaymentFormFields`.
- **Desktop statement table review (`vendor_statement_tab.dart:198-330`):** UX §4.11 specifies a desktop statement table; currently uses `_EntryTile` rows at all widths (intentional per `01-ui.md:133` so summary + rows scroll together — confirm whether to keep or add table headers).

## 3. Stale Documentation & Open Questions
- **Sync `docs/features/README.md:70,96`:** Still says Vendors is `"Partial: record payment and opening balance not built"`, even though both were built and verified on 2026-11-21 (`vendors/README.md:13-15,46-56`).
- **Open Product / API Questions (B9):** `"On hold"` vendor status; directory `"Current payable"` & `"Payments this month"` totals; directory-level `"Record payment"` with vendor picker; payment voiding; `projectId` attribution in `VendorPaymentFormFields`; category filter catalogue (`GET /vendors` doesn't search `category`); restore archived vendor; recording payment on archived vendor (`VendorService.PayAsync` permits it).
