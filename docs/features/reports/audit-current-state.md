# Reports & Exports: Current State Audit

**Module:** `lib/features/reports/` (65 non-generated `.dart` files) · `test/features/reports/` (14 `.dart` files)
**React/UX source:** `../workledger-operations/src/data/modules.ts` (`reports`), `src/components/ModulePage.tsx`, `src/components/ModuleExtras.tsx`, `docs/WorkLedger-Complete-UX-Flow.md` §4.14, §10
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Reports/`, `Features/Exports/`, `ReportsController.cs` (Reports, Exports, Shares, `endpoints.md` §5, §6.7)

## 1. What Currently Exists

### Routes & Entry Points
- `lib/features/reports/presentation/reports_routes.dart:12-19` mounts `/money/reports` (`ReportsPage`), driven by `ReportsRouteState.fromUri` (`view`, `report`, `group`, `q`, `page`, `from`, `to`, `clientId`, `projectId`, `vendorId`, `employeeId`, `vehicleId`, `accountId`, `returnTo`, `returnLabel`).
- Nested under `Money` (`AppModule.reports`, any member reads catalogue; `Dashboard`/`VendorStatement`/`Payroll`/`Vehicles`/`Cashbook`/`Shares` gated by role per `endpoints.md`).

### Architecture Layers
- **Domain:** 14 entities, `ReportRules`, 3 repository interfaces, 14 use cases (`7` reports + `create/list/get` export + `list/create/revoke` share + lookup options).
- **Data:** 3 remote data sources (`ReportsRemoteDataSource`, `ExportsRemoteDataSource`, `ReportLookupRemoteDataSource` with **debounced server `search` + `includeArchived: true` + `isPartial` hint**), 14 models, 3 repository implementations.
- **Presentation:** `ReportsPage`, `ReportCataloguePage`, `ExportHistoryPage`, `ShareLinksPage`, `ReportPreviewPage`, dialogs/flows; 9 provider files (`ReportPreviewController` watches `ledgerRevisionProvider`); 13 widgets + 8 section renderers (`dashboard`, `project_statement`, `vendor_statement`, `payroll`, `vehicles`, `cashbook`, `profit_loss`, `report_section_parts`).

### F13 / F14 / Responsive & Test Status
- **F13:** `ReportPreviewController.build` (`report_preview_controller.dart:20`) watches `ledgerRevisionProvider`.
- **F14 (NOT ADOPTED):** `ReportLinkBox` (`report_link_box.dart:5-60`) and `report_export_flows.dart:26-29,55-56,84-86` only copy URLs via `Clipboard.setData` and do NOT use `ExternalLinkLauncher` or `FileDownloader`.
- **Responsive & Tests:** Catalogue/History/Shares use `ModuleListScaffold`. `ReportFilterBar` adapts 1/2/3 columns (`<600`, `600-899`, `>=900`). **Critical tablet issue:** `ReportTableSliver` (`report_table.dart:57`) switches to a non-scrolling flex `Row` table at `600px` (`ScreenSize.medium`). `report_views_test.dart:127,335` runs `testLayoutMatrix` ONLY on `ReportCatalogueView` and `ReportPreviewView` (`ProfitLossSection`), skipping `ExportHistoryView`, `ShareLinksView`, dialogs, and all 6 `ReportTableSliver` sections!
