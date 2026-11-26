# Projects: Needed Changes

**Module:** `lib/features/projects/`, `test/features/projects/`, `docs/features/projects/`

## 1. Responsive & Test Coverage Gaps
1. **Add `testLayoutMatrix` + widget test suite (`test/features/projects/presentation/widgets/`):**
   - `test/features/projects/` has **0 `testLayoutMatrix` tests**. Add layout matrix coverage (`320`, `800`, `1280`, `1.0`/`2.0` text scale, light/dark, keyboard inset) for `ProjectsListView`, `ProjectWorkspaceView`, `OverviewTabView`, `PlansTabView`, `QuotationsTabView`, `BillsTabView`, `LedgerTabView`, `SettlementsTabView`, `PlanUploadDialog`, and `StatementExportResultDialog`.
2. **Tablet (`medium`) table vs cards review:**
   - `ProjectsListView`, `QuotationsTabView`, and `BillsTabView` currently default to `RecordsMediumLayout.cards` at `600..1023`; review whether `ProjectsListView` should match `ClientsListView` (`RecordsMediumLayout.table`) or keep cards.

## 2. UI, Wiring & Picker Gaps
1. **Dead `onClearClientFilter` callback (`projects_list_view.dart:51,77,132-135`):**
   - `ProjectsListPage:200-202` passes `onClearClientFilter`, `ProjectsListView` stores it, but the `'Showing projects owned by $clientName.'` `Callout` renders no clear-filter button.
2. **Client picker 200-item limit (`projects_remote_data_source.dart:82,149-157`):**
   - `listClients` fetches `pageSize: 200` with no server search UI or truncation warning when `totalCount > 200`. Add searchable/paged client picker (like `ReportLookupField` or `PartyPickerDialog`).
3. **`LedgerEntryTile` has no source drill-down (`ledger_tab_view.dart:119-120`):**
   - React `ProjectWorkspace.tsx:147,179` offers `"View source"` on ledger rows, and `ProjectLedgerEntry` carries `sourceType`/`sourceId`, but `LedgerEntryTile` is non-interactive.
4. **Workspace `SettlementsTabView` lacks direct certificate download (`settlements_tab_view.dart:124-143`):**
   - Users must open `SettlementDetailPage` first to download a finalized certificate (`settlement/04-certificate-pdf.md:136`).
5. **`Add quotation` handoff lands on list instead of opening builder (`project_workspace_page.dart:224,344`):**
   - Unlike `Add project credit` (`?action=record`), `/money/quotations?projectId=` has no `?action=create` trigger.
6. **Client-side upload limits & global search:**
   - `PlanUploadDialog` relies on server `FILE_UPLOAD_FAILED` rather than pre-checking the 10-file / 25 MB upload limits before upload (`endpoints.md` §3).
   - `ProjectsListPage` does not watch `globalSearchControllerProvider`.

## 3. Stale Documentation
- Update `docs/features/projects/README.md:28`: remove outdated claim that `test/app/app_test.dart` still expects `ModulePlaceholderPage` on `/projects` routes (`app_test.dart:135-140` already asserts `ProjectsListPage` and `ProjectWorkspacePage`).

## 4. Open Product / API Questions
1. **Flat list vs client grouping & designer search:** UX §4.2 asks for client-grouped projects and designer search; `GET /projects` (`ProjectService.cs:48`) returns flat paged results and searches `Name`, `Client.Name`, `SiteAddress` only (not `DesignerName`).
2. **List remaining credit & attachment uploader:** `ProjectDto` omits balance and `AttachmentDto` omits uploader name (`WorkLedger-Complete-UX-Flow.md` §10 line 547).
3. **`POST /projects/{id}/attachments` idempotency:** Endpoint lacks `[Idempotent]` (`ProjectsController.cs:45-49`), forcing `PlanUploadDialog` to clear picked files on timeout (`project_files_flows.dart:131-135`).
