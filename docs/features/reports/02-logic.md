# Reports & exports: Logic

**Status:** Verified
**Verified:** 2026-11-14, re-verified 2026-11-17 after the review fixes (codegen, format, analyze and tests for `lib/features/reports` and `test/features/reports`; builds not run)
**Started:** 2026-11-11

## 1. Plan

### Goal
The app can read every report the API serves (dashboard, project statement, vendor statement, payroll, vehicles,
cashbook, profit and loss), create export files (PDF, XLSX, CSV) with an idempotency key, list and re-open exports,
and create, list and revoke share links, with the API's validation mirrored for fast feedback and every API error
mapped to a `Failure`. It also reads the small lookup lists the report filters need.

### Sources
- `../HeavenArchitecture/docs/api/endpoints.md`: §1 (roles), §2 (Access values, 404 for unassigned projects), §3
  (envelope, error codes, idempotency, rate limit `exports` 10/min), §4 (three ledgers; reports aggregate them), §5
  (reports, exports and sharing: `reportType`, `format`, signed URL for 30 minutes, shares 1 to 168 h), §6.7
  (Reports, Exports, Shares tables).
- `../HeavenArchitecture/docs/api/openapi.json`: `ExportRequest`, `ExportReportType`, `ExportFormat`, `ShareRequest`.
- `../HeavenArchitecture/docs/api/api-examples.json`: real payloads for all seven `GET /reports/*`, `POST /exports`,
  `GET /exports`, `GET /exports/{exportId}`, `POST /shares`, `GET /shares`, `DELETE /shares/{shareId}`.
- `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Reports/ReportContracts.cs`: `ReportQuery`,
  `ReportMeta`, `ActivityRow`, `DashboardDto`, `KindTotal`, `ProjectStatementDto`, `VendorBillRow`,
  `VendorStatementDto`, `PayrollReportRow`, `PayrollReportDto`, `VehicleReportRow`, `VehicleReportDto`,
  `CashbookReportDto`, `AmountLine`, `ProfitLossDto`.
- `.../Features/Reports/ReportService.cs`: which roles each report allows (`HasFullAccess` checks throw
  `ForbiddenException`), project access check (`EnsureCanAccessAsync`, 404), profit and loss basis text, business-wide
  P&L only for Owner/Administrator.
- `.../Features/Exports/ExportContracts.cs`: `ExportRequest`, `ExportJobDto`, `ShareRequest`, `ShareDto`,
  `ExportLimits` (24 h retention, default 24 h share, max 168 h), `ExportRequestValidator`, `ShareRequestValidator`.
- `.../Features/Exports/ExportService.cs`: export runs inline and returns `Completed` or `Failed` with `error`;
  domain exceptions surface as API errors; non-full roles only see their own exports (404 otherwise); share needs a
  completed unexpired export (`InvalidStateException`, 409 `INVALID_STATE`); revoke is a no-op when already revoked.
- `.../Application/Common/DateRange.cs`: `from` defaults to the 1st of `to`'s month, `to` defaults to today;
  `from > to` → `VALIDATION_ERROR` on `from`; more than 366 × 3 days → `VALIDATION_ERROR` on `to`.
- `.../Features/Projects/ProjectContracts.cs` (`ProjectDto`, `ProjectLedgerDto`, `ProjectLedgerEntryDto`),
  `.../Features/Vendors/VendorContracts.cs` (`VendorDto`, `VendorLedgerDto`, `VendorLedgerEntryDto`),
  `.../Features/Cashbook/CashbookContracts.cs` (`CashbookDto`, `CashbookAccountSummaryDto`, `CashbookEntryDto`),
  nested in the report DTOs.
- `.../Domain/Enums/Enums.cs`: `ProjectStatus`, `LedgerDirection`, `ProjectLedgerKind`, `VendorLedgerKind`,
  `CashAccountType`, `CashDirection`, `ReconciliationState`, `MaterialBillStatus`, `ExportFormat`, `ExportStatus`,
  `ExportReportType`.
- `.../Api/Controllers/ReportsController.cs`: `ReportsController` (policies per action), `ExportsController`
  (`[Idempotent]`, `[EnableRateLimiting("exports")]`, 201 on create), `SharesController` (`ManageOperations`, 201,
  204 on revoke).
- Lookup lists for filters: `GET /clients` (any member, paged), `GET /projects?clientId` (any member, paged,
  assigned only for Supervisor/Viewer), `GET /vendors` (any member, paged), `GET /employees` (Owner, Admin,
  Supervisor, paged), `GET /vehicles` (Owner, Admin, paged), `GET /cash-accounts` (Owner, Admin, not paged; see
  `CashbookController.cs` `List` → `ApiResponse.Ok(list)`). Field names from `ClientContracts.cs`, `ProjectDto`,
  `VendorDto`, `EmployeeContracts.cs` (`FullName`, `Role`), `VehicleContracts.cs` (`Name`, `RegistrationNumber`),
  `CashAccountDto` (`Name`, `Type`).
- This repo: F1/F2 (`guard`, `Failure`), F3 (`unwrapObject`, `unwrapData`, `unwrapPaged`, `Paged<T>`,
  `PageRequest`, `buildQueryParameters`), F6 (`ApiRequestOptions`, `IdempotencyKey`), F8 (`DecimalConverter`,
  `DateOnlyConverter`, `UtcDateTimeConverter`, nullable variants).

### Scope
- In scope: every Reports endpoint (7), every Exports endpoint (3), the Shares endpoints (3; `ShareRequest` and
  `ShareDto` live in `ExportContracts.cs` and the UX flow has a secure-share step), and six lookup list reads.
- Out of scope: `GET /shared/{token}` (anonymous download for people outside the app), `GET /files/{id}` (the
  signed download itself), the Quotation, Settlement and PayrollRun export screens (other modules), any
  calculator (all report figures are server-computed).

### Design

**Endpoints**

| Method and path | Access | Request | Response | Idempotent | Error codes | Use case |
|---|---|---|---|---|---|---|
| GET `/reports/dashboard` | Owner, Admin | `ReportQuery` | `DashboardDto` | no | 400 VALIDATION_ERROR, 401, 403 | `GetDashboardReport` |
| GET `/reports/projects/{projectId}/statement` | any member | `from,to` | `ProjectStatementDto` | no | 400, 401, 404 (unassigned) | `GetProjectStatement` |
| GET `/reports/vendors/{vendorId}/statement` | Owner, Admin | `from,to` | `VendorStatementDto` | no | 400, 401, 403, 404 | `GetVendorStatement` |
| GET `/reports/payroll` | Owner, Admin | `from,to,employeeId` | `PayrollReportDto` | no | 400, 401, 403 | `GetPayrollReport` |
| GET `/reports/vehicles` | Owner, Admin | `from,to,vehicleId,projectId` | `VehicleReportDto` | no | 400, 401, 403 | `GetVehicleReport` |
| GET `/reports/cashbook` | Owner, Admin | `from,to,accountId` | `CashbookReportDto` | no | 400, 401, 403 | `GetCashbookReport` |
| GET `/reports/profit-loss` | any member (business-wide: Owner, Admin) | `from,to,projectId` | `ProfitLossDto` | no | 400, 401, 403, 404 | `GetProfitLossReport` |
| POST `/exports` | any member | `ExportRequest` | `ExportJobDto` (201) | yes | 400, 401, 403, 404, 409 IDEMPOTENCY_CONFLICT, 429 RATE_LIMITED | `CreateExport` |
| GET `/exports` | any member (own only unless Owner/Admin) | `page,pageSize` | paged `ExportJobDto` | no | 401 | `ListExports` |
| GET `/exports/{exportId}` | any member | | `ExportJobDto` with fresh link | no | 401, 404 | `GetExport` |
| GET `/shares` | Owner, Admin | | `ShareDto[]` (not paged) | no | 401, 403 | `ListShares` |
| POST `/shares` | Owner, Admin | `ShareRequest` | `ShareDto` (201) | no | 400, 401, 403, 404, 409 INVALID_STATE | `CreateShare` |
| DELETE `/shares/{shareId}` | Owner, Admin | | 204 | no | 401, 403, 404 | `RevokeShare` |
| GET `/clients`, `/projects`, `/vendors`, `/employees`, `/vehicles`, `/cash-accounts` | per §6 | `pageSize=200`, `clientId` for projects | id + name | no | 401, 403 | `GetReportLookupOptions` |

**Rules: server only, preview or mirrored**

| Rule | Source | Classification |
|---|---|---|
| Every figure, total, margin, profit, running balance | `ReportService.cs` | Server only. Shown as sent. |
| Role checks per report | `ReportService.cs`, controller policies | Server only. The UI uses them to choose what to show (Wiring). |
| `from` must be on or before `to`; range at most 366 × 3 days | `DateRange.Resolve` | Mirrored in `ReportRules.period`, as `ValidationFailure` with the server's field keys and messages, when both dates are given. |
| Export: `projectId` for ProjectStatement, `vendorId` for VendorStatement, `quotationId` for Quotation, `settlementId` for Settlement, `payrollRunId` for PayrollRun; `to >= from` | `ExportRequestValidator` | Mirrored in `ReportRules.exportRequest` with the validator's messages. |
| Share: exactly one of `exportId`/`attachmentId`; hours 1 to 168; label at most 200 | `ShareRequestValidator` | Mirrored in `ReportRules.shareRequest`. |
| Share needs a completed, unexpired export | `ExportService.ShareAsync` | Server only (409 INVALID_STATE). |

**Domain** (`lib/features/reports/domain/`, pure Dart, `@freezed` entities without JSON)
- Enums (each with `unknown`): `ProjectStatus`, `LedgerDirection`, `ProjectLedgerKind`, `VendorLedgerKind`,
  `CashAccountType`, `CashDirection`, `ReconciliationState`, `MaterialBillStatus`, `ExportFormat`, `ExportStatus`,
  `ExportReportType`. Names prefixed with `Report` where they could clash with other features' later enums
  (`ReportProjectStatus`).
- Entities: `ReportMeta`, `DashboardReport` + `ReportActivity`, `ProjectStatement` + `StatementProject` +
  `ProjectLedger` + `ProjectLedgerEntry` + `LedgerKindTotal`, `VendorStatement` + `StatementVendor` + `VendorLedger`
  + `VendorLedgerEntry` + `VendorBillLine`, `PayrollReport` + `PayrollReportRow`, `VehicleReport` +
  `VehicleReportRow` (expenses `Map<String, Decimal>`; category keys are server text), `CashbookReport` +
  `CashbookAccountSummary` + `CashbookEntry`, `ProfitLossReport` + `AmountLine`, `ExportJob`, `ShareLink`,
  `ReportLookupOption`.
- Params: `ReportQuery` (from, to, projectId, vendorId, employeeId, vehicleId, accountId), `StatementParams`
  (subject id + query), `ExportRequest`, `ShareRequest`, `ReportLookupQuery` (kind, clientId).
- Repositories (ISP): `ReportsRepository` (7 reads), `ExportsRepository` (exports and shares), `ReportLookupRepository`.
- Use cases: one per row of the endpoint table (14). Validation use cases return `Left(ValidationFailure)` without a
  call when the mirrored rule fails; otherwise they return the repository result unchanged.

**Data** (`lib/features/reports/data/`)
- `@freezed` models with `fromJson`/`toJson`/`toEntity()`. Money uses `@DecimalConverter()`, `DateOnly` uses
  `@DateOnlyConverter()`, timestamps use `@UtcDateTimeConverter()`. Enums travel as `String` in the models and are
  mapped by `wire_enum.dart` (PascalCase ↔ enum, unknown fallback), because domain enums cannot carry
  `json_annotation`. Vehicle `expenses` stays a raw map in the model and is converted with `decimalFromJson`.
- `ReportQueryModel` turns a `ReportQuery` into query parameters with `buildQueryParameters`.
- `ExportRequestModel` serializes exactly the `ExportRequest` contract (all keys present, nulls kept, dates
  `yyyy-MM-dd`, enums PascalCase).
- Remote data sources use `ApiClient` and `unwrapObject`/`unwrapData`/`unwrapPaged`. `createExport` passes the
  `IdempotencyKey` through `ApiRequestOptions`.
- Repository impls wrap every call in `guard()`.

**Money**: `Decimal` everywhere (amounts, units, overtime hours and shifts). `sizeBytes` is `int`.

**Idempotency**: only `POST /exports` is idempotent. The key is supplied by the caller (one per intent; Wiring holds
it). No automatic retry anywhere.

**Status transitions**

| From | Action | To | Role |
|---|---|---|---|
| (none) | Create export | Completed or Failed (inline) | any member (server checks the report's own access) |
| Completed | 24 h pass | Expired (maintenance job) | server |
| Share active | Revoke | Revoked | Owner, Admin |
| Share active | Expiry passes | Expired | server |

### Files
- Domain: `entities/` (`report_enums.dart`, `report_meta.dart`, `report_query.dart`, `dashboard_report.dart`,
  `project_statement.dart`, `vendor_statement.dart`, `payroll_report.dart`, `vehicle_report.dart`,
  `cashbook_report.dart`, `profit_loss_report.dart`, `export_job.dart`, `export_request.dart`, `share_link.dart`,
  `report_lookup.dart`), `rules/report_rules.dart`, `repositories/` (3), `usecases/` (14).
- Data: `models/` (`wire_enum.dart`, one model file per report, `export_job_model.dart`,
  `export_request_model.dart`, `share_link_model.dart`, `report_query_model.dart`, `report_lookup_option_model.dart`),
  `datasources/` (3), `repositories/` (3).
- Presentation providers: `presentation/providers/reports_providers.dart`.

### Tests
- Use cases: each delegates and returns the repository's `Either` unchanged; validation cases return
  `ValidationFailure` without calling the repository.
- `ReportRules`: period order and three-year limit, export required ids, share rules.
- Models: real payloads from `api-examples.json` (numbers as `118`, `200000.0`, `0`), nulls, unknown enum value,
  `toJson` round trip, `toEntity()`; `ExportRequestModel` serializes to the exact contract JSON.
- Data sources: paths, query parameters and the idempotency header.
- Repositories: success → `Right(entity)`; `VALIDATION_ERROR`, `FORBIDDEN`, `NOT_FOUND`, `IDEMPOTENCY_CONFLICT`,
  `INVALID_STATE`, `RATE_LIMITED` and network → matching `Failure`.

### Dependencies
None new. F1 to F3, F6 and F8 are Verified.

### Risks and open questions
1. **UX families with no endpoint** (quotations/variations, material purchases/returns, attendance alone,
   expenses/assets, receivables): not shown and not invented. Question for the product owner: add endpoints or drop
   them from the UX spec?
2. **Share URL shape**: the example payload shows `"url": "/api/v1/shared/{token}.4J6H..."`. `ExportService.ToDto`
   (line 410) does replace `{token}` with the escaped signed token, so the example is redacted, not a bug. The app
   shows the URL as sent. `downloadUrl` is null unless the status is `Completed` (`ToDto`, line 404), and a
   completed export past `expiresAtUtc` is reported as `Expired`.
3. **Relative links**: `downloadUrl` and share `url` are server-relative (`/api/v1/...`). The app resolves them
   against the configured API origin for display and copying. If the API is served behind a different public host,
   the link may differ; question for the API owner.
4. **Large amounts**: money arrives as JSON numbers (F8 limit of about 15 significant digits). Report totals are
   business-wide sums; flagged, not expected to exceed the limit.
5. **Lookups beyond 200 records**: pickers load one page of 200. Server-side search in pickers is a follow-up.
6. **Not checked against a live API**: unit tests use mocks.

## 2. Review

**Reviewed by:** Claude on 2026-11-11. No subagent was used; the feature-workflow skill asks for an independent read
for stages over about ten files, so this is recorded as a gap. Sources were re-opened rather than trusted from the
plan: `ReportContracts.cs`, `ReportService.cs`, `ExportContracts.cs`, `ExportService.cs`, `ReportsController.cs`,
`DateRange.cs`, `Enums.cs`, the nested DTO files, `endpoints.md` §1 to §6.7 and every reports/exports/shares entry in
`api-examples.json`.

### Checklist
Common:
- [x] Every source was re-read, not assumed
- [x] Nothing in scope is missing from the sources, and nothing is invented (lookups are existing list endpoints)
- [x] Unspecified rules are questions, not guesses (missing families, share URL, link host)
- [x] Fits `architecture.md`, `solid.md` and `riverpod.md` (three small repositories; enums plain in domain)
- [x] Works on compact, medium and expanded, and on web (no `dart:io`; no files written to disk)
- [x] Test plan covers every required kind in `testing.md`

Logic:
- [x] Types match `openapi.json` and a real payload in `api-examples.json`
- [x] Money, quantity and rate use `Decimal`
- [x] No server-owned rule is reimplemented (only the validators are mirrored)
- [x] Each error code the endpoints can return is handled (F2 mapping; repository tests per code)
- [x] Idempotent writes identified from `endpoints.md` (`POST /exports` only)
- [x] Any ported calculator has C#-generated parity values (none ported)

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| `ExportRequest` has eight nullable ids plus `includeAttachments`; the API binds nulls | Medium | Model writes every key, nulls included (`include_if_null: true`), tested against the example request |
| Vehicle report `expenses` is a dictionary keyed by category text | Medium | Kept as `Map<String, Decimal>`; keys shown as sent, not mapped to an enum that could drift |
| `GET /shares` and `GET /cash-accounts` are not paged | Low | `unwrapData` with a list parser, not `unwrapPaged` |
| Report `includes` and `basis` are server text the UX requires to be shown | Low | Carried through the entity unchanged |
| Supervisor/Viewer get 404 for unassigned projects | Medium | Mapped to `NotFoundFailure`; UI shows "not found or no access" |
| Riverpod 3 retries failed providers by default (10 times), which would hammer 403 and 429 | High | Logic exposes plain use cases; Wiring disables automatic retry on every reports provider |
| Duplicate enum names across features later (`ProjectStatus`) | Low | Report-prefixed names |
| Several public classes per entity and model file (a report and its rows) | Low | Accepted: nested value types of one report stay with it. Recorded as a deviation from "one public class per file" |
| No independent subagent review | Low | Recorded as a gap |

#### Review findings, 2026-11-17 (post-verify code review)
Each finding was checked against the code and the .NET source before acting.

| Finding | Severity | Checked against | Outcome |
|---|---|---|---|
| R2. Lookup pickers read one page of 200 and filter on the device, and never send `includeArchived`, so records past 200 and archived projects/vendors cannot be chosen for a statement | Medium | Confirmed. `Paging.cs:12` `MaxPageSize = 200`; `endpoints.md` §6.2 to §6.6: `/clients`, `/projects`, `/vendors` take `search` and `includeArchived`, `/employees` and `/vehicles` take `search` only; `ClientService.cs:27`, `ProjectService.cs:41`, `VendorService.cs:31` hide archived rows unless `IncludeArchived`; the statements in `ReportService.cs` do not reject archived records; the three DTOs carry `IsArchived` | Fixed. `ReportLookupQuery` gained `search`; the data source sends it as `search` and sends `includeArchived=true` for clients, projects and vendors (not employees or vehicles, whose lists have no such parameter). The data source returns the `Paged` page and the repository returns a new `ReportLookupResult(options, totalCount)` with `isPartial`, so the UI can say when only part of a list is shown. `ReportLookupOption` gained `isArchived`, read from the DTO. UI side in [03-wiring.md](03-wiring.md) |

Approved: pre-approved by user on 2026-11-11 (incl. money/auth). The fix changes no money, ledger, auth or token
behaviour; it widens which records a read-only report can be asked for.

### Approval
**Approved:** pre-approved by user on 2026-11-11 (incl. money/auth). That wording comes from the orchestrating
script's task text; the user's own words were "complete it with all claude skills i added". This stage changes no
money, ledger, auth or token behaviour: reports are read-only, and the only writes create export files and share
links.

## 3. Execution

### Changes
Executed 2026-11-11 (domain and data) and 2026-11-12 (tests):
- Domain (`lib/features/reports/domain/`): `entities/` (`report_enums.dart`, `report_meta.dart`, `report_query.dart`
  with `StatementParams`, `dashboard_report.dart`, `project_statement.dart`, `vendor_statement.dart`,
  `payroll_report.dart`, `vehicle_report.dart`, `cashbook_report.dart`, `profit_loss_report.dart`, `export_job.dart`,
  `export_request.dart`, `share_link.dart` with `ShareRequest`, `report_lookup.dart`), `rules/report_rules.dart`,
  `repositories/` (`reports_repository.dart`, `exports_repository.dart`, `report_lookup_repository.dart`),
  `usecases/` (fourteen: seven `Get*Report`/statement reads, `CreateExport`, `ListExports`, `GetExport`,
  `ListShares`, `CreateShare`, `RevokeShare`, `GetReportLookupOptions`).
- Data (`lib/features/reports/data/`): `models/` (`wire_enum.dart`, one model file per report, `report_meta_model.dart`,
  `export_job_model.dart`, `export_request_model.dart`, `share_link_model.dart` with `ShareRequestModel`,
  `report_query_model.dart`, `report_lookup_option_model.dart`), `datasources/` (three), `repositories/` (three).
- Tests (`test/features/reports/`): `domain/rules/report_rules_test.dart`, `domain/usecases/report_usecases_test.dart`,
  `domain/usecases/export_usecases_test.dart`, `data/models/report_models_test.dart`,
  `data/models/export_models_test.dart`, `data/datasources/reports_remote_data_sources_test.dart`,
  `data/repositories/reports_repositories_test.dart`, with `fixtures/reports_fixtures.dart` built from
  `api-examples.json` (placeholders removed).

### Changes from the 2026-11-17 review
- `domain/entities/report_lookup.dart`: `ReportLookupQuery.search`, `ReportLookupOption.isArchived`, new
  `ReportLookupResult`. `report_lookup_repository.dart` and `get_report_lookup_options.dart` return it.
- `data/models/report_lookup_option_model.dart` reads `isArchived`; `data/datasources/report_lookup_remote_data_source.dart`
  sends `search` and `includeArchived` and returns `Paged`; `data/repositories/report_lookup_repository_impl.dart`
  maps to `ReportLookupResult`.
- Tests: data source (archived flag and query, typed search sent trimmed, employees without `includeArchived`, cash
  account count), repository (total count and archived flag carried through), use case and controller fixtures.

### Deviations from plan
1. Several public classes per entity and model file (a report and its rows), as recorded in Review.
2. Tests are grouped by area (all read use cases in one file, all export use cases in another, the three data
   sources in one file, the three repositories in one file) instead of one test file per `lib/` file.

### Verification
Verify step run on 2026-11-14 with Flutter 3.38.7. No fixes were needed; every check passed on the first run.

| Check | Result |
|---|---|
| Codegen | `C:\flutter\bin\dart.bat run build_runner build --force-jit` (2026-11-17): `Built with build_runner/jit in 32s; wrote 430 outputs.` (whole project, other features' outputs included; no errors) |
| Format | `C:\flutter\bin\dart.bat format lib/features/reports test/features/reports`: `Formatted 161 files (0 changed) in 0.43 seconds.` |
| `flutter analyze` | `flutter analyze lib/features/reports test/features/reports`: `No issues found! (ran in 2.9s)` |
| `flutter test` | `flutter test test/features/reports`: `00:25 +220: All tests passed!` (220 tests; 208 before plus 12 for the review fixes) |
| Architecture boundaries | Grep checks (2026-11-14): no `package:flutter`/Riverpod/Dio imports in `domain/`; no `dart:io`; no `print`/`debugPrint`; `reports/data/` imported in presentation only by `providers/reports_providers.dart`; no imports of other features. Two `// ignore: one_member_abstracts` with a same-line reason. |
| `flutter build web` | Not run in this verify step (task scope was codegen, format, analyze, tests per feature; whole-app builds are affected by features built concurrently) |
| `flutter build windows` | Not run in this verify step (task scope was codegen, format, analyze, tests per feature; whole-app builds are affected by features built concurrently) |
| iOS and macOS | Not verified: cannot build on Windows |
| Live API check | Not performed |

### Follow-ups
- Run `flutter build web` and `flutter build windows` once the concurrently built features settle.
- Open questions 1 to 3 above go to the product and API owners.
- ~~Server-side search for report lookups beyond 200 records.~~ Done 2026-11-17 (review finding R2).
- `/cash-accounts` is still read whole; `endpoints.md` gives it no paging or search.
