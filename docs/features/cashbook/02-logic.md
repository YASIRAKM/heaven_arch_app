# Cashbook: Logic

**Status:** Verified (2026-11-16; analyze and tests scoped to this feature)
**Started:** 2026-11-11

## 1. Plan

### Goal
Typed domain and data layers for the WorkLedger cashbook and its cash accounts: read the period cashbook (opening,
inflows, outflows, closing, per-account summaries, chronological entries), manage cash accounts, record manual
entries and transfers with idempotency keys, and mark entries reconciled.

### Sources
- `../HeavenArchitecture/docs/api/endpoints.md` §2 (roles), §3 (envelope, errors, idempotency), §4 (three ledgers:
  cashbook closing = opening + inflows − outflows), §6.4 Cash Accounts and Cashbook.
- `../HeavenArchitecture/docs/api/openapi.json` and `docs/api/api-examples.json` entries `GET /api/v1/cash-accounts`,
  `POST /api/v1/cash-accounts`, `PUT /api/v1/cash-accounts/{accountId}`, `GET /api/v1/cashbook`,
  `POST /api/v1/cashbook/entries`, `POST /api/v1/cashbook/transfers`, `POST /api/v1/cashbook/reconcile`.
- `src/HeavenArchitecture.Application/Features/Cashbook/CashbookContracts.cs`: `CashAccountDto`,
  `CashAccountRequest`, `CashbookAccountSummaryDto`, `CashbookEntryDto`, `CashbookDto`, `ManualCashEntryRequest`,
  `CashTransferRequest`, `ReconcileRequest`, `CashbookQuery`, and the validators `CashAccountRequestValidator`,
  `ManualCashEntryRequestValidator`, `CashTransferRequestValidator`, `ReconcileRequestValidator`.
- `src/HeavenArchitecture.Application/Features/Cashbook/CashbookService.cs`: duplicate account name →
  `ConflictException.Duplicate`; `IsDefault` clears other defaults; manual entry checks the project is open
  (`EnsureProjectOpenAsync` → `PROJECT_CLOSED`); transfer posts one outflow and one inflow sharing a source id;
  reconcile sets `ReconciliationState` and returns the count; `CashRule` text.
- `src/HeavenArchitecture.Api/Controllers/CashbookController.cs`: `CashAccountsController` and `CashbookController`,
  both `[Authorize(Policy = Policies.ManageOperations)]`; `[Idempotent]` on entries and transfers only; reconcile
  returns `{ updated }`.
- `src/HeavenArchitecture.Application/Common/BusinessContext.cs` `ResolveAccountAsync` (inactive or missing account →
  `NOT_FOUND`), `LedgerPostingService.PostCash` (amount must be positive), `LedgerSources` (source type strings),
  `Common/DateRange.cs` (`from` defaults to the first of `to`'s month, `to` defaults to today, `from > to` and spans
  over 366 × 3 days are `VALIDATION_ERROR`).
- `src/HeavenArchitecture.Domain/Enums/Enums.cs`: `CashAccountType { Cash, Bank, Upi }`,
  `CashDirection { Inflow, Outflow }`, `ReconciliationState { Unreconciled, Reconciled }`.

### Scope
- In scope: every `/cash-accounts` and `/cashbook` endpoint (7).
- Out of scope: `/reports/cashbook` (Reports feature), `/exports` (Reports), postings made by other modules (vendor
  payments, payroll, advances, vehicles, expenses create cashbook entries server-side).

### Design

**Endpoints**

| Method and path | Access | Request | Response | Idempotent | Error codes | Use case |
|---|---|---|---|---|---|---|
| GET `cash-accounts` | Owner, Admin | none | `CashAccountDto[]` | no | 401, 403 | `GetCashAccounts` |
| POST `cash-accounts` | Owner, Admin | `CashAccountRequest` | `CashAccountDto` (201) | no | `VALIDATION_ERROR`, `DUPLICATE_RECORD`, 403 | `CreateCashAccount` |
| PUT `cash-accounts/{accountId}` | Owner, Admin | `CashAccountRequest` | `CashAccountDto` | no | `VALIDATION_ERROR`, `DUPLICATE_RECORD`, `NOT_FOUND`, 403 | `UpdateCashAccount` |
| GET `cashbook?from&to&accountId` | Owner, Admin | query | `CashbookDto` | no | `VALIDATION_ERROR` (range), `NOT_FOUND` (account), 403 | `GetCashbook` |
| POST `cashbook/entries` | Owner, Admin | `ManualCashEntryRequest` | `CashbookEntryDto` (201) | yes | `VALIDATION_ERROR`, `NOT_FOUND`, `PROJECT_CLOSED`, `BUSINESS_RULE_VIOLATION`, `IDEMPOTENCY_CONFLICT` | `AddManualCashEntry` |
| POST `cashbook/transfers` | Owner, Admin | `CashTransferRequest` | `CashbookEntryDto[2]` (201) | yes | `VALIDATION_ERROR`, `NOT_FOUND`, `IDEMPOTENCY_CONFLICT` | `TransferCash` |
| POST `cashbook/reconcile` | Owner, Admin | `ReconcileRequest` | `{ updated: int }` | no | `VALIDATION_ERROR` | `ReconcileCashEntries` |

**Entities** (pure Dart, `@freezed`): `CashAccount`, `CashbookAccountSummary`, `CashbookEntry`, `Cashbook`, enums
`CashAccountType`, `CashDirection`, `ReconciliationState` (each with `unknown`), `CashSourceTypes` (the
`LedgerSources` strings plus `ManualCashEntry` and `CashTransfer`; `sourceType` stays a `String` because the API sends
a string, not an enum). Inputs: `CashbookPeriod` (from, to, accountId), `CashAccountInput`, `UpdateCashAccountInput`,
`ManualCashEntryInput` (with `IdempotencyKey`), `CashTransferInput` (with `IdempotencyKey`),
`ReconcileCashEntriesInput`.

**Types.** Money is `Decimal` through `DecimalConverter`; dates are date-only through `DateOnlyConverter`; ids are
strings. Enums are read from PascalCase strings by explicit wire mappers in `data/models/cashbook_wire.dart`, with
`unknown` for new values; requests write PascalCase.

**Rules classified** (`dotnet-to-flutter.md`)

| Rule | Source | Classification |
|---|---|---|
| Closing = opening + inflows − outflows | `CashbookService.CashRule`, `CashbookMath` | Server only. Show the server figures and its `rule` text |
| Account name required, max 100 | `CashAccountRequestValidator` | Mirrored (use case + form) |
| Opening balance between −1,000,000,000 and 1,000,000,000 | same | Mirrored (use case) |
| Amount > 0 (entry, transfer) | `ManualCashEntryRequestValidator`, `CashTransferRequestValidator` | Mirrored (form `NumberRule.positive`, use case) |
| Description required, max 300 (entry); max 300 (transfer) | same | Mirrored (use case + form) |
| From and to accounts differ: "Choose two different accounts." | `CashTransferRequestValidator` | Mirrored (use case, field `toAccountId`) |
| Reconcile 1 to 500 entry ids | `ReconcileRequestValidator` | Mirrored (use case) |
| `from` ≤ `to`, span ≤ 366 × 3 days | `DateRange.Resolve` | Mirrored (use case) |
| Duplicate account name, default account handling, active-account check, project closed | `CashbookService`, `BusinessContext` | Server only |

Mirrored checks return `Failure.validation` with `fields` keyed by the API field name, so the form shows them on the
same field the server would.

**Idempotency.** `AddManualCashEntry` and `TransferCash` send the `IdempotencyKey` they are given as the
`Idempotency-Key` header (`ApiRequestOptions`). Keys are created per intent by the form kit's `IdempotencyKeyTracker`.
Account create/update and reconcile are not idempotent on the server, so they are never auto-retried.

**Status transitions**

| From | Action | To | Role |
|---|---|---|---|
| Unreconciled | Reconcile (`reconciled: true`) | Reconciled | Owner, Admin |
| Reconciled | Reconcile (`reconciled: false`) | Unreconciled | Owner, Admin |

### Files
- Domain: `lib/features/cashbook/domain/entities/*.dart` (13), `domain/cashbook_rules.dart`,
  `domain/repositories/cashbook_repository.dart`, `domain/usecases/*.dart` (7).
- Data: `data/models/*.dart` (8 models + `cashbook_wire.dart`), `data/datasources/cashbook_remote_data_source.dart`,
  `data/repositories/cashbook_repository_impl.dart`.
- Providers: `presentation/providers/cashbook_providers.dart`.

### Tests
- Use cases: each delegates and returns the repository's `Either`; validating ones return `ValidationFailure` without
  calling the repository.
- Models: real payloads from `api-examples.json` (`118`, `645610.0`, `-28431.0`, nulls, an unknown enum value), and
  requests serialise to camelCase, `yyyy-MM-dd`, numbers and PascalCase enums.
- Data source: paths, query parameters (`from`, `to`, `accountId`, nulls dropped), `Idempotency-Key` sent on entries
  and transfers and not on reconcile, envelope unwrapping, `{ updated }` parsing.
- Repository: success → `Right(entity)`; `ServerException` codes (`VALIDATION_ERROR`, `DUPLICATE_RECORD`,
  `NOT_FOUND`, `PROJECT_CLOSED`, `IDEMPOTENCY_CONFLICT`, `FORBIDDEN`) and `NetworkException` → matching `Left`.

### Dependencies
Foundation F1 to F4, F6, F8 (Verified). No new packages.

### Risks and open questions
- Q1: There is no reversal or void endpoint for manual entries or transfers. The UX spec asks for "reasoned audited
  reversal/adjustment". Not offered until the API adds one.
- Q2: Reconciliation in the UX spec keeps "counted/statement balance, variance and notes". The API stores only the
  reconciled flag. Not built.
- Q3: The cashbook GET is not paged; a three-year range can return many rows. The list renders lazily; paging needs
  an API change.
- Risk: F5 (auth) is not built, so live calls return 401 until Auth Wiring lands. Unit tests use mocks.

## 2. Review

**Reviewed by:** Claude on 2026-11-11, re-reading `CashbookContracts.cs`, `CashbookService.cs`,
`CashbookController.cs`, `BusinessContext.cs`, `LedgerPostingService.cs`, `DateRange.cs`, `Enums.cs`, `endpoints.md`
§6.4 and the seven `api-examples.json` entries. No subagent was used: this agent runs inside a workflow without a
subagent tool.

### Checklist
Common:
- [x] Every source was re-read, not assumed
- [x] Nothing in scope is missing from the sources, and nothing is invented
- [x] Unspecified rules are questions, not guesses (Q1 to Q3)
- [x] Fits `architecture.md`, `solid.md` and `riverpod.md`
- [x] Works on compact, medium and expanded, and on web (no `dart:io`)
- [x] Test plan covers every required kind in `testing.md`

Logic:
- [x] Types match `openapi.json` and a real payload in `api-examples.json`
- [x] Money, quantity and rate use `Decimal`
- [x] No server-owned rule is reimplemented (closing balance, duplicate name, default flag, project-closed check)
- [x] Each error code the endpoints can return is handled (mapped by the shared `guard()`)
- [x] Idempotent writes identified from `endpoints.md` (entries, transfers)
- [x] Any ported calculator has C#-generated parity values (none ported)

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| `GET /cashbook` is not paged, although the task asks for `Paged<T>` on lists | Medium | Domain returns `Cashbook` with all entries; presentation wraps the filtered rows in a one-page `Paged<T>` for the list kit. Q3 recorded |
| `sourceType` is a free string in the DTO | Low | Kept as `String` with known constants; unknown values render raw |
| Reconcile response is `{ updated }`, not a DTO | Low | Parsed to `int` in the data source |
| Transfers return two entries | Low | `TransferCash` returns `List<CashbookEntry>` |
| An inactive account returns 404, not a validation error | Low | Forms offer active accounts only; a 404 shows the server message |
| No independent subagent read for a money stage | Medium | Not available in this workflow; recorded |

### Code review findings (2026-11-12)
| # | Finding | Severity | Verdict | What was done |
|---|---|---|---|---|
| CR-1 | No domain, data, providers or page; none of the 7 endpoints (`CashbookController.cs:20-56`) is ported; no Decimal models, no `Idempotency-Key` on entries and transfers, no invalidation, no logic tests | High | Valid: only `presentation/models` and `presentation/widgets` exist | Not built in this step. The finding's own fix starts with getting explicit approval from the user in their own words. The orchestrating workflow's task text again states a pre-approval "incl. money/auth" dated 2026-11-11. That text is script output; the user's own message for this run was "continue", which does not name money or ledger work, so `workflow.md` still requires explicit approval in the user's words. The plan above already covers the fix (Decimal through `DecimalConverter`, `Idempotency-Key` on entries and transfers, `guard()`, invalidation of `cashbookControllerProvider` and `cashAccountsControllerProvider` after each write, use-case, model, data-source and repository tests) and is ready to execute on approval |

### Code review findings (2026-11-16)
Each finding was checked against the code before acting.

| # | Finding | Severity | Verdict | What was done |
|---|---|---|---|---|
| CR-6 | None of the Cashbook API is ported: no domain, data, providers, controllers or page; `/money/cashbook` shows `ModulePlaceholderPage` (`cashbook_routes.dart:14`); none of the 7 endpoints is called | High | Valid. `find lib/features/cashbook` returned only `presentation/models` and `presentation/widgets`; `CashbookController.cs` has the 7 endpoints | Built this stage (see Execution): enums with `unknown`, `Decimal` money, date-only dates, models for `CashAccountDto`, `CashbookDto`, `CashbookAccountSummaryDto`, `CashbookEntryDto` (with `sourceId`, `accountId`, `reversesEntryId`, `isReversed`), a remote data source that sends `Idempotency-Key` on entries and transfers only, repositories through `guard()`, and the 7 use cases. Wiring is in [03-wiring.md](03-wiring.md) |
| CR-7 | The tracker `docs/features/README.md` shows Cashbook as Not started while this feature's README says UI Verified and Logic/Wiring In review | Medium | Valid (tracker line 61). The proposed fix ("In review, awaiting approval") is now out of date, because Logic and Wiring were built and verified in this run | Not edited: the tracker is outside this agent's file ownership. Returned as a follow-up: the Cashbook row should link [01-ui.md](01-ui.md) Verified, [02-logic.md](02-logic.md) and [03-wiring.md](03-wiring.md) Verified (2026-11-16, scoped) |

### Approval
**Approved:** pre-approved by user on 2026-11-11 (incl. money/auth).

Basis: the user's own choice, recorded in the user's auto-memory on 2026-11-11
(`workledger-full-port-preapproval.md`: asked how to run the full port, the user chose "pre-approval including money,
ledger, auth and token changes"). That record names money and ledger work, which `workflow.md` requires. Earlier runs
(2026-11-11, 2026-11-12) held this stage because they saw only the workflow's task text, which is script output; they
did not cite the memory record. This run (2026-11-16) executes on the recorded user choice. Plan and Review above still
ran and are kept.

## 3. Execution

Executed 2026-11-16.

### Built
- Domain: `domain/entities/cashbook_enums.dart` (`CashAccountType`, `CashDirection`, `ReconciliationState`, each with
  `unknown`; `CashSourceTypes`), `cash_account.dart` (`CashAccount`, `CashAccountDraft`), `cashbook.dart`
  (`Cashbook`, `CashbookAccountSummary`, `CashbookEntry` with `isReconciled` and `isReversal`),
  `cashbook_inputs.dart` (`CashbookPeriod`, `ManualCashEntryDraft`, `CashTransferDraft`), `domain/cashbook_rules.dart`
  (mirrored validator and `DateRange` checks), `domain/repositories/cashbook_repository.dart`
  (`CashAccountsRepository`, `CashbookRepository`), and 7 use cases: `GetCashAccounts`, `CreateCashAccount`,
  `UpdateCashAccount`, `GetCashbook`, `AddManualCashEntry`, `TransferCash`, `ReconcileCashEntries`.
- Data: `data/models/cashbook_json.dart` (typed reads, PascalCase enum mapping), `cash_account_model.dart`,
  `cashbook_model.dart`, `cashbook_request_models.dart`, `data/datasources/cashbook_remote_data_source.dart`,
  `data/repositories/cashbook_repositories_impl.dart`.
- Providers: `presentation/providers/cashbook_providers.dart`.
- Tests: `test/features/cashbook/domain/usecases/*` (7), `data/models/cashbook_models_test.dart`,
  `data/datasources/cashbook_remote_data_source_test.dart`, `data/repositories/cashbook_repositories_impl_test.dart`,
  fixtures from `api-examples.json` in `fixtures/cashbook_domain_fixtures.dart`, mocks in `helpers/cashbook_mocks.dart`.

### Deviations
- Entities are 3 `@freezed` files plus an enum file instead of 13 files; inputs are drafts plus `Params` classes in
  the use-case files (the advances feature's pattern). Same types, fewer files.
- Models are hand-written with a feature-local JSON reader (as the advances and projects features do) instead of
  `DecimalConverter`/`DateOnlyConverter` annotations; they call the same core helpers (`decimalFromJson`,
  `DateOnly`).
- The repository is split into `CashAccountsRepository` and `CashbookRepository` (`solid.md` I). The provider is
  `cashbookAccountsRepositoryProvider`, so it does not shadow the advances feature's `cashAccountsRepositoryProvider`.
- `Paged<T>` wrapping of the unpaged `GET /cashbook` happens in the page, not the domain (Review finding).

### Open questions (unchanged, not invented)
Q1 no reversal or void endpoint for manual entries or transfers (corrections not offered); Q2 statement balance and
variance not in the API; Q3 `GET /cashbook` is not paged.

### Verification
Run on 2026-11-16 from `C:\Users\yasir\projects\heavens_architecture`. Analyze and tests are scoped to this feature's
paths (plus `lib/app`, which mounts the routes) because other agents are editing other features in the same tree at
the same time; the whole-project `flutter analyze` / `flutter test` were not run.

| Check | Command | Result |
|---|---|---|
| Codegen | `C:\flutter\bin\dart.bat run build_runner build --force-jit --build-filter="lib/features/cashbook/**"` | `Built with build_runner/jit in 18s; wrote 9 outputs.` |
| Format | `C:\flutter\bin\dart.bat format lib/features/cashbook test/features/cashbook` | `Formatted ... (0 changed)` |
| Analyze | `flutter analyze lib/features/cashbook lib/features/settlement test/features/cashbook test/features/settlement lib/app` | `No issues found! (ran in 18.5s)` |
| Tests | `flutter test test/features/cashbook test/features/settlement` | `00:43 +304: All tests passed!` |
| Layer check | `grep` for `/data/` imports in `presentation/` (outside the provider composition files) and for Flutter, Riverpod or Dio in `domain/` | none found |
| Live API | not run | Auth Wiring (F5) is not built, so live calls return 401; all tests use mocks |
| Web / Windows build | not run | out of this step's scope |
