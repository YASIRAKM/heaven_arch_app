# Attendance: quick entry, weekly matrix and payroll-week link

**Status:** Verified on 2026-11-21 for the scoped checks (codegen, format, analyze, tests and boundary checks on the
attendance paths). Not verified: full-project `flutter analyze`/`flutter test`, web/windows builds, a live API check
and a fidelity check against the running prototype.
**Started:** 2026-11-21 (an earlier interrupted run on 2026-11-21 01:40 left the domain pieces and controllers listed
under Execution; this run reviewed them, finished the Views, pages and tests, and wrote this doc)

This doc covers one change across three layers (UI, wiring and a small logic addition), so it is a single stage doc
rather than three.

## 1. Plan

### Goal
1. A quick-entry View that records one day for many employees at once through the existing `RecordAttendanceBulk`
   use case (`POST /attendance/bulk`).
2. A weekly matrix (employees x days with per-employee and per-day totals) if the API supports it.
3. A "Needs review" filter if the API supports it.
4. A link from attendance to the matching payroll week, built from `routes.dart` paths and keys.
5. All of it at compact, medium and expanded widths.

### Sources (read for this plan)
.NET (source of truth):
- `../HeavenArchitecture/src/HeavenArchitecture.Api/Controllers/PeopleControllers.cs`: `AttendanceController`
  `[HttpPost("bulk")] Bulk(BulkAttendanceRequest)` (line 98-99), list `?from&to&projectId&employeeId&status&page&pageSize`
  (line 79); `PayrollController` `GET /payroll/weeks`, `POST /payroll/weeks/generate` ("Generates the run for the week
  containing weekStart").
- `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Attendance/AttendanceContracts.cs`:
  `BulkAttendanceRequest(IReadOnlyList<AttendanceRequest> Records, bool OverwriteExisting)`,
  `BulkAttendanceResult(int Created, int Updated, int Skipped, IReadOnlyList<AttendanceDto> Records)`,
  `BulkAttendanceRequestValidator` (1 to 500 rows, "At most 500 records per bulk request.", each row validated by
  `AttendanceRequestValidator`: overtime hours 0-24, shifts 0-3, note 1000). `AttendanceDto` has no review field.
- `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Attendance/AttendanceService.cs` `BulkAsync`
  (lines 99-148): all employees must exist (`NotFoundException`), every non-null project goes through
  `CheckProjectAsync` (access + `EnsureProjectOpenAsync`), rows are de-duplicated by (employee, date), an existing row is
  skipped unless `OverwriteExisting`, and an overwrite runs `EnsureNotLockedAsync` (approved or paid payroll run →
  `InvalidStateException`) and is audited. Units come from `AttendanceUnits.For(status, policy)`. `ListAsync`
  (lines 32-44) narrows Supervisors to rows on allowed projects.
- `../HeavenArchitecture/src/HeavenArchitecture.Api/Middleware/ExceptionHandlingMiddleware.cs` `CamelCase` (line 86):
  bulk row errors arrive as `records[i].overtimeHours`.
- `../HeavenArchitecture/docs/api/endpoints.md` line 348 (`POST /attendance/bulk`, Owner, Admin, Supervisor) and
  lines 340-347; there is no attendance matrix, summary or review endpoint.

UI:
- `../workledger-operations/docs/WorkLedger-Complete-UX-Flow.md` line 172 ("Daily register/quick entry → weekly
  matrix/totals → … → Money Payroll period"), line 174 ("Weekly review flags incomplete/unreviewed records; exact flag
  definitions unspecified"), line 180 ("Desktop register/matrix toggle and totals; tablet intentional labeled scroll
  or row cards; mobile … employee-day cards"), line 561 (checklist: "Daily register and weekly matrix/totals with
  date/week and register/matrix selection").
- `../workledger-operations/src/data/modules.ts` lines 111-128 (`modules.attendance`: filters `Today`, `This week`,
  `Needs review`; a `Review` column with "Needs review" demo text).
- `../workledger-operations/src/components/ModulePage.tsx` line 390 ("Review payroll" handoff with a period).

Flutter (this repo):
- `lib/app/router/routes.dart` `AttendanceQueryKeys` (line 192), `PayrollQueryKeys.week` (line 292),
  `AppRoutes.payroll`, `AppRoutes.attendanceDetail`.
- [01-ui.md](01-ui.md) open questions 1, 2 and 5; [03-wiring.md](03-wiring.md) "Gaps".

### What the API supports
| Item | API support | Decision |
|---|---|---|
| Quick entry | `POST /attendance/bulk` (exists, ported in Logic as `RecordAttendanceBulk`) | Build |
| Weekly matrix | No endpoint; `GET /attendance?from&to` returns every row of a week, paged (max page size 200) | Build client-side from the rows: read every page of the week (`GetAttendanceInPeriod`, cap 10 pages = 2000 rows) and lay out by employee and day. Totals are sums of the server's `units`, `overtimeHours`, `overtimeShifts`; nothing recalculated |
| "Needs review" filter / Review column | No field, no query parameter, no endpoint; UX says flag definitions are unspecified | Not built. Open question |
| Payroll-week link | Payroll page reads `?week=yyyy-MM-dd` (any date inside the week; `PayrollQueryKeys.week`) | Build from `AppRoutes.payroll` + `PayrollQueryKeys.week` on the register (already there) and the matrix |

### Scope
In scope (files under `lib/features/attendance/` only):
- Domain: `AttendanceRecordSet`, `AttendanceMatrix` (+ row), `GetAttendanceInPeriod` (from the interrupted run; reviewed).
- Presentation models: `AttendanceView.matrix` and `.entry` in `AttendanceRouteQuery` (`view=matrix|entry`),
  `AttendanceQuickEntryDraft`, `AttendanceQuickEntryState`, display helpers for the matrix.
- Controllers: `AttendanceMatrixController(scope)`, `AttendanceDayRecordsController(date)`,
  `RecordAttendanceBulkController(date)`, `AttendanceQuickEntryController(date)`.
- Pages: `AttendancePage` dispatches on the view to `AttendanceRegisterPage`, `AttendanceMatrixPage`,
  `AttendanceQuickEntryPage`; `AttendanceNavigation` holds every location.
- Views: `AttendanceMatrixView` + `AttendanceMatrixGrid`, `AttendanceQuickEntryView` + `AttendanceQuickEntryRow`.
- Tests: domain (matrix, record set, `GetAttendanceInPeriod`), draft, controllers, pages at 400/800/1280.

Out of scope: "Needs review", split allocation, a per-row note in quick entry (the API accepts one; the UX does not ask
for it on quick entry), `routes.dart` constants for `matrix`/`entry` (outside this step's ownership; kept as private
constants in `attendance_route_query.dart`, follow-up).

### Design
| Screen | Route | Content | Actions | States |
|---|---|---|---|---|
| Weekly matrix | `/operations/attendance?view=matrix&date&employeeId&projectId` | View tabs, scope notice, "rows not all read" warning, week bar (previous, date, next), card "Week · from to to (inclusive)" with the grid: expanded = labelled horizontal-scroll table (Employee, 7 days, Units, Overtime, footer of daily units); compact/medium = one card per employee with seven day chips and totals | Open a cell's record (with way back), Record attendance, Review payroll for this week (Owner/Admin), Previous/next week | loading, error + retry, empty with Record, refresh keeps data |
| Quick entry | `/operations/attendance?view=entry&date` | View tabs, settings card (date, project allocation for every row, "Replace rows already recorded" switch, Mark all full day, Clear), one row per active employee (name, role, already recorded status with Open, status chips, overtime hours, overtime shifts), sticky save bar (count, result or failure, Save) | Save (`Ctrl+S`/`Ctrl+Enter` too), open an existing row | employees/projects/day rows loading or failed (retry), field errors inline per row, request-level failure in the save bar, result summary (created/updated/skipped) |

Roles (from `endpoints.md` Access): quick entry is offered only to roles that can record (Owner, Admin, Supervisor);
another role opening `view=entry` sees why and a way to the register. A Site Supervisor must choose the project
(`ProjectAccessService.EnsureCanAccessAsync(null)` refuses unassigned rows on create; same rule as the single form).

Invalidation after a bulk save: register, counts, matrix, day rows and detail. After `INVALID_STATE`, `NOT_FOUND` or
`CONFLICT`: day rows (they may have changed). Payroll providers are another feature's and auto-dispose.

### Tests
- Domain: matrix lays rows by employee/day, sorts by name, sums units/overtime, ignores rows outside the period,
  reports incomplete reads; record set `isComplete`/`forEmployee`; `GetAttendanceInPeriod` pages until the last page,
  stops at the cap, de-duplicates, passes failures through.
- Draft: builds the request in employee order, leaves out rows without a status, keeps overtime, requires a project
  for Supervisors, rejects non-numbers, maps server `records[i].field` keys back to the employee.
- Controllers: matrix for the business week; day rows for one date; bulk success refreshes and returns the result;
  bulk failure keeps the failure; quick entry submit → local errors without a call, success clears rows and bumps the
  generation, server errors map to rows.
- Pages: matrix and quick entry at 400, 800 and 1280 wide with no layout exception; `view=matrix`/`entry` from the tab;
  a matrix cell opens its record with a way back; "Review payroll for this week" sends `week`; previous/next week moves
  the date by seven days; quick entry sends the chosen rows only and shows the server's counts; Viewer gets no quick
  entry.

### Dependencies
Attendance UI, Logic and Wiring (Verified 2026-11-12); F11/F12 kit; Payroll page reads `?week=`.

### Risks and open questions
1. **Needs review** (01-ui.md question 1): no API field or definition. Not built.
2. **Matrix read size**: up to 2000 rows per week are read in pages of 200; beyond that the matrix says it is
   incomplete. A matrix or summary endpoint would remove the cap.
3. **Supervisor visibility**: `GET /attendance` shows a Supervisor only rows on their projects, so quick entry cannot
   show rows recorded elsewhere for that day; the server still skips them (or overwrites them when asked).
4. **API observations (not changed here)**: `BulkAsync` skips `CheckProjectAsync` when a row has no project, so the
   Supervisor rule that `CreateAsync` enforces is not enforced on bulk; it also does not check that an overwritten row's
   existing project is accessible, nor that the employee is active (`CreateAsync` calls `RequireEmployeeAsync`). The
   app requires a project for Supervisors and offers only active employees, but the server is the authority.
5. **Employee list cap**: quick entry lists the active employees `GET /employees` returns in its first page of 200
   (tracker follow-up "Searchable pickers").
6. **"Today"** follows the device clock, as in 03-wiring.md.
7. **Replace erases notes** (added 2026-11-21 from review): `BulkAsync` with `overwriteExisting` sets `Note` from the
   request on every matched row, and quick entry has no note field, so a replaced row's note is lost. The API has no
   way to keep it (no per-field merge, no "keep note" flag). Whether quick entry should gain a note field, or the API
   should keep the existing note when the request sends none, is not specified in .NET or the UX doc; not invented.
   The app now warns and names each note that will be erased before saving.

## 2. Review

**Reviewed by:** Claude on 2026-11-21, re-reading `AttendanceService.BulkAsync`, `AttendanceContracts.cs`,
`PeopleControllers.cs`, `ExceptionHandlingMiddleware.CamelCase`, `endpoints.md` lines 340-348, UX lines 172-180 and
561, `modules.ts` lines 111-128, and the code from the interrupted run. No independent subagent was used: the stage
touches no money, ledger, auth or token code (attendance posts to no ledger).

### Checklist
- [x] Every source was re-read, not assumed
- [x] Nothing invented: "Needs review" stays absent; matrix totals are sums of server values
- [x] Unspecified rules are questions
- [x] Fits `architecture.md`, `solid.md`, `riverpod.md` (pages bind, Views take data and callbacks, use cases in domain)
- [x] Compact, medium, expanded and web (URL holds date and view; unsent quick-entry input is form state, like any
  dialog, and is not kept across a refresh)
- [x] Keyboard: save shortcut, focusable cells and chips, tooltips on matrix cells

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| `RecordAttendanceBulkController` (interrupted run) was not keyed by date, so a result or failure from one day would still show after moving to another | Medium | Made it a family keyed by date |
| Interrupted run had no page for `view=matrix`/`entry`: `AttendancePage` would render the register for both | High | Added the dispatcher and the two pages |
| `BulkAsync` does not apply the Supervisor "project required" rule for rows without a project | Medium (API) | App enforces it as the single form does; recorded as open question 4; .NET repo is read-only here |
| The register built its own payroll and detail locations although `AttendanceNavigation` exists | Low | Register now uses `AttendanceNavigation` |
| `routes.dart` has no `matrix`/`entry` view values | Low | Private constants in `attendance_route_query.dart`; follow-up for the `core`/`app` owner |
| Review 2026-11-21 (medium): with "Replace rows already recorded" on, a replaced row also loses its note and takes this screen's overtime (blank = 0) and project allocation (possibly "Unassigned"); the switch's text did not say so, and "Mark everyone full day" plus replace reset every visible recorded row. The allocation decides which project is charged for the labour when payroll is paid (`endpoints.md` line 120) | Medium | Verified in `AttendanceService.BulkAsync` lines 136-141 (sets `ProjectId`, `OvertimeHours`, `OvertimeShifts`, `Note = r.Note?.Trim()` unconditionally on overwrite) and in `attendance_quick_entry_draft.dart` (no note sent; empty overtime parsed as `Decimal.zero`; one shared `projectId`). Fixed: (1) switch subtitle now says a replaced row takes the status, overtime and project allocation set here, loses its note, and that the allocation decides the project charged at payroll; (2) on save with replace on, `AttendanceReplaceConfirmDialog` names each recorded row to be replaced (employee, current status, allocation, overtime, and any note that will be erased) and the allocation it will take; it also asks when the day's rows could not all be read (load failed, read cut short, or a Site Supervisor, who cannot list rows on other projects); Cancel sends nothing and keeps the input; (3) "Mark everyone" now marks only employees with no row read for the day, so a recorded row is replaced only when picked one by one. Note loss itself cannot be avoided: `BulkAsync` has no "keep existing note" option. Open question 7 and API follow-up added |

### Approval
Approved by user on 2026-11-19 (direct answer): decision 4, "Do the cleanup: … bulk attendance screen …", as relayed
verbatim to this step by the workflow task text. No money, ledger, auth or token change is in this stage.

## 3. Execution

### Changes
From the interrupted run (reviewed, kept unless noted):
- `domain/entities/attendance_record_set.dart`, `domain/entities/attendance_matrix.dart`,
  `domain/usecases/get_attendance_in_period.dart`.
- `presentation/models/attendance_route_query.dart` (`AttendanceView.matrix`, `.entry`; `view=matrix|entry`),
  `presentation/models/attendance_quick_entry_draft.dart`, `presentation/models/attendance_display.dart`
  (`shortLabel`, `formatMatrixDay`, `formatMatrixDayLong`, `overtimeTotals`; one long line wrapped this run).
- `presentation/providers/attendance_matrix_controller.dart`, `attendance_day_records_controller.dart`,
  `attendance_period_controller.dart`, `attendance_providers.dart` (`getAttendanceInPeriodProvider`).
- `presentation/providers/record_attendance_bulk_controller.dart`: changed this run to a family keyed by date.
- `presentation/pages/attendance_navigation.dart`, `presentation/widgets/attendance_view_tabs.dart`,
  `presentation/widgets/attendance_register_view.dart` (tabs).

New this run:
- `presentation/models/attendance_quick_entry_state.dart`, `quick_entry_row_errors.dart`, `quick_entry_save_status.dart`.
- `presentation/providers/attendance_quick_entry_controller.dart`.
- `presentation/pages/attendance_page.dart` (now a dispatcher on `view`), `attendance_register_page.dart` (the former
  page body, now using `AttendanceNavigation`), `attendance_matrix_page.dart`, `attendance_quick_entry_page.dart`,
  `attendance_record_flow.dart` (shared "Record attendance" flow and date picker).
- `presentation/widgets/attendance_matrix_view.dart`, `attendance_matrix_grid.dart`, `attendance_quick_entry_view.dart`,
  `attendance_quick_entry_row.dart`, `attendance_quick_entry_unavailable_view.dart`.

Tests added:
- `test/features/attendance/domain/entities/attendance_matrix_test.dart` (matrix and record set).
- `test/features/attendance/domain/usecases/get_attendance_in_period_test.dart`.
- `test/features/attendance/presentation/models/attendance_quick_entry_models_test.dart` (draft, state, row errors,
  route views).
- `test/features/attendance/presentation/providers/attendance_quick_entry_controllers_test.dart` (matrix, day rows,
  bulk, quick entry).
- `test/features/attendance/presentation/pages/attendance_matrix_page_test.dart`,
  `attendance_quick_entry_page_test.dart` (400, 800 and 1280 wide; tab to URL; cell to record; payroll week; next week;
  Supervisor; empty; retry; bulk save; Ctrl+S; Supervisor project; payroll lock; Viewer).

### Deviations from plan
1. Process: part of the code came from an interrupted run of this step; it was reviewed rather than rewritten.
2. Viewer opening `view=entry` gets a separate `AttendanceQuickEntryUnavailableView` instead of the full View with
   inert callbacks, so no View callback is a stub (`wiring.md` "Done means").
3. The payroll handoff from the register now always sends `week` (the period start, or the URL date while the business
   week start is still loading); before, it dropped `week` in that moment.
4. `dart format lib/features/attendance test/features/attendance` was run (`Formatted 135 files (2 changed)`); no other
   check was run in this step, by instruction.
5. Verify step: fixed three analyzer infos. Import order in `presentation/models/attendance_display.dart`, and plain
   strings instead of raw strings in `attendance_quick_entry_row.dart` (`RegExp('[0-9.]')`) and
   `attendance_matrix_page_test.dart`.
6. Verify step: `_MatrixCell` in `presentation/widgets/attendance_matrix_grid.dart` now sets `container: true` on its
   `Semantics` (for both recorded and "not recorded" cells). Without it, the expanded table row and the compact card
   merged every cell into one label, so a screen reader could not reach or open a single employee-day.

7. Review fix (2026-11-21, replace warning; see the Review finding of that date). New
   `presentation/models/quick_entry_replacements.dart` (which chosen rows a save replaces; who "Mark everyone"
   marks), `presentation/widgets/attendance_replace_confirm_dialog.dart`; `AttendanceQuickEntryController.validate`
   (local check before the question, so a dialog never precedes a local error); `attendance_quick_entry_page.dart`
   (`_save`: validate, confirm when needed, then submit; `onMarkAll` skips recorded employees);
   `attendance_quick_entry_view.dart` (switch subtitle, "Mark everyone" caption when rows exist). Tests:
   `test/features/attendance/presentation/models/quick_entry_replacements_test.dart` (8),
   two `validate` tests in `attendance_quick_entry_controllers_test.dart`, five page tests in
   `attendance_quick_entry_page_test.dart` (subtitle wording, "Mark everyone" skips Ravi, dialog names the row and
   Cancel sends nothing, confirm sends `overwriteExisting: true`, local error shown with no dialog). Codegen was not
   re-run: no `@riverpod`/`@freezed`/`@JsonSerializable` declaration changed (`validate` is a plain method on an
   existing notifier), so no generated file is affected.

### Verification (review fix, 2026-11-21)
Run in `C:\Users\yasir\projects\heavens_architecture`, scoped to attendance (other agents work in this folder).
- `C:\flutter\bin\dart.bat format lib/features/attendance test/features/attendance`:
  `Formatted 138 files (0 changed) in 0.28 seconds.`
- `flutter analyze lib/features/attendance test/features/attendance`: first run reported
  ```
  info - Constructor declarations should be before non-constructor declarations - lib\features\attendance\presentation\models\quick_entry_replacements.dart:24:11 - sort_constructors_first
  info - Sort directive sections alphabetically - lib\features\attendance\presentation\pages\attendance_quick_entry_page.dart:23:1 - directives_ordering
  2 issues found. (ran in 8.9s)
  ```
  After reordering: `No issues found! (ran in 2.8s)`
- `flutter test test/features/attendance`: `00:28 +177: All tests passed!`
- `.claude\skills\verify\check_boundaries.ps1`: `PASS: no import-boundary violations.` `exit code: 0`
Not run: full-project analyze/test, builds, live API check.

### Verification
Verify step run on 2026-11-21 in `C:\Users\yasir\projects\heavens_architecture`. Output pasted as printed.

1. Codegen, `C:\flutter\bin\dart.bat run build_runner build --force-jit`: pass. Last line:
   ```
   Built with build_runner/jit in 46s; wrote 37 outputs.
   ```
   The new `.g.dart` files (`attendance_quick_entry_controller`, `attendance_matrix_controller`,
   `attendance_day_records_controller`, `record_attendance_bulk_controller`, `attendance_providers`) and `.freezed.dart`
   files (`attendance_matrix`, `attendance_record_set`) are present.
2. Format, `dart.bat format lib/features/attendance test/features/attendance`: pass.
   ```
   Formatted 135 files (0 changed) in 0.28 seconds.
   ```
3. Analyze, `flutter analyze lib/features/attendance test/features/attendance`. The first run failed:
   ```
   info - Sort directive sections alphabetically - lib\features\attendance\presentation\models\attendance_display.dart:3:1 - directives_ordering
   info - Unnecessary use of a raw string - lib\features\attendance\presentation\widgets\attendance_quick_entry_row.dart:275:54 - unnecessary_raw_strings
   info - Unnecessary use of a raw string - test\features\attendance\presentation\pages\attendance_matrix_page_test.dart:74:38 - unnecessary_raw_strings
   3 issues found. (ran in 7.7s)
   ```
   After the fixes (Deviation 5) it passed:
   ```
   No issues found! (ran in 3.5s)
   ```
4. Tests, `flutter test test/features/attendance`. The first run failed with `+158 -4: Some tests failed.` All four
   failures were in `attendance_matrix_page_test.dart` ("shows the weekly matrix at 400/800/1280 wide" and "a day cell
   opens its record with a way back"):
   ```
   Expected: exactly one matching candidate
     Actual: _ElementPredicateWidgetFinder:<Found 0 widgets with element matching predicate: []>
   ```
   A semantics dump showed each cell's label merged into its row's node, so no cell had its own accessible name. Fixed
   in `attendance_matrix_grid.dart` (Deviation 6). After the fix:
   ```
   00:20 +162: All tests passed!
   ```
5. Boundaries, `.claude\skills\verify\check_boundaries.ps1`: pass.
   ```
   PASS: no import-boundary violations.
   exit code: 0
   ```
   Grep on `lib/features/attendance` for `dart:io`, `print(`, `Dio(`, `SharedPreferences.getInstance(`,
   `FlutterSecureStorage(` and `Connectivity(`: no matches. The only `/data/` imports under `presentation/` are in the
   wiring file `presentation/providers/attendance_providers.dart`, which the rules allow.

Not run: full-project `flutter analyze` and `flutter test` (other features are being built in this folder at the same
time, so this step was scoped to the attendance paths), `flutter build web` and `flutter build windows` (no plugin,
platform or `pubspec.yaml` change in this stage), a live API check, and a fidelity check against the running prototype.
iOS and macOS cannot be built on this machine.

### Follow-ups (outside this step's file ownership)
- `lib/app/router/routes.dart`: add `AttendanceQueryKeys.matrixValue = 'matrix'` and `entryValue = 'entry'` and use
  them in `attendance_route_query.dart`.
- Tracker row in `docs/features/README.md`: add this stage and close open question 5 (quick/bulk entry) and the matrix
  part of question 2 once verified.
- API (read-only repo): `BulkAsync` should apply the same project access and active-employee checks as `CreateAsync`
  (open question 4).
- A summary or matrix endpoint would remove the 2000-row read cap (open question 2).
- API (read-only repo): `BulkAsync` overwrite cannot keep an existing note (sets `Note = r.Note?.Trim()` always);
  decide whether a missing note should keep the existing one, or quick entry should send notes (open question 7).
- Tracker `docs/features/README.md`: add Attendance open question 7 (replace erases notes).
