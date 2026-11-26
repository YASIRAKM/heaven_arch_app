# Settlement: Needed Changes

**Module:** `lib/features/settlement/`, `test/features/settlement/`, `docs/features/settlement/`

## 1. Bugs, Wiring & UX Fixes
1. **Web certificate download gives no feedback (`settlement_detail_page.dart:71-85`):**
   - `_onCertificateChanged` only shows `'Certificate saved.'` when `next` is `AsyncData<Uri>` (non-null). On web, `FileDownloader` / `FileSaver` returns `Right(null)`, so users get zero snackbar feedback (match `QuotationDetailPage`, which checks `platformInfoProvider.isWeb` and announces `"Certificate download started in your browser."`).
2. **Fix `SettlementProjectsView.onClearFilters` double-navigation race (`settlement_projects_view.dart:108-111` vs `settlement_page.dart:71-79`):**
   - Clearing filters calls `onSearchChanged('')` then `onFilterChanged(SettlementProjectFilter.all)`, triggering a 300ms debounced search navigation after an immediate filter navigation with the stale search string. Add a single atomic `onClearFilters` callback in `SettlementPage`.
3. **Display finalized approver state (`settlement_detail_view.dart:166-175`):**
   - UX §4.15 asks for `"certificate, date and approver"` on closed settlements. `SettlementDto` carries `FinalizedByUserId` (GUID only), and `SettlementDetailView` currently omits it (compare `QuotationDetailView:278` which shows `'Recorded'`).
4. **Workspace `SettlementsTabView` direct certificate download & `globalSearchControllerProvider`:**
   - Expose `"Download certificate"` on finalized rows in `ProjectWorkspace` `SettlementsTabView` (`settlement/04-certificate-pdf.md:136`).
   - Decide whether `SettlementPage` should watch `globalSearchControllerProvider`.

## 2. Responsive & Test Gaps
- Add `testLayoutMatrix` coverage for `StartSettlementForm` and `ReopenProjectForm` dialogs if not already covered inside `settlement_forms_test.dart` (`settlement_projects_view`, `settlement_project_view`, and `settlement_detail_view` already pass `testLayoutMatrix`).

## 3. Open Product / API Questions
1. **Lifecycle & list counts:** API lifecycle is `Draft → Finalized → Superseded` (no `"Review"`, `"Submit for review"`, or `"Return for correction"` endpoints) and there is no business-wide `GET /settlements` count endpoint.
2. **Approver display name:** `SettlementDto` carries `FinalizedByUserId` without user name.
3. **`SettlementDto.certificateUrl`:** `Files` / `Core` uses `/settlements/{id}/pdf` instead of `certificateUrl` (also open question A4 on public host).
