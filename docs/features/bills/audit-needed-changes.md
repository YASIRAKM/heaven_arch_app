# Bills Review: Needed Changes

**Module:** `lib/features/bills/`, `test/features/bills/`, `docs/features/bills/`

## 1. Responsive, F14 & Wiring Fixes
1. **Open/preview source files via F14 (`bill_detail_view.dart:205-228`):**
   - `_FilesCard` renders `file.contentType` and `file.originalFileName` as plain text only. Wire tap/action to `AppRoutes.fileViewerName` (`/files/:fileId`) or `ExternalLinkLauncher` (`bills/README.md:32`).
2. **Preserve `ReturnContext` on `Open project` (`bill_detail_page.dart:183-193`):**
   - `onOpenVendor` passes `here.toQueryParameters()`, whereas `onOpenProject` omits `returnTo`/`returnLabel` when opening `projectWorkspaceTabName` (`tab: 'bills'`).
3. **Fix `BillReturnDialog._ReturnLineCard` fixed widths (`bill_return_dialog.dart:394-443`) & add `commonUnits` helper:**
   - Replace fixed `SizedBox` widths (`140`, `120`, `160`) inside `Wrap` with constraint/text-scale-aware layout matching `BillEditorLineCard` (`213-228`) so `320px` + `2.0x` text scale won't cramp/overflow.
   - Add the `commonUnits` `PopupMenuButton` on the Unit field (matching `BillEditorLineCard:184`).
4. **Split `BillDetailPage.build` (`bill_detail_page.dart:64-195`, 132 lines):**
   - Exceeds the ~80-line guideline (`solid.md` / `04-ledger-actions.md:70`); extract helper widgets/methods.

## 2. Responsive & Test Gaps
- **Add `testLayoutMatrix` coverage:** `test/features/bills/` has **0 `testLayoutMatrix` calls**. Add `testLayoutMatrix` (`320`, `800`, `1280`, `2.0x` scale, dark mode, `300px` keyboard inset) for `BillsListView`, `BillDetailView`, and `BillReturnDialog`.

## 3. Stale Documentation & Open Questions
- **Sync `docs/features/README.md:68,94-97`:** Still marks Bills posting/returns/void posted as not offered/awaiting approval, contradicting `bills/04-ledger-actions.md` (Verified 2026-11-21).
- **Open Product / API Questions (B6 / Q2 / Q4 / Q5):** Site Supervisor review authority (`MaterialBillsController` allows `SiteWork`, UX §4.9 denies it); header money totals (`Net bills this month`, `Vendor payable`); reviewer assignment for `"Review next bill"`.
