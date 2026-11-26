# Payroll: Logic

**Status:** Verified (2026-11-12; re-verified 2026-11-14; analyze and tests for payroll paths)
**Money approval:** approved by user on 2026-11-19 (direct answer); Q1 closed (see "Approval update (2026-11-21)" at the end).
**Started:** 2026-11-11

## 1. Plan

### Goal
The app can list weekly payroll runs and deductions, read a run with its employee payment lines, generate a run,
approve it, mark a payment paid, cancel a payment, and create, edit and delete deductions, all through the WorkLedger
API, with typed entities and `Decimal` money.

### Sources
- `../HeavenArchitecture/docs/api/endpoints.md` §2 (roles), §3 (envelope, errors, idempotency), §4 (payroll
  formula, posting rules, run lifecycle "Draft → Approved → Paid | Cancelled; payments Pending → Paid | Cancelled"),
  §6.5 "Payroll — /payroll", §6.4 "Cash Accounts", §6.5 "Employees", §6.1 `GET /business`.
- `../HeavenArchitecture/docs/api/openapi.json` and `docs/api/api-examples.json` entries `GET /api/v1/payroll/weeks`,
  `POST /api/v1/payroll/weeks/generate`, `GET /api/v1/payroll/runs/{runId}`, `POST .../approve`,
  `POST /api/v1/payroll/payments/{paymentId}/mark-paid`, `POST .../cancel` (409 `INVALID_STATE` example),
  `GET|POST|PUT|DELETE /api/v1/payroll/deductions`, `GET /api/v1/cash-accounts`, `GET /api/v1/employees`,
  `GET /api/v1/business`.
- `src/HeavenArchitecture.Application/Features/Payroll/PayrollContracts.cs`: `PayrollRunDto`, `LaborAllocationDto`,
  `PayrollPaymentDto`, `PayrollRunDetailDto`, `GeneratePayrollRequest`, `MarkPaidRequest`, `CancelPaymentRequest`,
  `PayrollDeductionRequest`, `PayrollDeductionDto`, `PayrollWeekQuery`, `DeductionQuery` and the four validators.
- `src/HeavenArchitecture.Application/Features/Payroll/PayrollService.cs`: every thrown exception (below).
- `src/HeavenArchitecture.Api/Controllers/PeopleControllers.cs` `PayrollController`: routes, `[Idempotent]` on
  generate, approve and mark-paid, `ManageOperations` policy (Owner, Administrator) on the whole controller.
- `src/HeavenArchitecture.Domain/Enums/Enums.cs`: `PayrollRunStatus` (Draft 1, Approved 2, Paid 3, Cancelled 4),
  `PayrollPaymentStatus` (Pending 1, Paid 2, Cancelled 3), `WageType` (Daily, Monthly), `PaymentMode` (Cash, Bank,
  Upi, Cheque).
- `src/HeavenArchitecture.Domain/Calculations/Money.cs` `WeekBoundaries` (preview only, see Design).
- `src/HeavenArchitecture.Application/Common/BusinessContext.cs` `ResolveAccountAsync` (null account → default
  account, or `BUSINESS_RULE_VIOLATION` when none exists), `Common/Paging.cs` (`PagingQuery`, no `search`).
- `src/HeavenArchitecture.Application/Features/Cashbook/CashbookContracts.cs` `CashAccountDto`,
  `Features/Employees/EmployeeContracts.cs` `EmployeeDto`, `Features/BusinessSettings/BusinessService.cs`
  (`WeekStartsOn` is `DayOfWeek`, serialised as `"Monday"`).
- This repo: `lib/core/network/` (`ApiClient`, `unwrapData/unwrapObject/unwrapPaged`, `buildQueryParameters`,
  `ApiRequestOptions`), `lib/core/json/` converters, `lib/core/usecase/` (`UseCase`, `Paged`, `PageRequest`,
  `IdempotencyKey`), `lib/core/error/` (`guard`, `Failure`), `.claude/skills/port-dotnet-logic/` and references.

### Scope
- In scope: every `/payroll` endpoint except the PDF, plus three read-only lookups the payroll forms need
  (`GET /employees?isActive=true`, `GET /cash-accounts`, `GET /business` → `weekStartsOn`), defined locally because
  the people, cashbook and business features have no domain yet.
- Out of scope: `GET /payroll/runs/{runId}/pdf` itself (needs byte responses in `ApiClient`, a `core/` change, and a
  file save on six platforms). **Amended 2026-11-16:** the same PDF is built through `POST /exports` with
  `reportType: PayrollRun, format: Pdf` (`ExportService.GenerateAsync` → `PayrollService.RunPdfAsync`), which returns
  a signed `downloadUrl` and needs no byte handling; see §2 Review 2026-11-16, R1; `GET /reports/payroll` (reports feature); employee advances (advances/people features).

### Design

**Endpoints**

| Method and path | Access | Request | Response | Idempotent | Error codes (from `PayrollService`) | Use case |
|---|---|---|---|---|---|---|
| GET `payroll/weeks` | Owner, Admin | `from`, `to`, `status`, `page`, `pageSize` | `Paged<PayrollRunDto>` | no | 400 validation (range), 401, 403 | `ListPayrollRuns` |
| POST `payroll/weeks/generate` | Owner, Admin | `GeneratePayrollRequest` | `PayrollRunDetailDto` | yes | 400 `VALIDATION_ERROR` (notes > 1000, > 500 ids), 409 `IDEMPOTENCY_CONFLICT` | `GeneratePayrollRun` |
| GET `payroll/runs/{runId}` | Owner, Admin | | `PayrollRunDetailDto` | no | 404 `NOT_FOUND` | `GetPayrollRun` |
| POST `payroll/runs/{runId}/approve` | Owner, Admin | none | `PayrollRunDetailDto` | yes | 404, 409 `INVALID_STATE` (cancelled run), 400 `BUSINESS_RULE_VIOLATION` (no pending payments), 409 `IDEMPOTENCY_CONFLICT` | `ApprovePayrollRun` |
| POST `payroll/payments/{paymentId}/mark-paid` | Owner, Admin | `MarkPaidRequest` | `PayrollPaymentDto` | yes | 404 (payment or account), 409 `INVALID_STATE` (cancelled payment; run not approved), 400 `BUSINESS_RULE_VIOLATION` (no cash account), 400 validation (reference > 200), 409 `IDEMPOTENCY_CONFLICT` | `MarkPayrollPaymentPaid` |
| POST `payroll/payments/{paymentId}/cancel` | Owner, Admin | `CancelPaymentRequest` | `PayrollPaymentDto` | no | 404, 409 `INVALID_STATE` (paid payment), 400 validation (reason) | `CancelPayrollPayment` |
| GET `payroll/deductions` | Owner, Admin | `employeeId`, `from`, `to`, `page`, `pageSize` | `Paged<PayrollDeductionDto>` | no | 400, 401, 403 | `ListPayrollDeductions` |
| POST `payroll/deductions` | Owner, Admin | `PayrollDeductionRequest` | `PayrollDeductionDto` (201) | no | 404 (employee), 400 validation | `CreatePayrollDeduction` |
| PUT `payroll/deductions/{deductionId}` | Owner, Admin | `PayrollDeductionRequest` | `PayrollDeductionDto` | no | 404, 409 `INVALID_STATE` (already applied), 400 `BUSINESS_RULE_VIOLATION` (other employee), 400 validation | `UpdatePayrollDeduction` |
| DELETE `payroll/deductions/{deductionId}` | Owner, Admin | | 204 | no | 404, 409 `INVALID_STATE` (already applied) | `DeletePayrollDeduction` |
| GET `employees?isActive=true` | Owner, Admin, Supervisor | `page`, `pageSize` | `Paged<EmployeeDto>` | no | 401, 403 | `ListPayrollEmployeeOptions` |
| GET `cash-accounts` | Owner, Admin | | `CashAccountDto[]` (not paged) | no | 401, 403 | `ListPayrollCashAccounts` |
| GET `business` | any member | | `BusinessDto` (`weekStartsOn`) | no | 401 | `GetPayrollWeekConvention` |

Every code maps to the shared `Failure` cases through `guard()` (`lib/core/error/error_mapper.dart`); no new failure
type is needed.

**Status transitions** (from `PayrollService`; these become UI actions in Wiring)

| From | Action | To | Role |
|---|---|---|---|
| (none) | Generate for a week | Run Draft, payments Pending (employees with attendance, open advances or approved deductions in the week) | Owner, Admin |
| Run Draft | Generate again for the same week | Same Draft run; only missing employees are added; existing lines unchanged | Owner, Admin |
| Run Approved or Paid | Generate again | Returned unchanged | Owner, Admin |
| Run Draft with a Pending payment | Approve | Run Approved | Owner, Admin |
| Run Approved or Paid | Approve | Returned unchanged (idempotent by state) | Owner, Admin |
| Payment Pending, run Approved | Mark paid | Payment Paid; run Paid when no payment is Pending | Owner, Admin |
| Payment Paid | Mark paid | Returned unchanged | Owner, Admin |
| Payment Pending (run Draft or Approved) | Cancel with reason | Payment Cancelled; totals recalculated; run Cancelled when all payments cancelled, run Paid when approved and none pending | Owner, Admin |
| Payment Paid | Cancel | 409 `INVALID_STATE` ("Record a correcting deduction in a later week") | Owner, Admin |
| Deduction not applied to a payment | Edit, delete | Changed / removed | Owner, Admin |
| Deduction applied to a payment | Edit, delete | 409 `INVALID_STATE` | Owner, Admin |

**Rule classification** (`dotnet-to-flutter.md`)

| Rule | Where it lives | In Flutter |
|---|---|---|
| Payroll formula (units × daily rate + OT − advances − deductions, floored at 0), allocations, totals | `PayrollCalculator`, `PayrollService.Recalculate` | Server only. Shown as returned. |
| Ledger posting on mark-paid (cash outflow, project labour debit, advance recovery) | `PayrollService.MarkPaidAsync` | Server only. |
| Status transitions above | `PayrollService` | Server only; the UI only hides actions that cannot succeed (Wiring). |
| Week boundaries `StartOfWeek(date, weekStartsOn)`, `EndOfWeek = start + 6` | `Domain/Calculations/Money.cs` | **Preview**: ported as `PayrollWeek` so the generate form can list resolved inclusive weeks before generating (UX §4.12 "explicitly show resolved inclusive dates/configured week convention before generation"). The server re-resolves the week from the date sent and its result is what is shown afterwards. Parity vectors were produced by running the C# formula. |
| Validators: notes ≤ 1000; ≤ 500 employee ids; reference ≤ 200; cancel reason required ≤ 500; deduction employee required, amount > 0, reason required ≤ 500 | `PayrollContracts.cs` | Mirrored as form field rules in UI (field specs). Server still decides. |

**Domain** (`lib/features/payroll/domain/`, pure Dart; `Decimal` from the `decimal` package is allowed in entities
because money must never be `double`):
- Enums (each with `unknown`): `PayrollRunStatus`, `PayrollPaymentStatus`, `PayrollWageType`, `PayrollPaymentMode`,
  `PayrollWeekDay` (C# `DayOfWeek`, Sunday first). Prefixed with `Payroll` so they cannot clash with other features'
  enums when imported together.
- Entities (`@freezed`): `PayrollRun`, `LaborAllocation`, `PayrollPayment`, `PayrollRunDetail`, `PayrollDeduction`,
  `PayrollEmployeeOption`, `PayrollCashAccount`.
- Params (`@freezed`): `ListPayrollRunsParams`, `GeneratePayrollParams`, `ApprovePayrollRunParams`,
  `MarkPayrollPaymentPaidParams`, `CancelPayrollPaymentParams`, `ListPayrollDeductionsParams`,
  `PayrollDeductionInput`, `UpdatePayrollDeductionParams`.
- Repositories (interface segregation): `PayrollRunRepository` (runs and payments), `PayrollDeductionRepository`,
  `PayrollLookupRepository` (employees, cash accounts, week convention).
- Use cases, one per row of the endpoint table (13).
- Calculation preview: `PayrollWeek.startOf` / `endOf`.

**Data** (`lib/features/payroll/data/`):
- Models (`@freezed` + `json_serializable`): one per DTO and request; enums are read as strings and mapped through
  `PayrollWire` (unknown values become `unknown`, so a new server status cannot crash the app), which also writes
  PascalCase for requests and filters. Money and units use `DecimalConverter`; `DateOnly` uses `DateOnlyConverter`;
  `*Utc` uses `UtcDateTimeConverter`.
- `PayrollRemoteDataSource` + `PayrollRemoteDataSourceImpl` over `ApiClient`, paths relative to `/api/v1/`, ids
  URL-encoded, envelope through `unwrapPaged` / `unwrapObject` / `unwrapData`, idempotency through
  `ApiRequestOptions(idempotencyKey:)`.
- `PayrollRunRepositoryImpl`, `PayrollDeductionRepositoryImpl`, `PayrollLookupRepositoryImpl`, each wrapping calls in
  `guard()`.

**Providers**: `presentation/providers/payroll_providers.dart` wires data source → repositories → use cases, each
returning the abstraction.

**Idempotency**: generate, approve and mark-paid take an `IdempotencyKey` in their params and send it as
`Idempotency-Key`. The key is created per intent by the form/confirm dialog (`IdempotencyKeyTracker`), reused on
retry and reset on `IDEMPOTENCY_CONFLICT` (F12 kit).

### Files
- Domain: `domain/entities/` (5 enums, 7 entities), `domain/params/payroll_params.dart`,
  `domain/repositories/` (3), `domain/usecases/` (13), `domain/calculations/payroll_week.dart`.
- Data: `data/models/` (`payroll_wire.dart`, run, allocation, payment, run detail, deduction, employee option, cash
  account and 4 request models), `data/datasources/payroll_remote_data_source.dart`, `data/repositories/` (3).
- Providers: `presentation/providers/payroll_providers.dart`.

### Tests
- Use cases: each delegates and returns the repository `Either` unchanged.
- Models: real payloads from `api-examples.json` (`118`-style ints and `200000.0`-style doubles, nulls, unknown enum
  value), `toEntity()`, request `toJson` exact shape (camelCase, `yyyy-MM-dd`, numbers as numbers, PascalCase enums).
- Data source: paths, query parameters, `Idempotency-Key` sent, envelope unwrapping, malformed body.
- Repositories: success → `Right(entity)`; `ServerException` codes (`NOT_FOUND`, `INVALID_STATE`,
  `BUSINESS_RULE_VIOLATION`, `VALIDATION_ERROR`, `IDEMPOTENCY_CONFLICT`) and `NetworkException` → matching `Left`.
- Calculator: every C# parity vector.

### Dependencies
None new. Foundation F1, F2, F3, F6, F8 (all Verified).

### Risks and open questions
- Q1 (approval): `workflow.md` requires the user to approve money changes by name. See §2 Approval.
- Q2: ~~PDF/wage slip needs a `core/` byte-response capability~~ Resolved 2026-11-16 without a core change:
  `POST /exports` (`reportType: PayrollRun`) returns the same PDF as a signed link (`ExportService.cs:186-188`).
- Q3: Employee options are the first 200 active employees (API maximum page size). Larger crews need a searchable
  picker; recorded as a follow-up.
- Q4: `api-examples.json` truncates arrays ("… 2 more"); tests use the shown elements only.
- Q5: The API spec says DTO numbers fit in a JSON double; amounts above ~15 significant digits would lose precision
  (F8 known limit). Payroll amounts are far below that.

## 2. Review

**Reviewed by:** Claude on 2026-11-11, re-reading `PayrollContracts.cs`, `PayrollService.cs`, `PayrollController`,
`Enums.cs`, `WeekBoundaries`, `BusinessContext.ResolveAccountAsync`, `Paging.cs` and the payroll entries of
`api-examples.json`. The skill asks for an independent subagent read on money stages; no subagent tool is available
to this agent, so this is a self-review, recorded as a finding.

### Checklist
Common:
- [x] Every source was re-read, not assumed
- [x] Nothing in scope is missing from the sources, and nothing is invented (lookups are real endpoints; PDF excluded with reason)
- [x] Unspecified rules are questions, not guesses
- [x] Fits `architecture.md`, `solid.md` and `riverpod.md` (pure domain, interfaces, `guard()`, providers return abstractions)
- [x] Works on compact, medium and expanded, and on web (no `dart:io`; no platform code)
- [x] Test plan covers every required kind in `testing.md`

Logic:
- [x] Types match `openapi.json` and a real payload in `api-examples.json`
- [x] Money, quantity and rate use `Decimal` (all amounts, units, OT hours/shifts, rates)
- [x] No server-owned rule is reimplemented (only the week-boundary preview, labelled as such)
- [x] Each error code the endpoints can return is handled (shared mapper; table above)
- [x] Idempotent writes identified from `endpoints.md` (generate, approve, mark-paid)
- [x] Any ported calculator has C#-generated parity values (`WeekBoundaries` formula run with `dotnet run` on a copy)

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| `GET /payroll/weeks` has no `search` (`PagingQuery` has none); React shows "Search employee or week" | Medium | No search parameter sent; UI omits the search box on the run list (01-ui.md) |
| `MarkPaidRequest.PaidDate` and `CashAccountId` are optional; the server defaults to business "today" and the default account | Medium | Params keep both nullable; the form explains the defaults rather than inventing values |
| `ApproveAsync` returns the run unchanged when already Approved/Paid, and `GenerateAsync` returns approved runs unchanged | Low | No client-side guard needed; the UI shows the returned state |
| `CancelPaymentRequest` has no `[Idempotent]`; the server is idempotent by state (already cancelled → returned) | Low | No key sent; the UI does not auto-retry |
| Enums are PascalCase strings; a plain Dart enum would fail on every value | High | `PayrollWire` mapping with `unknown`, tested with an unknown value |
| `WeekStartsOn` is a C# `DayOfWeek` (Sunday = 0); Dart `weekday` is Monday = 1 … Sunday = 7 | Medium | `PayrollWeek` maps `weekday % 7`; parity vectors include Sunday- and Saturday-start weeks |
| `DateOnly` fields must not pass through local time | High | `DateOnlyConverter` (UTC midnight), parity on dates that cross a year and a leap day |
| `employees` and `cash-accounts` belong to other features with no domain yet | Low | Minimal local entities (`PayrollEmployeeOption`, `PayrollCashAccount`); follow-up to switch to those features' domains |
| No independent subagent review was possible | Low | Self-review recorded |

Review of 2026-11-16 (review-findings run). Each finding was checked against the code and the .NET source first.
Approved: pre-approved by user on 2026-11-11 (incl. money/auth) (orchestrating script text; the user's own words
for this run were "continue").

| Finding | Severity | Checked against | Verdict | What was done |
|---|---|---|---|---|
| R1. Run PDF / wage slip (UX §4.12 "… → wage slip/snapshot", "View/print/export wage slip where supported") not built; the deferral reason (byte responses in `ApiClient`) is not a real blocker because `POST /exports` with `reportType: PayrollRun` returns a signed `downloadUrl` | Medium | `ExportContracts.cs` (`ExportRequest.PayrollRunId`; validator "payrollRunId is required."), `ExportService.cs:186-188` (`PayrollRun` + `Pdf` → `_payroll.RunPdfAsync`), `PayrollService.RunPdfAsync` (no status precondition), `endpoints.md` §5 and the `/exports` table (any member; `GET /payroll/runs/{runId}/pdf` is Owner/Admin) | Valid | Built in payroll: `ExportPayrollRunPdf` use case, `PayrollRunRepository.exportRunPdf`, `PayrollRemoteDataSource.exportRunPdf` (`POST exports` with every `ExportRequest` key and the idempotency key), `PayrollRunPdfModel` / `PayrollRunPdf`, `PayrollExportStatus` with `unknown`. The finding suggested importing the reports feature's `CreateExport`; that was **not** done: `CreateExport` needs an `ExportsRepository`, whose only implementation is in `reports/data` and whose provider is in `reports/presentation`, both off-limits across features (`architecture.md`), and implementing the six-method `ExportsRepository` inside payroll would break ISP. A local, minimal view of `ExportJobDto` is used instead, as payroll already does for employees and cash accounts. Tested: model (completed, failed, unknown status, request body), data source (path, body, key), repository (success, Forbidden, Network), use case (delegation, failure unchanged) |

### Approval
- Orchestrating workflow text (script output, not the user's words): "Approved: pre-approved by user on 2026-11-11
  (incl. money/auth)".
- The user's own request for this run: "complete the flutter web/desktop/tablet and mobile responsive cross platform
  application as ui in react and logic(apis) in .net, now complete it with all claude skills i added". It asks for the
  module to be built; it does not name money.
- `workflow.md`: "Any money, ledger, auth or token change needs explicit approval. Pre-approval does not cover it
  unless the user named it." Payroll mark-paid moves money. The code was built because the user asked for the whole
  application, but **the user's explicit confirmation for the money-moving actions is still outstanding** (open
  question Q1). Nothing can reach live data before the sign-in guard (F5 / Auth Wiring) lands, and Payroll is hidden
  from a session without the Owner or Administrator role.
- Resume run, 2026-11-12: the orchestrating script again states "Approved: pre-approved by user on 2026-11-11 (incl.
  money/auth)". The user's own words relayed for this run are "continue". That continues the work but does not name
  money, so Q1 stays open; recorded here rather than marked approved.

## 3. Execution

### Changes
Domain (`lib/features/payroll/domain/`):
- `entities/`: `payroll_enums.dart` (the 5 enums), `payroll_run.dart`, `labor_allocation.dart`,
  `payroll_payment.dart`, `payroll_run_detail.dart`, `payroll_deduction.dart`, `payroll_lookups.dart`
  (`PayrollEmployeeOption`, `PayrollCashAccount`).
- `params/payroll_params.dart` (8 freezed params).
- `repositories/`: `payroll_run_repository.dart`, `payroll_deduction_repository.dart`,
  `payroll_lookup_repository.dart`.
- `usecases/`: `list_payroll_runs.dart`, `get_payroll_run.dart`, `generate_payroll_run.dart`,
  `approve_payroll_run.dart`, `mark_payroll_payment_paid.dart`, `cancel_payroll_payment.dart`,
  `list_payroll_deductions.dart`, `create_payroll_deduction.dart`, `update_payroll_deduction.dart`,
  `delete_payroll_deduction.dart`, `list_payroll_employee_options.dart`, `list_payroll_cash_accounts.dart`,
  `get_payroll_week_convention.dart`.
- `calculations/payroll_week.dart`.

Data (`lib/features/payroll/data/`):
- `models/`: `payroll_wire.dart`, `payroll_run_model.dart`, `labor_allocation_model.dart`,
  `payroll_payment_model.dart`, `payroll_run_detail_model.dart`, `payroll_deduction_model.dart`,
  `payroll_lookup_models.dart` (employee option and cash account), `payroll_request_models.dart`.
- `datasources/payroll_remote_data_source.dart`.
- `repositories/`: `payroll_run_repository_impl.dart`, `payroll_deduction_repository_impl.dart`,
  `payroll_lookup_repository_impl.dart`.

Providers: `lib/features/payroll/presentation/providers/payroll_providers.dart`.

Tests (`test/features/payroll/`): `domain/usecases/payroll_usecases_test.dart`,
`domain/calculations/payroll_week_test.dart`, `data/models/payroll_models_test.dart`,
`data/datasources/payroll_remote_data_source_test.dart`, `data/repositories/payroll_repositories_test.dart`,
`fixtures/payroll_payloads.dart`, `payroll_test_data.dart` (mocks, fallbacks, entities built from the payloads).

2026-11-16 (review finding R1): `domain/entities/payroll_run_pdf.dart`, `PayrollExportStatus` in `payroll_enums.dart`,
`ExportPayrollRunPdfParams` in `payroll_params.dart`, `exportRunPdf` on `PayrollRunRepository`,
`usecases/export_payroll_run_pdf.dart`, `data/models/payroll_run_pdf_model.dart`, `PayrollWire.exportStatus`,
`exportRunPdf` on `PayrollRemoteDataSource(Impl)` and `PayrollRunRepositoryImpl`, `exportPayrollRunPdfProvider`.
Tests: `test/features/payroll/data/payroll_run_pdf_data_test.dart`,
`test/features/payroll/domain/usecases/export_payroll_run_pdf_test.dart`, `exportJobJson` in the payloads fixture,
fallback for `ExportPayrollRunPdfParams`.

### Deviations from plan
1. The 8 params live in one file (`payroll_params.dart`) and the 4 request models in one file
   (`payroll_request_models.dart`): each is a small value type, and one file keeps the freezed part files to two.
2. Use case tests share one file with a group per use case, rather than 13 files; each use case still has its own
   delegation tests.
3. Recorded on 2026-11-12 (resume run): the enums share one file (`payroll_enums.dart`) and the two lookup entities
   and models share one file each (`payroll_lookups.dart`, `payroll_lookup_models.dart`), instead of one file per
   type as the Plan's file list said. The types and their behaviour are as planned; this section previously listed
   the planned file names, and now lists the files that exist.

### Verification

Verify step 2026-11-12. Fixes made during this step (all inside `lib/features/payroll` and `test/features/payroll`):

- `only_throw_errors` (6): providers threw `Failure` (not an `Exception`/`Error`) from `fold`. Added
  `presentation/providers/payroll_unwrap.dart` (`unwrapPayrollResult`, throws through `Error.throwWithStackTrace`)
  and used it in `payroll_runs_controller`, `payroll_run_detail_controller`, `payroll_deductions_controller` and
  `payroll_lookup_providers`. Same pattern as `reports/presentation/providers/unwrap_result.dart`, kept local because
  features may not import another feature's presentation.
- `use_build_context_synchronously` (2) in `payroll_page.dart` `_open`: the dialog future is now chosen after the
  `context.mounted` check and awaited afterwards, instead of `await` inside a switch expression.
- `avoid_types_on_closure_parameters` (2): removed `Failure` annotations in the two action controllers.
- `specify_nonobvious_property_types` (1) in `payroll_week_test.dart`; `inference_failure_on_collection_literal` (1) in
  `fixtures/payroll_payloads.dart`.
- Tests, 6 repository failures: no mocktail fallback for `IdempotencyKey`; `registerPayrollFallbacks` now registers
  `testKey`.
- Tests, 10 page/View failures: rows and filter chips are built lazily below the header, so finders found nothing or
  tapped off screen. Added `test/features/payroll/helpers/payroll_scroll.dart` (`revealPayroll`: drag until built,
  `ensureVisible`, bounded pump because a refreshing list shows an indeterminate progress bar) and used it before
  those finds and taps. No production behaviour changed for these.

| Check | Result |
|---|---|
| Codegen | Pass. `C:\flutter\bin\dart.bat run build_runner build --force-jit` → `Built with build_runner/jit in 26s; wrote 2 outputs.` |
| Format | Pass. First run `Formatted 105 files (12 changed)`; after the fixes `dart.bat format lib/features/payroll test/features/payroll` → `Formatted 107 files (0 changed) in 0.29 seconds.` |
| `flutter analyze lib/features/payroll test/features/payroll` | Pass after fixes (first run: 12 issues, listed below) → `No issues found! (ran in 2.3s)` |
| Architecture boundaries (Grep over `lib/features/payroll`) | Pass. No `package:flutter/`, `riverpod` or `package:dio` in `domain/`; no `/data/` import in `pages/` or `widgets/`; no `dart:io`, `print(`/`debugPrint(`, `Dio(`, `SharedPreferences.getInstance(`, `FlutterSecureStorage(`, `Connectivity(` or `TODO` |
| `flutter test test/features/payroll` | Pass after fixes (first run: `+240 -16: Some tests failed.`) → `00:16 +256: All tests passed!` |
| `flutter build web` / `flutter build windows` | Not run: no platform folder, plugin or `pubspec.yaml` change in payroll, and other features are being built in the same app concurrently, so a whole-app build would not isolate payroll |
| iOS and macOS | Not verified: cannot build on Windows |
| Live API check | Not run: no session (F5 not built), so the data layer cannot authenticate against a local API |

Re-verify 2026-11-14 (separate verify step after the build agent's completion run). No fixes were needed; no
file under `lib/features/payroll` or `test/features/payroll` changed during this step.

| Check | Result (2026-11-14) |
|---|---|
| Codegen | Pass. `C:\flutter\bin\dart.bat run build_runner build --force-jit` → `Built with build_runner/jit in 9s; wrote 0 outputs.` |
| Format | Pass. `dart.bat format lib/features/payroll test/features/payroll` → `Formatted 107 files (0 changed) in 0.36 seconds.` |
| `flutter analyze lib/features/payroll test/features/payroll` | Pass. `No issues found! (ran in 6.3s)` |
| Architecture boundaries (Grep over `lib/features/payroll`) | Pass. No matches for `package:flutter/`, `riverpod`, `package:dio` in `domain/`; no `/data/` import in `pages/` or `widgets/`; no `dart:io`, `print(`/`debugPrint(`, `Dio(`, `SharedPreferences.getInstance(`, `FlutterSecureStorage(`, `Connectivity(`; no other feature imported; no relative imports; no hand-written `// ignore` |
| `flutter test test/features/payroll` | Pass. `00:18 +256: All tests passed!` |
| `flutter build web` / `flutter build windows`, iOS/macOS | Not run / not verifiable on Windows (unchanged from 2026-11-12) |


Verify 2026-11-16 (review-findings run). Fixes during this step: two `one_member_abstracts` infos on a first draft
that put the PDF call in its own one-method data source and repository (the method was moved into
`PayrollRemoteDataSource` / `PayrollRunRepository`); two test compile errors (`NetworkException` needs a message) and
one `cascade_invocations` info in the new tests.

| Check | Result (2026-11-16) |
|---|---|
| Codegen | Pass. `C:\flutter\bin\dart.bat run build_runner build --force-jit --build-filter="lib/features/payroll/**"` → first run `Built with build_runner/jit in 23s; wrote 36 outputs.`; final run `Built with build_runner/jit in 3s; wrote 0 outputs.` |
| Format | Pass. `dart.bat format lib/features/payroll test/features/payroll` → `Formatted 120 files (0 changed) in 0.28 seconds.` |
| `flutter analyze lib/features/payroll test/features/payroll` | Pass after fixes (earlier runs: 2 issues, then 3 issues, listed above) → `No issues found! (ran in 2.1s)` |
| Architecture boundaries (Grep over `lib/features/payroll`) | Pass. No `package:flutter/`, `riverpod`, `package:dio` in `domain/`; no `/data/` import in `pages/` or `widgets/`; no `dart:io`, `print(`, `debugPrint(`, `Dio(`, `TODO`; no import of `features/reports` or `features/projects`; no relative imports |
| `flutter test test/features/payroll` | Pass after fixes (first run: `+268 -2: Some tests failed.`, the two compile errors above) → `00:29 +276: All tests passed!` |
| `flutter build web` / `flutter build windows`, iOS/macOS | Not run (other features are being edited in the same app concurrently) / not verifiable on Windows |
| Live API check of `POST /exports` | Not run: no session (F5 not built) |

### Follow-ups
- Optional foundation: byte responses in `ApiClient` plus a six-platform save/open, if a direct download (instead of
  a copyable signed link) is wanted. No longer blocks the wage slip.
- If `ExportJob` moves to `core/`, replace the local `PayrollRunPdf` with it (reports and payroll both read
  `ExportJobDto`).
- Replace `PayrollEmployeeOption` / `PayrollCashAccount` with the people and cashbook features' domain types once
  they exist.
- Searchable employee picker for crews over 200 active employees.

### Approval update (2026-11-21)
Approved by user on 2026-11-19 (direct answer): "Money/ledger approval CONFIRMED for: payroll (generate, approve,
mark paid, cancel)". Q1 is closed. The rules were re-checked against `PayrollService.cs` on 2026-11-21 and need no
change; see [04-pdf-download.md](04-pdf-download.md), which also adds `DownloadPayrollRunPdf`
(`GET /payroll/runs/{runId}/pdf`).
