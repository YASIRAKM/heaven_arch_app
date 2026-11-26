# Business settings: Logic

**Status:** In progress (built; scoped verify passed 2026-11-21; route registration, whole-project verify and live API check pending)
**Started:** 2026-11-21

## 1. Plan

### Goal
Read the business profile, payroll rules and numbering; let the Owner update them; list members (Owner, Admin);
let the Owner add members and change a member's role or active state.

### Sources
- `../HeavenArchitecture/docs/api/endpoints.md` §2 (Owner: "Everything, including business settings, members and
  roles") and §6.1 "Business — `/business`".
- `src/HeavenArchitecture.Api/Controllers/BusinessController.cs`: GET `[Authorize]`; PUT `OwnerOnly`;
  GET members `ManageOperations`; POST members `OwnerOnly` (201); PUT `members/{userId:guid}` `OwnerOnly`.
- `src/HeavenArchitecture.Application/Features/BusinessSettings/BusinessService.cs`: `BusinessSettingsDto`,
  `UpdateBusinessRequest`, `MemberDto`, `AddMemberRequest(Email, FullName, Phone, Password, Role)`,
  `UpdateMemberRequest(Role, IsActive)`, the three FluentValidation validators, `AddMemberAsync` (existing user is
  linked; already a member → `ConflictException.Duplicate`; new user without a password gets an emailed temporary
  password), `UpdateMemberAsync` (`BusinessRuleException` "A business must keep at least one active owner."),
  every write audited.
- `src/HeavenArchitecture.Application/Common/BusinessContext.cs` line 35 (`AttendancePolicy(HalfDayUnits,
  LeaveUnits, MonthlyToDailyDivisor)`) and `Features/Payroll/PayrollService.cs` line 63 (`WeekStartsOn`): these
  settings feed payroll generation.
- `docs/api/api-examples.json` keys `GET /api/v1/business`, `PUT /api/v1/business`, `GET /api/v1/business/members`,
  `POST /api/v1/business/members`, `PUT /api/v1/business/members/{userId}`.

### Endpoint table
| Method and path | Access | Request | Response | Idempotent | Error codes | Use case |
|---|---|---|---|---|---|---|
| GET `/business` | any member | none | `BusinessSettingsDto` | n/a | 401, 404 | `GetBusinessSettings` |
| PUT `/business` | Owner | `UpdateBusinessRequest` | `BusinessSettingsDto` | no | 400 `VALIDATION_ERROR`, 403 | `UpdateBusinessSettings` |
| GET `/business/members` | Owner, Admin | none | `MemberDto[]` (unpaged) | n/a | 403 | `GetBusinessMembers` |
| POST `/business/members` | Owner | `AddMemberRequest` | `MemberDto` (201) | no | 400, 403, 409 `DUPLICATE_RECORD` | `AddBusinessMember` |
| PUT `/business/members/{userId}` | Owner | `UpdateMemberRequest` | `MemberDto` | no | 400 `VALIDATION_ERROR`, 400 `BUSINESS_RULE_VIOLATION` (last owner), 403, 404 | `UpdateBusinessMember` |

### Rules
| Rule | Classification |
|---|---|
| Field limits from `UpdateBusinessRequestValidator` (name ≤200, currency length 3, time zone ≤100, address ≤500, phone ≤50, email format when present, week day in enum, half day and leave 0..1, divisor 1..31, prefixes 1..10 letters/digits) | Mirrored in `BusinessSettingsRules.checkSettings`; server decides |
| `AddMemberRequestValidator` (email required and valid, full name ≤200, role in enum) | Mirrored in `checkNewMember` (email check no stricter than FluentValidation) |
| Last active Owner cannot be demoted or deactivated | Server only |
| Server trims and upper-cases currency and prefixes, lower-cases email | Server only (the app sends trimmed text, upper-cases currency) |
| Next quotation and settlement sequences | Read-only; server issues numbers |
| Role on the wire | PascalCase `UserRole` (`SiteSupervisor`), reusing `core/session/user_role.dart` |

Status transitions: member Active ↔ Inactive (Owner); role change (Owner).

### Design
- Domain: `BusinessSettings`, `BusinessSettingsDraft` (+ `from`), `BusinessMember`, `NewMember`, `MemberUpdate`
  (freezed), `WeekDay` enum with `unknown`, `BusinessSettingsRules`, reader/writer interfaces joined as
  `BusinessSettingsRepository`, five use cases.
- Data: `BusinessSettingsModel`, `BusinessMemberModel` (hand-read with `JsonRead`, `Decimal` for the three payroll
  numbers), `BusinessRequestModels`, remote data source, repository impl with `guard()`.
- Providers: `business_settings_providers.dart`.

### Tests
Rules (every validator rule, inclusive bounds, empty email), use cases (delegation, local validation stops the call,
duplicate and last-owner failures pass through), models (example payloads with `0.5`/`0.0`/`26.0` and the PUT form
`0`/`26`, unknown enum values, round trips), request JSON equal to the documented examples, data source paths and
bodies, repository error mapping (403, 400, business rule, duplicate, 404, network).

### Dependencies
F1-F3, F5, F8 (`Decimal`). No new package.

### Risks and open questions
- **Password on add.** `AddMemberRequest.Password` is optional. This app never sends it, so the server emails a
  temporary password. Confirm that this is the wanted flow (the alternative is the Owner typing someone's password).
- **Who edits.** UX spec line 464 says Administrators manage "users/settings"; the API allows only the Owner. The app
  follows the API.
- **Own role change.** The role in the current access token stays until refresh. Should the app refresh the session
  or ask the user to sign in again after an Owner edits themself? Not specified.
- **Payroll impact.** Changing half-day, leave or divisor values changes future payroll generation. Whether existing
  draft runs must be regenerated is not specified in the UX doc.

## 2. Review
**Reviewed by:** Claude on 2026-11-21 (sources re-opened). Member and role management changes who can access the
business, so it is treated as access-sensitive: no credential is ever handled (no password field), and every write
is Owner-gated in the UI and enforced by the server.

| Finding | Severity | Resolution |
|---|---|---|
| The divisor and unit values are decimals, not money | Low | `Decimal` (never `double`), sent as JSON numbers; test covers `26` and `26.0` |
| `MemberDto.IsActive` is membership AND user active | Low | Documented on the entity |
| UX/API conflict on who edits | Medium | API wins; open question recorded |
| Sending a password for another person | Medium | Never sent; open question recorded |

### Approval
Approved by user on 2026-11-19 (direct answer): decision 4, "Do the cleanup: ... missing APIs (... BusinessSettings),
...". The payroll-rule fields are edited through the existing server endpoint only; no money or ledger logic is
reimplemented. No auth or token handling changes.

## 3. Execution

### Changes
- Domain: `lib/features/business_settings/domain/entities/week_day.dart`, `business_settings.dart`,
  `business_settings_draft.dart`, `business_member.dart`, `new_member.dart`, `member_update.dart`;
  `domain/business_settings_rules.dart`; `domain/repositories/business_settings_repository.dart`;
  `domain/usecases/get_business_settings.dart`, `update_business_settings.dart`, `get_business_members.dart`,
  `add_business_member.dart`, `update_business_member.dart`.
- Data: `data/models/business_settings_model.dart`, `business_member_model.dart`, `business_request_models.dart`;
  `data/datasources/business_settings_remote_data_source.dart`;
  `data/repositories/business_settings_repository_impl.dart`.
- Providers: `presentation/providers/business_settings_providers.dart`.
- Tests: `test/features/business_settings/fixtures/business_settings_fixtures.dart`,
  `domain/business_settings_domain_test.dart`, `data/business_settings_data_test.dart`.

### Deviations from plan
None.

### Verification
Scoped verify step run 2026-11-21 (other features were being built at the same time, so whole-project
`flutter analyze` / `flutter test` were not run here).

Fix made during verify (2026-11-21): `assignableRoles` given an explicit `<UserRole>` type (`specify_nonobvious_property_types`).

| Check | Result |
|---|---|
| Codegen | `C:\flutter\bin\dart.bat run build_runner build --force-jit`: `Built with build_runner/jit in 26s; wrote 2 outputs.` |
| Format | `dart format` on the three feature lib and test dirs: `Formatted 93 files (0 changed)` |
| `flutter analyze lib/features/business_settings test/features/business_settings` | `No issues found!` (the first run reported 6 infos across audit and business_settings; fixed as above) |
| Architecture boundaries | `check_boundaries.ps1`: `PASS: no import-boundary violations.`, exit code 0 |
| Grep checks | No `/data/` imports in pages or widgets; no `dart:io`, `print(`, `Dio(`, `SharedPreferences.getInstance(`, `FlutterSecureStorage(` or `Connectivity(` in the feature |
| `flutter test test/features/business_settings` | `+51: All tests passed!` (all three features together: `+119: All tests passed!`) |
| Whole-project analyze and test | Not run in this step |
| Live API | Not checked against a live API |
| Route registration | Not done: the route is not yet registered in `lib/app` (outside this step's files) |
| iOS and macOS | Not verified: cannot build on Windows |

### Follow-ups
- Live check as Owner (update settings, add and edit a member) and as Administrator (read members, PUT refused).
