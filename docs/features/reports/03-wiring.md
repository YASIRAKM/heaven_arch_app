# Reports & exports: Wiring

**Status:** Verified
**Verified:** 2026-11-14, re-verified 2026-11-17 after the review fixes (codegen, format, analyze and tests for `lib/features/reports` and `test/features/reports`; builds not run)
**Started:** 2026-11-11

## 1. Plan

### Goal
`/money/reports` shows real data: the catalogue filtered by role, previews loaded from the API with filters held in
the URL, exports created with one idempotency key per intent, export history and share links with revoke, and every
failure shown per the shared failure table.

### Sources
- [01-ui.md](01-ui.md) (Views and callbacks), [02-logic.md](02-logic.md) (use cases, rules, error codes).
- `../HeavenArchitecture/docs/api/endpoints.md` §2 and §6.7 Access columns; `ReportService.cs` role checks.
- `docs/features/foundation/f11-shell.md` (routing pattern, query parameters allowed, `currentUserRoleProvider`,
  `globalSearchControllerProvider`), `f12-module-kit.md` (dialogs, `ReturnContext`, `AsyncValueView`).
- `.claude/rules/wiring.md`, `riverpod.md`.

### Design

**Screen binding**

| View | Route | Controller | Use cases | Role rules |
|---|---|---|---|---|
| `ReportCatalogueView` | `/money/reports` (`view` absent or `catalogue`) | none (static catalogue filtered from URL, role and global search) | none | families filtered by `ReportFamily.isVisibleTo` |
| `ExportHistoryView` | `/money/reports?view=exports&page=n` | `ExportHistoryController(page)` | `ListExports`, `GetExport` | any member (server limits to own exports) |
| `ShareLinksView` | `/money/reports?view=shares` | `ShareLinksController` | `ListShares`, `RevokeShare` | Owner, Admin; others are sent to the catalogue |
| `ReportPreviewView` | `/money/reports?report=<family>&from&to&clientId&projectId&vendorId&employeeId&vehicleId&accountId` | `ReportPreviewController(request)` | the family's `Get*` use case | family must be visible to the role, else catalogue |
| `ReportLookupField` | inside preview | `ReportLookupController(query)` | `GetReportLookupOptions` | only fields of visible families are built |
| Export dialog | preview | `ExportActionController` | `CreateExport` | any member who can see the family |
| Export result dialog | preview, history | `ExportActionController.refreshLink` | `GetExport` | any member |
| Share dialog and detail | result dialog, share list | `ShareActionController`, `ShareLinksController` | `CreateShare`, `RevokeShare` | Owner, Admin |

**Role rules** (from the Access column and `ReportService.cs`)

| Family | Owner, Admin | Supervisor, Viewer | No session / unknown |
|---|---|---|---|
| Project statement | yes | yes (assigned projects; 404 otherwise) | yes (fails closed to any-member set) |
| Profit & loss | yes, project optional (business-wide) | yes, project required | yes, project required |
| Business summary, Vendor statement, Payroll, Vehicles, Cashbook | yes | hidden | hidden |
| Share links tab, Create share, Revoke | yes | hidden | hidden |

**Actions**

| Callback | Controller method | Use case | Success result | Failure result |
|---|---|---|---|---|
| Catalogue search, filter, tab | (URL update) | none | URL changes | none |
| Open preview / Run preview submit | (URL update) | none | preview route | none |
| Preview filter change | (URL update) | none | controller rebuilds for new request | inline period error |
| Preview retry | `ref.invalidate(reportPreviewControllerProvider(request))` | family use case | report shown | error state; not found/forbidden show Back |
| Export submit | `ExportActionController.create` | `CreateExport` | dialog closes on server confirm; result dialog names format; history invalidated | form stays open with server message or field errors; key reused on retry, reset on `IDEMPOTENCY_CONFLICT` |
| Get link (history) | `ExportActionController.refreshLink` | `GetExport` | result dialog with fresh link | snackbar with failure message |
| Copy link | (clipboard) | none | snackbar "Link copied" | none |
| Create share submit | `ShareActionController.create` | `CreateShare` | dialog closes; share detail shown; shares invalidated | form stays open with message |
| Revoke confirm | `ShareLinksController.revoke` | `RevokeShare` | confirmation closes; list reloads | confirmation shows the failure |
| History page change | (URL `page`) | `ListExports` | next page | error state with retry |

**Invalidation**

| Action | Providers to invalidate | Why |
|---|---|---|
| Create export | `exportHistoryControllerProvider` (all pages) | new job in history |
| Create share | `shareLinksControllerProvider` | new link |
| Revoke share | `shareLinksControllerProvider` | status changes |

Reports post nothing to any ledger, so no other module's providers go stale.

**Failures**: `AsyncValueView` and the kit dialogs use `failureMessage` and `failureFieldErrors`; not found and
forbidden show a way back, network and server errors offer retry, rate limited shows the server's message with no
automatic retry. **Automatic retry is disabled** on every reports provider (`retry: reportsNoRetry`), because
Riverpod 3 would otherwise retry a 403 or 429 up to ten times.

**Deep links**: every view and preview is described by the URL, so web refresh restores it; a handoff from another
module adds `returnTo`/`returnLabel` and the preview shows "Back to {label}".

**Gaps**: none between Views and use cases. `GET /shared/{token}` has no View (anonymous recipients use it outside
the app).

### Files
`presentation/providers/` (`reports_providers.dart`, `reports_retry.dart`, `report_mutation.dart`,
`report_preview_controller.dart`, `export_history_controller.dart`, `share_links_controller.dart`,
`export_action_controller.dart`, `share_action_controller.dart`, `report_lookup_controller.dart`),
`presentation/models/` (`reports_route_state.dart`, `report_result.dart`), `presentation/pages/`
(`reports_page.dart`, `report_preview_page.dart`, `reports_list_pages.dart`), `presentation/reports_routes.dart`.

### Tests
Controllers with `ProviderContainer.test`: preview loads each family and maps failures; history load, paging and
error; shares load and revoke with invalidation; export create success, failure and key pass-through; share create;
lookup load. Route state round trip. Pages through a `GoRouter` at 400 and 1280 wide: catalogue role filtering,
preview deep link renders the report, missing subject prompt, export flow closes on success, Viewer sees no share
tab, hidden family deep link falls back to the catalogue.

### Dependencies
UI and Logic stages of this feature (same step). F11 routing, F12 kit.

### Risks and open questions
- The wire-feature skill requires UI and Logic to be Verified before wiring. The workflow script runs all three
  stages in one step and verifies afterwards, so wiring was built against unverified layers. Recorded as a deviation.
- The sign-in guard does not exist yet (F11 follow-up); until Auth Wiring lands, requests go out without a session and
  fail with 401, which the page shows as a session message.
- Query keys (`view`, `report`, `from`, ...) are defined in the feature, because `routes.dart` is outside this
  feature's ownership. Follow-up: move them to `RouteQuery`.

## 2. Review

**Reviewed by:** Claude on 2026-11-11 (no subagent; recorded).

### Checklist
- [x] Every View callback maps to a controller action or a URL change
- [x] Invalidation map covers every affected screen
- [x] Each failure type has a defined UI outcome
- [x] Role rules match the endpoint `Access` column and `ReportService.cs`
- [x] Deep links and web refresh work (all state in the URL)

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| Riverpod 3 default retry would re-send failing report requests | High | `retry: reportsNoRetry` on every provider |
| P&L for Supervisor/Viewer without a project returns 403 | Medium | UI requires a project for those roles |
| Download link expires after 30 minutes | Medium | History offers "Get link" (fresh `GET /exports/{id}`); links are never stored |
| Export history for non-full roles only lists their own exports | Low | Copy says "Your exports" for those roles |
| Wiring built before UI and Logic were verified | Medium | Recorded as a deviation; the verify step follows |

#### Review findings, 2026-11-17 (post-verify code review)
Each finding was checked against the code and the .NET source before acting.

| Finding | Severity | Checked against | Outcome |
|---|---|---|---|
| R1. Profit & loss and Vehicle income & cost show a Client picker, but no client reaches the API; a client without a project still gives business-wide or all-project figures, with only "Filters: None" as a clue | Medium | Confirmed. `ReportContracts.cs:8-17` `ReportQuery` has no `ClientId`; `ReportService.ProfitLossAsync` is business-wide without `ProjectId`; `VehiclesAsync` filters only by vehicle and project. In Flutter `ReportsRouteState.query` and `reportExportRequest` carry no client | Fixed without inventing a client filter. The picker is labelled "Client (narrows the project list)" (`ReportLookupKindLabel.pickerLabel`). `ReportFamily.clientOnlyScope` and `ReportsRouteState.clientScopeNotice` give a warning when a client is chosen without a project on P&L or vehicles; the preview shows it as a warning `Callout` in the filter bar (only when figures load) and the export form repeats it in its subtitle. Loading is not blocked: the figures are correct for what is sent, and the notice states that scope |
| R2. Pickers cannot reach records past the first 200 or archived ones (UI side) | Medium | Confirmed; data side in [02-logic.md](02-logic.md) | Fixed. `ReportLookupField` is now stateful: typing narrows the loaded list at once and, after 350 ms, the page re-queries the server with `search` (per-picker text held in `ReportPreviewPage` state, not the URL, since only the chosen id matters). The last list stays on screen while a search runs, so the field keeps focus and text. A line under the picker says "Showing the first 200 of N. Type to search them all." when the server has more; archived records are marked "(archived)"; a failed search shows the message with Try again. Choosing "All" clears the search |
| R3. Tracker `docs/features/README.md:62` still says Not started for all three Reports stages while the stage docs say Verified | Medium | Confirmed: the row reads Not started / Not started / Not started | Not fixed here: the tracker is outside this task's file ownership (other agents edit it at the same time). Returned to the orchestrator as a follow-up with the row it should become (see Follow-ups) |

Approved: pre-approved by user on 2026-11-11 (incl. money/auth). The fixes change how money reports are labelled
and scoped on screen; they change no figure, ledger, auth or token behaviour.

### Approval
**Approved:** pre-approved by user on 2026-11-11 (incl. money/auth). That wording comes from the orchestrating
script's task text; the user's own request was to complete the app "with all claude skills i added". No money,
ledger, auth or token change is made by this stage.

## 3. Execution

### Changes
Executed 2026-11-11 (providers and route state) and 2026-11-12 (pages, dialogs, routes, tests):
- `presentation/providers/`: `reports_providers.dart` (composition root), `reports_retry.dart` (`reportsNoRetry` on
  every reports provider), `unwrap_result.dart`, `report_mutation.dart` (sealed idle/running/done/failed),
  `report_preview_controller.dart`, `export_history_controller.dart` (family by page), `share_links_controller.dart`,
  `report_lookup_controller.dart`, `export_action_controller.dart` (`ExportActionController` create,
  `ExportLinkController` fresh link), `share_action_controller.dart` (`ShareActionController`,
  `RevokeShareController`).
- `presentation/models/`: `reports_route_state.dart` (URL ⇄ state: view, report, group, q, page, from, to, ids,
  return context), `report_result.dart` (`ReportPreviewRequest`, sealed `ReportResult`).
- `presentation/pages/`: `reports_page.dart` (chooses the view from the URL and the role; hidden family or share tab
  falls back to the catalogue), `report_catalogue_page.dart` (role, group, URL search debounced 350 ms, global
  search), `export_history_page.dart` (`ref.listen` on the link controller shows the result or a snackbar),
  `share_links_page.dart`, `report_preview_page.dart` (required subject and period checked before the request;
  pickers with client-scoped projects; filter names for the meta card; Export enabled only with a loaded report),
  `reports_navigation.dart` (tabs by role, Run preview), `run_preview_dialog.dart`, `export_form_dialog.dart`,
  `share_form_dialog.dart`, `revoke_share_dialog.dart`, `report_export_flows.dart` (result → share → share detail →
  revoke, Copy link with snackbar).
- `presentation/reports_routes.dart`: `/money/reports` builds `ReportsPage` from `ReportsRouteState.fromUri`.
- Tests: `test/features/reports/presentation/providers/reports_controllers_test.dart`,
  `presentation/pages/reports_page_test.dart` (through a `GoRouter` with the real routes: Owner and Viewer catalogue
  at 400 and 1280, hidden family deep link, Open preview URL, preview deep link with period, missing project prompt
  for statement and for Viewer P&L, invalid period not sent, export success with the request checked and the
  resolved link shown, rate-limited export keeps the form, Get link, Viewer share tab fallback, revoke with
  confirmation and list reload), helpers `reports_router.dart`, `reports_mocks.dart`, fixtures from
  `api-examples.json`.

### Changes from the 2026-11-17 review
- `presentation/models/report_labels.dart` (`pickerLabel`), `report_family.dart` (`clientOnlyScope`),
  `reports_route_state.dart` (`clientScopeNotice`).
- `presentation/widgets/report_filter_bar.dart` (`scopeNotice` callout), `report_lookup_field.dart` (stateful,
  debounced server search, partial-list hint, archived mark, search error with retry; `onSearch` on
  `ReportPickerData`).
- `presentation/pages/report_preview_page.dart` (now a `ConsumerStatefulWidget` holding per-picker search text;
  passes the notice to the filter bar and the export form), `export_form_dialog.dart` (`scopeNotice` in the subtitle).
- `presentation/providers/report_lookup_controller.dart` returns `ReportLookupResult`.
- Tests: page tests (notice in preview and export form for P&L with a client only, with `projectId` still null in the
  request; no notice with a project; typing searches the server only after the pause), model tests
  (`clientScopeNotice` for P&L, vehicles and the cases without it; `pickerLabel`; `isPartial`), widget tests
  (`lookupHint`, `lookupOptionLabel`).

### Deviations from plan
1. `reports_list_pages.dart` became three files (`report_catalogue_page.dart`, `export_history_page.dart`,
   `share_links_page.dart`), one public class per file (`architecture.md`).
2. "Get link" uses a separate `ExportLinkController` instead of a `refreshLink` method on `ExportActionController`,
   and revoke uses `RevokeShareController` instead of a method on `ShareLinksController`. Each controller holds one
   mutation's state, so a busy export form and a busy link fetch do not share a flag. Invalidation is unchanged.
3. The preview page applies `ReportRules.period` before requesting the report, so a wrong period shows inline under
   the dates instead of as an error state. The use case applies the same rule again.
4. Added `reports_navigation.dart` and `report_export_flows.dart` so the preview and the export history share one
   result → share flow.
5. Wiring was built in the same step as UI and Logic, before either was verified (recorded in Risks).
6. Tests are grouped by area rather than one test file per `lib/` file (for example all fourteen use cases in two
   files). Coverage follows `testing.md`; the layout differs from the mirror rule.

### Verification
| Check | Result |
|---|---|
| Codegen | `C:\flutter\bin\dart.bat run build_runner build --force-jit` (2026-11-17): `Built with build_runner/jit in 32s; wrote 430 outputs.` (whole project, other features' outputs included; no errors) |
| Format | `C:\flutter\bin\dart.bat format lib/features/reports test/features/reports`: `Formatted 161 files (0 changed) in 0.43 seconds.` |
| `flutter analyze` | `flutter analyze lib/features/reports test/features/reports`: `No issues found! (ran in 2.9s)` |
| `flutter test` | `flutter test test/features/reports`: `00:25 +220: All tests passed!` (220 tests; 208 before plus 12 for the review fixes) |
| `flutter build web` | Not run in this verify step (task scope was codegen, format, analyze, tests per feature; whole-app builds are affected by features built concurrently) |
| Manual check against local API | Not performed |

### Follow-ups
- Tracker (R3, outside this feature's ownership): set the Reports row of `docs/features/README.md` (line 62) to
  `| Reports | reports | Reports, Exports | reports | [Verified 2026-11-17](reports/01-ui.md) | [Verified 2026-11-17](reports/02-logic.md) | [Verified 2026-11-17](reports/03-wiring.md) |`
  (scoped checks only; builds not run).
- A deep-linked record that is not in the current picker list still shows as "Selected project" / "Selected vendor"
  and the meta card shows its id; naming it would need a by-id read from the owning module.
- Run `flutter build web` once the concurrently built features settle.
- Move the reports query keys (`ReportsQueryKeys`) to `RouteQuery` in `lib/app/router/routes.dart` (outside this
  feature's ownership).
- Contextual handoff from the client profile and project workspace to a pre-filtered statement (UX §3 row 14): the
  target URL is ready (`/money/reports?report=projectStatement&clientId=&projectId=&returnTo=&returnLabel=`); the
  source modules must add the link.
- Business-scoped invalidation when the user switches business waits for Auth Wiring's business id provider.
- Manual check against a local API.

## Integration note (2026-11-18)
Cross-module refresh now goes through the core `LedgerRevision` signal ([F13](../foundation/f13-ledger-revision.md)). This feature's money/ledger writes bump it after the server confirms, and its ledger-derived reads watch it, so open screens in other modules reload. Whole-app checks on 2026-11-18: analyze clean, 3061 tests passed, web, Windows and Android debug builds succeeded (output in F13).
