# Reports & Exports: Needed Changes

**Module:** `lib/features/reports/`, `test/features/reports/`, `docs/features/reports/`

## 1. Critical Responsive Fix (Tablet / Medium `600–1023`)
1. **Fix `ReportTableSliver` overflow/cramping on `medium` (`600–1023`) (`report_table.dart:57`, `payroll_section.dart:57-116`):**
   - `ReportTableSliver` sets `asTable = context.screenSizeClass != ScreenSize.compact`, switching to a **non-horizontally-scrolling flex `Row` table at `600px`**.
   - `PayrollSection` has **10 columns** (total flex 18 + `200px` horizontal cell padding). At `600–800px` (minus the collapsed rail) or `2.0x` text scale, `flex: 1` columns shrink to `~17px` and wrap/clip/overflow. Same risk applies to 6-column `ProjectStatementSection`, `VendorStatementSection`, `CashbookSection`, and 5-column `VehicleSection`.
   - Fix: either render cards on `medium` (keep flex table for `expanded >= 1024` only) OR support horizontal scrolling with minimum column widths matching `RecordsTable`.
2. **Expand `testLayoutMatrix` coverage (`report_views_test.dart:127,335`):**
   - Currently covers only `ReportCatalogueView` and `ProfitLossSection` (which uses `AmountLinesSliver`, not `ReportTableSliver`). Add `testLayoutMatrix` for `ExportHistoryView`, `ShareLinksView`, `ExportResultDialog`, `ShareLinkDialog`, `ReportFilterBar`, and all 6 `ReportTableSliver` sections (`DashboardSection`, `ProjectStatementSection`, `VendorStatementSection`, `PayrollSection`, `VehicleSection`, `CashbookSection`), plus a `600px` medium test case.

## 2. F14 & Wiring Gaps
1. **Adopt F14 (`ExternalLinkLauncher` / `FileDownloader`) in `report_export_flows.dart` & `ReportLinkBox` (`report_link_box.dart:5-60`):**
   - `ExportResultDialog` and `ShareLinkDialog` currently only copy URLs to clipboard (`f14-files-links.md:133-135`). Add `"Open link"` / `"Download"` using `externalLinkLauncherProvider` (and `fileDownloaderProvider` / `FilesRepository.saveSharedFile` where appropriate), keeping `"Copy link"` alongside it, and update `ReportLinkBox`'s outdated `"(no launcher dependency)"` doc comment.
2. **Deduplicate `resolveApiLink` (`report_links.dart:7-14`):**
   - Unify with `ApiLinkResolver` (`features/files`) and `ProjectLinks.resolve` (`features/projects`).
3. **Minor picker label fallback (`report_lookup_field.dart:183-187`):**
   - A deep-linked ID beyond page 1 without search still displays `'Selected project'` / `'Selected vendor'` until resolved.

## 3. Stale Documentation & Open Questions
- **Clean up outdated notes in `docs/features/reports/`:**
  - `reports/README.md:43-44` still claims `url_launcher` is not a dependency (added in F14 on 2026-11-20).
  - `reports/README.md:50-51` & `03-wiring.md:211-213` still claim `docs/features/README.md` reads `"Not started"` (already updated).
  - `03-wiring.md:217-218` still asks to move `ReportsQueryKeys` into `routes.dart` (`routes.dart:323-341` already has them).
- **Open Product / API Questions (B13 & A4):**
  - 5 UX §4.14 report families have no API endpoint (quotations/variations, material purchases/returns, attendance alone, expenses/assets, receivables).
  - No `ClientId` filter on `ReportContracts.cs:ReportQuery`.
  - **A4:** Confirm whether `API_BASE_URL` is always the public host for relative `/api/v1/files/{id}?token=` and `/api/v1/shared/{token}` links.
