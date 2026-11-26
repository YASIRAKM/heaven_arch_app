# Audit: Logic

**Status:** In progress (built; scoped verify passed 2026-11-21; route registration, whole-project verify and live API check pending)
**Started:** 2026-11-21

## 1. Plan

### Goal
Read the business's audit trail with filters, and give other features one use case for "the history of this
record".

### Sources
- `../HeavenArchitecture/docs/api/endpoints.md` §6.7 "Audit — `/audit`": `GET /audit`, Access `Owner, Admin`,
  query `?entityType&entityId&action&fromUtc&toUtc&page&pageSize`.
- `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Audit/AuditQueryService.cs`:
  `AuditEventDto(Id, AtUtc, ActorUserId, ActorName, Action, EntityType, EntityId, BeforeJson, AfterJson, Reason,
  TraceId)`; `AuditQuery : PagingQuery` with `EntityType`, `EntityId` (exact match), `Action` (**prefix**,
  `StartsWith`), `FromUtc`, `ToUtc` (`DateTime?`, inclusive, on `CreatedAtUtc`); ordered newest first.
- `../HeavenArchitecture/src/HeavenArchitecture.Api/Controllers/ReportsController.cs` lines ~163-175:
  `AuditController`, `[Authorize(Policy = Policies.ManageOperations)]`, returns `ApiResponse.Paged`.
- `../HeavenArchitecture/docs/api/api-examples.json` key `"GET /api/v1/audit"`: two real events
  (`project.reopened` with a reason, `project.closed` with `reason: null`), paged `meta`.
- `endpoints.md` §2 roles; `ExceptionHandlingMiddleware` codes via
  `.claude/skills/port-dotnet-logic/references/contract-mapping.md`.

### Endpoint table
| Method and path | Access | Request | Response | Idempotent | Error codes | Use case |
|---|---|---|---|---|---|---|
| GET `/audit` | Owner, Admin | query above | `Paged<AuditEventDto>` | n/a | 401, 403 `FORBIDDEN`, 400 `VALIDATION_ERROR` (paging), 429, 500 | `GetAuditEvents`, `GetRecordHistory` |

### Rules
| Rule | Where | Classification |
|---|---|---|
| Role gate (Owner, Admin) | server policy | Server only; UI uses it only to skip a request for Supervisor/Viewer |
| Action filter is a prefix | `AuditQueryService` | Server only; the UI labels the field "Action starts with" |
| `fromUtc`/`toUtc` are `DateTime?`, not `DateOnly` | `AuditQuery` | Data source sends ISO-8601 UTC strings (the shared `buildQueryParameters` would shorten a `DateTime` to `yyyy-MM-dd`) |
| `beforeJson`/`afterJson` shape | per action, not a contract | Shown as raw text, never parsed |
| History needs both entity type and id | this app | Mirrored check in `GetRecordHistory` so a missing id never asks for the whole trail |

No status transitions (the trail is append-only).

### Design
- Domain: `AuditEvent` (freezed), `AuditQuery` (freezed), `RecordHistoryQuery` (freezed), `AuditRepository`
  (one read), `GetAuditEvents`, `GetRecordHistory`.
- Data: `AuditEventModel` (hand-read with `JsonRead`, like fleet), `AuditRemoteDataSource(Impl)`,
  `AuditRepositoryImpl` with `guard()`.
- Providers: `audit_providers.dart` (data source, repository, both use cases).

### Tests
Use cases (delegation, failure pass-through, history validation), model (example payload, nulls, round trip,
malformed), data source (exact query map including UTC strings, empty filters dropped), repository (403, 401, 400,
429, 500, network).

### Dependencies
F1-F3 (errors, envelope, paging), F5 (auth). No new package.

### Risks and open questions
- Entity type names are server class names (`Project`, `Business`, `UserBusinessMembership`). No catalogue endpoint
  exists, so the filter is free text (not invented as a list).
- Attendance correction history needs a reason field and Supervisor access (tracker B5); `/audit` stays
  Owner/Admin, so `GetRecordHistory` cannot serve Supervisors. Open question for the API owner.

## 2. Review
**Reviewed by:** Claude on 2026-11-21 (sources re-opened: `AuditQueryService.cs`, `ReportsController.cs`,
`api-examples.json`, `endpoints.md`). No independent subagent read: no money, auth or token logic, under ten logic
files.

| Finding | Severity | Resolution |
|---|---|---|
| `buildQueryParameters` formats any `DateTime` as `yyyy-MM-dd`, which would drop the time from `fromUtc`/`toUtc` | High | Data source pre-formats both as ISO-8601 UTC strings; test asserts the exact strings |
| Example `actorUserId` may be null for system events (`Guid?`) | Low | Nullable in model and entity |
| `entityId` is a string in the DTO (not a Guid) | Low | Kept as `String` |
| Paging limits | Check | `PageRequest` already clamps to 1..200 |

Checklist: sources re-read; nothing invented (no catalogue, no parsed snapshots); types match the example payload;
no money fields; error codes covered; no idempotent writes.

### Approval
Approved by user on 2026-11-19 (direct answer): decision 4, "Do the cleanup: architecture import fixes, missing APIs
(project attachments, quotation/settlement PDFs, Audit, Files/Shared, BusinessSettings), bulk attendance screen, live
API check." (Relayed to this step by the workflow; no money, ledger, auth or token change in this feature.)

## 3. Execution

### Changes
- Domain: `lib/features/audit/domain/entities/audit_event.dart`, `audit_query.dart`, `record_history_query.dart`;
  `domain/repositories/audit_repository.dart`; `domain/usecases/get_audit_events.dart`, `get_record_history.dart`.
- Data: `data/models/audit_event_model.dart`, `data/datasources/audit_remote_data_source.dart`,
  `data/repositories/audit_repository_impl.dart`.
- Providers: `presentation/providers/audit_providers.dart`.
- Tests: `test/features/audit/fixtures/audit_fixtures.dart`, `domain/usecases/audit_usecases_test.dart`,
  `data/audit_data_test.dart`.

### Deviations from plan
None.

### Verification
Scoped verify step run 2026-11-21 (other features were being built at the same time, so whole-project
`flutter analyze` / `flutter test` were not run here).

Fixes made during verify (2026-11-21):
- Analyzer infos: null-aware map entries in `AuditFilter.toQuery`, `pageSize` now `PageRequest.defaultPageSize` (redundant argument removed), typed `AsyncLoading<Paged<AuditEvent>>` in `AuditLogPage`.
- Bug: "Apply filters" sent the draft captured at the last build, so typed text was lost (typing does not rebuild the bar). The button now reads the draft when pressed (`audit_filter_bar.dart`).
- Overflow at 320 px and 2x text: date buttons are `Flexible` inside their row, and the pager buttons sit in a `Wrap`.
- Test: the route test now pumps `MaterialApp.router` with `AppTheme.light()`, because `Callout` reads the app token extension.

| Check | Result |
|---|---|
| Codegen | `C:\flutter\bin\dart.bat run build_runner build --force-jit`: `Built with build_runner/jit in 26s; wrote 2 outputs.` |
| Format | `dart format` on the three feature lib and test dirs: `Formatted 93 files (0 changed)` |
| `flutter analyze lib/features/audit test/features/audit` | `No issues found!` (the first run reported 6 infos across audit and business_settings; fixed as above) |
| Architecture boundaries | `check_boundaries.ps1`: `PASS: no import-boundary violations.`, exit code 0 |
| Grep checks | No `/data/` imports in pages or widgets; no `dart:io`, `print(`, `Dio(`, `SharedPreferences.getInstance(`, `FlutterSecureStorage(` or `Connectivity(` in the feature |
| `flutter test test/features/audit` | `+34: All tests passed!` (all three features together: `+119: All tests passed!`) |
| Whole-project analyze and test | Not run in this step |
| Live API | Not checked against a live API |
| Route registration | Not done: the route is not yet registered in `lib/app` (outside this step's files) |
| iOS and macOS | Not verified: cannot build on Windows |

### Follow-ups
- Bind `GetRecordHistory` for other features in `lib/app/di/feature_bindings.dart` when a "History" section is
  planned.
