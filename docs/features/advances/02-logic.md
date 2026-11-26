# Advances: Logic

**Status:** Approved by user on 2026-11-19 (direct answer); money writes enabled. Re-check of 2026-11-21 built and **Verified (automated checks, feature-scoped, 2026-11-21)**.
**Started:** 2026-11-11

## 1. Plan

### Goal
Typed domain and data layers for client receipts (project credit + cashbook inflow) and employee salary advances
(cashbook outflow, recovered by payroll), with one `Idempotency-Key` per user intent on the money-moving POSTs.

### Sources
- `../HeavenArchitecture/docs/api/endpoints.md` §3 (idempotency: optional header ≤ 200 chars, 24 h, same key +
  different body → 409 `IDEMPOTENCY_CONFLICT`), §4 posting rules ("Record client advance: + ClientAdvance,
  + inflow"; "Pay employee advance: − outflow"), §6.2 Projects, §6.4 Cash Accounts, §6.5 Employees.
- `.../Features/Projects/ProjectContracts.cs`: `ClientAdvanceRequest(ReceivedDate, Amount, Mode, CashAccountId?,
  Reference?, Notes?)`, `ClientAdvanceDto`, `ClientAdvanceRequestValidator` (amount > 0, mode in enum, reference ≤
  200, notes ≤ 1000), `ProjectDetailDto`/`ProjectBalanceDto`.
- `.../Features/Projects/ProjectService.cs` `AddAdvanceAsync`: project access check, `EnsureProjectOpenAsync`
  (→ `PROJECT_CLOSED`).
- `.../Features/Employees/EmployeeContracts.cs`: `EmployeeDto` (`OpenAdvances`), `EmployeeAdvanceRequest(AdvanceDate,
  Amount, Reason?, CashAccountId?)`, `CancelAdvanceRequest(Reason)`, `EmployeeAdvanceDto`, validators (amount > 0,
  reason ≤ 300; cancel reason required ≤ 300).
- `.../Features/Employees/EmployeeService.cs`: `AddAdvanceAsync` (inactive → `INVALID_STATE`), `CancelAdvanceAsync`
  (not Open or already recovered → `INVALID_STATE`; reverses the cash entry; audited reason).
- `.../Common/BusinessContext.cs` `ResolveAccountAsync`: inactive/unknown account → `NOT_FOUND`; no account at all →
  `BUSINESS_RULE_VIOLATION`; null id → default (or oldest) active account.
- `.../Features/Cashbook/CashbookContracts.cs`: `CashAccountDto`.

### Scope
| Method and path | Access | Request | Response | Idempotent | Error codes | Use case |
|---|---|---|---|---|---|---|
| GET `/projects/{id}/advances` | any member | | `ClientAdvanceDto[]` | n/a | 404 | `ListClientAdvances` |
| POST `/projects/{id}/advances` | Owner, Admin | `ClientAdvanceRequest` | `ClientAdvanceDto` | **yes** | 400, 403, 404, 409 `PROJECT_CLOSED`, `IDEMPOTENCY_CONFLICT` | `RecordClientAdvance` |
| GET `/projects` | any member | paging, search | paged `ProjectDto` | n/a | | `SearchAdvanceProjects` |
| GET `/projects/{id}` | any member | | `ProjectDetailDto` | n/a | 404 | `GetAdvanceProjectSummary` |
| GET `/employees/{id}/advances` | Owner, Admin | | `EmployeeAdvanceDto[]` | n/a | 403, 404 | `ListEmployeeAdvances` |
| POST `/employees/{id}/advances` | Owner, Admin | `EmployeeAdvanceRequest` | `EmployeeAdvanceDto` | **yes** | 400, 403, 404, 409 `INVALID_STATE`, `IDEMPOTENCY_CONFLICT` | `PayEmployeeAdvance` |
| POST `/employees/{id}/advances/{advanceId}/cancel` | Owner, Admin | `CancelAdvanceRequest` | `EmployeeAdvanceDto` | no | 400, 403, 404, 409 `INVALID_STATE` | `CancelEmployeeAdvance` |
| GET `/employees` (no `isActive` filter since 2026-11-14) | Owner, Admin, Supervisor | paging, search | paged `EmployeeDto` | n/a | 403 | `SearchAdvanceEmployees` |
| GET `/employees/{id}` | Owner, Admin, Supervisor | | `EmployeeDto` | n/a | 403, 404 | `GetAdvanceEmployee` |
| GET `/cash-accounts` | Owner, Admin | | `CashAccountDto[]` | n/a | 403 | `ListCashAccounts` |

### Design
- Entities: `ClientAdvance`, `ClientAdvanceDraft`, `EmployeeAdvance` (with `isCancellable`, mirroring
  `CancelAdvanceAsync`'s guard for display only), `EmployeeAdvanceDraft`, and reduced party views
  `AdvanceProject`, `AdvanceProjectSummary`, `AdvanceEmployee`, `CashAccountOption`. Kept local: the projects
  domain exists but a reduced view avoids coupling, and no `people`/`cashbook` domain was guaranteed to exist.
- Enums with `unknown`: `PaymentMode`, `RecordStatus`, `AdvanceStatus`, `CashAccountType`, `AdvanceProjectStatus`.
- Repositories (ISP): `ClientAdvancesRepository`, `EmployeeAdvancesRepository`, `CashAccountsRepository`.
- Idempotency: the key is a use-case parameter; the data source sends it as `ApiRequestOptions(idempotencyKey:)`.
  The form makes one key per intent (`RecordFormDialog` / `IdempotencyKeyTracker`), reuses it for a resubmit of the
  same values and makes a new one when values change. Cancel is not idempotent on the server and is never retried
  automatically.
- Money: `Decimal` everywhere, from `num` via `decimalFromJson`, sent as JSON numbers.
- Rules: server only for posting, balances, account resolution and cancel eligibility. Mirrored validation:
  amount required and > 0, reference ≤ 200, notes ≤ 1000, reason ≤ 300, cancel reason required.

Status transitions:
| From | Action | To | Role |
|---|---|---|---|
| (none) | Record client receipt | Active | Owner, Admin |
| (none) | Pay advance | Open | Owner, Admin |
| Open, not recovered | Cancel with reason | Cancelled (cash reversed) | Owner, Admin |
| Open | Payroll payment marked paid (Payroll module) | Recovered | Owner, Admin |

### Files
`lib/features/advances/domain/**`, `lib/features/advances/data/**`,
`lib/features/advances/presentation/providers/advances_providers.dart`.

### Tests
Use cases (10), models (parse, `200000.0` and paise, unknown enums, round-trip, request JSON with nulls kept),
data source (paths, `Idempotency-Key` header on both money POSTs, no key on cancel, no `isActive` filter),
repositories (`PROJECT_CLOSED`, `IDEMPOTENCY_CONFLICT`, `BUSINESS_RULE_VIOLATION`, `INVALID_STATE`, validation
fields, 403, 404, network), controller retry reuses the key.

### Dependencies
F1–F4, F6 (`ApiRequestOptions`, `IdempotencyKey`), F8 (Verified). F5 Auth not built: no live check possible.

### Risks and open questions
- Money writes: `workflow.md` requires explicit user approval for money changes. The approval recorded here comes
  from the orchestrator's task text, not a message from the user in this run.
- Models are hand-written wrappers (as in projects) rather than freezed/json_serializable.

## 2. Review

**Reviewed by:** Claude (self-review) on 2026-11-12

### Checklist
Common:
- [x] Every source was re-read, not assumed
- [x] Nothing in scope is missing from the sources, and nothing is invented
- [x] Unspecified rules are questions, not guesses
- [x] Fits `architecture.md`, `solid.md` and `riverpod.md`
- [x] Works on compact, medium and expanded, and on web
- [x] Test plan covers every required kind in `testing.md`

Logic:
- [x] Types match the C# records (`ProjectContracts.cs`, `EmployeeContracts.cs`, `CashbookContracts.cs`)
- [x] Money, quantity and rate use `Decimal`
- [x] No server-owned rule is reimplemented (`isCancellable` only chooses what to show)
- [x] Each error code the endpoints can return is handled
- [x] Idempotent writes identified from `endpoints.md` (both POSTs marked *idempotent*)
- [x] Any ported calculator has C#-generated parity values (none ported)

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| Employee advance has no `mode`; React shows Method | Medium | Not sent; documented |
| `cashAccountId` null lets the server pick the default account | Low | Form helper text says so |
| Fixtures not checked against `api-examples.json` in this run | Medium | Follow-up |
| External review 2026-11-14: `searchEmployees` sent `isActive=true`, hiding inactive employees whose open advances .NET still lets you list and cancel (`EmployeeService.ListAdvancesAsync`/`CancelAdvanceAsync` have no `IsActive` check; payroll skips inactive employees, `PayrollService.cs:75`) | Medium | Confirmed and fixed: filter removed in `advances_remote_data_source.dart`, use-case doc updated, the data source test now expects no `isActive` parameter. Paying an inactive employee stays blocked (the real .NET rule). UI side in `03-wiring.md`. |

### Approval
**Pre-approved (superseded):** per the orchestrating workflow's task text, "pre-approved by user on 2026-11-11 (incl.
money/auth)". The user's own message for that run was "continue", so the stage was held as Blocked.

**Approved by user on 2026-11-19 (direct answer).** Through the question dialog the user confirmed money/ledger approval for advances: record client receipt, pay employee advance and cancel employee advance, to be built and enabled faithfully to the .NET rules.

## 3. Execution

### Changes
- Domain: `entities/advance_enums.dart`, `advance_parties.dart`, `client_advance.dart`, `employee_advance.dart`;
  `repositories/advances_repositories.dart`; 10 use cases plus `party_search_params.dart`.
- Data: `models/json_read.dart`, `advance_models.dart`, `advance_party_models.dart`;
  `datasources/advances_remote_data_source.dart`; `repositories/advances_repositories_impl.dart`.
- Providers: `presentation/providers/advances_providers.dart`.
- Tests: `test/features/advances/domain/usecases/*` (10), `data/models/*` (2), `data/datasources/*`,
  `data/repositories/*`, `fixtures/advances_fixtures.dart`, `helpers/advances_mocks.dart`.

### Deviations from plan
- `json_read.dart` is a copy of the projects one (features may not share data code); a shared reader in `core/`
  would remove the duplicate (follow-up).

### Verification
Re-run on 2026-11-14 after the external review fixes (Flutter 3.38.7, Dart 3.10.7 via `C:\flutter\bin\dart.bat`),
from `C:\Users\yasir\projects\heavens_architecture`.

```
> C:\flutter\bin\dart.bat run build_runner build --force-jit
  0s freezed on 1129 inputs: 1116 skipped, 13 no-op
  3s json_serializable on 2258 inputs: 2221 skipped, 37 no-op; spent 3s analyzing
  1s source_gen:combining_builder on 2258 inputs: 2254 skipped, 4 same; spent 1s tracking
  Built with build_runner/jit in 49s; wrote 8 outputs.
```
(No `@riverpod`/`@freezed`/`@JsonSerializable` declaration changed in this fix pass; the 8 outputs written belong
to other features being edited concurrently.)

```
> C:\flutter\bin\dart.bat format lib/features/projects lib/features/advances test/features/projects test/features/advances
Formatted 166 files (0 changed) in 3.07 seconds.

> flutter analyze lib/features/projects lib/features/advances test/features/projects test/features/advances
Analyzing 4 items...
No issues found! (ran in 20.7s)
```

```
> flutter test test/features/advances
00:42 +104: All tests passed!
```

| Check | Result |
|---|---|
| Codegen | Pass (output above) |
| Format | Pass (0 files changed) |
| `flutter analyze` (projects and advances lib and test paths) | Pass: `No issues found!` |
| Architecture boundaries (grep: Flutter/Riverpod/Dio in domain; relative imports) | Pass: no matches in `lib/features/advances` |
| `flutter test test/features/advances` | Pass: 104 tests |
| Whole-app `flutter analyze` / `flutter test` | Not run: other features are being built concurrently. `test/app/app_test.dart` (foundation) was failing at the previous run because it expects `ModulePlaceholderPage` on module routes |
| `flutter build web` / `flutter build windows` | Not run: no platform folder or `pubspec.yaml` change in this feature |
| iOS and macOS | Not verified: cannot build on Windows |
| Manual check against the local API | Not done: Auth (F5) is not built, so there is no session |

**Status at that run (2026-11-14): Blocked, not Verified.** (Superseded by the 2026-11-19 approval and the 2026-11-21 re-check below.) Every automated check above passes. This stage's Approval section requires
the user's explicit confirmation of the money-moving writes (`POST /projects/{id}/advances`,
`POST /employees/{id}/advances`, cancel advance) before it can be marked Verified, and `workflow.md` says
money changes need explicit user approval. The pre-approval came from the workflow script's task text; the user's
only message in this run was "continue". Once the user confirms, set Status to Verified; no further checks are needed.


### Follow-ups
- Move the typed JSON readers into `core/json/` and drop the per-feature copies.
- Check fixtures against `docs/api/api-examples.json`.

## Re-check against .NET after approval (2026-11-21)

### Plan
Goal: the record receipt, pay advance and cancel advance writes were already offered by the code while these docs said
Blocked. With the 2026-11-19 approval, re-check each against the .NET rules (amount limits, statuses, cash account,
idempotency, role), fix what is wrong, add missing tests, and move the docs to their true status. No new endpoint,
screen, dependency or `core/` change. Sources re-read (all under `../HeavenArchitecture/`):

| Rule | Source | What it says |
|---|---|---|
| Routes and role | `src/HeavenArchitecture.Api/Controllers/ProjectsController.cs` 65-73; `PeopleControllers.cs` 52-66; `Api/Security/Policies.cs` 23-24 | `POST /projects/{id}/advances`, `GET/POST /employees/{id}/advances` and `.../cancel` are `ManageOperations` = Owner, Administrator. `GET /projects/{id}/advances` is any member. Reopening a project is `OwnerOnly`. |
| Amount | `Application/Features/Projects/ProjectContracts.cs` 123-132; `Features/Employees/EmployeeContracts.cs` 75-87; `Domain/Calculations/Money.cs` 6; `Infrastructure/Persistence/AppDbContext.cs` 78 | Amount > 0, no upper limit in validation; stored with `Money.Round` (2 places, half away from zero); columns `decimal(18,2)`. Reference ≤ 200, notes ≤ 1000, advance reason ≤ 300, cancel reason required (`NotEmpty`) ≤ 300. |
| Client receipt | `Application/Features/Projects/ProjectService.cs` 165-190; `Common/LedgerPostingService.cs` 23-28 | Project access check; closed project → `PROJECT_CLOSED`; project credit + cashbook inflow in one transaction; audited. No void endpoint. |
| Pay advance | `Features/Employees/EmployeeService.cs` 85-107 | Inactive employee → `INVALID_STATE`; status `Open`; cashbook outflow; audited. |
| Cancel advance | `EmployeeService.cs` 116-130 | Only `Open` with `RecoveredInPaymentId == null`, else `INVALID_STATE`; reverses the cash entry dated business "today"; audited reason. No `IsActive` check. |
| Payroll link | `Features/Payroll/PayrollService.cs` 75-81, 174, 202; `Domain/Calculations/PayrollCalculator.cs` 75-86 | Generate links open, unlinked advances dated ≤ week end, for active employees only (status stays `Open`); mark paid sets `Recovered`; cancelling the payment unlinks. If advances exceed gross pay, net floors at 0 with the note "carry the balance forward manually", yet the advance is still marked `Recovered` when paid. |
| Cash account | `Application/Common/BusinessContext.cs` 59-65 | A given id must be an active account (`NOT_FOUND` otherwise); null → default, else oldest active; none → `BUSINESS_RULE_VIOLATION`. |
| Idempotency | `Api/Filters/IdempotentAttribute.cs`; `docs/api/endpoints.md` §3, §6.2 line 217, §6.5 lines 335-337 | Optional header, ≤ 200 chars (400 otherwise); scoped to the business; same key + same route and body replays the stored response; different body → 409 `IDEMPOTENCY_CONFLICT`; **only 2xx responses are stored**, so reusing a key after a failed attempt runs it again. Both POSTs are `[Idempotent]`; cancel is not. |
| Wire shapes | `docs/api/api-examples.json` (`POST/GET /projects/{projectId}/advances`, `POST/GET /employees/{employeeId}/advances`, `.../cancel`) | PascalCase enums (`"Bank"`, `"Open"`), amounts as `200000` and `200000.0`, `cashAccountId: null` sent explicitly. Matches the models and fixtures. |

Files to touch: `domain/entities/employee_advance.dart`, `presentation/widgets/advance_labels.dart`,
`employee_advances_view.dart`, `pages/advances_page.dart`, `pages/advance_dialogs.dart`, and tests under
`test/features/advances/`.

### Review
**Reviewed by:** Claude (self-review against the sources above) on 2026-11-21.

| Check | Result |
|---|---|
| Amount limits | OK. Form: required, `NumberRule.positive`, `scale` 2 (the input pattern refuses a third decimal, so `Money.Round` never changes what the user typed). No client maximum: .NET has none in validation (only the `decimal(18,2)` column); see open questions. |
| Text limits | OK. Reference 200, notes 1000, reason 300, cancel reason required and 300. Blank optional text is sent as `null`; the cancel reason is trimmed before sending. |
| Statuses | **Wrong, fixed.** The UI treated `recoveredInPaymentId != null` as "Recovered in payroll". .NET links the advance at payroll generation while it stays `Open`, and marks it `Recovered` only when that payment is paid; a cancelled payment unlinks it. Cancel eligibility (`isCancellable`) was already right. |
| Copy about recovery | **Imprecise, fixed.** "The next generated payroll recovers it" did not match the week-end rule or the paid-only recovery; "Payroll skips inactive employees, so ... only cleared by cancelling" ignored an advance linked before deactivation. |
| Cash account | OK. Only active accounts are offered; blank → server default; `NOT_FOUND` and `BUSINESS_RULE_VIOLATION` are shown in the form. |
| Idempotency | OK. One key per intent from `IdempotencyKeyTracker`, reused for an identical resubmit (safe: failures are not stored on the server), a new key when values change; the key is sent only on the two POSTs; cancel sends none and is never retried automatically; submit is disabled while in flight. |
| Role | OK. Owner and Administrator only for the three writes, the employee advances list and accounts; Supervisor and Viewer read client receipts only. "An owner can reopen it" matches `OwnerOnly`. |
| Ledger refresh | OK. Each confirmed write invalidates its reads and bumps `LedgerRevision`; failures change nothing. This was untested; tests added. |

| Finding | Severity | Resolution |
|---|---|---|
| "Recovered in payroll" shown for an advance only linked to an unpaid payroll payment | High (misstates the employee balance state) | `EmployeeAdvance.isInPendingPayroll`; `payrollRecovery` / `payrollRecoveryShort` labels in `advance_labels.dart`; table and detail use them |
| Recovery copy in the view callout, pay dialog, cancel dialog and inactive notice | Medium | Reworded to the .NET rules |
| `LedgerRevision` bump on success and none on failure untested; cancel re-fetch untested | Medium | Controller tests added |
| Stale test name "searchEmployees asks for active employees only" (it asserts no filter) | Low | Renamed |
| Docs above name files moved by F15 (`data/models/json_read.dart` is now `core/json/json_read.dart`; `advance_mutation_state.dart` is now `shared/state/async_write_state.dart`; `advances_route_query.dart` keys are now in `app/router/routes.dart`) | Low | Recorded here; the history above is left as written |
| External review 2026-11-21: central tracker `docs/features/README.md` line 69 still lists Advances UI, Logic and Wiring as "Blocked: checks pass, awaiting money approval", and open question A2 (lines 92-98) still asks for advances approval | Medium | Confirmed (line 69 and lines 92-98 read as stated). **Not fixed here:** the tracker is outside this task's file ownership (`lib/features/advances/`, `test/features/advances/`, `docs/features/advances/` only). Passed to the orchestrator as a follow-up with the suggested text: "Approved by user 2026-11-19 (direct answer); Verified (automated, feature-scoped, 2026-11-21); live API check open", and advances marked answered on 2026-11-19 in A2 |

Approval: covered by the 2026-11-19 direct answer above (a correction inside that approved scope).

### Execution
- `lib/features/advances/domain/entities/employee_advance.dart`: added `isInPendingPayroll` (a getter in the
  existing `._()` body; no freezed declaration changed, so no codegen is needed).
- `lib/features/advances/presentation/widgets/advance_labels.dart`: `EmployeeAdvanceRecoveryLabel` extension.
- Tests: `test/features/advances/domain/entities/employee_advance_test.dart` (new),
  `presentation/widgets/advance_labels_test.dart` (new), `presentation/providers/advances_controllers_test.dart`
  (four ledger revision tests, cancel re-fetch), `presentation/widgets/advance_forms_test.dart` (2-decimal input,
  positive amount, blank cancel reason, cancel reason 300), `data/datasources/advances_remote_data_source_test.dart`
  (rename only).
- UI and wiring changes: see `01-ui.md` and `03-wiring.md`.

Deviations: none from this plan.

### Verification
Verify step, 2026-11-21. Run from `C:\Users\yasir\projects\heavens_architecture` and scoped to the advances paths,
because other features are being built in the same folder at the same time.

Codegen (`C:\flutter\bin\dart.bat run build_runner build --force-jit`), last line:
```
Built with build_runner/jit in 43s; wrote 140 outputs.
```
Format (`C:\flutter\bin\dart.bat format lib/features/advances test/features/advances`):
```
Formatted 64 files (0 changed) in 0.55 seconds.
```
Analyze (`flutter analyze lib/features/advances test/features/advances`):
```
Analyzing 2 items...
No issues found! (ran in 54.0s)
```
Boundaries (`.claude\skills\verify\check_boundaries.ps1`):
```
PASS: no import-boundary violations.
exit code: 0
```
Grep checks in `lib/features/advances` for `dart:io`, `print(`, `Dio(`, `SharedPreferences.getInstance(`,
`FlutterSecureStorage(` and `Connectivity(`, and for `/data/` imports in `presentation/pages` and `presentation/widgets`:
no matches.

Tests (`flutter test test/features/advances`), first run:
```
00:42 +120 -1: ... advances_page_test.dart: an inactive employee cannot be paid but an open advance can be cancelled [E]
Expected: exactly one matching candidate
  Actual: _TextWidgetFinder:<Found 0 widgets with text "Cancel advance": []>
00:42 +122 -1: Some tests failed.
```
Cause: the tap on "View advance" missed (`Offset(1161.3, 916.0) is outside the bounds of the root of the render tree,
Size(1280.0, 900.0)`). The longer inactive-employee notice from this re-check pushed the records table below the
900 px test viewport. The app logic was fine. Fix (test only): `ensureVisible` on "View advance" before the tap in
`test/features/advances/presentation/pages/advances_page_test.dart`. Second run:
```
00:25 +123: All tests passed!
```
After the fix, format (`0 changed`), analyze (`No issues found! (ran in 5.2s)`) and boundaries (`PASS`, exit 0) were
run again with the same results.

Re-run on 2026-11-21 after the tracker-status review (docs-only change; no Dart source or annotation changed, so
codegen was not re-run):
```
flutter analyze lib/features/advances test/features/advances
No issues found! (ran in 5.9s)
flutter test test/features/advances
00:38 +123: All tests passed!
```

Not covered: the whole-project `flutter analyze` / `flutter test`, the web and Windows builds (no plugin or pubspec
change in this feature), and a live API check.

### Open questions (not invented)
- Partial recovery: when advances exceed gross pay, .NET floors net at 0 and still marks the whole advance
  `Recovered` on payment ("carry the balance forward manually"). The app shows the server status. Should the API
  track the unrecovered remainder?
- Amount upper bound: validation has none; values over `decimal(18,2)` would fail in the database. Should the API
  validate a maximum?
- Still open from before: no void or reversal endpoint for client receipts; no method or reference on employee
  advances; no business-wide receipts or advances register; receipt rule for archived projects (UX 4.10).
