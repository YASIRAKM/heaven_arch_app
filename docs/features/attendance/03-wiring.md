# Attendance: Wiring

**Status:** Verified (2026-11-12)
**Started:** 2026-11-11

## 1. Plan

### Goal
The register, detail and form work against `/attendance` with URL-held view state, the business week convention,
role-aware actions (project required for Site Supervisors), duplicate recovery, invalidation after every write and
handoffs to People and Payroll with a way back.

### Sources
- [01-ui.md](01-ui.md) and [02-logic.md](02-logic.md).
- `../HeavenArchitecture/docs/api/endpoints.md` §2 and the Attendance `Access` column (`SiteWork`: Owner, Admin,
  Supervisor), Payroll (`ManageOperations`), Employees GET (`SiteWork`).
- UX spec §4.4 ("Selected period/context hands off to Money Payroll"), Journey C, §2 handoff rule.
- `docs/features/foundation/f11-shell.md` routing pattern; `lib/app/router/routes.dart` (`AppRoutes.attendance`,
  `attendanceDetail`, `attendanceDetailSegment`, `employeeDetail`, `payroll`, `RouteParams.attendanceId`,
  `employeeId`, `projectId`).
- `lib/features/payroll/presentation/payroll_routes.dart` and `models/payroll_list_query.dart` (read only): the payroll
  page reads an Attendance handoff from `?week=yyyy-MM-dd`.

### Design

**Screen binding**
| View | Route | Controller | Use cases | Role rules |
|---|---|---|---|---|
| `AttendanceRegisterView` | `/operations/attendance` | `AttendancePeriodController(view, date)` (+ `WeekStartController`), `AttendanceRegisterController(query)`, `AttendanceCountsController(scope)` | `GetWeekStartDay`, `GetAttendance`, `CountAttendanceByStatus` | GET: Owner, Admin, Supervisor |
| `AttendanceDetailView` | `/operations/attendance/:attendanceId` | `AttendanceDetailController(id)` | `GetAttendanceRecord` | same; unassigned rows are 404 |
| Form | dialog | `AttendanceEmployeeOptionsController`, `AttendanceProjectOptionsController`, `SaveAttendanceController` | `GetAttendanceEmployees`, `GetAttendanceProjects`, `RecordAttendance`, `UpdateAttendance`, `FindExistingAttendance` | POST/PUT: Owner, Admin, Supervisor; project required unless Owner/Admin |

**Actions**
| Callback | Controller method | Use case | Success | Failure |
|---|---|---|---|---|
| `onViewChanged`, `onStatusChanged`, `onPageChanged`, `onClearFilters` | URL query (`view`, `status`, `page`), keeping `returnTo` | | new family member loads | |
| `onPickDate` | date picker → URL `date` | | | |
| `onOpen` | go to detail with `returnTo` = register URL | | | |
| `onRetry` | invalidate week start, register, counts | | | |
| `onRecord` | `SaveAttendanceController.create` | `RecordAttendance` | dialog closes, snackbar | field errors inline; `DUPLICATE_RECORD` → finds the existing row and opens it with the server message |
| `onEdit` (detail) | `SaveAttendanceController.edit` | `UpdateAttendance` | dialog closes, snackbar | `INVALID_STATE`/`PROJECT_CLOSED`/`NOT_FOUND`: server message in the form and the detail re-fetches |
| `onReviewPayroll` | `handoffLocation(/money/payroll, week=<period start>, returnTo)` | | payroll for that week | |
| `onOpenEmployee` | `handoffLocation(/operations/people/:id, returnTo)` | | employee detail | |
| `onBack`, `onReturn` | register or `returnTo` | | | |

**Invalidation**
| Action | Providers to invalidate | Why |
|---|---|---|
| Record or edit | `attendanceRegisterControllerProvider` (all), `attendanceCountsControllerProvider` (all), `attendanceDetailControllerProvider(id)` | rows, totals and the detail change |
| Edit refused (`INVALID_STATE`, `NOT_FOUND`) | `attendanceDetailControllerProvider(id)` | the record behind the form may have changed |

Payroll runs are generated from attendance on the server; payroll providers live in another feature and are
auto-dispose, so they re-fetch on open. No ledger changes.

**Failures**: shared mapping; reads do not retry automatically.

**Gaps**: `RecordAttendanceBulk` has no View yet (UI open question 5).

### Files
`presentation/providers/attendance_period_controller.dart`, `attendance_register_controller.dart`,
`attendance_counts_controller.dart`, `attendance_detail_controller.dart`, `attendance_form_options_controller.dart`,
`save_attendance_controller.dart`, `attendance_save_outcome.dart`, `attendance_async.dart`;
`presentation/pages/attendance_page.dart`, `attendance_detail_page.dart`, `attendance_form_dialog.dart`;
`presentation/attendance_routes.dart`.

### Tests
Controllers (period day/week/failure, register load/failure with resolved week range, counts, detail load/not found,
options load/failure, save create/edit/duplicate→existing/duplicate not found/payroll lock, invalidation re-fetches);
pages at 400 and 1280 wide; requested range from the URL; view and status into the URL; row to detail with
`returnTo`; payroll handoff carries `week`; Supervisor has no payroll handoff but can record; Viewer cannot record;
form opens with options; failure retry; detail not found with a way back; employee handoff; edit per role.

### Dependencies
F11, F12, `currentUserRoleProvider` (Verified). Auth Wiring not built: null role hides every write.

### Risks and open questions
- A link without `date` opens today's register using the device clock (`DateTime.now()` in the route builder). The
  business time zone (`BusinessSettingsDto.timeZoneId`) is not applied; question whether "today" must follow it.

## 2. Review

**Reviewed by:** Claude on 2026-11-12. No independent subagent was available in this step.

### Checklist
Common:
- [x] Every source was re-read, not assumed
- [x] Nothing in scope is missing from the sources, and nothing is invented
- [x] Unspecified rules are questions, not guesses
- [x] Fits `architecture.md`, `solid.md` and `riverpod.md`
- [x] Works on compact, medium and expanded, and on web
- [x] Test plan covers every required kind in `testing.md`

Wiring:
- [x] Every View callback maps to a controller action
- [x] Invalidation map covers every affected screen
- [x] Each failure type has a defined UI outcome
- [x] Role rules match the endpoint `Access` column
- [x] Deep links and web refresh work

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| "Review payroll" sent `from`/`to`, but the payroll page reads only `?week=` | High | Fixed in `attendance_page.dart`: sends `week=<period start>` (a date inside the week); key kept local because features may not import each other's presentation; test added |
| Duplicate employee/date must point to the existing row (UX §4.4) | Medium | Controller looks the row up and the page opens it with the server's message |
| Supervisor project rule | High | Project field required for non-full-access roles |
| UI stage was not Verified before wiring | Medium | All stages pre-approved together and verified together in the serialized verify step |

### Approval
**Pre-approved:** pre-approved by user on 2026-11-11 (incl. money/auth).

## 3. Execution

### Changes
- Controllers, pages and routes listed under Files (from the earlier run, reviewed here).
- `presentation/pages/attendance_page.dart`: payroll handoff now sends `week` (`payrollWeekKey`).
- Tests: `test/features/attendance/presentation/providers/attendance_controllers_test.dart`,
  `presentation/pages/attendance_page_test.dart`, `presentation/pages/attendance_detail_page_test.dart`,
  `helpers/attendance_router.dart`.

### Deviations from plan
1. Process: the code existed from an earlier, interrupted run; this run wrote the docs and tests and fixed the payroll
   handoff key.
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
| Manual check | Not performed: needs Auth Wiring and a local API |

### Follow-ups
- If `PayrollQueryKeys.week` ever changes, update `AttendancePage.payrollWeekKey`; better, move handoff query keys to
  `routes.dart` (`RouteQuery`) as a foundation change.
- Manual run as Owner and as `supervisor@heavenarchitecture.local` once Auth Wiring lands.
- Tracker row in `docs/features/README.md` (not edited by this agent).
