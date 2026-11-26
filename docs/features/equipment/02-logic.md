# Equipment: Logic

**Status:** Verified (2026-11-12, verify step; re-verified 2026-11-14)
**Started:** 2026-11-11

## 1. Plan

### Goal
The app can list, read, create, correct and void equipment items, overheads and site expenses, with the API's
validation mirrored for fast feedback and every ledger effect left to the server.

### Sources
- `../HeavenArchitecture/docs/api/endpoints.md` §2, §3, §4 ("Asset / overhead / site expense" row: project debit when
  allocated, vendor credit when on credit, cash outflow when paid), §6.6 "Assets And Expenses".
- `docs/api/openapi.json`; `docs/api/api-examples.json`: `POST /api/v1/assets-and-expenses` (request and response),
  `GET /api/v1/assets-and-expenses?from=2026-10-01&to=2026-10-31`, `GET/PUT/DELETE /api/v1/assets-and-expenses/{expenseId}`.
- `src/HeavenArchitecture.Application/Features/AssetsAndExpenses/AssetExpenseContracts.cs`: `AssetExpenseDto`,
  `AssetExpenseRequest` (`PaidFromCashAccount = true` default), `VoidAssetExpenseRequest`, `AssetExpenseListQuery`,
  `AssetExpenseRequestValidator`.
- `AssetExpenseService.cs`: list filters and order (entry date desc), search on name and vendor name,
  `AllowedProjectIdsAsync` (scoped roles see project-linked records only), `EnsureCanAccessAsync` on get/create/update/
  void, `UpdateAsync` throws `InvalidStateException` for a voided record, `VoidAsync` idempotent by state,
  `ApplyAndPostAsync` (project open, vehicle/attachment/vendor exist, vendor name taken from the vendor, cash outflow or
  vendor credit, project `SiteExpense` debit when a project is set, `CashAccountId` null when on credit).
- `Api/Controllers/OperationsControllers.cs`: `AssetsAndExpensesController` (`[Authorize]` reads,
  `ManageOperations` + `[Idempotent]` on create, `ManageOperations` on update and delete).
- `Domain/Enums/Enums.cs`: `AssetExpenseKind`, `RecordStatus`, `PaymentMode`, `CaptureMode`.
- Lookups: `GET /projects` (any member), `GET /vehicles` (Owner/Admin), `GET /vendors` (any member, `VendorDto.category`),
  `GET /cash-accounts` (Owner/Admin).

### Scope
- In scope: all five `/assets-and-expenses` endpoints and the four lookups.
- Out of scope: capture confirmation (captures feature creates records with another `CaptureMode`), uploads.

### Design

| Method and path | Access | Request | Response | Idempotent | Error codes | Use case |
|---|---|---|---|---|---|---|
| GET `/assets-and-expenses` | any member | `?kind&category&from&to&projectId&status&search&page&pageSize` | `Paged<AssetExpenseDto>` | n/a | VALIDATION_ERROR | `GetAssetExpenses` |
| GET `/assets-and-expenses/{id}` | any member | | `AssetExpenseDto` | n/a | NOT_FOUND (also unassigned project) | `GetAssetExpense` |
| POST `/assets-and-expenses` | Owner, Admin | `AssetExpenseRequest` | `AssetExpenseDto` | **Yes** | VALIDATION_ERROR, NOT_FOUND, PROJECT_CLOSED, FORBIDDEN, IDEMPOTENCY_CONFLICT | `CreateAssetExpense` |
| PUT `/assets-and-expenses/{id}` | Owner, Admin | `AssetExpenseRequest` | `AssetExpenseDto` | No | VALIDATION_ERROR, NOT_FOUND, INVALID_STATE, PROJECT_CLOSED, FORBIDDEN | `CorrectAssetExpense` |
| DELETE `/assets-and-expenses/{id}` | Owner, Admin | `?reason` | none | By state | NOT_FOUND, FORBIDDEN | `VoidAssetExpense` |
| GET `/projects`, `/vehicles`, `/vendors` (first 200), `/cash-accounts` | as listed | | | | FORBIDDEN | `GetEquipment{Project,Vehicle,Vendor,CashAccount}Options` |

Domain: `AssetExpense` (with `isVoided`, `paidFromCashAccount` derived from `cashAccountId != null`, since the DTO has
no such field and the service clears the account exactly when on credit), enums `AssetExpenseKind`, `ExpenseStatus`,
`ExpensePaymentMode`, `ExpenseSourceMode` (each with `unknown`; named locally to avoid clashing with other features'
`RecordStatus`/`PaymentMode`), `EquipmentLookupOption`, params `AssetExpenseListQuery`, `AssetExpenseDraft`,
`CreateAssetExpenseParams` (key), `CorrectAssetExpenseParams`, `VoidAssetExpenseParams`. Repositories `EquipmentReader`,
`EquipmentWriter`, `EquipmentRepository`, `EquipmentLookupRepository`.

Rule classification:

| Rule | Where | Treatment |
|---|---|---|
| Name required ≤ 200, category required ≤ 100, quantity > 0, amount > 0, vendor name ≤ 200, condition ≤ 100, notes ≤ 2000 | validator | Mirrored (`EquipmentRules.checkDraft`) |
| SiteExpense needs a project; not paid from an account needs a vendor | validator (with messages) | Mirrored with the server's messages |
| Project open, project access, vehicle/vendor/attachment exist | service | Server only |
| Posting, reversal on correct and void, vendor name from the vendor record | service | Server only |
| Quantity scale 3, money scale 2 | `endpoints.md` §3 | `Decimal`; form limits input scale |

Status transitions: Active → (PUT) Active, reversed and re-posted; Active → (DELETE) Voided; Voided → PUT gives
INVALID_STATE, DELETE is a no-op. Owner/Admin only.

Request body: every field present, blanks trimmed to null, `cashAccountId` sent null when `paidFromCashAccount` is
false (the server ignores it then; sending null keeps the body honest).

### Files
- Domain: `entities/{asset_expense,equipment_enums,equipment_lookup_option,equipment_params}.dart`,
  `equipment_rules.dart`, `repositories/{equipment_repository,equipment_lookup_repository}.dart`, 9 use cases.
- Data: `models/{equipment_wire,asset_expense_model,asset_expense_request_model,equipment_lookup_option_model}.dart`,
  `datasources/{equipment_remote_data_source,equipment_lookup_remote_data_source}.dart`,
  `repositories/{equipment_repository_impl,equipment_lookup_repository_impl}.dart`.
- Providers: `presentation/providers/equipment_providers.dart`.

### Tests
Rules (each validator rule), models (both real payloads, `1` and `1.0`, `12000` and `1450.0`, null mode, voided record,
unknown enums, missing field, request example, credit body), data source (all filters, key header, PUT, void reason,
malformed body, lookups), repository (success; NOT_FOUND, FORBIDDEN, INVALID_STATE, PROJECT_CLOSED, VALIDATION_ERROR,
IDEMPOTENCY_CONFLICT, network), use cases (delegation, rule short-circuit, key pass-through, lookups).

### Dependencies
None new.

### Risks and open questions
- No live API run in this step.

## 2. Review

**Reviewed by:** Claude on 2026-11-12, re-opening `AssetExpenseContracts.cs`, `AssetExpenseService.cs`,
`OperationsControllers.cs`, `Enums.cs`, the `api-examples.json` entries and the lookup DTOs (`ProjectDto`, `VendorDto`,
`CashAccountDto`). No subagent available for an independent read.

### Checklist
Common:
- [x] Every source was re-read, not assumed
- [x] Nothing in scope is missing from the sources, and nothing is invented
- [x] Unspecified rules are questions, not guesses
- [x] Fits `architecture.md`, `solid.md` and `riverpod.md`
- [x] Works on compact, medium and expanded, and on web
- [x] Test plan covers every required kind in `testing.md`

Logic:
- [x] Types match `openapi.json` and a real payload in `api-examples.json`
- [x] Money, quantity and rate use `Decimal`
- [x] No server-owned rule is reimplemented
- [x] Each error code the endpoints can return is handled
- [x] Idempotent writes identified from `endpoints.md` (POST only)
- [x] Any ported calculator has C#-generated parity values (none)

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| DTO lacks `paidFromCashAccount`; a correction must resend it | Medium | Derived from `cashAccountId != null`, which the service guarantees |
| PUT replaces every field, including hidden ones (`attachmentId`, `condition` on non-assets, project on assets) | High | `AssetExpenseForm.toDraft` keeps the saved values for fields the form hides; tested |
| `/vehicles` and `/cash-accounts` are manager-only lookups | Medium | Loaded only when a manager opens a form |
| Supervisors list only project-linked records (server filter) | Low | No client filter; counts come from the same scoped list |
| No independent subagent review | Low | Not available |
| Review 2026-11-16: month-to-date overheads have a server source (`GET /reports/dashboard` `overheadExpenses`, Owner/Admin, default range month to date per `DateRange.Resolve`) | Medium | Added `OverheadPeriodTotal`, `EquipmentReader.getMonthToDateOverheads`, `GetMonthToDateOverheads`, `OverheadPeriodTotalModel` and the data source call; the figure is read as `Decimal` and never summed client-side. Details in [03-wiring.md](03-wiring.md#findings) |

### Approval
**Pre-approved:** pre-approved by user on 2026-11-11 (incl. money/auth).

## 3. Execution

### Changes
Files listed above (earlier run). This run added the whole test suite:
`test/features/equipment/fixtures/equipment_fixtures.dart`, `helpers/equipment_mocks.dart`,
`domain/equipment_rules_test.dart`, `domain/usecases/equipment_usecases_test.dart`,
`data/models/equipment_models_test.dart`, `data/datasources/equipment_remote_data_source_test.dart`,
`data/repositories/equipment_repository_impl_test.dart`.

### Deviations from plan
1. Hand-written model readers instead of `json_serializable` (same reason as fleet: field checks and `unknown` enums).
- Verify step fixes (2026-11-12, inside approved scope): compile errors in `presentation/widgets/asset_expense_form.dart` (`values.get<String?>(...)` and `values.get<ExpensePaymentMode?>(mode)`, because inference from the nullable parameter picked the non-null type) and `data/models/equipment_wire.dart` (`(json[key] as Object?) ?? ''`); lints in `presentation/pages/equipment_dialogs.dart` (if-null bool checks, quote escape) and `test/features/equipment/fixtures/equipment_fixtures.dart` (type annotation). No test expectation changed.

### Verification
| Check | Result |
|---|---|
| Codegen | Pass: `dart.bat run build_runner build --force-jit`, "Built with build_runner/jit in 24s; wrote 16 outputs." |
| Format | Pass: `dart.bat format lib/features/{fleet,equipment} test/features/{fleet,equipment}`, final run "Formatted 125 files (0 changed)" |
| `flutter analyze` | Pass for this feature: `flutter analyze lib/features/fleet test/features/fleet lib/features/equipment test/features/equipment` printed "No issues found!" (first run had 23 issues, fixed; see Deviations). Whole-app analyze not run: other features are being built concurrently |
| Architecture boundaries | Pass: Grep for flutter/riverpod/dio in `domain/`, `/data/` in pages and widgets, `dart:io`, `print(`, concrete plugin constructors and `TODO` in this feature returned no matches |
| `flutter test` | Pass: `flutter test test/features/equipment` printed "+90: All tests passed!" |
| `flutter build web` | Not run: no platform folder or `pubspec.yaml` change |
| `flutter build windows` | Not run: no platform folder or `pubspec.yaml` change |
| Live API check | Not run |
| iOS and macOS | Not verified: cannot build on Windows |

Verify run output (final run, 2026-11-12):
```
> flutter analyze lib/features/fleet test/features/fleet lib/features/equipment test/features/equipment
Analyzing 4 items...
No issues found! (ran in 4.8s)
> flutter test test/features/equipment --reporter compact
00:24 +90: All tests passed!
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
- Replace `EquipmentLookupOption` with the projects, vendors, fleet and cashbook domains once Verified.
- Date, category and project filters exist in the data layer but are not exposed in the UI.
