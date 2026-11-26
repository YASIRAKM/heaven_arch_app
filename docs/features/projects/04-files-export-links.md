# Projects stage 4: plan files, ledger export and workspace links

**Status:** Verified for feature scope on 2026-11-21 (scoped analyze clean, 183 projects tests pass after the upload idempotency review fix); live API check outstanding
**Started:** 2026-11-21 (phase 2 cleanup, user decision 4)
**Stages touched:** Logic (new endpoints) and Wiring (Plans tab, Ledger tab, links). UI changes are small and
inside existing tab views.

## 1. Plan

### Goal
1. Plans & files tab: list the project's plan files from `GET /projects/{id}/attachments` and let Owner,
   Administrator and Site Supervisor upload images or PDFs with `POST /projects/{id}/attachments`, picking files
   through the core `FilePickerService` (F14). Opening a file uses its signed link through `ExternalLinkLauncher`.
2. Ledger tab: an Export action that asks the server for a project statement export (`POST /exports`,
   `reportType=ProjectStatement`) in PDF, XLSX or CSV for the tab's date range, then offers the signed download
   link.
3. Workspace links: from the Quotations tab to the Quotations module filtered to this project, and from the
   Ledger tab to the Reports project statement pre-filtered to this project (and the ledger's range). Navigation
   uses `AppRoutes` names and the query keys declared in `routes.dart`. No other feature is edited.

### Sources (read 2026-11-21)
.NET (source of truth, `../HeavenArchitecture`):
- `docs/api/endpoints.md` §6.2: `POST /projects/{projectId}/attachments` (Owner, Admin, Supervisor; multipart
  `Files`, `Type`, `Title`; rate limit `uploads`), `GET /projects/{projectId}/attachments` (any member).
  §6.7: `POST /exports` (any member, idempotent, rate limit `exports`), `GET /reports/projects/{projectId}/statement`
  (any member).
- `src/HeavenArchitecture.Api/Controllers/ProjectsController.cs:42-57`: `AddAttachments` (`[Authorize(Policy =
  Policies.SiteWork)]`, `[EnableRateLimiting("uploads")]`, returns 201 with the list) and `Attachments`.
- `src/HeavenArchitecture.Api/Security/Policies.cs:25`: `SiteWork` = Owner, Administrator, SiteSupervisor.
- `src/HeavenArchitecture.Api/Controllers/FormHelpers.cs:14-19`: `ProjectAttachmentForm { List<IFormFile> Files;
  ProjectAttachmentType Type = Other; string? Title }`.
- `src/HeavenArchitecture.Application/Features/Projects/ProjectService.cs:110-136`: `AddAttachmentsAsync` checks
  project access (`EnsureCanAccessAsync`: a supervisor must be assigned), stores every file as
  `UploadKind.ImageOrPdf`, creates one `ProjectAttachment` per file with the given type, and uses the trimmed
  title or, when blank, the file's original name. It does **not** check whether the project is closed.
  `ListAttachmentsAsync` orders by type, then creation time.
- `src/HeavenArchitecture.Application/Features/Projects/ProjectContracts.cs:34`:
  `ProjectAttachmentDto(Id, Type, Title, AttachmentDto File)`.
- `src/HeavenArchitecture.Domain/Enums/Enums.cs:23`: `ProjectAttachmentType { ThreeD, GroundFloor, FirstFloor, Other }`.
- `src/HeavenArchitecture.Infrastructure/Persistence/Configurations/ProjectConfigurations.cs:45`: `Title` max 200.
- `src/HeavenArchitecture.Application/Features/Files/AttachmentService.cs:66-130`: at least one file, at most
  `MaxFilesPerRequest` (default 10), each at most `MaxUploadBytes` (default 25 MB), JPEG/PNG/WebP/HEIC or PDF with
  matching extension and signature. `SignedUrl` (line 161) builds `/api/v1/files/{id}?token=…` from
  `FileUrlTemplate`, valid for `SignedUrlMinutes` (default 30). Limits are configuration, so the app does not
  hard-code them; the server's `FILE_UPLOAD_FAILED` message is shown.
- `src/HeavenArchitecture.Application/Features/Exports/ExportContracts.cs`: `ExportRequest(ReportType, Format,
  From, To, ProjectId, …, IncludeAttachments)`; validator requires `projectId` for `ProjectStatement` and
  `to >= from`. `ExportJobDto(Id, ReportType, Format, Status, FileName, SizeBytes, DownloadUrl, ExpiresAtUtc,
  Error, CreatedAtUtc, CompletedAtUtc)`.
- `src/HeavenArchitecture.Application/Features/Exports/ExportService.cs:58-93`: generation runs inline; a
  generation error is returned as `Status=Failed` with `Error`, not as an HTTP error. Lines 243-274: the project
  statement holds the ledger table and a by-kind table.
- `src/HeavenArchitecture.Application/Features/Reports/ReportService.cs:84-95` and
  `src/HeavenArchitecture.Application/Common/DateRange.cs:7-16`: with no `from`/`to` the statement covers the
  current month up to today; the range may not exceed three years.
- `src/HeavenArchitecture.Domain/Enums/Enums.cs:114-121`: `ExportFormat { Pdf, Xlsx, Csv }`,
  `ExportStatus { Queued, Running, Completed, Failed, Expired }`.

React and UX (`../workledger-operations`):
- `src/components/ProjectWorkspace.tsx:168-173`: Plans & files card with "Add file" and four categories.
  Line 179: Ledger card header "Export" button. Line 175: Quotations card.
- `docs/WorkLedger-Complete-UX-Flow.md` §4.2 (line 148: categorized plans/files in the workspace), checklist line
  547 ("filename/date/uploader/download only where supported"), §4.14 (line 290: export PDF, XLSX or CSV; line 292:
  success names the format and offers download), line 416 (keep input on upload failure, no duplicate submits),
  line 440 (announce upload progress as text).

Flutter (this app):
- `lib/core/files/file_picker_service.dart` (`PickableFileKind.imageOrPdf`, `allowMultiple`),
  `external_link_launcher.dart`, `files_providers.dart` (F14).
- `lib/core/network/api_client.dart` `postMultipart`, `multipart_body.dart` (`UploadFile`, field `files`).
- `lib/app/router/routes.dart`: `AppRoutes.quotationsName`, `AppRoutes.reportsName`, `QuotationsQueryKeys.projectId`,
  `ReportsQueryKeys.report|projectId|clientId|from|to`.
- `lib/features/reports/presentation/models/report_family.dart:29,137`: the Reports page reads
  `report=projectStatement` (the enum name). That value is not declared in `routes.dart` (see follow-ups).

### Design
Domain (`lib/features/projects/domain/`):
- `entities/project_upload_file.dart`: `ProjectUploadFile(fileName, bytes, contentType)`.
- `entities/project_attachment_upload.dart`: `ProjectAttachmentUpload(projectId, type, title, files)`.
- `entities/project_statement_export.dart`: `ProjectStatementExport` (the `ExportJobDto` fields the workspace
  shows) and `ProjectStatementExportRequest(projectId, format, from, to, idempotencyKey)`.
- `entities/project_enums.dart`: add `ProjectExportFormat { pdf, xlsx, csv }` and
  `ProjectExportStatus { queued, running, completed, failed, expired, unknown }`.
- `repositories/project_attachments_repository.dart`: `listAttachments`, `addAttachments`.
- `repositories/project_workspace_repository.dart`: add `exportStatement`.
- Use cases: `ListProjectAttachments`, `AddProjectAttachments` (requires one file or more and a title of at most
  200 characters, mirroring the API and the column), `ExportProjectStatement` (requires `from <= to` when both are
  set, mirroring the validator).

Data:
- `ProjectsRemoteDataSource`: `listAttachments`, `addAttachments` (multipart: repeated `files`, `type` in the
  API's PascalCase, `title` only when not blank), `exportStatement` (`POST exports` with the idempotency key).
- `models/project_statement_export_model.dart`: request JSON and `ExportJobDto` parsing. Attachments reuse
  `ProjectAttachmentModel`.
- `repositories/project_attachments_repository_impl.dart`; `ProjectWorkspaceRepositoryImpl.exportStatement`.

Presentation:
- Providers: `projectAttachmentsRepositoryProvider` and the three use cases (`projects_providers.dart`);
  `projectAttachmentsProvider(projectId)` (read, no auto-retry, watches `DataTopic.projects`).
- Controllers (`project_files_controllers.dart`): `AddProjectAttachmentsController` (success invalidates the
  attachments list and the project detail) and `ProjectStatementExportController`.
- `ProjectPermissions.canUploadPlans` (Owner, Administrator, Site Supervisor).
- Plans tab: list from the attachments read; "Add file" opens `PlanUploadDialog` (category, optional title,
  choose files, chosen list with remove, labelled "Uploading N files" while busy, server failure shown, input kept);
  each file row has "Open" through `ExternalLinkLauncher` with the signed link made absolute against
  `AppConfig.apiBaseUrl`; a Refresh button gets fresh links.
- Ledger tab: "Export" opens a form (format; the period is stated, including the server's current-month default
  when no dates are set) and then a result dialog (file name, format, expiry, "Download" and "Copy link", or the
  server's failure message for `Failed`). "Statement in Reports" hands off to
  `/money/reports?report=projectStatement&projectId=…&clientId=…[&from&to]` with the way back.
- Quotations tab: "Open in Quotations" hands off to `/money/quotations?projectId=…` with the way back.

Tests: model, data source, repository, use case and controller unit tests; widget tests for the Plans tab, the
upload dialog, the Ledger export flow and both links.

### Out of scope
- Deleting or renaming plan files: the API has no endpoint.
- Share links for attachments (`POST /shares` with `attachmentId`): owned by Reports; not asked for here.
- `includeAttachments` on the export: not shown in the prototype; left false.
- Upload byte progress: `postMultipart` supports it, but showing it needs a progress channel through the domain;
  the dialog shows a labelled busy state instead.

### Open questions
1. Closed projects: the API accepts plan uploads on a closed project (`ProjectService.AddAttachmentsAsync` has no
   closed check) and the UX doc only says closed projects block routine new *transactions*. The app follows the
   API and allows the upload. Should uploads be blocked once a project is closed?
2. Uploader: UX checklist line 547 lists "uploader", but `AttachmentDto` has no uploader field. Not shown.
3. Export with no dates: the server exports the current month (`DateRange.Resolve`), while the Ledger tab with no
   dates shows every entry. The dialog says so. Should the app send the project start date as `from` instead?
   Not invented here.
4. Upload idempotency (added 2026-11-21, review fix): `POST /projects/{id}/attachments` has no `[Idempotent]`
   filter (`ProjectsController.cs:45-49`; compare `AddAdvance` at line 68). When a timeout or dropped connection
   hides the outcome, the app cannot tell whether the server stored the files, and a resubmit stores them twice.
   The app now re-reads the list and makes the user choose the files again (see Review). Should the API accept an
   `Idempotency-Key` on plan uploads so a retry is safe?

## 2. Review
| Finding | Severity | Resolution |
|---|---|---|
| `UploadFile` lives in `core/network`, which domain may not import | Medium | Domain gets its own `ProjectUploadFile`; the data source maps it to `UploadFile` (same pattern as materials' `CaptureFile`) |
| Signed file links are relative (`/api/v1/files/…`) and expire | Medium | Resolved against `AppConfig.apiBaseUrl` at open time; never stored. A Refresh action and a footnote cover expiry |
| Opening a link after an `await` can be blocked as a pop-up on web | Medium | Downloads open from a button press in the result dialog, never automatically after the request |
| Export status `Failed` arrives as HTTP 200 | Medium | Result dialog shows the server's `error` and no download button |
| `reports` and `payroll` already have export helpers and a link resolver | Low | Cross-feature presentation imports are not allowed (F15). Projects keeps a small resolver; follow-up to move one into `core` |
| `report=projectStatement` value is not declared in `routes.dart` | Low | This step may not edit `routes.dart`; the value is a documented constant in the projects feature. Follow-up |
| Adding `exportStatement` to `ProjectWorkspaceRepository` | Check | It is this feature's own interface, read-side and ledger-scoped; no shared interface (`ApiClient`) changes |
| Upload limits (10 files, 25 MB) are server configuration | Check | Not hard-coded; the server message is shown |
| No `dart:io`, no hard-coded colours, paths from `AppRoutes` only | Check | Done |
| Money, ledger or auth logic | Check | None. Export is a read-only report; uploads change no balance |
| (Post-build review, 2026-11-21) Plan upload is not idempotent, and the kept-input retry can store the files twice after a timeout | Medium | Verified: `ProjectsController.cs:45-49` has no `[Idempotent]`, and the controller only invalidated on success. Fixed: `isPlanUploadOutcomeUnknown` (a `NetworkFailure` other than `badCertificate`) makes `AddProjectAttachmentsController` re-read `projectAttachmentsProvider` and `projectDetailProvider` on failure too; the binder clears the chosen files and `PlanUploadDialog` shows a warning ("The upload may have finished. Check the plan list before trying again…") instead of the error. Category and title stay. Server-rejected failures (validation, `FILE_UPLOAD_FAILED`) still keep every input. Open question 4 records the missing server idempotency |

### Approval
Approved by user on 2026-11-19 (direct answer): decision 4, "Do the cleanup: … missing APIs (project attachments,
…)", and decision 3 for file picking and opening links through core interfaces. No money, ledger or auth change is
made in this step.

## 3. Execution (2026-11-21)
Built only what the plan lists. Nothing outside `lib/features/projects/`, `test/features/projects/` and
`docs/features/projects/` was edited.

Files added (`lib/features/projects/`):
- `domain/entities/project_upload_file.dart`, `project_attachment_upload.dart`, `project_statement_export.dart`,
  `project_statement_export_request.dart`
- `domain/repositories/project_attachments_repository.dart`
- `domain/usecases/list_project_attachments.dart`, `add_project_attachments.dart`, `export_project_statement.dart`
- `data/models/project_statement_export_model.dart`
- `data/repositories/project_attachments_repository_impl.dart`
- `presentation/models/project_links.dart` (signed-link resolver, Quotations and Reports handoff queries)
- `presentation/providers/project_files_controllers.dart` (`AddProjectAttachmentsController`,
  `ProjectStatementExportController`; `.g.dart` generated in Verify)
- `presentation/pages/project_files_flows.dart` (upload flow with the picker, open-link, export flow)
- `presentation/widgets/plan_upload_dialog.dart`, `statement_export_result_dialog.dart`

Files changed:
- `domain/entities/project_enums.dart`: `ProjectExportFormat`, `ProjectExportStatus`.
- `domain/repositories/project_workspace_repository.dart` and `data/repositories/project_workspace_repository_impl.dart`:
  `exportStatement`.
- `data/datasources/projects_remote_data_source.dart`: `listAttachments`, `addAttachments` (multipart),
  `exportStatement` (`POST exports` with `Idempotency-Key`).
- `presentation/providers/projects_providers.dart`: attachments repository and the three use cases.
- `presentation/providers/projects_queries.dart`: `projectAttachmentsProvider` (no auto-retry, watches
  `DataTopic.projects`).
- `presentation/providers/project_permissions.dart`: `canUploadPlans`.
- `presentation/widgets/plans_tab_view.dart`: reads the attachments list, Add file (role-gated), Refresh, Open per file.
- `presentation/widgets/ledger_tab_view.dart`: Export and "Statement in Reports".
- `presentation/widgets/project_records_tabs.dart`: "Open in Quotations" on the Quotations tab.
- `presentation/pages/project_workspace_page.dart`: wires the above; Refresh also invalidates the attachments list.

Invalidation after a successful upload: `projectAttachmentsProvider(projectId)` and `projectDetailProvider(projectId)`.
No `LedgerRevision` bump: neither write changes a balance.

Tests added (`test/features/projects/`):
- `fixtures/project_files_fixtures.dart`; `helpers/projects_mocks.dart` (+ `MockProjectAttachmentsRepository`);
  `helpers/projects_router.dart` (optional attachments repository, Reports stub route)
- `data/models/project_statement_export_model_test.dart`
- `data/datasources/project_files_remote_data_source_test.dart`
- `data/repositories/project_attachments_repository_impl_test.dart`, `project_workspace_export_test.dart`
- `domain/usecases/list_project_attachments_test.dart`, `add_project_attachments_test.dart`,
  `export_project_statement_test.dart`
- `presentation/providers/project_files_controllers_test.dart`; `project_permissions_test.dart` (+ upload role cases)
- `presentation/models/project_links_test.dart`
- `presentation/pages/project_workspace_files_test.dart` (Plans list, open link, viewer gate, upload success,
  missing file, upload failure keeps input, export with range, default-period note, failed export, Reports link,
  Quotations link)

All of these tests ran and passed in the Verify step (2026-11-21).

### Deviations
- The Plans tab now reads `GET /projects/{id}/attachments` instead of the project detail's copy, so each visit gets
  fresh signed links. The detail's `attachments` field is unchanged and still parsed.
- The export period note and the result dialog wording state the server rules (current-month default, short-lived
  link) rather than a fixed number of minutes, because `SignedUrlMinutes` is configuration.
- The 2026-11-14 known gap "Plans are listed read-only" is closed by this stage.
- Review fix (2026-11-21, inside the approved scope): unknown-outcome upload handling in
  `presentation/providers/project_files_controllers.dart`, `presentation/pages/project_files_flows.dart` and
  `presentation/widgets/plan_upload_dialog.dart` (`outcomeUnknown`, `outcomeUnknownMessage`). This deliberately
  departs from "input kept on failure" for the files only, because a resend would duplicate them. Tests added: four
  controller-file tests (re-read on timeout, no re-read on a server rejection, and two `isPlanUploadOutcomeUnknown`
  case tests) and the widget test "warns and drops the files when a timeout leaves the upload
  outcome unknown".

## 4. Verify
Run on 2026-11-21 from `C:\Users\yasir\projects\heavens_architecture`, scoped to this feature's paths
(other features were being built concurrently, so the whole-app `flutter analyze`/`flutter test` and the
web/windows builds were not run here).

Codegen (`C:\flutter\bin\dart.bat run build_runner build --force-jit`):
```
  18s riverpod_generator on 1516 inputs: 1508 skipped, 7 same, 1 no-op; spent 13s analyzing, 3s resolving
  0s freezed on 1516 inputs: 1508 skipped, 8 no-op
  3s json_serializable on 3032 inputs: 3014 skipped, 18 no-op; spent 3s analyzing
  2s source_gen:combining_builder on 3032 inputs: 3025 skipped, 7 same; spent 1s tracking
  Built with build_runner/jit in 27s; wrote 14 outputs.
```

Format (`dart format lib/features/projects test/features/projects`), first run:
```
Formatted lib\features\projects\domain\entities\project_enums.dart
Formatted 122 files (1 changed) in 0.28 seconds.
```

`flutter analyze lib/features/projects test/features/projects`, first run:
```
   info - Don't use adjacent strings in a list literal - lib\features\projects\domain\usecases\add_project_attachments.dart:43:15 - no_adjacent_strings_in_list
   info - Sort directive sections alphabetically - lib\features\projects\presentation\providers\projects_providers.dart:21:1 - directives_ordering
   info - A type annotation is needed because it isn't obvious - lib\features\projects\presentation\widgets\plans_tab_view.dart:37:10 - specify_nonobvious_property_types
3 issues found. (ran in 10.2s)
```
Fixes: joined the title-length message into one string literal; swapped the `list_project_assignments` /
`list_project_attachments` imports; typed `PlansTabView.groups` as `List<ProjectAttachmentType>`.

After the fixes:
```
Formatted 122 files (0 changed) in 0.27 seconds.
Analyzing 2 items...
No issues found! (ran in 3.1s)
```

`flutter test test/features/projects`:
```
01:12 +178: All tests passed!
```

Boundary check (grep): no `package:flutter`, Riverpod, Dio, `data/` or `presentation/` imports under
`lib/features/projects/domain/`; under `presentation/`, only `providers/projects_providers.dart` (the
composition root) imports `data/`.

Re-run after the upload idempotency review fix (2026-11-21):
```
Built with build_runner/jit in 26s; wrote 4 outputs.
Formatted 122 files (0 changed) in 0.27 seconds.
Analyzing 2 items...
No issues found! (ran in 6.1s)
```
`flutter test test/features/projects`:
```
02:08 +183: All tests passed!
```

Not verified: whole-app analyze and test, web/windows builds, and the live API check of the multipart upload
and the export (see Follow-ups).

## 5. Follow-ups (outside this feature's files)
- `lib/app/router/routes.dart`: declare the Reports `report` value for the project statement (for example
  `ReportsQueryKeys.projectStatementValue = 'projectStatement'`) and use it in both reports and projects.
- `lib/core`: one shared signed-link resolver (projects, reports and payroll each have their own).
- Tracker `docs/features/README.md`: record this stage and the three open questions above.
- Live API check of the upload (multipart binding of `Type`/`Title`) and the export as Owner and Site Supervisor.
- Tracker: add open question 4 (no `[Idempotent]` on `POST /projects/{id}/attachments`). If the API adds it, send
  one `Idempotency-Key` per upload intent and restore the kept-files retry.
