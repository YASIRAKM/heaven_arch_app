# Fleet: Logic

**Status:** Verified (2026-11-12, verify step; re-verified 2026-11-14)
**Started:** 2026-11-11

## 1. Plan

### Goal
The app can read the vehicle register, one vehicle, its entries and totals for a period, and fleet period totals, and
can add and edit vehicles and record, correct and void income and cost entries, with the API's validation mirrored for
fast feedback and every ledger effect left to the server.

### Sources
- `../HeavenArchitecture/docs/api/endpoints.md` §2 (roles), §3 (envelope, error codes, idempotency), §4 (vehicle row of
  the ledger effects table, vehicle margin), §6.6 "Vehicles", §6.7 `GET /reports/vehicles`.
- `../HeavenArchitecture/docs/api/openapi.json` and `docs/api/api-examples.json`: `GET /api/v1/vehicles`,
  `GET /api/v1/vehicles/{vehicleId}/transactions?from=2026-10-01&to=2026-10-31`, the vehicle POST/PUT and transaction
  POST/PUT/DELETE examples, `GET /api/v1/reports/vehicles`.
- `src/HeavenArchitecture.Application/Features/Vehicles/VehicleContracts.cs`: `VehicleDto`, `VehicleRequest`,
  `VehicleListQuery`, `VehicleTransactionDto`, `VehicleTransactionRequest`, `CategoryAmountDto`,
  `VehicleTransactionsDto`, `VehicleRequestValidator`, `VehicleTransactionRequestValidator`, `VehicleMapper.Apply`
  (trims, upper-cases the registration).
- `src/HeavenArchitecture.Application/Features/Vehicles/VehicleService.cs`: list filter and order (status, search on
  name/registration/model, by name), `TransactionsAsync` (`DateRange.Resolve` default, active-only totals,
  `VehicleMargin.Calculate`), `AddTransactionAsync`/`UpdateTransactionAsync` (`EnsureProjectOpenAsync`, attachment
  check, `ResolveAccountAsync`, income → cash inflow, expense → cash outflow plus project `VehicleCost` debit),
  `UpdateTransactionAsync` throws `InvalidStateException` for a voided entry, `VoidTransactionAsync` (idempotent by
  state), `ValidateAsync` (`ConflictException.Duplicate` on a registration clash, `NotFoundException` for an unknown
  operator employee).
- `src/HeavenArchitecture.Api/Controllers/OperationsControllers.cs`: `VehiclesController`
  (`[Authorize(Policy = Policies.ManageOperations)]`, `[Idempotent]` on `AddTransaction` only).
- `src/HeavenArchitecture.Application/Features/Reports/ReportContracts.cs` (`ReportMeta`, `VehicleReportRow`,
  `VehicleReportDto`) and `ReportService.VehiclesAsync` (Owner/Admin, active transactions only).
- `src/HeavenArchitecture.Domain/Enums/Enums.cs`: `VehicleOwnership`, `VehicleStatus`, `VehicleTransactionDirection`,
  `VehicleTransactionCategory`, `PaymentMode`, `RecordStatus`.
- `GET /projects` (`ProjectDto.name`, `clientName`) and `GET /cash-accounts` (`CashAccountDto.name`, `type`,
  `isActive`) for form choices.
- Foundation: F1/F2 (`guard`, failures), F3 (`unwrapPaged`, `Paged<T>`, `buildQueryParameters`), F6 (`ApiRequestOptions`,
  `IdempotencyKey`), F8 (`DecimalConverter`, `DateOnly`, `UtcDateTimeConverter`).

### Scope
- In scope: every `/vehicles` endpoint, `GET /reports/vehicles`, and the project and cash-account lookups the entry form
  needs.
- Out of scope: vehicle report export (Reports feature), file upload for `attachmentId` (Files API, no plan yet),
  employee lookup for `operatorEmployeeId` (people feature).

### Design

| Method and path | Access | Request | Response | Idempotent | Error codes | Use case |
|---|---|---|---|---|---|---|
| GET `/vehicles` | Owner, Admin | `?search&status&page&pageSize` | `Paged<VehicleDto>` | n/a | FORBIDDEN, VALIDATION_ERROR | `GetVehicles` |
| POST `/vehicles` | Owner, Admin | `VehicleRequest` | `VehicleDto` | No | VALIDATION_ERROR, DUPLICATE_RECORD, NOT_FOUND (operator) | `CreateVehicle` |
| GET `/vehicles/{id}` | Owner, Admin | | `VehicleDto` | n/a | NOT_FOUND | `GetVehicle` |
| PUT `/vehicles/{id}` | Owner, Admin | `VehicleRequest` | `VehicleDto` | No | VALIDATION_ERROR, DUPLICATE_RECORD, NOT_FOUND | `UpdateVehicle` |
| GET `/vehicles/{id}/transactions` | Owner, Admin | `?from&to` | `VehicleTransactionsDto` | n/a | NOT_FOUND, VALIDATION_ERROR (range over 3 years) | `GetVehicleLedger` |
| POST `/vehicles/{id}/transactions` | Owner, Admin | `VehicleTransactionRequest` | `VehicleTransactionDto` | **Yes** | VALIDATION_ERROR, NOT_FOUND, PROJECT_CLOSED, IDEMPOTENCY_CONFLICT | `RecordVehicleTransaction` |
| PUT `/vehicles/{id}/transactions/{txId}` | Owner, Admin | `VehicleTransactionRequest` | `VehicleTransactionDto` | No | VALIDATION_ERROR, NOT_FOUND, INVALID_STATE (voided), PROJECT_CLOSED | `CorrectVehicleTransaction` |
| DELETE `/vehicles/{id}/transactions/{txId}` | Owner, Admin | `?reason` | none | By state | NOT_FOUND | `VoidVehicleTransaction` |
| GET `/reports/vehicles` | Owner, Admin | `?from&to` | `VehicleReportDto` | n/a | FORBIDDEN | `GetFleetReport` |
| GET `/projects` | any member | first page of 200 | `Paged<ProjectDto>` | n/a | | `GetFleetProjectOptions` |
| GET `/cash-accounts` | Owner, Admin | | `CashAccountDto[]` | n/a | FORBIDDEN | `GetFleetCashAccountOptions` |

Domain (`lib/features/fleet/domain/`): `Vehicle`, `VehicleTransaction`, `VehicleLedger` + `CategoryAmount`,
`FleetReport` + `FleetReportRow` (per-category map dropped, only totals kept), `FleetLookupOption` (local, because the
projects and cashbook domains did not exist when this was written); enums with an `unknown` member each; params
`VehicleListQuery` (search through `PageRequest.search`), `FleetPeriod`, `VehicleDraft`, `VehicleTransactionDraft`,
`RecordVehicleTransactionParams` (with `IdempotencyKey`), `CorrectVehicleTransactionParams`,
`VoidVehicleTransactionParams`, `UpdateVehicleParams`, `VehicleLedgerQuery`. Repositories split by ISP:
`FleetReader`, `FleetWriter`, `FleetRepository`, plus `FleetLookupRepository`.

Rule classification (`dotnet-to-flutter.md`):

| Rule | Where | Treatment |
|---|---|---|
| Name required, ≤ 200; registration required, ≤ 50; type ≤ 100; model ≤ 200; operator ≤ 200; notes ≤ 2000 | `VehicleRequestValidator` | Mirrored (`FleetRules.checkVehicle`) |
| Amount > 0; description ≤ 1000; income uses Income category; expense may not use Income | `VehicleTransactionRequestValidator` | Mirrored with the server's messages (`FleetRules.checkTransaction`) |
| Registration unique, upper-cased | `VehicleService.ValidateAsync`, `VehicleMapper.Apply` | Server only |
| Project open, attachment exists, account resolved/default | `ApplyAndPostAsync` | Server only |
| Cash inflow/outflow, project VehicleCost debit, reversal on correct and void | `ApplyAndPostAsync`, `ReverseSourceAsync` | Server only, never previewed |
| Totals, expense by category, margin | `TransactionsAsync`, `VehicleMargin.Calculate` | Server values shown, nothing summed in Flutter |
| Voided entry cannot be corrected | `UpdateTransactionAsync` | Server; UI also hides actions on voided entries |

Status transitions:

| From | Action | To | Role |
|---|---|---|---|
| Entry Active | Correct (PUT) | Active (reversed and re-posted) | Owner, Admin |
| Entry Active | Void (DELETE) | Voided | Owner, Admin |
| Entry Voided | any write | INVALID_STATE (correct) / no-op (void) | n/a |
| Vehicle any status | Edit (PUT) with `status` | Active, Inactive or Sold | Owner, Admin |

Wire: hand-written readers (`FleetWire`) rather than `json_serializable`, so every field is checked and a malformed
body becomes `ServerException`. Enums PascalCase both ways. Money through `DecimalConverter`; dates `yyyy-MM-dd`.
Request bodies keep nulls and trim blanks to null.

### Files
- Domain: `entities/{fleet_enums,fleet_lookup_option,fleet_params,fleet_report,vehicle,vehicle_ledger,vehicle_transaction}.dart`,
  `fleet_rules.dart`, `repositories/{fleet_repository,fleet_lookup_repository}.dart`, 11 use cases.
- Data: `models/{fleet_wire,vehicle_model,vehicle_transaction_model,vehicle_ledger_model,fleet_report_model,fleet_request_models,fleet_lookup_option_model}.dart`,
  `datasources/{fleet_remote_data_source,fleet_lookup_remote_data_source}.dart`,
  `repositories/{fleet_repository_impl,fleet_lookup_repository_impl}.dart`.
- Providers: `presentation/providers/fleet_providers.dart`.

### Tests
Use cases (delegation, rule short-circuit, idempotency key pass-through), models (real payloads, `12000` and `2600.0`,
unknown enums, missing fields, request shapes), data source (paths, query, key header, void reason, malformed body,
lookups), repository impl (success and each error code: NOT_FOUND, FORBIDDEN, DUPLICATE_RECORD, VALIDATION_ERROR,
PROJECT_CLOSED, IDEMPOTENCY_CONFLICT, RATE_LIMITED, network), rules.

### Dependencies
None new. Foundation F1 to F4, F6, F8 are Verified.

### Risks and open questions
- `GET /reports/vehicles` is a Reports endpoint used here for the register's period metrics; the Reports feature may
  later own a shared report domain.
- No live API run in this step.

## 2. Review

**Reviewed by:** Claude on 2026-11-12, re-opening `VehicleContracts.cs`, `VehicleService.cs`, `OperationsControllers.cs`,
`ReportContracts.cs`, `ReportService.VehiclesAsync`, `Enums.cs` and the `api-examples.json` vehicle entries. No
subagent tool was available, so the independent read the skill asks for on a money stage was not possible; recorded as
a finding.

### Checklist
Common:
- [x] Every source was re-read, not assumed
- [x] Nothing in scope is missing from the sources, and nothing is invented
- [x] Unspecified rules are questions, not guesses
- [x] Fits `architecture.md`, `solid.md` and `riverpod.md`
- [x] Works on compact, medium and expanded, and on web (no platform code in these layers)
- [x] Test plan covers every required kind in `testing.md`

Logic:
- [x] Types match `openapi.json` and a real payload in `api-examples.json`
- [x] Money, quantity and rate use `Decimal`
- [x] No server-owned rule is reimplemented (only validator field rules are mirrored)
- [x] Each error code the endpoints can return is handled (mapped by `guard`, tested per code)
- [x] Idempotent writes identified from `endpoints.md` (POST transactions only)
- [x] Any ported calculator has C#-generated parity values (none ported: margin is shown from the server)

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| `VehicleTransactionsDto` totals exclude voided entries but the list includes them | Medium | Totals are shown from the server only; voided entries are marked, never summed |
| `VehicleReportRow.Expenses` is a `Dictionary<string, decimal>` keyed by enum name | Low | Not needed by the screens; only `totalExpenses` is read, so no untyped map enters the domain |
| `PUT` transaction replaces every field, including `attachmentId` | High | The correction draft must carry the saved `attachmentId`; found on 2026-11-12 in the entry form, which dropped it, and fixed there (see [03-wiring.md](03-wiring.md#deviations-from-plan)) |
| The cash-account list includes inactive accounts, which cannot post | Low | Lookup drops `isActive == false` |
| Lookups load only the first 200 projects | Low | A saved id outside the page is kept as a "Current project" option; noted as a follow-up |
| No independent subagent review | Low | Not available in this session |

### Approval
**Pre-approved:** pre-approved by user on 2026-11-11 (incl. money/auth).

## 3. Execution

### Changes
All files listed under Files. This run (2026-11-12) reviewed the earlier run's code against the sources and added
`test/features/fleet/data/repositories/fleet_repository_impl_test.dart`. Existing tests:
`test/features/fleet/{domain/usecases/fleet_usecases_test.dart,domain/fleet_rules_test.dart,data/models/fleet_models_test.dart,data/datasources/fleet_remote_data_source_test.dart}`.

### Deviations from plan
1. Models are hand-written `final class` readers instead of `@freezed` + `json_serializable`, to check every field and
   fall back to `unknown` for enums. Same contract.
- Verify step fixes (2026-11-12, inside approved scope): compile errors in `presentation/widgets/vehicle_transaction_form.dart` (`values.get<String?>(...)`, because inference from the nullable parameter picked `V = String`) and `data/models/fleet_wire.dart` (`(json[key] as Object?) ?? ''`); lints in `presentation/pages/fleet_dialogs.dart` (if-null bool checks, quote escapes) and `domain/fleet_rules.dart` (adjacent strings moved into constants, same message text). Test finders in `test/features/fleet/presentation/pages/fleet_pages_test.dart` changed: "Vehicle register" appears twice by design (section title and metric note), the Voided badge is `Text.rich` so it is matched as a `StatusBadge`, and the 400-wide register test uses a 2400 px tall view so the second row of the lazy list is built.

### Verification
| Check | Result |
|---|---|
| Codegen | Pass: `dart.bat run build_runner build --force-jit`, "Built with build_runner/jit in 24s; wrote 16 outputs." |
| Format | Pass: `dart.bat format lib/features/{fleet,equipment} test/features/{fleet,equipment}`, final run "Formatted 125 files (0 changed)" |
| `flutter analyze` | Pass for this feature: `flutter analyze lib/features/fleet test/features/fleet lib/features/equipment test/features/equipment` printed "No issues found!" (first run had 23 issues, fixed; see Deviations). Whole-app analyze not run: other features are being built concurrently |
| Architecture boundaries | Pass: Grep for flutter/riverpod/dio in `domain/`, `/data/` in pages and widgets, `dart:io`, `print(`, concrete plugin constructors and `TODO` in this feature returned no matches |
| `flutter test` | Pass: `flutter test test/features/fleet` printed "+99: All tests passed!" |
| `flutter build web` | Not run: no platform folder or `pubspec.yaml` change |
| `flutter build windows` | Not run: no platform folder or `pubspec.yaml` change |
| Live API check | Not run |
| iOS and macOS | Not verified: cannot build on Windows |

Verify run output (final run, 2026-11-12):
```
> flutter analyze lib/features/fleet test/features/fleet lib/features/equipment test/features/equipment
Analyzing 4 items...
No issues found! (ran in 4.8s)
> flutter test test/features/fleet --reporter compact
00:12 +99: All tests passed!
```

First analyze run reported 23 issues (9 errors, 14 infos) across fleet and equipment. The first fleet test run had 4 failures (register and vehicle-detail page tests, each at 400 and 1280 wide); after the finder fixes, one more failed (register at 400 wide, second row not built by the lazy list). Equipment tests passed on the first run. All are fixed; see Deviations.

Re-verify run (2026-11-14, verify step; no `lib/` or `test/` file in fleet or equipment changed since 2026-11-12, so nothing was edited):
```
> C:\flutter\bin\dart.bat run build_runner build --force-jit
Built with build_runner/jit in 7s; wrote 0 outputs.
> C:\flutter\bin\dart.bat format lib/features/fleet test/features/fleet lib/features/equipment test/features/equipment
Formatted 125 files (0 changed) in 0.49 seconds.
> flutter analyze lib/features/fleet test/features/fleet lib/features/equipment test/features/equipment
Analyzing 4 items...
No issues found! (ran in 17.3s)
> flutter test test/features/fleet
00:12 +99: All tests passed!
> flutter test test/features/equipment
00:11 +90: All tests passed!
```
The architecture-boundary greps (flutter/riverpod/dio imports in `domain/`, `/data/` imports in pages and widgets, `dart:io`, `print(` and concrete plugin constructors) returned no matches in either feature.


### Follow-ups
- Replace `FleetLookupOption` with the projects and cashbook domains once they are Verified.
- Attachment upload for entries (Files API).
