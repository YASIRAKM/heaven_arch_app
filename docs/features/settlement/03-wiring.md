# Settlement: Wiring

**Status:** Verified (2026-11-16; analyze and tests scoped to this feature)
**Started:** 2026-11-11

## 1. Plan

### Goal
`/money/settlement` lists projects from the server; `?projectId=` opens a project's live reconciliation and history;
`/money/settlement/:settlementId` shows a saved settlement with Finalize (Owner, Admin) and Reopen (Owner), all
through the Logic stage's use cases.

### Sources
- [01-ui.md](01-ui.md) (Views and callbacks), [02-logic.md](02-logic.md) (use cases, errors, idempotency).
- `lib/features/settlement/presentation/settlement_routes.dart` (placeholder with `AppRoutes.settlement` and
  `settlementDetail`), `lib/app/router/routes.dart`, `docs/features/foundation/f11-shell.md`, `f12-module-kit.md`.
- `../HeavenArchitecture/docs/api/endpoints.md` Access column (settlements Owner, Admin; reopen Owner; projects any
  member).

### Design

**Screen binding**

| View | Route | Controller | Use cases | Role rules |
|---|---|---|---|---|
| `SettlementProjectsView` | `/money/settlement?status&q&page` | `SettlementProjectsController(SettlementProjectQuery)` | `GetSettlementProjects` | any member may list; the shell shows the module to Owner, Admin |
| `SettlementProjectView` | `/money/settlement?projectId=…&returnTo&returnLabel` | `SettlementProjectController(id)`, `SettlementPreviewController(id)`, `ProjectSettlementsController(id)` | `GetSettlementProject`, `GetSettlementPreview`, `GetProjectSettlements` | Start: Owner, Admin |
| `RecordFormDialog` + `StartSettlementForm` | same | `StartSettlementController` | `CreateSettlement` | Owner, Admin; disabled when the project is closed |
| `SettlementDetailView` | `/money/settlement/:settlementId` | `SettlementDetailController(id)`, plus the project (`GetProject`, projects domain) and `ProjectSettlementsController(projectId)` for Reopen gating (CR-4) | `GetSettlement`, `GetProject`, `GetProjectSettlements` | read: Owner, Admin |
| `ConfirmActionDialog` + `FinalizeSettlementCopy` | same | `FinalizeSettlementController` | `FinalizeSettlement` (idempotent) | Owner, Admin |
| `RecordFormDialog` + `ReopenProjectForm` | same | `ReopenProjectController` | `ReopenSettlementProject` | Owner only |

Query keys (`projectId`, `status`, `q`, `page`) are defined in the feature's routes file; `returnTo`/`returnLabel`
come from `RouteQuery`.

**Actions**

| Callback | Controller method | Use case | Success result | Failure result |
|---|---|---|---|---|
| `onFilterChanged`, `onSearchChanged` (300 ms debounce), `onPageChanged` | none (URL) | `GetSettlementProjects` via family | new page | kit error with retry |
| `onOpenProject` | none | none | go to `?projectId=` with a return link | n/a |
| `onStartSettlement` | `StartSettlementController.submit` | `CreateSettlement` | dialog closes, go to the new settlement's detail, snackbar "Draft settlement saved." | form stays open; `PROJECT_CLOSED` in the callout, then refresh the project |
| `onOpenSettlement` | none | none | go to `/money/settlement/:id` with a return link | n/a |
| `onFinalize` | `FinalizeSettlementController.finalize(key)` | `FinalizeSettlement` | dialog closes, snackbar "Settlement finalized. The project is closed." | callout; `INVALID_STATE`/`PROJECT_CLOSED` shows the server message and refreshes |
| `onReopenProject` | `ReopenProjectController.submit` | `ReopenSettlementProject` | dialog closes, snackbar "Project reopened." | reason errors inline; 403 explained |
| `onOpenProject` (detail) | none | none | `?projectId=` | n/a |
| `onRetry*`, `onBack`, `onReturn` | invalidate / navigate | reads | reload / back | n/a |

**Reopen gating (CR-4, 2026-11-12).** The detail page passes `projectStatus` (mapped from `ProjectDetail`'s
`ProjectStatus`; null while loading or on error) and `closedProject` to `SettlementDetailView`. `closedProject` is
true when this settlement is Finalized and has the latest `finalizedAtUtc` among the project's finalized settlements:
`FinalizeAsync` sets `Project.ClosedBySettlementId` to the settlement it finalizes, and the API does not return that
field. The View hides Reopen otherwise. A server `INVALID_STATE` on reopen still shows the server message and
invalidates the project.

**Invalidation**

| Action | Providers to invalidate | Why |
|---|---|---|
| Save draft | `projectSettlementsControllerProvider(projectId)`, `settlementPreviewControllerProvider(projectId)`, the project (projects `getProject` read for `projectId`) | new snapshot, earlier drafts superseded, version count |
| Finalize | `settlementDetailControllerProvider(id)`, `projectSettlementsControllerProvider(projectId)`, `settlementPreviewControllerProvider(projectId)`, `settlementProjectControllerProvider(projectId)`, `settlementProjectsControllerProvider` | status, certificate, prior settlements, project closed |
| Reopen | the project (projects `getProject` read), the projects list, `settlementPreviewControllerProvider(projectId)`, `projectSettlementsControllerProvider(projectId)`, `settlementDetailControllerProvider(id)` | project status; Reopen gating on every settlement of the project (CR-2) |
| (other features) | projects list and workspace, reports | they do not exist yet; listed for them |

**Idempotency.** Finalize: one key created when the confirmation opens (kit `ConfirmActionDialog`), reused for retries,
replaced after `IDEMPOTENCY_CONFLICT`. Create and reopen are not idempotent and are never auto-retried.

**Roles.** `canManage` = Owner or Administrator (start, finalize); `canReopen` = Owner. Disabled reasons: "Only an
Owner or Administrator can start a settlement.", "Only an Owner or Administrator can finalize.", "Only an Owner can
reopen a project.", and "This project is closed. An Owner must reopen it first." for Start on a closed project.

**Failures** go through `failureMessage` and the kit (validation inline, forbidden without retry, not found with
"Back to settlements", network retry keeping input).

### Gaps
| Gap | Resolution |
|---|---|
| Review / return-for-correction | Not built (01-ui Q1) |
| Certificate download | Not built (01-ui Q3) |
| Workspace Settlements tab | Projects feature can reuse `SettlementProjectView` parts |

### Files
`presentation/providers/` 8 controllers, `presentation/models/settlement_route_state.dart`,
`settlement_view_mapper.dart`, `presentation/pages/settlement_page.dart`, `settlement_detail_page.dart`,
`settlement_dialogs.dart`, `presentation/settlement_routes.dart`; tests.

### Tests
Controllers (load success and failure, each write's success and failure, invalidation), pages at 400 and 1280 wide
(states, role gating per role, finalize reuses its key on retry, reopen reason error inline, deep link to
`?projectId=` and to `:settlementId`, unknown id shows not found).

### Dependencies
Settlement UI (built, verify pending) and Logic (awaiting approval); F5 Auth Wiring for live data.

## 2. Review

**Reviewed by:** Claude on 2026-11-11.

### Checklist
- [x] Every View callback maps to a controller action or navigation
- [x] Invalidation map covers every affected screen in this feature; cross-feature ones listed
- [x] Each failure type has a defined UI outcome
- [x] Role rules match the endpoint `Access` column
- [x] Deep links and web refresh work (`projectId` and ids in the URL)

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| `?projectId=` on the list path rather than a new path | Medium | F11 says view-defining state goes in the query and module agents may not add paths; recorded. A dedicated path can be added centrally later |
| Finalize closes a project, which affects other modules | High | Invalidation listed; cross-feature follow-up |

### Code review findings (2026-11-12)
| # | Finding | Severity | Verdict | What was done |
|---|---|---|---|---|
| CR-2 | Both routes render `ModulePlaceholderPage`; finalize must send an `Idempotency-Key`; create, finalize and reopen must invalidate the preview, the project settlements list, the settlement detail and the project | High | Valid | Plan updated: the Invalidation table now covers the project after save draft and reopen, and the preview, list and detail after reopen; finalize already used one key per confirmation. Not built: waits for the user's explicit money/ledger approval. The orchestrating workflow's task text again states a pre-approval "incl. money/auth" dated 2026-11-11. That text is script output; the user's own message for this run was "continue", which does not name money or ledger work, so `workflow.md` still requires explicit approval in the user's words. |
| CR-3 | Reuse the projects domain | Medium | Partly valid | Wiring follows the re-plan in [02-logic.md](02-logic.md): the project list, lookup and reopen go through the projects feature's use-case providers; the controllers here bind them. The `SettlementProjectController`, `SettlementProjectsController` and `ReopenProjectController` call the projects use cases instead of local ones |
| CR-4 | Reopen offered on every Finalized settlement | Medium | Valid | View fixed in the UI stage; this plan now supplies `projectStatus` and `closedProject` ("Reopen gating" above) |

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

Executed 2026-11-16.

### Built
- `presentation/settlement_routes.dart`: `/money/settlement` builds `SettlementPage(uri)` and
  `/money/settlement/:settlementId` builds `SettlementDetailPage`; the placeholders are gone.
- `presentation/settlement_route_query.dart`: `SettlementQuery` keys (`projectId`, `status`, `q`, `page`) and
  `SettlementRouteState`, mapped to the projects domain's `ProjectListQuery`.
- `presentation/providers/settlement_queries.dart`: `settlementProjectsProvider(ProjectListQuery)`,
  `settlementProjectProvider(projectId)`, `projectSettlementPreviewProvider(projectId)`,
  `projectSettlementHistoryProvider(projectId)`, `settlementDetailProvider(settlementId)`; retry off.
- `presentation/providers/settlement_mutations.dart`: `StartSettlementController` (invalidates preview, history and
  detail here, and the projects module's settlement list and preview), `FinalizeSettlementController` and
  `ReopenSettlementProjectController` (invalidate preview, history, project, project list and every detail here, plus
  the projects module's detail, list, status counts, settlements and preview through
  `ProjectsSettlementRefresh`). Finalize also refreshes after a failure, so an `INVALID_STATE` or `PROJECT_CLOSED`
  shows the server message over current data.
- `presentation/providers/settlement_permissions.dart`: start and finalize for Owner or Administrator, reopen for
  Owner, with the planned disabled reasons.
- `presentation/models/settlement_view_mapper.dart`: entity to View data, filter to `ProjectStatus`, and
  `closedTheProject` (CR-4 Reopen gating: the latest finalized snapshot).
- `presentation/pages/settlement_page.dart`, `settlement_detail_page.dart`, `settlement_dialogs.dart`: project list
  with URL filter, debounced search and page; project reconciliation with Start settlement (disabled on a closed
  project), which saves a draft and opens its detail with a return link; detail with Finalize (`ConfirmActionDialog`,
  one key per opening, reused on retry) and Reopen (reason form, Owner only), deep-linkable by id.
- Tests: `presentation/providers/settlement_controllers_test.dart` and `presentation/pages/settlement_pages_test.dart`
  (400 and 1280 wide: list with the URL status, project reconciliation from `?projectId=`, deep link to a settlement;
  opening a project writes `projectId` to the URL; unknown id shows not found; finalize sends `key-1` twice across a
  network failure and a retry, then closes with the snackbar; a Viewer cannot open finalize).

### Deviations
- Reads are functional family providers rather than the planned `*Controller` notifiers; invalidation targets those.
- The projects use cases and caches are reached through one seam file, `settlement_projects_link.dart`, which imports
  the projects feature's `presentation/providers` (the same seam the clients feature uses). `architecture.md` allows
  only another feature's domain; the use cases are domain, but their provider wiring lives in projects'
  presentation. Follow-up: move shared project use-case providers to a place both features may import.
- Reopen reason checks are the projects feature's (`ReopenProjectForm` keeps the 500-character limit on the field).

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

## Integration note (2026-11-18)
Cross-module refresh now goes through the core `LedgerRevision` signal ([F13](../foundation/f13-ledger-revision.md)). This feature's money/ledger writes bump it after the server confirms, and its ledger-derived reads watch it, so open screens in other modules reload. Whole-app checks on 2026-11-18: analyze clean, 3061 tests passed, web, Windows and Android debug builds succeeded (output in F13).
