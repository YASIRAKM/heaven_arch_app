# Attendance: Logic

**Status:** Verified (2026-11-12)
**Started:** 2026-11-11

## 1. Plan

### Goal
The app can list, read, record, edit and bulk-record attendance through `/attendance`, read the reference data the
form needs (active employees, projects, the business week start), and map every API error to a `Failure`.

### Sources
- `../HeavenArchitecture/docs/api/endpoints.md` §2, §3 (`DUPLICATE_RECORD` example is attendance), "Attendance —
  `/attendance`", "Employees", "Projects" (`GET /projects`, assigned-only for Supervisor/Viewer), "Business"
  (`GET /business`, any member).
- `../HeavenArchitecture/docs/api/openapi.json` (`AttendanceDto`, `AttendanceRequest`, `AttendanceUpdateRequest`,
  `BulkAttendanceRequest`, `BulkAttendanceResult`, `AttendanceStatus`).
- `../HeavenArchitecture/docs/api/api-examples.json`: `GET /api/v1/attendance`, `POST /api/v1/attendance`,
  `POST /api/v1/attendance/bulk` (units as `0.5`, `1`, `0.0`).
- `.../Features/Attendance/AttendanceContracts.cs`: DTOs and validators (`EmployeeId` not empty, status in enum,
  overtime hours 0 to 24, shifts 0 to 3, note 1000, bulk 1 to 500 rows).
- `.../Features/Attendance/AttendanceService.cs`: duplicate employee/date → `ConflictException.Duplicate`; inactive
  employee → `InvalidStateException`; `EnsureNotLockedAsync` → `InvalidStateException` for rows in an approved or paid
  payroll run; `CheckProjectAsync` → project access plus `EnsureProjectOpenAsync` (`PROJECT_CLOSED`); list filtered
  to allowed projects for Supervisors; units from `AttendanceUnits.For(status, policy)`; bulk skips existing rows
  unless `overwriteExisting`.
- `.../Common/ProjectAccessService.cs`: `EnsureCanAccessAsync(null)` throws `ForbiddenException` unless full access.
- `.../Features/Projects/ProjectContracts.cs` (`ProjectDto`: `name`, `status`, `clientName`),
  `.../Features/BusinessSettings/BusinessService.cs` (`BusinessSettingsDto.weekStartsOn`, a .NET `DayOfWeek`).

| Method and path | Access | Request | Response | Idempotent | Error codes | Use case |
|---|---|---|---|---|---|---|
| GET `/attendance?from&to&employeeId&projectId&status&page&pageSize` | Owner, Admin, Supervisor | query | paged `AttendanceDto` | n/a | VALIDATION_ERROR (range over 3 years), FORBIDDEN | `GetAttendance`, `CountAttendanceByStatus`, `FindExistingAttendance` |
| GET `/attendance/{attendanceId}` | Owner, Admin, Supervisor | | `AttendanceDto` | n/a | NOT_FOUND (incl. unassigned), FORBIDDEN | `GetAttendanceRecord` |
| POST `/attendance` | Owner, Admin, Supervisor | `AttendanceRequest` | 201 `AttendanceDto` | no | VALIDATION_ERROR, DUPLICATE_RECORD, INVALID_STATE (inactive employee), PROJECT_CLOSED, NOT_FOUND, FORBIDDEN | `RecordAttendance` |
| PUT `/attendance/{attendanceId}` | Owner, Admin, Supervisor | `AttendanceUpdateRequest` | `AttendanceDto` | no | VALIDATION_ERROR, INVALID_STATE (payroll lock), PROJECT_CLOSED, NOT_FOUND, FORBIDDEN | `UpdateAttendance` |
| POST `/attendance/bulk` | Owner, Admin, Supervisor | `BulkAttendanceRequest` | `BulkAttendanceResult` | no | VALIDATION_ERROR (`records[i].field`), NOT_FOUND, INVALID_STATE, PROJECT_CLOSED, FORBIDDEN | `RecordAttendanceBulk` |
| GET `/employees?isActive=true&pageSize=200` | Owner, Admin, Supervisor | | paged `EmployeeDto` (id, fullName, role used) | n/a | FORBIDDEN | `GetAttendanceEmployees` |
| GET `/projects?pageSize=200` | any member | | paged `ProjectDto` (id, name, status, clientName used) | n/a | | `GetAttendanceProjects` |
| GET `/business` | any member | | `BusinessSettingsDto` (`weekStartsOn` used) | n/a | | `GetWeekStartDay` |

### Scope
- In scope: entities `AttendanceRecord`, `AttendanceEntry`, `AttendanceChange`, `AttendanceBulkRequest`,
  `AttendanceBulkResult`, `AttendanceListQuery`, `AttendancePeriod`, `AttendanceStatusCounts`,
  `AttendanceEmployeeOption`, `AttendanceProjectOption`; enums `AttendanceStatus`, `ProjectOptionStatus` (each with
  `unknown`); `AttendanceRepository` (writes and reads) and `AttendanceLookupRepository` (reference reads, split for
  interface segregation); models, two data sources, two repository impls; ten use cases; `AttendanceValidator`.
- Out of scope: payroll generation and locking (server), audit history reads (`/audit`, Owner/Admin).

### Design
- Rule classification:
  - Mirrored validation: employee required; status known; overtime hours 0..24 and shifts 0..3 inclusive; note 1000;
    bulk 1..500 rows with `records[i].field` keys.
  - Server only: payable units per status (business policy), duplicate detection, payroll lock, project open check,
    project access, inactive employee check, audit.
  - Small client rules with a reason: closed projects are left out of the allocation choices because the server
    refuses them (`PROJECT_CLOSED`); the week period is computed from the server's `weekStartsOn` (display and query
    range only; it decides no money).
- Quantities (`units`, overtime) are `Decimal`; `workDate` is date-only; timestamps UTC.
- Statuses travel as `FullDay`, `HalfDay`, `Absent`, `Leave`; unknown maps to `AttendanceStatus.unknown`, never sent.
- Duplicate recovery: after `DUPLICATE_RECORD`, `FindExistingAttendance` lists that employee on that date so the UI
  can open the existing row (UX §4.4 "directs to existing row").
- Status counts: one `pageSize=1` call per status reads `totalCount`, so metrics cover every page.
- No state machine: a row is editable until a payroll run covering it is approved or paid; the server says so.

### Files
`lib/features/attendance/domain/{entities,repositories,usecases,validation}/`, `data/{models,datasources,repositories}/`,
`presentation/providers/attendance_providers.dart`.

### Tests
Use cases (delegate unchanged, validation short-circuits, counts per status, existing-row lookup, closed projects
filtered), validator and `AttendancePeriod` (week starts, inclusive limits), models (real payloads, unknown enums,
round trip, exact request JSON for single, update and bulk), data sources (paths, query, bodies, lookups), repositories
(success, network, not found, duplicate, project closed, forbidden for a project-less Supervisor row, payroll lock,
bulk validation keys).

### Dependencies
Foundation F1 to F3, F6 and F8 (Verified). No new packages.

### Risks and open questions
- Lookups read one page of 200 employees and 200 projects; larger businesses need a searchable picker (follow-up).
- `GET /employees` is not open to Viewers, but Viewers cannot reach attendance either (`SiteWork`), so the form never
  runs for them.

## 2. Review

**Reviewed by:** Claude on 2026-11-12, re-reading `AttendanceContracts.cs`, `AttendanceService.cs`,
`ProjectAccessService.cs`, `PeopleControllers.cs`, `endpoints.md` and the example payloads against the code. No
independent subagent was available in this step.

### Checklist
Common:
- [x] Every source was re-read, not assumed
- [x] Nothing in scope is missing from the sources, and nothing is invented
- [x] Unspecified rules are questions, not guesses
- [x] Fits `architecture.md`, `solid.md` and `riverpod.md` (read/lookup split; domain pure Dart)
- [x] Works on compact, medium and expanded, and on web
- [x] Test plan covers every required kind in `testing.md`

Logic:
- [x] Types match `openapi.json` and a real payload in `api-examples.json`
- [x] Money, quantity and rate use `Decimal`
- [x] No server-owned rule is reimplemented (units, locks and duplicates stay on the server)
- [x] Each error code the endpoints can return is handled
- [x] Idempotent writes identified from `endpoints.md` (none for attendance)
- [x] Any ported calculator has C#-generated parity values (none ported)

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| A Site Supervisor posting a row with no project gets 403 from `ProjectAccessService` | High | Presentation makes the project required for non-full-access roles; repository test covers the 403 |
| Supervisors only see rows on allowed projects (`AllowedProjectIdsAsync`) | Medium | Documented; counts and lists come from the server, so they match |
| Attendance data uses `/employees`, `/projects` and `/business`; the people and projects features are not to be imported beyond their domain, and their domains were not stable | Low | Attendance owns small option entities and a lookup repository |
| The code existed from an earlier, interrupted run of this task | Medium | Re-reviewed against the sources; recorded under Deviations |

### Approval
**Pre-approved:** pre-approved by user on 2026-11-11 (incl. money/auth).

## 3. Execution

### Changes
- Domain: `entities/` (11 files listed in Scope plus `attendance_status.dart`), `repositories/attendance_repository.dart`,
  `attendance_lookup_repository.dart`, `usecases/` (`get_attendance`, `get_attendance_record`, `record_attendance`,
  `update_attendance`, `record_attendance_bulk`, `count_attendance_by_status`, `find_existing_attendance`,
  `get_attendance_employees`, `get_attendance_projects`, `get_week_start_day`), `validation/attendance_validator.dart`.
- Data: `models/` (`attendance_record_model`, `attendance_request_model`, `attendance_update_request_model`,
  `bulk_attendance_request_model`, `bulk_attendance_result_model`, `attendance_employee_option_model`,
  `attendance_project_option_model`, `business_week_model`, `attendance_wire`), `datasources/` (two),
  `repositories/` (two).
- Providers: `presentation/providers/attendance_providers.dart`.
- Tests: `test/features/attendance/data/models/attendance_models_test.dart`,
  `data/datasources/attendance_remote_data_sources_test.dart`,
  `data/repositories/attendance_repositories_impl_test.dart`, `domain/usecases/attendance_usecases_test.dart`,
  `domain/entities/attendance_domain_rules_test.dart`, `fixtures/attendance_fixtures.dart`,
  `helpers/attendance_mocks.dart`.

### Deviations from plan
1. Process: the lib code came from an earlier run that stopped before docs and tests; this run wrote the plan and
   review against it and found no logic defect.
2. Verify step (2026-11-12): `flutter analyze` first reported 7 infos in Attendance, all fixed with no behaviour change:
   `specify_nonobvious_property_types` (`domain/entities/attendance_status.dart:15`, now typed
   `List<AttendanceStatus>`); `use_null_aware_elements` x2 (`presentation/models/attendance_route_query.dart:70-71`, now
   `key: ?value`); `use_if_null_to_convert_nulls_to_bools` (`presentation/pages/attendance_form_dialog.dart:64`);
   `avoid_redundant_argument_values` (`presentation/widgets/attendance_register_view.dart:130`, default
   `mediumLayout: RecordsMediumLayout.cards` removed; two test files, `DateTime.utc(2026, 11, 1)` written as
   `DateTime.utc(2026, 11)`). `flutter test` first run: 106 passed, 1 failed ("shows the daily register at 400 wide":
   `Found 0 widgets with text "Naveen P."`). Cause: at 400x900 the counts and filters push the first row to y=933, so
   the second row is not built by the lazy list. Test-only fix: `scrollUntilVisible` before the expectation, the same
   pattern the quotations tests use.

### Verification
| Check | Result |
|---|---|
| Codegen | Pass: `C:\flutter\bin\dart.bat run build_runner build --force-jit` → `Built with build_runner/jit in 25s; wrote 20 outputs.` |
| Format | Pass: `dart format lib/features/people test/features/people lib/features/attendance test/features/attendance` → `Formatted 164 files (0 changed)` on the final run |
| `flutter analyze` | Pass after fixes: first run `10 issues found` across both features (see Deviations); final `flutter analyze lib/features/attendance test/features/attendance` → `No issues found!` |
| Architecture boundaries | Pass: grep found no `package:flutter/`, Riverpod or Dio in `domain/`; no `/data/` import in `pages/` or `widgets/`; no `dart:io`, `print(`, `debugPrint`, `Dio(`, `SharedPreferences.getInstance(`, `FlutterSecureStorage(`, `Connectivity(`; no relative imports; no import of another feature |
| `flutter test` | `flutter test test/features/attendance` first run `+106 -1: Some tests failed.` (see Deviations); after the fix → `00:22 +107: All tests passed!` |
| `flutter build web` | Not run: no platform, plugin or pubspec change; a full-app build also compiles features other agents are editing at the same time |
| iOS and macOS | Not verified: cannot build on Windows |
| Live API | Not checked against a live API in this step |

### Follow-ups
- Searchable employee and project pickers past 200 records.
- Live check against a local API once Auth Wiring lands.
