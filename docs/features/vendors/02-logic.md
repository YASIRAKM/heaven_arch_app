# Vendors: Logic

**Status:** Verified 2026-11-21 (scoped: codegen, format, analyze, tests and boundary checks for vendors; builds
and live API not run; money review was a self-review): record vendor payment and opening balance. The
2026-11-11 scope stays Verified 2026-11-14 (scoped: codegen, format, analyze and tests for vendors; builds not run).
See §4 "Stage 2: record payment and opening balance".
**Started:** 2026-11-11

## 1. Plan

### Goal
Domain and data layers for the WorkLedger Vendors API: list, read, create, edit and archive vendors, and read a
vendor's statement (ledger) and payment history, with the API's validation and error codes, typed money and paging.

### Sources
- `../HeavenArchitecture/docs/api/endpoints.md` §1 (envelope, errors, idempotency), §2 (roles), §4 (vendor
  ledger: credit = opening balance and posted bills, debit = payments and returns, `closingPayable` = credits −
  debits; "Pay vendor" = vendor debit + cashbook outflow), §6.3 "Vendors — /vendors".
- `../HeavenArchitecture/docs/api/api-examples.json`: `POST /api/v1/vendors`, `GET /api/v1/vendors`,
  `GET /api/v1/vendors/{vendorId}`, `PUT /api/v1/vendors/{vendorId}`, `GET .../ledger`, `GET .../payments`,
  `POST .../payments` (numbers arrive as `5000`, `5000.0`, `5298.3`; enums as `"Credit"`, `"BillPosted"`, `"Upi"`,
  `"Active"`).
- `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Vendors/VendorContracts.cs`: `VendorDto`,
  `VendorRequest`, `VendorListQuery` (`Search`, `Category`, `IncludeArchived` + `PagingQuery`),
  `VendorLedgerEntryDto`, `VendorLedgerDto`, `VendorPaymentRequest`, `VendorPaymentDto`, `VendorRequestValidator`,
  `VendorPaymentRequestValidator`, `VendorMapper.Apply` (trims, lower-cases email, upper-cases GSTIN).
- `.../Features/Vendors/VendorService.cs`: duplicate active name → `ConflictException.Duplicate`
  (`DUPLICATE_RECORD`); missing vendor → `NotFoundException` (`NOT_FOUND`); editing an archived vendor →
  `InvalidStateException` (`INVALID_STATE`); `from > to` on the ledger → `ValidationException("from", ...)`; a changed
  opening balance or date reverses the old opening entry and posts a corrected one; `PayAsync` checks
  `EnsureProjectOpenAsync` (`PROJECT_CLOSED`) and `ResolveAccountAsync` (`NOT_FOUND` or `BUSINESS_RULE_VIOLATION`
  when no account exists).
- `src/HeavenArchitecture.Api/Controllers/VendorsController.cs`: routes, policies (`ManageOperations` on every write,
  the ledger and payments; any member on list and get), `[Idempotent]` on `POST {vendorId}/payments` only, `204` on
  archive.
- `src/HeavenArchitecture.Domain/Enums/Enums.cs`: `LedgerDirection`, `VendorLedgerKind`, `PaymentMode`,
  `RecordStatus`.
- `src/HeavenArchitecture.Application/Common/LedgerPostingService.cs` `LedgerSources` (`MaterialBill`,
  `MaterialReturn`, `VendorPayment`, `VendorOpeningBalance`, `AssetOrExpense`).
- This repo: `core/network/api_client.dart`, `api_envelope.dart`, `query_parameters.dart`, `core/usecase/paged.dart`,
  `core/json/*_converter.dart`, `core/error/*`, `.claude/skills/port-dotnet-logic/references/contract-mapping.md`.

### Endpoints
| Method and path | Access | Request | Response | Idempotent | Error codes | Use case |
|---|---|---|---|---|---|---|
| GET `vendors` | any member | `?search&category&includeArchived&page&pageSize` | paged `VendorDto` | n/a | `UNAUTHENTICATED` | `GetVendors` |
| GET `vendors/{id}` | any member | | `VendorDto` | n/a | `NOT_FOUND` | `GetVendor` |
| POST `vendors` | Owner, Admin | `VendorRequest` | 201 `VendorDto` | no | `VALIDATION_ERROR`, `DUPLICATE_RECORD`, `FORBIDDEN` | `CreateVendor` |
| PUT `vendors/{id}` | Owner, Admin | `VendorRequest` | `VendorDto` | no | `VALIDATION_ERROR`, `INVALID_STATE`, `NOT_FOUND`, `FORBIDDEN` | `UpdateVendor` |
| DELETE `vendors/{id}` | Owner, Admin | | 204 | no | `NOT_FOUND`, `FORBIDDEN` | `ArchiveVendor` |
| GET `vendors/{id}/ledger` | Owner, Admin | `?from&to` | `VendorLedgerDto` | n/a | `VALIDATION_ERROR` (`from`), `NOT_FOUND`, `FORBIDDEN` | `GetVendorLedger` |
| GET `vendors/{id}/payments` | Owner, Admin | | `VendorPaymentDto[]` (not paged) | n/a | `NOT_FOUND`, `FORBIDDEN` | `GetVendorPayments` |
| POST `vendors/{id}/payments` | Owner, Admin | `VendorPaymentRequest` | 201 `VendorPaymentDto` | **yes** | `VALIDATION_ERROR`, `NOT_FOUND`, `PROJECT_CLOSED`, `BUSINESS_RULE_VIOLATION`, `IDEMPOTENCY_CONFLICT`, `FORBIDDEN` | `RecordVendorPayment`: **planned, not built (awaiting explicit user approval, money)** |

Every endpoint can also return `UNAUTHENTICATED`, `RATE_LIMITED` and `INTERNAL_ERROR`; the shared `guard()` maps them.

### Rule classification (`dotnet-to-flutter.md`)
| Rule | Where | Flutter |
|---|---|---|
| Name required, ≤ 200; contact ≤ 200; phone ≤ 50; email valid, ≤ 256; category ≤ 100; address ≤ 500; GSTIN ≤ 20; notes ≤ 2000 | `VendorRequestValidator` | Mirrored validation in the form (UI stage); server decides |
| Opening balance 0 to 1,000,000,000 | validator | Not edited in this build (see Scope) |
| Duplicate active vendor name | service | Server only; shown as a conflict |
| Archived vendor cannot be edited | service | Server only; UI disables Edit with that reason (usability only) |
| `from` on or before `to` | service | Mirrored in `GetVendorLedger` (returns `ValidationFailure` with field `from` without a request) |
| Remaining payable, running and closing payable, credits, debits | service | Server only; displayed as sent |
| Trim / lower-case email / upper-case GSTIN | `VendorMapper.Apply` | Server only |
| Payment amount > 0, mode in enum, reference ≤ 200, notes ≤ 1000, project open, account resolution | validator, service | Not built (awaiting approval) |

No status transitions exist beyond Active → Archived (DELETE). There is no restore endpoint.

| From | Action | To | Role |
|---|---|---|---|
| Active | Archive | Archived | Owner, Administrator |

### Scope
- In scope: entities, enums (with `unknown`), list query and draft params, repository interface and impl, remote data
  source, models with `fromJson`/`toJson`/`toEntity`, use cases `GetVendors`, `GetVendor`, `CreateVendor`,
  `UpdateVendor`, `ArchiveVendor`, `GetVendorLedger`, `GetVendorPayments`, provider wiring.
- **Out of scope until the user approves money/ledger changes in their own words** (`workflow.md` "Approval"): the
  money-moving write `POST vendors/{id}/payments` (`RecordVendorPayment`, its request model, `GET cash-accounts` for
  the "paid from" account) and any non-zero opening balance or opening-balance correction. The pre-approval for
  money came from the orchestrating script's task text, not from the user; the foundation review applied the same
  reading to F5 auth. Create therefore sends `openingBalance: 0`, `openingBalanceDate: null` (endpoints.md: only a
  non-zero opening balance is posted). Update re-sends the vendor's current opening balance and date, which
  `UpdateAsync` treats as unchanged, so no reversal is posted.
- Out of scope: the vendor statement report (`GET /reports/vendors/{id}/statement`, Reports module).

### Design
- Domain `entities/`: `Vendor`, `VendorLedger`, `VendorLedgerEntry`, `VendorPayment` (`@freezed`, no JSON),
  `vendor_enums.dart` (`LedgerDirection`, `VendorLedgerKind` with `goodsReturn` for the C# `Return`,
  `PaymentMode`, `RecordStatus`, each with `unknown`), params `VendorListQuery` (`PageRequest page`,
  `String? category`, `bool includeArchived`), `VendorDraft`, `VendorLedgerPeriod`.
- `VendorsRepository` (abstract interface) with the seven methods; all return `FutureEither`. Archive returns `Unit`.
- Data: `VendorModel`, `VendorLedgerModel`, `VendorLedgerEntryModel`, `VendorPaymentModel`, `VendorRequestModel`
  (`@freezed` + json_serializable with the shared `DecimalConverter`, `DateOnlyConverter`,
  `UtcDateTimeConverter`). Enums travel as `String` in models and are mapped by exhaustive functions in
  `vendor_wire_enums.dart`, so an unknown server value becomes `unknown` instead of throwing.
- `VendorsRemoteDataSourceImpl(ApiClient)`: relative paths (`vendors`, `vendors/$id/ledger`, ...), query from
  `buildQueryParameters`, envelopes through `unwrapPaged` / `unwrapObject` / `unwrapData`. Throws only
  `ServerException` / `NetworkException` (malformed lists throw `ServerException`).
- `VendorsRepositoryImpl` wraps each call in `guard()`.
- Providers (`presentation/providers/vendors_providers.dart`): data source → repository → one provider per use case.
- Money and running balances are `Decimal`; dates are date-only `DateTime.utc`; `*Utc` stay UTC. Ids stay strings.

### Files
- `lib/features/vendors/domain/entities/`: `vendor.dart`, `vendor_ledger.dart`, `vendor_ledger_entry.dart`,
  `vendor_payment.dart`, `vendor_enums.dart`, `vendor_draft.dart`, `vendor_list_query.dart`,
  `vendor_ledger_period.dart`.
- `lib/features/vendors/domain/repositories/vendors_repository.dart`.
- `lib/features/vendors/domain/usecases/`: `get_vendors.dart`, `get_vendor.dart`, `create_vendor.dart`,
  `update_vendor.dart`, `archive_vendor.dart`, `get_vendor_ledger.dart`, `get_vendor_payments.dart`.
- `lib/features/vendors/data/models/`: `vendor_model.dart`, `vendor_ledger_model.dart`,
  `vendor_ledger_entry_model.dart`, `vendor_payment_model.dart`, `vendor_request_model.dart`,
  `vendor_wire_enums.dart`.
- `lib/features/vendors/data/datasources/vendors_remote_data_source.dart`,
  `lib/features/vendors/data/repositories/vendors_repository_impl.dart`.
- `lib/features/vendors/presentation/providers/vendors_providers.dart`.

### Tests
- Models: real payloads from `api-examples.json` (`5000`, `5000.0`, `5298.3`, nulls), unknown enum values, request
  `toJson` (camelCase, `yyyy-MM-dd`, numbers as numbers, nulls kept).
- Data source: paths, query parameters, envelope unwrapping, malformed body → `ServerException`.
- Repository: success → `Right`; `ServerException` with `NOT_FOUND`, `DUPLICATE_RECORD`, `INVALID_STATE`,
  `VALIDATION_ERROR`, `FORBIDDEN` and `NetworkException` → matching `Failure`.
- Each use case delegates and returns the repository's `Either` unchanged; `GetVendorLedger` rejects `from > to`.

### Dependencies
None new. Foundation F1–F4, F6, F8 (Verified).

### Risks and open questions
- Money/ledger writes (record payment, opening balance entry or correction) wait for the user's explicit approval.
- `GET /vendors` searches name, phone and contact person only (not category), despite the React placeholder.
- No live API check: auth (F5) is not built, so every call would return `UNAUTHENTICATED`.

## 2. Review

**Reviewed by:** Claude on 2026-11-11 (self-review; no subagent tool is available in this session, recorded as a
gap).

### Checklist
Common:
- [x] Every source was re-read, not assumed (`VendorContracts.cs`, `VendorService.cs`, `VendorsController.cs`,
  `Enums.cs`, endpoints.md §6.3, api-examples entries)
- [x] Nothing in scope is missing from the sources, and nothing is invented
- [x] Unspecified rules are questions, not guesses
- [x] Fits `architecture.md`, `solid.md` and `riverpod.md`
- [x] Works on compact, medium and expanded, and on web (no `dart:io`)
- [x] Test plan covers every required kind in `testing.md`

Logic:
- [x] Types match `openapi.json` and a real payload in `api-examples.json`
- [x] Money, quantity and rate use `Decimal`
- [x] No server-owned rule is reimplemented (balances, trimming and posting stay on the server)
- [x] Each error code the endpoints can return is handled (through `guard()`; tested per code)
- [x] Idempotent writes identified from `endpoints.md` (payments only; not built pending approval)
- [x] Any ported calculator has C#-generated parity values (none ported)

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| Money pre-approval came from the script, not the user; `workflow.md` requires the user to name money | High | Payment write and opening-balance posting planned but not built; listed as open question |
| `VendorLedgerKind.Return` is a Dart keyword | Low | Dart member `goodsReturn`, wire value `Return` |
| `UpdateAsync` posts a reversal whenever balance or date differ | High | Update re-sends the current balance and date unchanged. Tested on 2026-11-12 in `test/features/vendors/presentation/widgets/vendor_form_fields_test.dart` (`draftOf` keeps them on edit; zero and null on create) and `presentation/pages/vendor_pages_test.dart` ("editing re-sends the existing opening balance and date"). The earlier "tested in the request model" claim was wrong: that test only serialised a hand-built draft |
| Payments endpoint is a plain array, not paged | Low | `unwrapData` + list parse |
| A malformed enum would crash a plain `@JsonEnum` | Medium | String in model, exhaustive mapper with `unknown` |
| Riverpod 3 retries failed providers by default, which would hammer a rate-limited API | Medium | Feature read providers declare `retry: vendorsNoRetry` (wiring stage) |

### Code review findings (2026-11-12)
Each finding was checked against the Flutter code, `VendorsController.cs`, `VendorContracts.cs`, `VendorService.cs`,
React `modules.ts`/`ModulePage.tsx` and UX §4.11 before acting.

| # | Finding | Severity | Verified? | What was done |
|---|---|---|---|---|
| 1 | `POST vendors/{id}/payments` (record vendor payment) not ported: no use case, request model, idempotency key, cash-account lookup, form or actions | High | Yes. The .NET endpoint, validator and `PayAsync` exist; React has `Record payment` and `Record vendor payment`; `VendorsRepository` has no pay method | **Not built. Blocked on the user's own approval.** The finding's own fix starts with "get the user's explicit confirmation of the money pre-approval in their own words". In this run the only user message relayed was "continue"; the money pre-approval again came only from the orchestrating script's task text, and `workflow.md` says pre-approval does not cover money or ledger changes unless the user named it. The feature stays marked incomplete on this item (README Known gaps). Ready-to-build plan once approved: `RecordVendorPayment` use case + `VendorPaymentDraft` (date-only `paymentDate`, `Decimal amount` > 0, `PaymentMode`, optional `cashAccountId`/`projectId`, `reference` ≤ 200, `notes` ≤ 1000), `VendorPaymentRequestModel`, data source `POST vendors/$id/payments` with an `Idempotency-Key` generated once per dialog, Owner/Admin-only directory primary action and detail action, invalidate detail, directory, ledger, payments (and cashbook if that feature exposes a provider), map `PROJECT_CLOSED`, `BUSINESS_RULE_VIOLATION`, `IDEMPOTENCY_CONFLICT` |
| 2 | Opening balance and as-of date cannot be entered on create or corrected on edit | High | Yes. `draftOf` sends `0`/`null` on create and re-sends existing values on edit; the validator allows 0..1,000,000,000; `CreateAsync` posts `OpeningBalance`; `UpdateAsync` reverses and reposts on change | **Not built, same reason as #1** (a non-zero opening balance or a correction posts to the vendor ledger). The current behaviour is safe: it posts nothing on create and nothing on edit. Plan once approved: Opening balance (`Decimal`, 0..1e9) and As-of date on Add; on Edit, the same fields with a warning that changing either posts a reversal and a corrected opening entry; unchanged values are re-sent as today |
| 3 | 02-logic.md claimed the edit safeguard was "tested in the request model"; no test covered `draftOf` or the Edit submit path | Medium | Yes. `vendor_models_test.dart` only serialises a hand-built draft; no test referenced `draftOf`; page tests only checked the Edit label | **Fixed.** Added `test/features/vendors/presentation/widgets/vendor_form_fields_test.dart` (edit keeps `5000` / `2026-09-30`; create gets `Decimal.zero` / `null`; profile round-trip) and a page test that opens Edit vendor, changes the phone, submits, and checks `updateVendor` received the vendor id, the new phone and the existing opening balance and date. The Findings row above is corrected |

### Code review findings (2026-11-14)
Rechecked against `VendorsController.cs` (`[HttpPost("{vendorId:guid}/payments")] [Idempotent]`),
`VendorContracts.cs` (`VendorPaymentRequest`, `VendorRequest.OpeningBalance` 0..1e9), `VendorService.cs`
(`PayAsync`, `CreateAsync`, `UpdateAsync`), React `modules.ts` (`primaryAction: 'Record payment'`, column `opening`),
`ModulePage.tsx` ("Record vendor payment") and UX §4.11, and against the current Flutter code
(`VendorsRepository` has no pay method; `VendorFormFields.draftOf` sends `Decimal.zero`/`null` on create).

| # | Finding | Severity | Verified? | What was done |
|---|---|---|---|---|
| 1 | Record vendor payment (`POST vendors/{id}/payments`) not ported | High | Yes, accurate | **Not built, still blocked on the user's own approval.** The finding's fix itself says "Once the user confirms the money approval in their own words". The only user message relayed in this run was "continue"; the "incl. money/auth" pre-approval appears only in the orchestrating script's task text, which carries no user authority, and `workflow.md` "Approval" requires the user to name money/ledger changes. Plan unchanged (see 2026-11-12 table, #1) |
| 2 | Opening balance and as-of date cannot be entered or corrected | High | Yes, accurate | **Not built, same reason** (posts `OpeningBalance` / reversal entries to the vendor ledger). Current behaviour stays safe: nothing is posted on create or edit. Plan unchanged (2026-11-12 table, #2) |
| 3 | Tracker `docs/features/README.md:59` says Vendors "Not started" while the feature README says "Verified" | Medium | Yes, the contradiction exists | **Partly done.** The tracker is outside this task's file ownership, so it was not edited (listed as a follow-up for the tracker owner: set Vendors to "Partial: read/create/edit/archive verified; record payment and opening balance not built"). The feature README stage table now says "Partial" instead of "Verified", with what is and is not verified |

### Approval
**Pre-approved:** by the workflow task text: "pre-approved by user on 2026-11-11 (incl. money/auth)". Recorded as
stated. The money and ledger part is **not treated as approved**: per `workflow.md` it needs the user's own words, so
those items wait (see Scope).

## 3. Execution

### Changes
Built as listed under Files (domain 16 files, data 8, `vendors_providers.dart`). Generated `*.freezed.dart` /
`*.g.dart` are not yet produced: codegen runs in the verify step.

Tests added: `test/features/vendors/data/models/vendor_models_test.dart`,
`data/datasources/vendors_remote_data_source_test.dart`, `data/repositories/vendors_repository_impl_test.dart`,
`domain/usecases/vendor_usecases_test.dart`, fixtures in `test/features/vendors/fixtures/vendor_fixtures.dart`
(payloads copied from `api-examples.json`).

### Deviations from plan
1. The seven use case tests share one file, `vendor_usecases_test.dart`, instead of one file per use case.
2. The data source turns a `FormatException` from a model (bad date or number) into `ServerException`; a missing
   or mistyped field stays a type error that `guard()` maps to `UnexpectedFailure`. Catching `TypeError` is
   banned by `avoid_catching_errors`.
3. Riverpod's default retry is switched off per read provider (`retry: vendorsNoRetry`) rather than app-wide, since
   `lib/core` is not this feature's to edit.

### Verification
Verify step run on 2026-11-12. The first analyze reported 13 issues and the first test run had 1 failure; all were
fixed inside `lib/features/vendors` and `test/features/vendors`, then codegen, format, analyze and test were re-run:
- `avoid_positional_boolean_parameters`: `vendorDirectory` family now takes `{required bool includeArchived}`
  (callers use `vendorDirectoryProvider(includeArchived: ...)`).
- `avoid_redundant_argument_values`: dropped `icon: LucideIcons.fileText` (the `EmptyState` default) in the statement tab.
- `inference_failure_on_collection_literal` (6, data source test): typed the `'meta'` map literals.
- `cascade_invocations` (5, provider test): `container()..listen(...)`.
- Test `VendorDetailView shows the statement at 400 wide` failed (`Found 0 widgets with text "Bill W-17"`): the
  entries are a lazy list below the summary, so at 400x800 the first entry is not built. The statement list now has
  `ValueKey('vendor-statement-list')` and the test scrolls to the entry with `dragUntilVisible`. UI behaviour unchanged.

Final results (actual output):

```
> C:\flutter\bin\dart.bat run build_runner build --force-jit
  Built with build_runner/jit in 26s; wrote 10 outputs.
> C:\flutter\bin\dart.bat format lib/features/vendors test/features/vendors
Formatted 72 files (0 changed) in 0.28 seconds.
> flutter analyze lib/features/vendors test/features/vendors
Analyzing 2 items...
No issues found! (ran in 8.7s)
> flutter test test/features/vendors
00:13 +91: All tests passed!
```

| Check | Result |
|---|---|
| Codegen | Pass (build_runner, wrote 10 outputs) |
| Format | Pass (72 files, 0 changed) |
| `flutter analyze` | Pass: `No issues found!` for lib/features/vendors and test/features/vendors |
| Architecture boundaries | Pass: no Flutter/Riverpod/Dio in vendors domain, no data imports in pages/widgets, no dart:io, print, Dio(, SharedPreferences.getInstance(, FlutterSecureStorage(, Connectivity( or `// ignore` in vendors |
| `flutter test` | Pass: `+91: All tests passed!` (test/features/vendors) |
| `flutter build web` | Not run in this step (whole-app build; other features are being edited concurrently) |
| `flutter build windows` | Not run in this step (whole-app build; other features are being edited concurrently) |
| Live API | Not checked: no auth (F5) yet |
| iOS and macOS | Not verified: cannot build on Windows |

Re-run after the 2026-11-12 code review fixes (actual output):

```
> C:\flutter\bin\dart.bat run build_runner build --force-jit
  Built with build_runner/jit in 23s; wrote 14 outputs.
> C:\flutter\bin\dart.bat format lib/features/vendors test/features/vendors
Formatted 73 files (0 changed) in 0.17 seconds.
> flutter analyze lib/features/vendors test/features/vendors
Analyzing 2 items...
No issues found! (ran in 4.1s)
> flutter test test/features/vendors
00:11 +95: All tests passed!
```

| Check | Result |
|---|---|
| Codegen | Pass (wrote 14 outputs) |
| Format | Pass (73 files, 0 changed) |
| `flutter analyze` (vendors paths) | Pass: `No issues found!` |
| `flutter test test/features/vendors` | Pass: `+95: All tests passed!` (91 before + 4 new) |
| Web / Windows builds | Not run (whole-app builds; other features edited concurrently) |

Verify re-run on 2026-11-14 (workflow verify step, no code changes needed; actual output):

```
> C:\flutter\bin\dart.bat run build_runner build --force-jit
  Built with build_runner/jit in 7s; wrote 0 outputs.
> C:\flutter\bin\dart.bat format lib/features/vendors test/features/vendors
Formatted 73 files (0 changed) in 0.20 seconds.
> flutter analyze lib/features/vendors test/features/vendors
Analyzing 2 items...
No issues found! (ran in 7.1s)
> flutter test test/features/vendors
00:19 +95: All tests passed!
```

| Check | Result |
|---|---|
| Codegen | Pass (wrote 0 outputs: generated files already current) |
| Format | Pass (73 files, 0 changed) |
| `flutter analyze` (vendors paths) | Pass: `No issues found!` |
| Architecture boundaries (vendors) | Pass: no Flutter/Riverpod/Dio in domain, no `/data/` imports in pages/widgets, no `dart:io`, `print(`, concrete `Dio(`/`SharedPreferences.getInstance(`/`FlutterSecureStorage(`/`Connectivity(`, `// ignore` or relative imports |
| `flutter test test/features/vendors` | Pass: `+95: All tests passed!` |
| Web / Windows builds | Not run (whole-app builds; other features edited concurrently) |
| Live API | Not checked: no auth (F5) yet |
| iOS and macOS | Not verified: cannot build on Windows |

Re-run 2026-11-14 after the second review round (docs-only changes): codegen `wrote 0 outputs`; format
`Formatted 73 files (0 changed)`; `flutter analyze lib/features/vendors test/features/vendors` `No issues found!`;
`flutter test test/features/vendors` `00:27 +95: All tests passed!`.

### Follow-ups
- After explicit user approval: `RecordVendorPayment` (idempotent, `Idempotency-Key`), `GET cash-accounts` lookup,
  and opening balance create/correct.

## 4. Stage 2: record payment and opening balance (2026-11-21)

### 4.1 Plan

#### Goal
Port the money-moving vendor writes held back since 2026-11-11: `POST /vendors/{vendorId}/payments` (record vendor
payment, idempotent, with the "paid from" cash account lookup) and the opening balance and as-of date on create and
edit (posting and correction of the opening entry), exactly as the .NET API defines them.

#### Sources (re-read for this stage)
- `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Vendors/VendorContracts.cs`:
  `VendorPaymentRequest(PaymentDate, Amount, Mode, CashAccountId?, ProjectId?, Reference?, Notes?)`,
  `VendorPaymentDto`, `VendorPaymentRequestValidator` (`Amount > 0`, `Mode IsInEnum`, `Reference <= 200`,
  `Notes <= 1000`), `VendorRequestValidator.OpeningBalance` `InclusiveBetween(0, 1_000_000_000)`.
- `.../Features/Vendors/VendorService.cs`: `PayAsync` (lines 120-146: `FindAsync` gives `NOT_FOUND`; optional
  `EnsureProjectOpenAsync` gives `PROJECT_CLOSED`; `ResolveAccountAsync`; vendor ledger `Debit`/`Payment` plus cash
  `Outflow`, both sourced `VendorPayment`; no archived-vendor check), `CreateAsync` (lines 49-66: opening date
  defaults to the business's today; opening balance posted as `Credit`/`OpeningBalance`), `UpdateAsync`
  (lines 69-91: a null date keeps the current one; a changed balance or date reverses source `VendorOpeningBalance`
  with the vendor id and posts "Opening balance (corrected)" under a fresh source id).
- `.../Application/Common/BusinessContext.cs` `ResolveAccountAsync` (lines 59-65): an explicit id must be an active
  account (`NOT_FOUND`); no id uses the default active account, else the oldest active one; none at all gives
  `BUSINESS_RULE_VIOLATION`.
- `.../Application/Common/LedgerPostingService.cs` `PostVendor` (line 61: a zero amount posts nothing),
  `ReverseSourceAsync` (lines 108-150).
- `.../Application/Features/Cashbook/CashbookContracts.cs` `CashAccountDto(Id, Name, Type, OpeningBalance,
  OpeningDate, IsDefault, IsActive, CurrentBalance)`; `src/HeavenArchitecture.Domain/Enums/Enums.cs`
  `PaymentMode { Cash, Bank, Upi, Cheque }`, `CashAccountType { Cash, Bank, Upi }`.
- `src/HeavenArchitecture.Api/Controllers/VendorsController.cs`: `[HttpPost("{vendorId:guid}/payments")]`,
  `ManageOperations`, `[Idempotent]`, 201.
- `docs/api/endpoints.md` §1 (idempotency), §4 ("Pay vendor" = vendor payment debit plus cashbook outflow), §6.3
  Vendors, §6.4 `GET /cash-accounts` (Owner, Admin). `docs/api/api-examples.json`
  `POST /api/v1/vendors/{vendorId}/payments` (request and 201 response) and `GET /api/v1/cash-accounts`.
- This repo: `core/usecase/idempotency_key.dart`, `core/network/api_request_options.dart`,
  `core/sync/ledger_revision.dart` (F13), `shared/widgets/module/form/idempotency_key_tracker.dart`,
  `features/advances` (same feature-local cash-account pattern).

#### Endpoints
| Method and path | Access | Request | Response | Idempotent | Error codes | Use case |
|---|---|---|---|---|---|---|
| POST `vendors/{id}/payments` | Owner, Admin | `VendorPaymentRequest` | 201 `VendorPaymentDto` | **yes** (`Idempotency-Key`) | `VALIDATION_ERROR`, `NOT_FOUND` (vendor, project, account), `PROJECT_CLOSED`, `BUSINESS_RULE_VIOLATION` (no account), `IDEMPOTENCY_CONFLICT`, `FORBIDDEN` | `RecordVendorPayment` |
| GET `cash-accounts` | Owner, Admin | | `CashAccountDto[]` (not paged) | n/a | `FORBIDDEN` | `GetVendorCashAccounts` |
| POST `vendors`, PUT `vendors/{id}` | Owner, Admin | `VendorRequest` with the entered `openingBalance`, `openingBalanceDate` | `VendorDto` | no | adds `VALIDATION_ERROR` on `openingBalance` | `CreateVendor`, `UpdateVendor` (existing) |

#### Rule classification
| Rule | Where | Flutter |
|---|---|---|
| Amount > 0; mode a known value; reference <= 200; notes <= 1000 | validator | Mirrored in the form and in `RecordVendorPayment` (fails without a request, field keys `amount`, `mode`, `reference`, `notes`); server decides |
| Opening balance 0..1,000,000,000 | validator | Mirrored in `CreateVendor` / `UpdateVendor` (`openingBalance` field error) |
| Account resolution, project open, rounding, ledger and cash postings | service | Server only |
| Zero opening balance posts nothing; changed balance or date posts a reversal and a corrected entry | service | Server only. The app decides whether to bump the ledger revision from the server's response (`openingEntryPosted`), not by predicting the rule |
| Inactive accounts cannot be chosen | service | `GetVendorCashAccounts` lists active accounts only |

#### Design
- Domain: `VendorPaymentDraft`, `VendorCashAccount`, `CashAccountType` (with `unknown`), `vendor_rules.dart`
  (`VendorLimits`, `openingEntryPosted`), `VendorsRepository.recordVendorPayment(vendorId, draft, IdempotencyKey)`,
  a separate `VendorCashAccountsRepository` (interface segregation: only the payment form needs it), use cases
  `RecordVendorPayment` and `GetVendorCashAccounts`; the opening-balance check shared by `CreateVendor` and
  `UpdateVendor` (`vendor_draft_validation.dart`).
- Data: `VendorPaymentRequestModel` (mode sent as the API name; nulls kept), `VendorCashAccountModel`,
  `paymentModeToWire` / `cashAccountTypeFromWire`, `VendorsRemoteDataSource.recordVendorPayment` (posts with
  `ApiRequestOptions(idempotencyKey: key)`), `VendorCashAccountsRemoteDataSource` (`GET cash-accounts`),
  `VendorCashAccountsRepositoryImpl` (`guard()`).
- The cash-account lookup stays in this feature (as advances does) because a feature may not use another feature's
  data layer, and the cashbook feature's providers live in its presentation layer.
- `projectId` is never set by the vendor screen (UX §4.11: "Project attribution only if source has it").

#### Tests
Use case (delegation, unchanged failure, each mirrored validator rule, the 200-character boundary), cash-accounts
use case (active only, failure), opening-balance limits and `openingEntryPosted`, request model against the
api-examples request, cash account model against the api-examples response, data sources (path, body,
`Idempotency-Key` header, malformed body), repositories (`PROJECT_CLOSED`, `BUSINESS_RULE_VIOLATION`,
`IDEMPOTENCY_CONFLICT`, `NOT_FOUND`, `VALIDATION_ERROR`, network).

#### Risks and open questions
1. **API defect (API owner):** `UpdateAsync` reverses only entries whose source id is the vendor id, but posts the
   corrected opening entry under a fresh `Guid.NewGuid()` source id (`VendorService.cs` lines 81 and 85;
   `ReverseSourceAsync` matches on source id). A second correction therefore finds nothing to reverse, and the
   vendor's opening is counted twice. The app sends what the user enters and cannot prevent this; flagged, not
   worked around.
2. A vendor whose `openingBalanceDate` is null (legacy data only; `CreateAsync` always sets it) gets a correction
   dated today on any edit, because the server compares today with null.
3. No void or reversal endpoint exists for vendor payments, although `RecordStatus.Voided` exists. Not built.
4. Project attribution on a payment: the API accepts `projectId`, the UX allows it only when the source has a
   project. Not offered from the vendor screen; product decision needed if wanted.

### 4.2 Review

**Reviewed by:** Claude on 2026-11-21 (self-review against the sources above). No subagent tool is available in this
session, so the independent read that `feature-workflow` asks for on money stages was not possible; recorded as a
gap.

Checklist:
- [x] Every source was re-read (`VendorContracts.cs`, `VendorService.cs`, `BusinessContext.cs`,
  `LedgerPostingService.cs`, `CashbookContracts.cs`, `VendorsController.cs`, endpoints.md, api-examples entries)
- [x] Nothing invented: project attribution, payment void and a directory-level vendor picker are left out and
  listed as questions
- [x] Fits `architecture.md` (domain imports only core/error, core/usecase, typedefs, fpdart, freezed and `decimal`
  as the existing entities do), `solid.md` (separate accounts interface), `riverpod.md`
- [x] Money as `Decimal`; dates date-only; the mode enum has `unknown`, which is never sent
- [x] Idempotent write: one key per intent from the form's `IdempotencyKeyTracker`, reused when the same values are
  retried, regenerated after `IDEMPOTENCY_CONFLICT` (kit behaviour)
- [x] Each error code is mapped through `guard()` and tested
- [x] No server-owned rule is reimplemented (balances, account resolution, rounding, postings)

| Finding | Severity | Resolution |
|---|---|---|
| Money approval had only come from script text before | High | **Resolved:** the user's own answer of 2026-11-19 names vendors record payment and opening balance (4.3) |
| `PaymentMode.unknown` would serialise to an invalid value | Medium | The use case rejects it (`mode` field error); `paymentModeToWire` throws for it as a programming error |
| A blank opening balance on edit must not become a zero correction | High | The field is required and prefilled; `draftOf` falls back to the current balance, never zero, on edit |
| A second opening correction double counts on the server | High (API) | Open question 1; not worked around client-side |
| `vendorDirectory` did not watch the ledger revision, so a payment would not refresh "Current payable" | Medium | The directory now watches `ledgerRevisionProvider` |
| The API pays an archived vendor (no state check in `PayAsync`) | Low | The action stays enabled on archived vendors (faithful) |

### 4.3 Approval
**Approved by user on 2026-11-19 (direct answer):** money and ledger approval confirmed for vendors (record payment,
opening balance): "Build/enable them faithfully to the .NET rules." This replaces the script-only pre-approval that
held these items back on 2026-11-11, 2026-11-12 and 2026-11-14.

### 4.4 Execution

#### Changes
- Domain: `entities/vendor_enums.dart` (`CashAccountType`); new `entities/vendor_cash_account.dart`,
  `entities/vendor_payment_draft.dart`, `vendor_rules.dart`, `repositories/vendor_cash_accounts_repository.dart`;
  `repositories/vendors_repository.dart` (`recordVendorPayment`); new `usecases/record_vendor_payment.dart`,
  `usecases/get_vendor_cash_accounts.dart`, `usecases/vendor_draft_validation.dart`; `usecases/create_vendor.dart` and
  `usecases/update_vendor.dart` (opening-balance limits).
- Data: `models/vendor_wire_enums.dart` (`paymentModeToWire`, `cashAccountTypeFromWire`); new
  `models/vendor_payment_request_model.dart`, `models/vendor_cash_account_model.dart`,
  `datasources/vendor_cash_accounts_remote_data_source.dart`, `repositories/vendor_cash_accounts_repository_impl.dart`;
  `datasources/vendors_remote_data_source.dart` and `repositories/vendors_repository_impl.dart`
  (`recordVendorPayment`).
- Providers: `presentation/providers/vendors_providers.dart` (`recordVendorPayment`,
  `vendorCashAccountsRemoteDataSource`, `vendorCashAccountsRepository`, `getVendorCashAccounts`).
- Tests: `test/features/vendors/domain/usecases/record_vendor_payment_test.dart`,
  `domain/usecases/get_vendor_cash_accounts_test.dart`, `domain/vendor_rules_test.dart`,
  `data/models/vendor_payment_request_models_test.dart`, `data/datasources/vendor_payment_data_sources_test.dart`,
  `data/repositories/vendor_payment_repositories_test.dart`; fixtures `cashAccountJson` (copied from api-examples
  `GET /api/v1/cash-accounts`), `sampleCashAccount`, `samplePaymentDraft`.
- Generated files (`*.freezed.dart`, `*.g.dart`) for the new freezed, json and riverpod declarations are **not
  produced yet**: build_runner was not run in this step, by instruction.

#### Deviations
1. The opening-balance limit check lives in one small shared function (`vendor_draft_validation.dart`) used by both
   use cases rather than duplicated.
2. Mirrored validation messages copy FluentValidation's default wording so client and server errors read the same.

#### Verification
Verify step run on 2026-11-21 (scoped to the vendors paths; other features were being built concurrently). The
first analyze reported 2 lint issues, which were fixed and re-checked. Actual output:

```
> C:\flutter\bin\dart.bat run build_runner build --force-jit
  ...
  Built with build_runner/jit in 38s; wrote 4 outputs.

> C:\flutter\bin\dart.bat format lib/features/vendors test/features/vendors
Formatted 101 files (0 changed) in 0.27 seconds.

> flutter analyze lib/features/vendors test/features/vendors      (first run)
   info - Unnecessary duplication of receiver - lib\features\vendors\presentation\pages\vendor_detail_page.dart:181:5 - cascade_invocations
   info - Sort directive sections alphabetically - lib\features\vendors\presentation\providers\vendors_providers.dart:12:1 - directives_ordering
2 issues found. (ran in 11.7s)
```

Fixes (inside the approved scope, logged as deviations): `vendor_detail_page.dart` `_recordPayment` now cascades on
`ScaffoldMessenger.of(context)` directly instead of through a local; `vendors_providers.dart` imports
`get_vendor_cash_accounts.dart` before `get_vendor_ledger.dart`. No behaviour change.

```
> C:\flutter\bin\dart.bat format lib/features/vendors test/features/vendors
Formatted 101 files (0 changed) in 0.23 seconds.

> flutter analyze lib/features/vendors test/features/vendors
Analyzing 2 items...
No issues found! (ran in 3.4s)

> flutter test test/features/vendors
...
00:34 +159: .../vendor_pages_test.dart: Record vendor payment a viewer is not offered Record payment
00:34 +160: All tests passed!

> powershell -NoProfile -ExecutionPolicy Bypass -File .claude\skills\verify\check_boundaries.ps1
== cross-feature data/presentation/di imports (lib/features) ==
(end)
== shared/core importing feature data/presentation/di ==
(end)
== domain importing flutter/riverpod/dio (lib/**/domain) ==
(end)
== relative imports (lib) ==
(end)
PASS: no import-boundary violations.
exit code: 0
```

Grep checks in `lib/features/vendors`: no `/data/` imports in `presentation/pages` or `presentation/widgets`, no
`dart:io`, no `print(`, no `Dio(` / `SharedPreferences.getInstance(` / `FlutterSecureStorage(` / `Connectivity(`.
The two `// ignore: one_member_abstracts` lines carry a same-line reason (allowed by `code-style.md`).

Not run: full-project `flutter analyze` / `flutter test` (other features in progress), `flutter build web` and
`flutter build windows` (no plugin, platform or pubspec change in this stage), iOS/macOS (cannot build on Windows).
Live API not checked (no running backend or signed-in session in this step). The review of this money stage was a
self-review; no independent reader was available.

## 5. Review findings round (2026-11-21)

Two findings from the 2026-11-21 code review. Each one was checked against the sources before any change.

| Finding | Verified? | Resolution |
|---|---|---|
| Edit vendor allows a second opening-balance correction without warning. Its note ("reverses the old opening entry ... History is kept") is false in that case | **Confirmed.** `VendorService.UpdateAsync` (line 81) calls `ReverseSourceAsync(VendorOpening, v.Id, ...)`, but line 85 posts the correction with source id `Guid.NewGuid()`. `LedgerPostingService.ReverseSourceAsync` (lines 134-136) matches only `SourceId == sourceId && !IsReversed && ReversesEntryId == null`, so a second update leaves the first correction live and adds another credit | **Fixed with a warning only, no client-side ledger rule.** New domain check `hasUnreversibleOpeningCorrection` (`vendor_rules.dart`): a live `OpeningBalance` entry of source `VendorOpeningBalance` whose source id is not the vendor id. The check uses the source id, not the description text. New provider `vendorOpeningAlreadyCorrected(vendorId)` reads it from the all-dates statement. Edit vendor's note (`vendorEditNote` in `vendor_dialogs.dart`) now says the reversal applies only once. It warns when a correction already exists, and cautions while the check is loading or has failed. The opening fields stay editable: making them read-only needs the user's approval (open question 5) |
| Tracker and vendor README contradict what was built on 2026-11-21 | **Confirmed** for both files | Vendor README corrected (this task owns it). The tracker `docs/features/README.md` is outside this task's file ownership and was **not edited**; the exact changes are reported as a follow-up |

### 5.1 Changes
- `lib/features/vendors/domain/entities/vendor_ledger_entry.dart`: `vendorOpeningSource` constant.
- `lib/features/vendors/domain/vendor_rules.dart`: `hasUnreversibleOpeningCorrection`, and a corrected
  `openingEntryPosted` doc.
- `lib/features/vendors/presentation/providers/vendor_read_providers.dart`: `vendorOpeningAlreadyCorrected`.
- `lib/features/vendors/presentation/pages/vendor_dialogs.dart`: `vendorEditNote` replaces the false note.
- `lib/features/vendors/presentation/widgets/vendor_form_fields.dart`: corrected the `draftOf` doc.
- Tests: `domain/vendor_rules_test.dart` (5), `presentation/providers/vendor_providers_test.dart` (3),
  `presentation/pages/vendor_pages_test.dart` (3: no false promise, warning after a correction, caution when the
  statement fails), fixtures `openingEntry` and `correctedOpeningEntries`.

### 5.2 Open questions (added)
5. **Money-blocking, for the user and the API owner:** should the API reverse the live corrected opening entry, for
   example by reusing the vendor id as source id or by reversing every live `VendorOpeningBalance` entry for the
   vendor? Until that is fixed, should the app make the opening balance and date read-only after one correction?
   The app currently warns only.
6. Vendor payments have no void endpoint (unchanged from §4.1 Q3).
7. There is no directory-level vendor picker for Record payment (01-ui.md §4.1 Q1).
#### Verification (2026-11-21, after the review fixes)
Scoped to the vendors paths (other features were being changed concurrently). Actual output:

```
> C:\flutter\bin\dart.bat run build_runner build --force-jit
  ...
  Built with build_runner/jit in 29s; wrote 22 outputs.

> C:\flutter\bin\dart.bat format lib/features/vendors test/features/vendors
Formatted 101 files (0 changed) in 0.23 seconds.

> flutter analyze lib/features/vendors test/features/vendors
Analyzing 2 items...
No issues found! (ran in 6.1s)

> flutter test test/features/vendors
...
00:21 +170: .../vendor_views_test.dart: VendorDetailView selecting a tab reports it
00:21 +171: All tests passed!

> powershell -NoProfile -ExecutionPolicy Bypass -File .claude\skills\verify\check_boundaries.ps1
== cross-feature data/presentation/di imports (lib/features) ==
(end)
== shared/core importing feature data/presentation/di ==
(end)
== domain importing flutter/riverpod/dio (lib/**/domain) ==
(end)
== relative imports (lib) ==
(end)
PASS: no import-boundary violations.
exit code: 0
```

The 22 build_runner outputs cover the whole project (other agents' changes included); the vendors output is the new
`vendorOpeningAlreadyCorrectedProvider` in `vendor_read_providers.g.dart`. Not run: full-project analyze and test,
web and Windows builds, live API. The 160 → 171 test count is 11 new tests (5 rule, 3 provider, 3 page).
