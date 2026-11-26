# People: Logic

**Status:** Verified (2026-11-12)
**Started:** 2026-11-11

## 1. Plan

### Goal
The app can list, read, create, edit and archive employees through `/employees`, with the API's validation mirrored
for fast feedback and every API error mapped to a `Failure`.

### Sources
- `../HeavenArchitecture/docs/api/endpoints.md` §2 (roles), §3 (envelopes, errors, formats), "Employees — `/employees`".
- `../HeavenArchitecture/docs/api/openapi.json` (`EmployeeDto`, `EmployeeRequest`, `WageType`).
- `../HeavenArchitecture/docs/api/api-examples.json`: `GET /api/v1/employees/{employeeId}`, `POST /api/v1/employees`
  (numbers arrive both as `900.0` and `900`).
- `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Employees/EmployeeContracts.cs`: `EmployeeDto`,
  `EmployeeRequest`, `EmployeeListQuery`, `EmployeeRequestValidator`, `EmployeeMapper.Apply` (trims, lower-cases
  email, blank email to null).
- `.../Features/Employees/EmployeeService.cs`: list search on full name, role and phone, ordered by name;
  `effectiveDailyRate` from `PayrollCalculator.DailyRate`; `openAdvances` = sum of open advances; `DeleteAsync` sets
  `IsActive = false` and `IsDeleted = true` (archive); `NotFoundException` for a missing id.
- `../HeavenArchitecture/src/HeavenArchitecture.Api/Controllers/PeopleControllers.cs` (`EmployeesController`): policies
  `SiteWork` for GETs, `ManageOperations` for writes; `DELETE` returns 204.

| Method and path | Access | Request | Response | Idempotent | Error codes | Use case |
|---|---|---|---|---|---|---|
| GET `/employees?search&isActive&page&pageSize` | Owner, Admin, Supervisor | query | paged `EmployeeDto` | n/a | FORBIDDEN, VALIDATION_ERROR | `GetEmployees`, `CountEmployees` |
| GET `/employees/{employeeId}` | Owner, Admin, Supervisor | | `EmployeeDto` | n/a | NOT_FOUND, FORBIDDEN | `GetEmployee` |
| POST `/employees` | Owner, Admin | `EmployeeRequest` | 201 `EmployeeDto` | no | VALIDATION_ERROR, FORBIDDEN | `CreateEmployee` |
| PUT `/employees/{employeeId}` | Owner, Admin | `EmployeeRequest` | `EmployeeDto` | no | VALIDATION_ERROR, NOT_FOUND, FORBIDDEN, CONFLICT | `UpdateEmployee` |
| DELETE `/employees/{employeeId}` | Owner, Admin | | 204 | no | NOT_FOUND, FORBIDDEN | `ArchiveEmployee` |

Out of this module: `GET/POST /employees/{id}/advances` and `POST .../advances/{advanceId}/cancel` (Advances module).

### Scope
- In scope: entities `Employee`, `EmployeeDraft`, `EmployeeListQuery`, `UpdateEmployeeParams`, enum `WageType` (with
  `unknown`); `EmployeeRepository`; models `EmployeeModel`, `EmployeeRequestModel`, wage type wire helpers;
  `EmployeeRemoteDataSource`; `EmployeeRepositoryImpl`; six use cases; `EmployeeDraftValidator`; providers.
- Out of scope: employee advances; payroll calculations.

### Design
- Rule classification (`dotnet-to-flutter.md`):
  - Mirrored validation (`EmployeeDraftValidator`): full name required, max 200; role 100; phone 50; email shape and
    256 when given; daily rate > 0 for `Daily`; monthly salary > 0 for `Monthly`; all four rates >= 0; payee
    details 300; notes 2000. Messages for the wage rules are the server's own text.
  - Server only: `effectiveDailyRate` (monthly ÷ business divisor), `openAdvances`, email lower-casing, archive
    semantics, audit records, "rate changes apply to future payroll only".
- Money and rates are `Decimal` through `DecimalConverter` (reads `num.toString()`, writes JSON numbers).
  `joiningDate` uses `DateOnlyConverter`; `*Utc` uses `UtcDateTimeConverter`.
- `WageType` travels as `"Daily"`/`"Monthly"`; an unknown value maps to `WageType.unknown` and is never sent.
- `CountEmployees` asks for one row and reads `meta.totalCount`, so directory metrics cover every page.
- Blank optional text is sent as `null`, as `EmployeeMapper.Apply` would store it.
- No status transitions besides archive: Active/Inactive is a field on `PUT`; `DELETE` deactivates and archives.

### Files
`lib/features/people/domain/{entities,repositories,usecases,validation}/`, `data/{models,datasources,repositories}/`,
`presentation/providers/people_providers.dart`.

### Tests
Use cases (delegate unchanged, validation short-circuits), validator (each server rule), models (real payloads,
`900` and `900.0`, unknown enum, round trip, exact request JSON), data source (paths, query, bodies, malformed
envelope), repository (success, network, forbidden, not found, validation fields, conflict, server error).

### Dependencies
Foundation F1 to F3, F6 and F8 (Verified). No new packages.

### Risks and open questions
- Live API check not possible in this step (see Execution).
- `CONFLICT` on concurrent update is generic in the API; the UI shows the server message (Wiring).

## 2. Review

**Reviewed by:** Claude on 2026-11-12, re-reading `EmployeeContracts.cs`, `EmployeeService.cs`,
`PeopleControllers.cs`, `endpoints.md` and the `api-examples.json` payloads against the code. No independent subagent
was available in this workflow step; recorded as a gap.

### Checklist
Common:
- [x] Every source was re-read, not assumed
- [x] Nothing in scope is missing from the sources, and nothing is invented
- [x] Unspecified rules are questions, not guesses
- [x] Fits `architecture.md`, `solid.md` and `riverpod.md` (domain is pure Dart; only `people_providers.dart` names
  data classes)
- [x] Works on compact, medium and expanded, and on web (no platform code)
- [x] Test plan covers every required kind in `testing.md`

Logic:
- [x] Types match `openapi.json` and a real payload in `api-examples.json`
- [x] Money, quantity and rate use `Decimal`
- [x] No server-owned rule is reimplemented (`effectiveDailyRate`, `openAdvances` are displayed only)
- [x] Each error code the endpoints can return is handled (through the shared `guard()` mapping)
- [x] Idempotent writes identified from `endpoints.md` (none in this module's endpoints)
- [x] Any ported calculator has C#-generated parity values (no calculator ported)

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| The employee search covers full name, role and phone, not "employee ID" as React's placeholder says | Low | Search hint reads "Search name, role or phone" (UI stage) |
| `DELETE` archives (soft delete); no restore endpoint exists | Medium | Named `ArchiveEmployee`; UI confirms first and explains; recorded as a known gap |
| The code for this stage already existed from an earlier, interrupted run of this task when this doc was written | Medium | Code re-reviewed line by line against the sources before the doc was finalised; recorded under Deviations |
| No independent review | Low | Not available in this step |

### Approval
**Pre-approved:** pre-approved by user on 2026-11-11 (incl. money/auth).

## 3. Execution

### Changes
- Domain: `entities/employee.dart`, `employee_draft.dart`, `employee_list_query.dart`, `update_employee_params.dart`,
  `wage_type.dart`; `repositories/employee_repository.dart`; `usecases/get_employees.dart`, `get_employee.dart`,
  `count_employees.dart`, `create_employee.dart`, `update_employee.dart`, `archive_employee.dart`;
  `validation/employee_draft_validator.dart`.
- Data: `models/employee_model.dart`, `employee_request_model.dart`, `wage_type_wire.dart`;
  `datasources/employee_remote_data_source.dart`; `repositories/employee_repository_impl.dart`.
- Providers: `presentation/providers/people_providers.dart`.
- Tests: `test/features/people/data/models/employee_models_test.dart`,
  `data/datasources/employee_remote_data_source_test.dart`, `data/repositories/employee_repository_impl_test.dart`,
  `domain/usecases/employee_usecases_test.dart`, `domain/validation/employee_draft_validator_test.dart`,
  `fixtures/people_fixtures.dart`, `helpers/people_mocks.dart`.

### Deviations from plan
1. Process: the lib code was produced by an earlier run of this workflow that stopped before docs and tests. This run
   wrote the plan and review against that code, re-reading the sources, and found no logic defect in it.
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
| `flutter build windows` | Not run: same reason as web |
| iOS and macOS | Not verified: cannot build on Windows |
| Live API | Not checked against a live API in this step |

### Follow-ups
- Live check against a local API once Auth Wiring lands.
