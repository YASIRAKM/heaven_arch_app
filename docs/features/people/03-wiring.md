# People: Wiring

**Status:** Verified (2026-11-12)
**Started:** 2026-11-11

## 1. Plan

### Goal
The directory, detail, form and archive work against `/employees` with URL-held view state, role-aware actions,
invalidation after every write, and handoffs to Attendance and Payroll with a way back.

### Sources
- [01-ui.md](01-ui.md) Views and [02-logic.md](02-logic.md) use cases.
- `../HeavenArchitecture/docs/api/endpoints.md` §2 and the Employees `Access` column.
- UX spec §4.3 ("links to related attendance and payroll"), §2 cross-module handoff rule.
- `docs/features/foundation/f11-shell.md` (routing pattern: edit only `people_routes.dart`, paths from `AppRoutes`).
- `lib/app/router/routes.dart`: `AppRoutes.people`, `employeeDetail`, `employeeDetailSegment`, `attendance`,
  `payroll`, `RouteParams.employeeId`.

### Design

**Screen binding**
| View | Route | Controller | Use cases | Role rules |
|---|---|---|---|---|
| `PeopleListView` | `/operations/people` (`?status=active|inactive&q=&page=`) | `EmployeeListController(query)`, `EmployeeCountsController` | `GetEmployees`, `CountEmployees` | GET: Owner, Admin, Supervisor (shell hides the module for Viewer) |
| `EmployeeDetailView` | `/operations/people/:employeeId` | `EmployeeDetailController(id)` | `GetEmployee` | same |
| Employee form | dialog | `SaveEmployeeController` | `CreateEmployee`, `UpdateEmployee` | Owner, Admin |
| Archive dialog | dialog | `ArchiveEmployeeController` | `ArchiveEmployee` | Owner, Admin |

**Actions**
| Callback | Controller method | Use case | Success | Failure |
|---|---|---|---|---|
| `onSearchChanged` | page debounces 350 ms, writes `q` | | URL updates | |
| `onFilterChanged`, `onPageChanged` | URL `status`, `page` | | new family member loads | |
| `onOpen` | `goNamed(employeeDetailName)` | | detail | |
| `onRetry` | invalidate list and counts | | reload | |
| `onAdd` | `SaveEmployeeController.create` | `CreateEmployee` | dialog closes, snackbar | form keeps input, field errors inline, callout otherwise |
| `onEdit` | `SaveEmployeeController.edit` | `UpdateEmployee` | dialog closes, snackbar | same |
| `onArchive` | `ArchiveEmployeeController.archive` | `ArchiveEmployee` | snackbar, back to directory | message in the dialog |
| `onOpenAttendance` | `handoffLocation(/operations/attendance, employeeId, returnTo)` | | attendance register for this employee | |
| `onOpenPayroll` | `handoffLocation(/money/payroll, returnTo)` | | payroll | |
| `onBack`, `onReturn` | directory or `returnTo` | | | |

**Invalidation**
| Action | Providers to invalidate | Why |
|---|---|---|
| Create, edit | `employeeListControllerProvider` (all), `employeeCountsControllerProvider`, `employeeDetailControllerProvider(id)` | rows, totals and the detail show saved values |
| Archive | `employeeListControllerProvider`, `employeeCountsControllerProvider` | the employee leaves the directory |

Attendance's employee picker (`AttendanceEmployeeOptionsController`) is auto-dispose and reloads each time its form
opens, so it needs no cross-feature invalidation.

**Failures** use the shared kit mapping: validation inline; not found/forbidden on detail show "Not found, or you
don't have access." with a way back and no retry; network and others show retry. Reads do not retry automatically
(`noAutoRetry`).

**Gaps**: none between Views and use cases. `PUT`/`POST`/`DELETE /employees` are not idempotent, so no
`Idempotency-Key` is sent (the kit's key is ignored by design).

### Files
`presentation/providers/employee_list_controller.dart`, `employee_detail_controller.dart`,
`employee_counts_controller.dart`, `save_employee_controller.dart`, `archive_employee_controller.dart`,
`people_async.dart`; `presentation/pages/people_page.dart`, `employee_detail_page.dart`, `employee_form_dialog.dart`,
`archive_employee_dialog.dart`; `presentation/people_routes.dart`.

### Tests
Controllers (load and failure for list, detail, counts; save create/edit/failure/reset; archive success/failure;
invalidation re-fetches the list); pages at 400 and 1280 wide; deep link applies query; filter and debounced search
into the URL; row to detail; role gating (Supervisor cannot add, cannot edit or archive, has no payroll); Owner opens
form; not found with a way back; attendance handoff carries `employeeId` and `returnTo`; archive confirms first and
returns to the directory.

### Dependencies
F11 shell routes, F12 kit, `currentUserRoleProvider` (all Verified). Auth Wiring (sign-in guard, role from session) is
not built; until then the role is null and every write action is hidden or disabled (fails closed).

### Risks and open questions
- The attendance register must read `employeeId` from its URL; it does (`AttendanceRouteQuery`).
- Payroll ignores the handoff's query (it only gets `returnTo`); the payroll module owns any employee filter.

## 2. Review

**Reviewed by:** Claude on 2026-11-12. No independent subagent was available in this step.

### Checklist
Common:
- [x] Every source was re-read, not assumed
- [x] Nothing in scope is missing from the sources, and nothing is invented
- [x] Unspecified rules are questions, not guesses
- [x] Fits `architecture.md`, `solid.md` and `riverpod.md`
- [x] Works on compact, medium and expanded, and on web (state in the URL; ids in the path)
- [x] Test plan covers every required kind in `testing.md`

Wiring:
- [x] Every View callback maps to a controller action
- [x] Invalidation map covers every affected screen
- [x] Each failure type has a defined UI outcome
- [x] Role rules match the endpoint `Access` column
- [x] Deep links and web refresh work (route query and path id; covered by tests)

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| A null role (no session yet) must not offer writes | Medium | `PeoplePermissions` treats null as no access |
| Archive soft-deletes, so the detail would 404 afterwards | Low | Page navigates back to the directory after success |
| UI stage was not Verified before wiring, as the skill requires | Medium | All three stages were pre-approved together and are verified together in the serialized verify step |

### Approval
**Pre-approved:** pre-approved by user on 2026-11-11 (incl. money/auth).

## 3. Execution

### Changes
- Controllers, pages and routes listed under Files (from the earlier run of this task, reviewed here).
- `employee_counts_controller.dart`: `EmployeeCounts` moved out to `models/employee_counts.dart`.
- Tests: `test/features/people/presentation/providers/people_controllers_test.dart`,
  `presentation/pages/people_page_test.dart`, `presentation/pages/employee_detail_page_test.dart`,
  `helpers/people_router.dart`.

### Deviations from plan
1. Process: the code existed from an earlier, interrupted run; this run wrote the docs and tests and fixed the View
   import.
2. Verify step (2026-11-12): `flutter analyze` first reported 3 infos in People, all `use_if_null_to_convert_nulls_to_bools`
   (`presentation/pages/archive_employee_dialog.dart:35` twice, `presentation/pages/employee_form_dialog.dart:37`).
   Fixed by writing `(previous?.isLoading ?? false)` and `(next.value ?? false)`. No behaviour change. Tests passed
   first time.

### Verification
| Check | Result |
|---|---|
| Codegen | Pass: `C:\flutter\bin\dart.bat run build_runner build --force-jit` → `Built with build_runner/jit in 25s; wrote 20 outputs.` |
| Format | Pass: `dart format lib/features/people test/features/people lib/features/attendance test/features/attendance` → `Formatted 164 files (0 changed)` on the final run |
| `flutter analyze` | Pass after fixes: first run `10 issues found` across both features (see Deviations); final `flutter analyze lib/features/people test/features/people` → `No issues found!` |
| Architecture boundaries | Pass: grep found no `package:flutter/`, Riverpod or Dio in `domain/`; no `/data/` import in `pages/` or `widgets/`; no `dart:io`, `print(`, `debugPrint`, `Dio(`, `SharedPreferences.getInstance(`, `FlutterSecureStorage(`, `Connectivity(`; no relative imports; no import of another feature |
| `flutter test` | `flutter test test/features/people` → `00:21 +82: All tests passed!` |
| `flutter build web` | Not run: no platform, plugin or pubspec change; a full-app build also compiles features other agents are editing at the same time |
| iOS and macOS | Not verified: cannot build on Windows |
| Manual check | Not performed: needs Auth Wiring and a local API |

### Follow-ups
- Manual run against a local API as Owner and as `supervisor@heavenarchitecture.local` once Auth Wiring lands.
- Tracker row in `docs/features/README.md` (not edited by this agent).
