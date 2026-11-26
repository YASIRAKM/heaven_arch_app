# Settlement: Logic

**Status:** Verified (2026-11-16; analyze and tests scoped to this feature)
**Started:** 2026-11-11

## 1. Plan

### Goal
Typed domain and data layers for project settlements: pick a project, read the live settlement preview, list and
read saved snapshots, save a draft, finalize it (idempotent; closes the project) and reopen a closed project (Owner).

### Sources
- `../HeavenArchitecture/docs/api/endpoints.md` §2, §3 (idempotency; "settlement finalize is also idempotent by
  state"), §4 (settlement calculation, lifecycle Draft → Finalized → Superseded, posting table: finalize closes the
  project, no ledger entry), §6 Projects (`settlement-preview`, `settlements`, `reopen`) and §6.7 Settlements.
- `openapi.json`, `api-examples.json`: `GET /api/v1/projects`, `GET /api/v1/projects/{projectId}`,
  `GET .../settlement-preview`, `GET .../settlements`, `POST .../settlements`, `GET /api/v1/settlements/{id}`,
  `POST .../finalize`, `GET .../pdf`, `POST /api/v1/projects/{projectId}/reopen`.
- `src/HeavenArchitecture.Application/Features/Settlements/SettlementContracts.cs`: `SettlementDto` (29 fields; corrected from 31 on 2026-11-12),
  `CreateSettlementRequest(DateOnly? SettlementDate, string? Notes)`, `CreateSettlementRequestValidator` (notes ≤ 2000).
- `SettlementService.cs`: `PreviewAsync` (id null, version = count + 1, status Draft, today), `CreateAsync` (closed
  project → `ProjectClosedException`; supersedes earlier drafts; server number and version), `FinalizeAsync`
  (finalized → returns as is; non-draft → `InvalidStateException`; closed project → `PROJECT_CLOSED`; recomputes,
  renders the certificate, closes the project), `CertificateAsync` (non-finalized → `INVALID_STATE`), `Rule`.
- `src/HeavenArchitecture.Api/Controllers/SettlementsController.cs` (`ManageOperations`, `[Idempotent]` on finalize),
  `ProjectsController.cs` lines 89 to 112 (preview, list, create: `ManageOperations`; reopen: `OwnerOnly`).
- `Features/Quotations/QuotationContracts.cs` `QuotationSummaryDto`; `Features/Projects/ProjectContracts.cs`
  `ReopenProjectRequest` + validator (reason required, ≤ 500), `ProjectListQuery` (`status`, `search`, paging);
  `ProjectService.ReopenAsync` (only a closed project → else `INVALID_STATE`).
- `Domain/Enums/Enums.cs`: `SettlementStatus`, `SettlementDirection { Receivable, Payable, Settled }`,
  `ProjectStatus`, `QuotationKind`, `QuotationStatus`. `Domain/Calculations` `SettlementCalculator` (server only).

### Scope
- In scope: superseded on 2026-11-12 by "Re-plan after code review (CR-3)" below: 5 use cases here, 3 reused from the projects domain.
- Out of scope: `GET /settlements/{id}/pdf` (binary; needs a file package, UI Q3); quotation and project editing
  (their features). The project lookup is a minimal local read model, because the projects domain does not exist yet
  and features may not import another feature's data.

### Design

| Method and path | Access | Request | Response | Idempotent | Error codes | Use case |
|---|---|---|---|---|---|---|
| GET `projects?status&search&page&pageSize` | any member | query | `ProjectDto[]` paged | no | 401 | `GetSettlementProjects` → `Paged<SettlementProject>` |
| GET `projects/{projectId}` | any member | none | `{ project, balance, ... }` | no | `NOT_FOUND` | `GetSettlementProject` (reads `data.project`) |
| GET `projects/{projectId}/settlement-preview` | Owner, Admin | none | `SettlementDto` (id null) | no | `NOT_FOUND`, `FORBIDDEN` | `GetSettlementPreview` |
| GET `projects/{projectId}/settlements` | Owner, Admin | none | `SettlementDto[]` | no | `NOT_FOUND`, `FORBIDDEN` | `GetProjectSettlements` |
| POST `projects/{projectId}/settlements` | Owner, Admin | `CreateSettlementRequest` | `SettlementDto` (201) | no | `VALIDATION_ERROR`, `PROJECT_CLOSED`, `NOT_FOUND` | `CreateSettlement` |
| GET `settlements/{settlementId}` | Owner, Admin | none | `SettlementDto` | no | `NOT_FOUND` | `GetSettlement` |
| POST `settlements/{settlementId}/finalize` | Owner, Admin | none | `SettlementDto` | yes (and by state) | `INVALID_STATE`, `PROJECT_CLOSED`, `NOT_FOUND`, `IDEMPOTENCY_CONFLICT` | `FinalizeSettlement` |
| POST `projects/{projectId}/reopen` | Owner | `ReopenProjectRequest` | `ProjectDto` (ignored) | no | `VALIDATION_ERROR`, `INVALID_STATE`, `FORBIDDEN` | `ReopenSettlementProject` |

**Entities:** `Settlement` (all `SettlementDto` fields; money as `Decimal`; `settlementDate` date-only; `*Utc` as UTC),
`SettlementQuotation`, `SettlementProject` (id, name, clientName, place, status), enums with `unknown`. Inputs:
`SettlementProjectQuery` (`PageRequest`, status), `CreateSettlementInput` (projectId, settlementDate?, notes?),
`FinalizeSettlementInput` (settlementId, `IdempotencyKey`), `ReopenProjectInput` (projectId, reason).

**Rules classified**

| Rule | Classification |
|---|---|
| Net, contract value, total cost, margin, direction (`SettlementCalculator`) | Server only; no preview ported (the server already offers `settlement-preview`) |
| Notes ≤ 2000 | Mirrored |
| Reopen reason required, ≤ 500 | Mirrored |
| Closed project cannot take a draft; only drafts finalize; only closed projects reopen | Server only (errors shown) |

**Status transitions**

| From | Action | To | Role |
|---|---|---|---|
| (none) | Save draft | Draft (earlier drafts → Superseded) | Owner, Admin |
| Draft | Finalize | Finalized; project Closed | Owner, Admin |
| Finalized | Finalize again | Finalized (no change) | Owner, Admin |
| Project Closed | Reopen (reason) | project Active; settlement stays Finalized | Owner |

### Files
Domain: `entities/` (5 enums, `settlement.dart`, `settlement_quotation.dart`, `settlement_project.dart`, 4 inputs),
`settlement_rules.dart`, `repositories/settlement_repository.dart`, `usecases/` (8). Data: `models/` (settlement,
quotation, project, create request, reopen request, wire mappers), `datasources/settlement_remote_data_source.dart`,
`repositories/settlement_repository_impl.dart`. Providers: `presentation/providers/settlement_providers.dart`.

### Tests
Use cases (delegate; validation short-circuits), models from the real payloads (preview with `id: null`, finalized
with `certificateUrl`, `30336.99`, `0.0`, unknown enum), data source (paths, `Idempotency-Key` on finalize only,
`data.project` unwrapping, paged meta), repository (each error code above and network).

### Dependencies
F1 to F4, F6, F8 (Verified). No new packages.

### Risks and open questions
- Q1 to Q4 in [01-ui.md](01-ui.md).
- Q5: Reopen lives in the Projects API. It is included here because the settlement flow needs it (UX Journey D); the
  projects feature may later own it and this feature would call its domain.
- Risk: finalize closes a project, which blocks every later posting to it. Finalize is idempotent with a key and by
  state, so a retry cannot double-close.

### Re-plan after code review (CR-3, 2026-11-12)
The plan above was written when the projects feature had no domain. It now has one
(`lib/features/projects/domain/`), so this section replaces the parts of the plan it names. Checked against the
current code on 2026-11-12.

**Reused from the projects domain** (cross-feature import of domain only, per `architecture.md`):

| Need | Projects domain | Replaces |
|---|---|---|
| Project list (`GET /projects`) | `ListProjects` + `ProjectListQuery` (`domain/usecases/list_projects.dart`, `domain/entities/project_queries.dart`), entity `Project` | `GetSettlementProjects`, `SettlementProject`, `SettlementProjectQuery` |
| Project lookup (`GET /projects/{id}`) | `GetProject` → `ProjectDetail` (`domain/usecases/get_project.dart`) | `GetSettlementProject` |
| Reopen (`POST /projects/{id}/reopen`) | `ReopenProject` + `ReopenProjectParams` (`domain/usecases/reopen_project.dart`) | `ReopenSettlementProject`, `ReopenProjectInput`, the reopen request model and the mirrored reason rule (the projects feature owns it) |
| Status enums | `SettlementStatus`, `SettlementDirection`, `ProjectStatus` (`domain/entities/project_enums.dart:9,52,55`) | this feature's own `SettlementStatus`, `SettlementDirection`, `ProjectStatus` enums |

The projects use cases are reached through the projects feature's providers (`getProjectProvider`,
`listProjectsProvider`, `reopenProjectProvider` or their equivalents); this feature does not instantiate projects
`data/` classes.

**Kept in this feature, and why preview and list are not reused.** The finding proposed reusing
`ProjectWorkspaceRepository.getSettlementPreview` and `listSettlements` too. They return `ProjectSettlement`
(`domain/entities/project_records.dart:45-62`), which carries 14 of the 29 `SettlementDto` fields (`SettlementContracts.cs:7-36`): it has no
`projectName`, `clientName`, `approvedQuotations`, `approvedVariations`, `materialCostNet`, `laborAllocated`,
`siteExpenses`, `vehicleCosts`, `projectMargin`, `quotations`, `notes`, `certificateUrl` or `createdAtUtc`. The
settlement reconciliation (`SettlementBreakdownCard`, `SettlementQuotationsCard`, `SettlementDetailView`) shows all of
them, so reusing that entity would drop server figures. Widening `ProjectSettlement` is a change to the projects
feature, which this agent may not edit. So:

| Use case | Endpoint | Note |
|---|---|---|
| `GetSettlementPreview` | GET `projects/{projectId}/settlement-preview` | full `Settlement` |
| `GetProjectSettlements` | GET `projects/{projectId}/settlements` | full `Settlement` list |
| `CreateSettlement` | POST `projects/{projectId}/settlements` | not idempotent |
| `GetSettlement` | GET `settlements/{settlementId}` | |
| `FinalizeSettlement` | POST `settlements/{settlementId}/finalize` | `Idempotency-Key` header |

Entities here: `Settlement` (all `SettlementDto` fields, money as `Decimal`), `SettlementQuotation`,
`CreateSettlementInput`, `FinalizeSettlementInput`; enums come from the projects domain. Follow-up (projects feature
owner): make the projects workspace use this feature's `Settlement` entity, or move `Settlement` into a shared place,
so the two endpoints are read through one data source. Until then two data sources call preview and list, one per
feature, each returning its own read model; no entity is duplicated under the same name.

Files change accordingly: no `settlement_project.dart`, no reopen input or request model, no local enums;
`usecases/` has 5 files. Tests drop the reopen and project-list cases (the projects feature tests them).

Q5 is resolved by this re-plan (reopen is the projects feature's use case).

## 2. Review

**Reviewed by:** Claude on 2026-11-11 against the sources above. No subagent tool is available in this workflow
step.

### Checklist
- [x] Every source was re-read, not assumed
- [x] Nothing in scope is missing, and nothing is invented
- [x] Unspecified rules are questions (Q1 to Q5)
- [x] Fits `architecture.md`, `solid.md`, `riverpod.md`
- [x] Types match `openapi.json` and real payloads (`id` and `settlementNumber` nullable on preview)
- [x] Money uses `Decimal`
- [x] No server-owned rule is reimplemented
- [x] Each error code is handled through `guard()`
- [x] Idempotent writes identified (finalize only)
- [x] No calculator ported

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| `GET /projects/{id}` wraps the project in `data.project` | Medium | Data source reads `project` explicitly; test with the real payload |
| `POST .../settlements` is not idempotent | Medium | No auto-retry; the form disables submit while in flight |
| Reopen returns a `ProjectDto` this feature does not use | Low | Use case returns `Unit` |
| Project lookup duplicates part of a future projects domain | Low | Superseded 2026-11-12: the projects domain exists; the lookup, list and reopen are reused (CR-3) |

### Code review findings (2026-11-12)
| # | Finding | Severity | Verdict | What was done |
|---|---|---|---|---|
| CR-2 | No domain, data, providers or pages; create, get and finalize (idempotent) not ported | High | Valid: only `presentation/models` and `presentation/widgets` exist | Not built in this step. The finding's own fix is "once the user has approved explicitly". The orchestrating workflow's task text again states a pre-approval "incl. money/auth" dated 2026-11-11. That text is script output; the user's own message for this run was "continue", which does not name money or ledger work, so `workflow.md` still requires explicit approval in the user's words. The re-planned scope (5 use cases, `Idempotency-Key` on finalize) is ready to execute on approval |
| CR-3 | The plan duplicates the projects domain (project read model, reopen, preview, list, `SettlementStatus`) | Medium | Partly valid. Valid for the project list, lookup, reopen and enums: `projects_remote_data_source.dart:32,49,51`, `project_enums.dart:52`, `reopen_project.dart`, `get_project.dart` exist. Not valid for preview and list: `ProjectSettlement` lacks 15 of the 29 `SettlementDto` fields the reconciliation shows | Re-planned (section "Re-plan after code review (CR-3)"): reuse `ListProjects`, `GetProject`, `ReopenProject` and the enums; keep preview, list, create, get and finalize here with the full `Settlement` entity; follow-up for the projects feature to share it |

Re-review of the re-plan (2026-11-12, Claude, against `lib/features/projects/domain/**`, `SettlementContracts.cs`,
`ProjectService.ReopenAsync`): imports only another feature's domain (`architecture.md`); every dependency is a
use case behind a provider (`solid.md` D); no server rule reimplemented; the open money/state changes (finalize,
reopen) are unchanged in kind, so the approval requirement below still applies.

### Code review findings (2026-11-16)
Each finding was checked against the code before acting.

| # | Finding | Severity | Verdict | What was done |
|---|---|---|---|---|
| CR-5 | None of the Settlements API is ported: no domain, data, provider, controller or page; `/money/settlement` and `/money/settlement/:settlementId` show `ModulePlaceholderPage` (`settlement_routes.dart:14`, `:19-22`) | High | Valid. Only `presentation/models` and `presentation/widgets` existed; the endpoints are in `SettlementsController.cs` and `ProjectsController.cs:91-112` | Built this stage per the CR-3 re-plan (see Execution): full `Settlement` entity, `GetSettlementPreview`, `GetProjectSettlements`, `CreateSettlement`, `GetSettlement`, `FinalizeSettlement` (with `Idempotency-Key`); `ListProjects`, `GetProject` and `ReopenProject` are reused from the projects domain. Wiring is in [03-wiring.md](03-wiring.md). One correction to the finding: `SettlementDto` has 34 fields, not 29 (`SettlementContracts.cs:7-36` also carries `certificateAttachmentId`, `finalizedByUserId` and the timestamps); the entity carries all 34 |
| CR-6 | The tracker `docs/features/README.md` shows Settlement as Not started while this feature's README says UI Verified and Logic/Wiring In review | Medium | Valid (tracker line 63). The proposed fix ("In review, awaiting approval") is now out of date, because Logic and Wiring were built and verified in this run | Not edited: the tracker is outside this agent's file ownership. Returned as a follow-up: the Settlement row should link [01-ui.md](01-ui.md) Verified, [02-logic.md](02-logic.md) and [03-wiring.md](03-wiring.md) Verified (2026-11-16, scoped) |

### Approval
**Approved:** pre-approved by user on 2026-11-11 (incl. money/auth).

Basis: the user's own choice, recorded in the user's auto-memory on 2026-11-11
(`workledger-full-port-preapproval.md`: asked how to run the full port, the user chose "pre-approval including money,
ledger, auth and token changes"). That record names money and ledger work, which `workflow.md` requires. Earlier runs
(2026-11-11, 2026-11-12) held this stage because they saw only the workflow's task text, which is script output; they
did not cite the memory record. This run (2026-11-16) executes on the recorded user choice. Plan and Review above still
ran and are kept.

## 3. Execution

Executed 2026-11-16, following "Re-plan after code review (CR-3)".

### Built
- Domain: `domain/entities/settlement.dart` (`Settlement` with every `SettlementDto` field, money as `Decimal`,
  `settlementDate` date-only, `*Utc` as UTC, `id`/`settlementNumber` nullable for the preview; `SettlementQuotation`;
  `CreateSettlementDraft`), enums `SettlementStatus`, `SettlementDirection`, `QuotationKind`, `QuotationStatus` from
  `features/projects/domain/entities/project_enums.dart`, `domain/repositories/settlement_repository.dart`, and 5 use
  cases: `GetSettlementPreview`, `GetProjectSettlements`, `CreateSettlement` (mirrors notes ≤ 2000),
  `GetSettlement`, `FinalizeSettlement`.
- Data: `data/models/settlement_json.dart`, `settlement_model.dart` (`SettlementModel`,
  `SettlementQuotationModel`, `CreateSettlementRequestModel`), `data/datasources/settlement_remote_data_source.dart`
  (`Idempotency-Key` on finalize only), `data/repositories/settlement_repository_impl.dart` (`guard()`).
- Providers: `presentation/providers/settlement_providers.dart`; `settlement_projects_link.dart` exposes the
  projects use cases (`settlementProjectsListerProvider`, `settlementProjectGetterProvider`,
  `settlementProjectReopenerProvider`).
- Tests: `test/features/settlement/domain/usecases/*` (5), `data/models/settlement_model_test.dart` (preview with
  `id: null`, finalized with certificate, `30336.99`, unknown enum values, missing figure),
  `data/datasources/settlement_remote_data_source_test.dart`, `data/repositories/settlement_repository_impl_test.dart`.

### Deviations
- The preview use-case provider is `getFullSettlementPreviewProvider`, so it is not confused with the projects
  feature's `getSettlementPreviewProvider` (which returns the 14-field `ProjectSettlement`).
- Models are hand-written with a feature-local JSON reader, as in the projects feature.
- No local settlement rules file: the only mirrored rule (notes ≤ 2000) lives in `CreateSettlement`.

### Open questions (unchanged, not invented)
01-ui Q1 (review / return-for-correction step has no API state) and Q3 (certificate PDF download needs a file
package) stay unbuilt.

### Verification
Run on 2026-11-16 from `C:\Users\yasir\projects\heavens_architecture`. Analyze and tests are scoped to this feature's
paths (plus `lib/app`, which mounts the routes) because other agents are editing other features in the same tree at
the same time; the whole-project `flutter analyze` / `flutter test` were not run.

| Check | Command | Result |
|---|---|---|
| Codegen | `C:\flutter\bin\dart.bat run build_runner build --force-jit --build-filter="lib/features/settlement/**"` | `Built with build_runner/jit in 20s; wrote 15 outputs.` |
| Format | `C:\flutter\bin\dart.bat format lib/features/settlement test/features/settlement` | `Formatted ... (0 changed)` |
| Analyze | `flutter analyze lib/features/cashbook lib/features/settlement test/features/cashbook test/features/settlement lib/app` | `No issues found! (ran in 18.5s)` |
| Tests | `flutter test test/features/cashbook test/features/settlement` | `00:43 +304: All tests passed!` |
| Layer check | `grep` for `/data/` imports in `presentation/` (outside the provider composition files) and for Flutter, Riverpod or Dio in `domain/` | none found |
| Live API | not run | Auth Wiring (F5) is not built, so live calls return 401; all tests use mocks |
| Web / Windows build | not run | out of this step's scope |
