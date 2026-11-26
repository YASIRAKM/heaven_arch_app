# Materials & bills: Logic

**Status:** Verified 2026-11-14. Money/ledger use cases are built but not offered by any screen; they
await the user's explicit approval (Q1).
**Started:** 2026-11-11

## 1. Plan

### Goal
Typed domain and data layers for `/material-bills` and `/captures`, plus the vendor and project choices a bill needs,
with the API's validation rules mirrored for fast feedback, money as `Decimal`, paging through `Paged<T>`, and the
`Idempotency-Key` on the idempotent money writes.

### Sources
- `../HeavenArchitecture/docs/api/endpoints.md` §2 (roles), §3 (conventions), §4 (ledgers, posting rules, lifecycles),
  §6.3 (Material Bills, Captures).
- `docs/api/openapi.json` and `docs/api/api-examples.json` (`GET /material-bills/{billId}`, `GET /captures/{captureId}`
  and the write examples).
- `src/HeavenArchitecture.Application/Features/MaterialBills/MaterialBillContracts.cs` (DTOs, requests, validators),
  `MaterialBillService.cs` (state checks, duplicate number, archived vendor, closed project, return limit).
- `src/HeavenArchitecture.Application/Features/Captures/CaptureContracts.cs`, `CaptureService.cs`.
- `src/HeavenArchitecture.Api/Controllers/MaterialBillsController.cs`, `CapturesController.cs`, `FormHelpers.cs`.
- `src/HeavenArchitecture.Domain/Calculations/MaterialBillCalculator.cs`, `Money.cs`; `Domain/Enums/Enums.cs`.
- `src/HeavenArchitecture.Api/Middleware/ExceptionHandlingMiddleware.cs` (exception → code).
- `tests/HeavenArchitecture.UnitTests/QuotationAndBillTests.cs` (calculator vectors).

### Scope
- In scope: every `/material-bills` and `/captures` endpoint; vendor and project options (`GET /vendors`,
  `GET /projects`, first page at the maximum size of 200); the bill calculator as a labelled preview.
- Out of scope: expense capture confirmation with a cash account (equipment and cashbook own cash accounts; Q6);
  signed file downloads (Files API).

### Design
| Method and path | Access | Request | Response | Idempotent | Error codes | Use case |
|---|---|---|---|---|---|---|
| GET `material-bills` | any member | `MaterialBillListQuery` | paged `MaterialBillDto` | n/a | `VALIDATION_ERROR` | `GetMaterialBills` |
| GET `material-bills/{id}` | any member | | `MaterialBillDto` | n/a | `NOT_FOUND` | `GetMaterialBill` |
| POST `material-bills` | O, A, S | `MaterialBillRequest` | `MaterialBillDto` (Draft) | no | `VALIDATION_ERROR`, `NOT_FOUND` (vendor), `INVALID_STATE` (archived vendor), `PROJECT_CLOSED`, `DUPLICATE_RECORD`, `BUSINESS_RULE_VIOLATION` | `CreateMaterialBill` |
| PUT `material-bills/{id}` | O, A, S | `MaterialBillRequest` | `MaterialBillDto` (back to Draft) | no | as POST, plus `INVALID_STATE` (posted/voided) | `UpdateMaterialBill` |
| POST `material-bills/{id}/review` | O, A, S | | `MaterialBillDto` (Reviewed) | no | `INVALID_STATE`, `NOT_FOUND` | `ReviewMaterialBill` |
| POST `material-bills/{id}/post` | O, A | `PostMaterialBillRequest` | `MaterialBillDto` (Posted) | **yes** | `VALIDATION_ERROR` (`confirmedNetAmount` mismatch), `INVALID_STATE`, `PROJECT_CLOSED`, `IDEMPOTENCY_CONFLICT` | `PostMaterialBill` (**money; not offered, Q1**) |
| POST `material-bills/{id}/void` | O, A | `VoidMaterialBillRequest` | `MaterialBillDto` (Voided) | no | `VALIDATION_ERROR`, `NOT_FOUND` | `VoidMaterialBill` (ledger reversal only when posted) |
| POST `material-bills/{id}/returns` | O, A | `MaterialReturnRequest` | `MaterialBillDto` | **yes** | `VALIDATION_ERROR`, `INVALID_STATE` (not posted), `BUSINESS_RULE_VIOLATION` (exceeds remaining), `IDEMPOTENCY_CONFLICT` | `RecordMaterialReturn` (**money; not offered, Q1**) |
| POST `material-bills/{id}/attachments` | O, A, S | multipart `files` | `MaterialBillDto` | no, rate `uploads` | `FILE_UPLOAD_FAILED`, `INVALID_STATE` (voided), `RATE_LIMITED` | `AttachMaterialBillFiles` (no picker, Q3) |
| GET `captures` | O, A, S | `?state&mode&projectId&page&pageSize` | paged `CaptureDto` | n/a | | `GetCaptures` |
| GET `captures/{id}` | O, A, S | | `CaptureDto` | n/a | `NOT_FOUND` | `GetCapture` |
| POST `captures/images` / `pdfs` | O, A, S | multipart `files`, `target`, `projectId`, `vendorId` | `CaptureDto` | no, rate `uploads` | `FILE_UPLOAD_FAILED`, `NOT_FOUND`, `RATE_LIMITED` | `CaptureImages`, `CapturePdfs` (no picker, Q3) |
| POST `captures/voice` | O, A, S | multipart `audio?`, `transcript?`, context | `CaptureDto` | no, rate `uploads` | `VALIDATION_ERROR` (`audio`: neither given) | `CaptureVoice` |
| PUT `captures/{id}/review` | O, A, S | `ReviewCaptureRequest` | `CaptureDto` | no | `VALIDATION_ERROR` (`fields.*`), `INVALID_STATE` | `ReviewCapture` |
| POST `captures/{id}/confirm` | O, A | `ConfirmCaptureRequest` | `CaptureDto` | no | `INVALID_STATE` (not reviewed, rejected), `VALIDATION_ERROR` | `ConfirmCapture` (**money; not offered, Q1**) |
| POST `captures/{id}/reject` | O, A, S | `RejectCaptureRequest` | `CaptureDto` | no | `VALIDATION_ERROR`, `INVALID_STATE` (confirmed) | `RejectCapture` |
| POST `captures/{id}/reprocess` | O, A, S | | `CaptureDto` | no | `INVALID_STATE`, `PROCESSING_FAILED` | `ReprocessCapture` |
| GET `vendors`, GET `projects` | any member | page 1, size 200 | paged | n/a | | `GetVendorOptions`, `GetProjectOptions` |

**Status transitions**
| From | Action | To | Role |
|---|---|---|---|
| none | create | Draft | O, A, S |
| Draft, Reviewed | edit | Draft | O, A, S |
| Draft | review | Reviewed | O, A, S |
| Draft, Reviewed | post (confirm net) | Posted | O, A (money, Q1) |
| Draft, Reviewed | void | Voided (no ledger effect) | O, A |
| Posted | void | Voided (reversal entries) | O, A (money, Q1) |
| Posted | return | Posted (returns recorded) | O, A (money, Q1) |
| Processing, NeedsReview, Failed | review / reprocess / reject | NeedsReview / Rejected | O, A, S |
| reviewed capture | confirm | Confirmed + posted bill | O, A (money, Q1) |

**Rule classification**
- Server only: totals, posting, ledger effects, duplicate bill number, archived vendor, closed project, return limit,
  capture state checks, OCR.
- Preview: `MaterialBillCalculator` (`domain/calculations/`), shown in the editor as "Preview. The server calculates
  the saved net", with C# parity vectors.
- Mirrored validation (`BillEditorRules`): bill number required ≤ 60, category ≤ 100, site reference ≤ 200, notes ≤
  2000, at least one line, item name required ≤ 300, unit required ≤ 20, quantity and rate ≥ 0, freight, loading and
  other charges ≥ 0, rounding −100 to 100; reject and void reason required ≤ 500.

**Types**: money, quantity and rate `Decimal` via `DecimalConverter`; dates `DateOnlyConverter`; `*Utc` via
`UtcDateTimeConverter`; enums read as strings and mapped in `MaterialsWireEnums` with an `unknown` fallback; ids are
strings. Uploads use `MultipartBody` bytes (web safe).

**Shared logic**: `lib/features/materials/di/materials_providers.dart` wires data sources, repositories and use cases
and `MaterialBillsRevision` (a keep-alive counter every bill/capture write bumps, watched by every bill list, metric
and detail provider in both modules). Bills review imports these providers; they expose domain types only.

### Files
- `domain/entities/` (21 files), `domain/repositories/` (`material_bill_repository.dart`, `capture_repository.dart`,
  `material_lookup_repository.dart`), `domain/usecases/` (20), `domain/calculations/` (2).
- `data/models/` (16 incl. `materials_wire_enums.dart`), `data/datasources/` (3), `data/repositories/` (3).
- `di/materials_providers.dart`.

### Tests
Use case delegation (20 files), models from API example payloads (decimals, unknown enums, round trip, exact request
JSON), data sources (paths, query, idempotency key, multipart fields), repositories (each error code to its failure),
calculator parity vectors.

### Dependencies
F1 to F4, F6, F7, F8 (all Verified). F5 Auth for live calls (not built).

### Risks and open questions
- **Q1 (blocking money actions):** the user's own approval naming money/ledger work for: post bill, void a posted
  bill, record a return, confirm a capture. To approve, the user can reply: "Approved: materials and bills
  money/ledger actions (post, void posted, returns, capture confirm)."
- Q3: file picking (photos, PDFs, attachments) needs a package decision.
- Q6: expense capture confirm needs a cash account picker owned elsewhere.
- Not checked against a live API (F5 sign-in not built).

## 2. Review

**Reviewed by:** Claude on 2026-11-12 (no subagent available; self-review against the sources).

### Checklist
Common:
- [x] Every source was re-read, not assumed (contracts, services, controllers, calculator, middleware, examples)
- [x] Nothing in scope is missing from the sources, and nothing is invented
- [x] Unspecified rules are questions, not guesses
- [x] Fits `architecture.md`, `solid.md` and `riverpod.md` (domain is pure Dart; `capture_file.dart` uses only
  `dart:typed_data`)
- [x] Works on compact, medium and expanded, and on web (bytes uploads, no `dart:io`)
- [x] Test plan covers every required kind in `testing.md`

Logic:
- [x] Types match `openapi.json` and a real payload in `api-examples.json`
- [x] Money, quantity and rate use `Decimal`
- [x] No server-owned rule is reimplemented (calculator is a labelled preview only)
- [x] Each error code the endpoints can return is handled (shared mapper; repository tests per code)
- [x] Idempotent writes identified from `endpoints.md` (post, returns)
- [x] Any ported calculator has C#-generated parity values (`QuotationAndBillTests.cs`)

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| Post, void-posted, returns and capture confirm are money/ledger writes; approval came only from script text | High | Use cases kept (built by the earlier run) but no screen calls them; Q1 |
| `api-examples.json` reviewed capture can exist with `reviewedAtUtc` null | Medium | Confirm readiness keys on `reviewedAtUtc`, not on `reviewed != null` |
| Bills needs the same logic but may not import `data/` of another feature | Medium | Wiring in `materials/di/`; bills imports it (deviation from the strict reading of `architecture.md`, follow-up to move to a shared feature) |
| Capture confirm endpoint is not idempotent | Medium | Never auto-retried; recorded |
| Request numbers like `-0.5` and `5398.00` | Low | Sent as JSON numbers (`5398`, `-0.5`); tests assert exact JSON |
| No independent subagent review | Low | Self-review recorded |

### Approval
- Non-money scope (reads, drafts, review, captures, reject, reprocess, void of an unposted bill): covered by the user's
  request to complete the app, as recorded by the sibling modules on 2026-11-11, and the user's "continue" on
  2026-11-12.
- Workflow task text (script output, not the user's words): "Approved: pre-approved by user on 2026-11-11 (incl.
  money/auth)". Recorded as stated. Per `workflow.md`, money and ledger changes need the user's own approval naming
  them, so post, void-posted, returns and capture confirm are **not treated as approved** (Q1).

## 3. Execution

### Changes
Built by the earlier run on 2026-11-11 (timestamps 21:40 to 21:56; codegen run at 21:56):
- Domain: every file under `lib/features/materials/domain/`.
- Data: every file under `lib/features/materials/data/`.
- Wiring: `lib/features/materials/di/materials_providers.dart`.
- Tests: the 20 use case tests under `test/features/materials/domain/usecases/` (they referenced fixtures and mocks that
  did not exist yet).

Added on 2026-11-12:
- `test/features/materials/materials_mocks.dart`, `test/features/materials/fixtures/materials_fixtures.dart` (payloads
  from `api-examples.json`).
- `test/features/materials/data/models/materials_models_test.dart`,
  `data/datasources/materials_remote_data_sources_test.dart`,
  `data/repositories/materials_repositories_impl_test.dart`,
  `domain/calculations/material_bill_calculator_test.dart`.
- `get_material_bills_test.dart`: double to single quotes (lint).

### Deviations from plan
1. The earlier run built this layer before a plan or review was written, and built the money use cases without the
   user's approval. This doc records the plan and review afterwards. The money use cases were kept rather than
   deleted: they move nothing until a screen calls them, and none does. If the user does not approve, they can be
   removed in a follow-up.
2. `di/` instead of `presentation/providers/` for the composition root, so both modules share it (see Shared logic).

### Verification
| Check | Result |
|---|---|
| Format | Pass: `Formatted 208 files (0 changed)` on the final run |
| `flutter analyze` | Pass: `No issues found! (ran in 5.1s)` for `lib/features/{materials,bills}` and `test/features/{materials,bills}` |
| Architecture boundaries | Pass. Greps over `lib/features/materials`: no `package:flutter/`, Riverpod or Dio in `domain/`; no `/data/` import in `pages/` or `widgets/`; no `dart:io`, `print(`/`debugPrint(`, `Dio(`, `SharedPreferences.getInstance(`, `FlutterSecureStorage(`, `Connectivity(`; no `TODO`/`UnimplementedError` |
| `flutter test` | Pass. `flutter test test/features/materials`: `00:32 +118: All tests passed!` (first run: 4 failures, fixed, see below) |
| `flutter build web` | Not run: this step ran per-feature analyze and tests only; a whole-app build depends on features other agents are editing now |
| `flutter build windows` | Not run: same reason as web |
| iOS and macOS | Not verified: cannot build on Windows |
| Live API | Not checked: sign-in (F5) not built |

Verify step run 2026-11-14 (commands from `C:\Users\yasir\projects\heavens_architecture`):
- `C:\flutter\bin\dart.bat run build_runner build --force-jit`: first run `Built with build_runner/jit in 27s; wrote 0 outputs.` (all parts present); after the retry change below `Built with build_runner/jit in 27s; wrote 27 outputs.`
- `C:\flutter\bin\dart.bat format lib/features/materials lib/features/bills test/features/materials test/features/bills`: first `Formatted 208 files (35 changed)`, final `Formatted 208 files (0 changed)`.
- `flutter analyze lib/features/materials test/features/materials lib/features/bills test/features/bills`: first run `26 issues found.` (all `info` lints, no errors or warnings); final `No issues found! (ran in 5.1s)`.
- `flutter test test/features/materials`: final `00:32 +118: All tests passed!`.

Fixes made in the verify step (small corrections inside the approved scope):
1. Lints: `dart fix --apply` (null-aware elements, type annotations on wire enum maps, a tear-off, two `const`s); cascades for `container()..listen(...)` in the controller tests; a doc comment named `[scope]`, which is not in scope, now uses backticks.
2. Riverpod 3 retries a failed provider by default, so `materialsBillsPage(...).future` never completed with the 404 in the "loading to the failure" test (`disposed during loading state`), and in the app a 403/404/rate limit would be retried automatically, against `wiring.md`. Every read provider (`materialsBillsPage`, `materialsCapturesPage`, `materialsMetrics`, `materialVendorOptions`, `materialProjectOptions`, `materialBillForEdit`, `captureDetail`) now uses `@Riverpod(retry: noMaterialsRetry)` (defined in `presentation/providers/mutation_state.dart`); the page shows the failure with "Try again".
3. Page tests: at 400 px the bill rows are built lazily below the metrics and notes, so the compact test now scrolls to the row (`scrollUntilVisible`) and checks no exception. The capture detail test expected "Image capture", but the View titles it with the mode label ("Photo capture"); the test was wrong and now expects "Photo capture".

### Follow-ups
- Q1 approval; then wire post (with `ConfirmActionDialog` and its idempotency key), returns and capture confirm.
- Move the shared material bill logic to its own feature or `core/` when ownership allows.
- Q3 file picker; Q6 expense capture confirm.
