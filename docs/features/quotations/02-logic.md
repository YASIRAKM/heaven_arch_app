# Quotations: Logic

**Status:** Verified
**Started:** 2026-11-11

## 1. Plan

### Goal
Typed, tested domain and data layers for every Quotations endpoint the module's screens and flows need: list a
project's quotations, read one, read templates, pick a project, create, edit a draft, submit, approve (idempotent),
reject with a reason and revise, plus a labelled totals preview for the builder.

### Sources
- `../HeavenArchitecture/docs/api/endpoints.md` §1 (auth), §2 (roles and the Access column), §3 (envelope, error codes,
  formats, idempotency), §4 (posting rules: "Approve quotation (once per version) + QuotationApproved"; calculations;
  lifecycle "Draft → Submitted → Approved | Rejected. `revise` creates a new Draft version"), §6.2 (Projects,
  Quotation Templates, Quotations tables).
- `../HeavenArchitecture/docs/api/openapi.json`: `QuotationDto`, `QuotationSummaryDto`, `QuotationRequest`,
  `QuotationPhaseRequest`, `QuotationLineRequest`, `QuotationDecisionRequest`, `RejectQuotationRequest`,
  `QuotationTemplateDto`, `ProjectDto`.
- `../HeavenArchitecture/docs/api/api-examples.json`: `GET /quotation-templates`, `POST /projects/{projectId}/quotations`,
  `GET /quotations/{quotationId}`, `PUT`, `submit`, `approve` (numbers arrive as `212700` and `212700.0`),
  `GET /projects/{projectId}/quotations`, `revise`, `GET /projects`.
- `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Quotations/QuotationContracts.cs`: DTOs, requests,
  `QuotationLineRequestValidator` (itemNo ≤ 20, description required ≤ 500, labour and material 0 to 1,000,000,000),
  `QuotationPhaseRequestValidator` (name required ≤ 200, at least one line), `QuotationRequestValidator` (title required
  ≤ 200, `validUntil` ≥ `quotationDate`, notes ≤ 2000, phases required unless `useDefaultTemplate`),
  `RejectQuotationRequestValidator` (reason required ≤ 500), `QuotationDecisionRequestValidator` (notes ≤ 1000).
- `.../Features/Quotations/QuotationService.cs`: `ListForProjectAsync` (unpaged, ordered by number then version),
  `CreateAsync`/`UpdateAsync` (`EnsureProjectOpenAsync` → `PROJECT_CLOSED`; `EnsureCanEdit`), `SubmitAsync`,
  `ApproveAsync` (idempotent by state; supersedes and reverses the earlier approved version; second approved Initial →
  `INVALID_STATE`), `RejectAsync`, `ReviseAsync` (open revision exists → `INVALID_STATE`), `PdfAsync`.
- `../HeavenArchitecture/src/HeavenArchitecture.Api/Controllers/QuotationsController.cs` (policies,
  `[Idempotent]` on approve, `revise` returns 201), `ProjectsController.cs` (`GET`/`POST /projects/{id}/quotations`,
  `GET /projects` paged with `search`).
- `../HeavenArchitecture/src/HeavenArchitecture.Domain/Enums/Enums.cs`: `QuotationKind { Initial, Additional }`,
  `QuotationStatus { Draft, Submitted, Approved, Rejected, Superseded, Closed }`,
  `QuotationPhaseKind { Construction, DesignPermission }`.
- `.../Domain/Calculations/QuotationCalculator.cs` (`Calculate`, `DefaultQuotationTemplate`, `QuotationLifecycle`),
  `Money.cs` (`Round`: 2 places, half away from zero).
- `../HeavenArchitecture/tests/HeavenArchitecture.UnitTests/QuotationAndBillTests.cs`: parity values
  (212,700 / 415,000 / 28,500 / 443,500 / 656,200; RCC Belt 24,000 + 42,000 = 66,000; design phase 28,500, labour 0).
- This repo: `lib/core/network/api_client.dart`, `api_envelope.dart`, `query_parameters.dart`,
  `api_request_options.dart`, `lib/core/usecase/paged.dart`, `idempotency_key.dart`, `lib/core/json/*`,
  `lib/core/error/*`, `.claude/rules/dotnet-to-flutter.md`, `port-dotnet-logic` skill and `references/contract-mapping.md`.

### Endpoints in scope
| Method and path | Access | Request | Response | Idempotent | Error codes | Use case |
|---|---|---|---|---|---|---|
| GET `projects/{projectId}/quotations` | any member | none | `QuotationSummaryDto[]` (unpaged) | n/a | 401, 404 | `GetProjectQuotations` |
| GET `quotations/{quotationId}` | any member | none | `QuotationDto` | n/a | 401, 404 | `GetQuotation` |
| GET `quotation-templates` | any member | none | `QuotationTemplateDto[]` | n/a | 401 | `GetQuotationTemplates` |
| GET `projects?search&page&pageSize` | any member | paging | `Paged<ProjectDto>` (only id, name, clientName read) | n/a | 400, 401 | `SearchQuotationProjects` |
| POST `projects/{projectId}/quotations` | Owner, Admin | `QuotationRequest` | `QuotationDto` (201) | no | 400 `VALIDATION_ERROR`, `BUSINESS_RULE_VIOLATION`; 403; 404; 409 `PROJECT_CLOSED` | `CreateQuotation` |
| PUT `quotations/{quotationId}` | Owner, Admin | `QuotationRequest` | `QuotationDto` | no | 400; 403; 404; 409 `INVALID_STATE`, `PROJECT_CLOSED` | `UpdateQuotation` |
| POST `quotations/{quotationId}/submit` | Owner, Admin | none | `QuotationDto` | no | 403; 404; 409 `INVALID_STATE` | `SubmitQuotation` |
| POST `quotations/{quotationId}/approve` | Owner, Admin | `QuotationDecisionRequest` | `QuotationDto` | **yes** (`Idempotency-Key`, also by state) | 400; 403; 404; 409 `INVALID_STATE`, `PROJECT_CLOSED`, `IDEMPOTENCY_CONFLICT` | `ApproveQuotation` |
| POST `quotations/{quotationId}/reject` | Owner, Admin | `RejectQuotationRequest` | `QuotationDto` | no | 400; 403; 404; 409 `INVALID_STATE` | `RejectQuotation` |
| POST `quotations/{quotationId}/revise` | Owner, Admin | none | `QuotationDto` (201) | no | 403; 404; 409 `INVALID_STATE`, `PROJECT_CLOSED` | `ReviseQuotation` |
| GET `quotations/{quotationId}/pdf` | any member | none | `application/pdf` | n/a | 404 | **Out of scope** (see open questions) |

All errors go through `guard()` → `mapErrorToFailure`, which already maps every code above by `error.code`
(`lib/core/error/error_mapper.dart`). 429 (`RATE_LIMITED`) and 5xx are also mapped there.

### Rule classification (`dotnet-to-flutter.md`)
| Rule | Classification | Reason |
|---|---|---|
| Totals (line = labour + material; phase subtotals; construction labour, construction material, design fees, grand total) | **Preview** in the builder, server value once saved | UX §4.8 asks for visible subtotals while building; parity-tested against C# values |
| Field limits and required fields from the validators above | Mirrored validation in the builder form | Fast feedback; the server still decides and its `fields` are shown |
| Lifecycle (`EnsureCanEdit/Submit/Decide/Revise`) | Server only; UI uses it only to choose which actions to show | Status transitions are server-owned |
| Approval posting, supersede and reversal, one approved Initial per project, open-revision check, project closed | Server only | Ledger rules |
| Document number and version | Server only | Never sent |

### Status transitions
| From | Action | To | Role |
|---|---|---|---|
| (none) | Create | Draft | Owner, Admin |
| Draft | Edit (PUT) | Draft | Owner, Admin |
| Draft | Submit | Submitted | Owner, Admin |
| Submitted | Approve | Approved (earlier approved version of the same root → Superseded, credit reversed) | Owner, Admin |
| Submitted | Reject (reason) | Rejected | Owner, Admin |
| Submitted, Approved, Rejected | Revise | new Draft version; a Submitted or Rejected source → Superseded; an Approved source stays in force | Owner, Admin |
| Superseded, Closed | none | | |

### Design
- **Enums (domain):** `QuotationKind {initial, additional, unknown}`, `QuotationStatus {draft, submitted, approved,
  rejected, superseded, closed, unknown}`, `QuotationPhaseKind {construction, designPermission, unknown}`. Pure Dart.
  Wire mapping lives in `data/models/quotation_wire_enums.dart` (PascalCase converters with an unknown fallback), so
  the domain needs no `json_annotation`.
- **Entities (`@freezed`, no JSON):** `QuotationLine`, `QuotationPhase`, `Quotation` (every `QuotationDto` field),
  `QuotationSummary`, `QuotationTemplate`, `QuotationProject` (id, name, client name), and the write shape
  `QuotationDraft` / `QuotationPhaseDraft` / `QuotationLineDraft`. Money is `Decimal`; dates are `DateTime.utc` date
  only; `*Utc` stay UTC.
- **Preview:** `domain/calculations/quotation_preview_calculator.dart` → `QuotationTotalsPreview` and
  `QuotationPhaseTotalsPreview`. Rounds like `Money.Round`. It does not throw: empty or negative input is the form's and
  the server's concern.
- **Repository:** `QuotationsRepository` (one interface, ten methods, all `FutureEither`). Read and write could be
  split, but one feature page uses both, so one interface is simpler.
- **Data:** freezed + json models with `toEntity()`; request models built from drafts; `QuotationsRemoteDataSource`
  (interface + `Impl` over `ApiClient`, envelopes unwrapped with `unwrapObject`/`unwrapData`/`unwrapPaged`);
  `QuotationsRepositoryImpl` with `guard()`.
- **Idempotency:** `ApproveQuotation` requires an `IdempotencyKey`; the data source sends it through
  `ApiRequestOptions(idempotencyKey:)`. The key is created per intent by the dialog (`RecordFormDialog` /
  `IdempotencyKeyTracker`) and reused on retry.
- **Providers:** `presentation/providers/quotations_providers.dart` wires data source → repository → use cases and
  returns interfaces.

### Files
- Domain: `entities/quotation_kind.dart`, `quotation_status.dart`, `quotation_phase_kind.dart`, `quotation_line.dart`,
  `quotation_phase.dart`, `quotation.dart`, `quotation_summary.dart`, `quotation_template.dart`, `quotation_project.dart`,
  `quotation_draft.dart`, `quotation_phase_draft.dart`, `quotation_line_draft.dart`, `quotation_totals_preview.dart`,
  `quotation_phase_totals_preview.dart`; `calculations/quotation_preview_calculator.dart`;
  `repositories/quotations_repository.dart`; ten `usecases/`.
- Data: `models/quotation_wire_enums.dart`, `quotation_line_model.dart`, `quotation_phase_model.dart`,
  `quotation_model.dart`, `quotation_summary_model.dart`, `quotation_template_model.dart`, `quotation_project_model.dart`,
  `quotation_request_model.dart`, `quotation_phase_request_model.dart`, `quotation_line_request_model.dart`;
  `datasources/quotations_remote_data_source.dart`; `repositories/quotations_repository_impl.dart`.
- Presentation: `providers/quotations_providers.dart`.

### Tests
- Use cases: each delegates and returns the repository's `Either` unchanged (ten files).
- Preview calculator: C# parity values from `QuotationAndBillTests.cs`, rounding half away from zero, blank amounts.
- Models: real payloads from `api-examples.json` (`212700` and `212700.0` forms, nulls), unknown enum value, request
  JSON shape (camelCase, `yyyy-MM-dd`, numbers as numbers, PascalCase enums), `toEntity()`.
- Data source: paths, bodies, envelope unwrapping, `Idempotency-Key` sent on approve, malformed body throws.
- Repository: success → `Right(entity)`; `ServerException` with each relevant code → matching `Failure`;
  `NetworkException` → `NetworkFailure`.

### Dependencies
None new. Uses F1–F4, F6 (`ApiRequestOptions`, `IdempotencyKey`) and F8 (`Decimal`, converters), all Verified.

### Risks and open questions
- **Q1 (PDF):** `GET /quotations/{id}/pdf` needs a bytes response and a cross-platform save/share mechanism; neither
  exists in `core/`. Not built; the action is hidden. Needs a foundation decision.
- **Q2 (approver name):** the DTO has `approvedByUserId` only. Showing a name needs a member lookup the UX does not
  specify for this screen. Shown as "Recorded".
- **Q3 (cross-project list):** no `GET /quotations`. The Money list is project-scoped (see README Decisions). A
  cross-project review queue with business-wide "awaiting review" counts would need an API change.
- **Q4 (approval thresholds):** UX §8 lists quotation approval thresholds as an unconfigured policy. Nothing is
  enforced or assumed client-side; the API's `ManageOperations` policy is the only rule shown.
- Project list is capped at the API maximum page size (200) for the picker; more projects need typing a search term.

## 2. Review

**Reviewed by:** Claude on 2026-11-11. No independent subagent was available in this step; the sources were
re-opened and checked against the plan by the same agent. Recorded as a finding.

### Checklist
Common:
- [x] Every source was re-read, not assumed (contracts, service, controllers, enums, calculator, examples)
- [x] Nothing in scope is missing from the sources, and nothing is invented
- [x] Unspecified rules are questions, not guesses (Q1–Q4)
- [x] Fits `architecture.md`, `solid.md` and `riverpod.md`
- [x] Works on compact, medium and expanded, and on web (no `dart:io`; data layer is platform-neutral)
- [x] Test plan covers every required kind in `testing.md`

Logic:
- [x] Types match `openapi.json` and a real payload in `api-examples.json`
- [x] Money, quantity and rate use `Decimal`
- [x] No server-owned rule is reimplemented (only the labelled preview)
- [x] Each error code the endpoints can return is handled (shared mapper)
- [x] Idempotent writes identified from `endpoints.md` (approve only)
- [x] Any ported calculator has C#-generated parity values (from the C# unit tests)

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| No cross-project quotation list endpoint, though the Money screen is "cross-project review" in React | High | Project-scoped list with a project picker; Q3 raised |
| `QuotationDecisionRequest` body is nullable; approve must still send a JSON object for the idempotency body hash to be stable | Low | Always send `{ "notes": <string or null> }` |
| `revise` and `create` return 201, others 200; both carry the envelope | Low | Data source unwraps the body regardless of status |
| Template phases come in the request shape (no ids, no subtotals) | Low | Template model reuses the phase/line request models and maps to drafts |
| `RejectAsync` does not check project access or project-closed state server-side | Info | Not mirrored; UI shows reject only for Submitted and Owner/Admin |
| `only_throw_errors` lint forbids `throw failure` | Low | Controllers use `Future.error(failure)` |
| No independent subagent review | Low | Recorded; self-review only |

### Approval
**Approved:** pre-approved by user on 2026-11-11 (incl. money/auth), as stated in the orchestrating workflow's task
text. Note: the user request relayed verbatim to this step ("complete it with all claude skills i added") does not
itself name money or ledger changes, and `workflow.md` requires explicit approval naming them. Approve posts a project
ledger credit server-side, so this caveat is recorded and returned as an open question. Flutter only calls the
endpoint; no ledger logic is reimplemented.

## 3. Execution

### Changes
See the Files list above; all were added. No file outside `lib/features/quotations/`, `test/features/quotations/` and
`docs/features/quotations/` was touched.

### Deviations from plan
0. 2026-11-16 (review R3 in `03-wiring.md`): added `GetQuotationProject` and `QuotationsRepository.getProject`
   (`GET /projects/{projectId}`, any member; reads `data.project` of `ProjectDetailDto`), and `QuotationProject.isClosed`
   mapped from `ProjectDto.Status == "Closed"`, so the UI can mirror `LedgerPostingService.EnsureProjectOpenAsync`.
   Pre-approved by user on 2026-11-11 (incl. money/auth). Verified with the 2026-11-16 run recorded in `03-wiring.md`.
1. Use case parameter classes (`CreateQuotationParams`, `UpdateQuotationParams`, `ApproveQuotationParams`,
   `RejectQuotationParams`) live in their use case's file, next to the only class that takes them.

### Verification
Run by the serialized verify step on 2026-11-12, for the whole feature (UI, Logic and Wiring together), from
`C:\Users\yasir\projects\heavens_architecture`. Other features were being built at the same time, so `flutter analyze`
and `flutter test` were scoped to this feature's paths.

| Check | Result |
|---|---|
| Codegen `C:\flutter\bin\dart.bat run build_runner build --force-jit` | Pass: `Built with build_runner/jit in 22s; wrote 16 outputs.` (re-run after the retry fix: `wrote 6 outputs.`) |
| Format `C:\flutter\bin\dart.bat format lib/features/quotations test/features/quotations` | Pass: `Formatted 120 files (0 changed)` on the final run |
| `flutter analyze lib/features/quotations test/features/quotations` | Pass: `No issues found! (ran in 3.8s)` (first run: 23 lint issues, all fixed, see below) |
| Architecture boundaries (Grep in `lib/features/quotations`) | Pass: no `package:flutter/`, `riverpod` or `package:dio` in `domain/`; no `/data/` import in `presentation/pages` or `presentation/widgets`; no `dart:io`; no `print(`; no `Dio(`, `SharedPreferences.getInstance(`, `FlutterSecureStorage(` or `Connectivity(` |
| `flutter test test/features/quotations` | Pass: `00:30 +183: All tests passed!` (first run: `+176 -7: Some tests failed.`, fixed, see below) |
| Whole-project `flutter analyze` / `flutter test` | Not run: other features were mid-build in the same tree |
| `flutter build web` | Not run: no platform code, plugin or `pubspec.yaml` change |
| `flutter build windows` | Not run: no platform code, plugin or `pubspec.yaml` change |
| iOS and macOS | Not verified: cannot build on Windows |
| Live API check | Not checked against a live API |

Fixes made during verify (inside `lib/features/quotations` and `test/features/quotations` only):
1. Lints: `dart fix --apply` on both feature dirs (13 fixes: `omit_local_variable_types`,
   `specify_nonobvious_property_types`, `prefer_const_declarations`, `avoid_redundant_argument_values`,
   `unnecessary_lambdas`), then cascades by hand in `quotations_list_page.dart`, `quotation_builder_dialog.dart`,
   `quotation_mutation_controller_test.dart`, `quotation_queries_test.dart`, and a typed `<String, dynamic>{}` in
   `quotations_remote_data_source_test.dart`.
2. **Behaviour fix, `quotation_queries.dart`:** Riverpod 3 retries a failed provider with backoff by default, so a
   `Failure` never reached the error state (tests timed out with "disposed during loading state") and refused requests
   were repeated against the API. All four read providers now use `@Riverpod(retry: quotationsNoRetry)` (returns
   `null`), the same pattern as advances, attendance, clients and equipment. The screens offer Retry instead.
3. **Accessibility fix, `quotation_flow_steps.dart`:** each step's `Semantics` is now `container: true`, so "Step 1,
   Draft, current" is announced on its own instead of merging into the "Workflow stages" label.
4. Tests: the 400-wide list and detail page tests scroll to rows built lazily below the fold
   (`scrollUntilVisible`); the detail view test matches the numbered phase heading with `textContaining`.

Re-run by the serialized verify step on 2026-11-14 (no source changes since 2026-11-12; nothing needed fixing):
- Codegen: `Built with build_runner/jit in 4s; wrote 0 outputs.`
- Format: `Formatted 120 files (0 changed) in 0.25 seconds.`
- `flutter analyze lib/features/quotations test/features/quotations`: `No issues found! (ran in 5.0s)`
- Architecture boundary greps on `lib/features/quotations`: no matches (also no relative imports).
- `flutter test test/features/quotations`: `00:21 +183: All tests passed!`

### Follow-ups
- Q1–Q4 above.
- Move the feature-local `Future.error` unwrapping helper to `core/` if other features need the same.

### Approval update (2026-11-21)
Approved by user on 2026-11-19 (direct answer): money/ledger approval confirmed for quotation approval. Q1 (PDF) is
answered by user decision 3 (same date) and built as `DownloadQuotationPdf` in
[04-pdf-download.md](04-pdf-download.md).
