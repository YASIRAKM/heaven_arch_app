# Quotations: Wiring

**Status:** Verified
**Started:** 2026-11-11

## 1. Plan

### Goal
The quotations list, detail, builder and decision dialogs run on real data: reads through Riverpod providers backed by
the use cases, writes through one mutation controller that reports progress and failure as state, invalidates every
screen the write changes, shows success only after the server confirms, and offers each action only to the roles and
statuses the API allows.

### Sources
- `docs/features/quotations/01-ui.md` (Views, inputs, callbacks) and `02-logic.md` (use cases, endpoints, roles).
- `../HeavenArchitecture/docs/api/endpoints.md` §2 (roles; `ManageOperations` = Owner, Administrator), §6.2 Access
  column for the quotation routes, §4 posting rules (approve posts one project credit and supersedes the earlier
  approved version).
- `../HeavenArchitecture/src/HeavenArchitecture.Api/Controllers/QuotationsController.cs`, `ProjectsController.cs`
  (policies, `[Idempotent]` on approve), `.../Features/Quotations/QuotationService.cs` (`EnsureCanEdit`,
  `EnsureCanSubmit`, `EnsureCanDecide`, `EnsureCanRevise`, open-revision check, project closed).
- `../workledger-operations/src/components/ModulePage.tsx` (`getRowActions`, handoff), UX §2 (cross-module links return
  to the caller), §4.8, §6.
- This repo: `docs/features/foundation/f11-shell.md` (routing pattern for module agents), `f12-module-kit.md`,
  `lib/core/session/current_user_role.dart`, `lib/shared/search/global_search_controller.dart`,
  `lib/core/providers/core_providers.dart` (`idempotencyKeyGeneratorProvider`), `.claude/rules/wiring.md`.

### Scope
- In scope: `presentation/providers/quotation_queries.dart`, `quotation_list_search.dart`,
  `quotation_mutation_controller.dart`, `quotation_mutation_state.dart`; `pages/quotations_list_page.dart`,
  `quotation_detail_page.dart`, `quotation_dialogs.dart`; `quotations_routes.dart`, `quotations_query.dart`.
- Out of scope: routes outside `quotationsRoutes()` (paths already exist in `routes.dart`), the Project workspace tab
  (`projects` feature), the PDF action (Q1), the sign-in guard (Auth Wiring).

### Design

**Screen binding**
| View | Route | Controller / providers | Use cases | Role rules |
|---|---|---|---|---|
| `QuotationsListView` | `/money/quotations?projectId=&status=` (`AppRoutes.quotations`) | `quotationProjectOptionsProvider`, `projectQuotationsProvider(projectId)`, `quotationListSearchProvider`, `globalSearchControllerProvider`, `currentUserRoleProvider` | `SearchQuotationProjects`, `GetProjectQuotations` | Create only for Owner, Administrator |
| `QuotationDetailView` | `/money/quotations/:quotationId` (`AppRoutes.quotationDetail`) | `quotationDetailProvider(id)`, `projectQuotationsProvider(projectId)` for revisions, `currentUserRoleProvider` | `GetQuotation`, `GetProjectQuotations` | Every write only for Owner, Administrator; by status as below |
| `QuotationBuilderDialog` | dialog on list (create) and detail (edit) | `quotationMutationControllerProvider`, `quotationTemplatesProvider` | `CreateQuotation`, `UpdateQuotation`, `GetQuotationTemplates` | Owner, Administrator |
| Submit / Approve / Reject / Revise dialogs | dialogs on detail | `quotationMutationControllerProvider`, `idempotencyKeyGeneratorProvider` | `SubmitQuotation`, `ApproveQuotation`, `RejectQuotation`, `ReviseQuotation` | Owner, Administrator |

Status rules (`QuotationActionAvailability`, mirroring `QuotationLifecycle`): Draft → Edit, Submit; Submitted →
Approve, Reject, Revise; Approved and Rejected → Revise; Superseded, Closed, unknown → none. Revise is shown disabled
with a reason when another Draft or Submitted version with the same number exists (the server would refuse with
`INVALID_STATE`). The UI never treats these as enforcement.

**Actions**
| Callback | Controller method | Use case | Success result | Failure result |
|---|---|---|---|---|
| List `onProjectSelected`, `onFilterChanged` | none (URL) | | `goNamed(quotations, query: projectId, status)` | |
| List `onSearchChanged`, `onClearFilters` | `QuotationListSearch.update/clear` | | rows filtered locally (list is unpaged) | |
| List `onOpen` | none | | detail with `returnTo` = list location | |
| List `onCreate` | `create` | `CreateQuotation` | dialog closes, snackbar "Draft … saved. It has no ledger effect.", opens the new detail | builder stays open, input kept, top-level field errors inline, nested ones in the message |
| List `onRetry`, `onRetryProjects` | invalidate the provider | | reload | |
| Detail `onEdit` | `update` | `UpdateQuotation` | snackbar, detail refreshed | as create |
| Detail `onSubmit` | `submit` | `SubmitQuotation` | snackbar, refreshed | message in dialog |
| Detail `onApprove` | `approve(idempotencyKey)` | `ApproveQuotation` | snackbar "… approved. Project credit updated; no cash receipt was recorded." | message in dialog; retry reuses the key for equal notes; `IDEMPOTENCY_CONFLICT` resets it |
| Detail `onReject` | `reject(reason)` | `RejectQuotation` | snackbar, refreshed | reason required client-side; server message in dialog |
| Detail `onRevise` | `revise` | `ReviseQuotation` | snackbar, opens the new Draft version | message in dialog |
| Detail `onOpenRevision` | none | | detail of that version, same `returnTo` | |
| Detail `onOpenProject` | none | | `/projects/:projectId/workspace/quotations` with `returnTo` = this detail | |
| Detail `onBack`, `onReturn` | none | | list for the project, or the handoff origin | |
| Detail `onRetry`, `onRetryRevisions` | invalidate | | reload | |

**Invalidation**
| Action | Providers to invalidate | Why |
|---|---|---|
| Create, update, submit, reject | `projectQuotationsProvider(projectId)`, `quotationDetailProvider` (all ids) | List rows, metrics and the record change |
| Approve | same | The earlier approved version becomes Superseded (another detail) |
| Revise | same | A new version appears; a Submitted or Rejected source becomes Superseded |
| Any write refused with `InvalidStateFailure` (`INVALID_STATE`, `PROJECT_CLOSED`) | same | Show the record as it now is (`wiring.md` failure table) |

Approve also changes project credit, the project ledger and the client roll-up, which belong to the `projects`,
`clients` and `reports` features. Features may not import each other's presentation, so those screens cannot be
invalidated from here, and `core/` has no shared "project ledger changed" signal. **Correction (review 2026-11-16):**
an earlier version of this section said those screens "are auto-dispose and refetch when next opened". That is wrong
for this router: `app_router.dart` mounts each destination in a `StatefulShellRoute.indexedStack` branch, so the
Projects and Clients branches stay mounted, and their providers stay watched and alive, while the user is in Money.
As of 2026-11-16 the project workspace re-fetches on its own when its branch becomes visible again
(`project_workspace_page.dart` `didChangeDependencies` with `TickerMode`), so its remaining credit is current however
the user returns. Other open screens that show project credit or the client roll-up (Clients, the Projects list,
Reports) can still show a stale figure until refreshed. The fix needs a keep-alive revision signal in `core/`, which
this feature may not edit; it is a follow-up (see Follow-ups and review finding R1).

Any write refused with `InvalidStateFailure` also invalidates `quotationProjectProvider(projectId)`, so a
`PROJECT_CLOSED` refusal re-reads the project and the actions show it closed (added 2026-11-16).

**Closed projects (added 2026-11-16).** `LedgerPostingService.EnsureProjectOpenAsync` refuses Create, Update, Approve
and Revise on a closed project with `PROJECT_CLOSED`; Submit and Reject have no project-open check. The list page reads
the selected project through `quotationProjectProvider(projectId)` (`GetQuotationProject`, `GET /projects/{projectId}`)
and disables "Create quotation" with a reason; the picker labels closed projects. The detail page reads the same
provider and passes `projectClosed` into `QuotationActionAvailability`, which shows Edit, Approve and Revise disabled
with the reason and a notice; Submit and Reject stay enabled, as on the server. While the project is loading or if its
read fails, actions follow the quotation status only and the server's refusal is still shown.

**Failure handling**: every read error goes through `AsyncValueView`/`asyncErrorMessage` (shared mapper); not found and
forbidden show "Not found, or you don't have access." with "Back to quotations"; write failures stay in the dialog via
`failureOf(mutation)`; validation `fields` go to fields (keys matched ignoring case); unauthorized falls to the session
flow once Auth Wiring exists.

**Deep links**: project and status in the query, quotation id in the path; each page re-fetches. Search text is not in
the URL (it narrows already-loaded rows); recorded as a decision.

### Files
See Scope. Tests: `test/features/quotations/presentation/providers/quotation_queries_test.dart`,
`quotation_mutation_controller_test.dart`, `presentation/pages/quotations_list_page_test.dart`,
`quotation_detail_page_test.dart`, helper `test/features/quotations/helpers/quotations_router.dart`.

### Tests
- Controller: idle, running → completed with result, failure kept per mutation, double tap ignored, invalidation after
  success and after invalid state, approve forwards the key.
- Queries: loading → data and loading → error for the project list and detail providers; templates and the
  project picker load (the picker asks for the largest page); list search updates and clears.
- Pages (real routes in a `GoRouter`, repository mocked at the abstraction): list at 400 and 1280, no project, status
  from the URL, filter to URL, search, failed load with retry, open row with `returnTo`, Supervisor / Viewer / no
  session cannot create, create from template opens the new detail, refused create keeps input; detail at 400 and
  1280, not found back to list, actions per role and status, submit, approve with key, retried approve reuses the key,
  reject requires a reason, revise opens the new version, revise disabled while a revision is open, edit draft, project
  workspace link carries `returnTo`.

### Dependencies
None new. Logic and UI stages of this feature; F11, F12.

### Risks and open questions
- The UI and Logic stages are not Verified yet; this stage was built in the same pass and is verified together by the
  serialized verify step.
- No sign-in guard: without a session the role is null, so no write action is shown and reads fail with the server's
  401 message.
- Q1-Q6 in `01-ui.md` and `02-logic.md`.

## 2. Review

**Reviewed by:** Claude on 2026-11-12, re-reading `endpoints.md` §6.2 Access, `QuotationService.cs` lifecycle checks,
the React row actions and the built pages and controller. No independent subagent was available; recorded.

### Checklist
Common:
- [x] Every source was re-read, not assumed
- [x] Nothing in scope is missing from the sources, and nothing is invented
- [x] Unspecified rules are questions, not guesses
- [x] Fits `architecture.md`, `solid.md` and `riverpod.md` (codegen providers, auto-dispose feature state, `ref.listen`
  closes dialogs, `ref.mounted` after await)
- [x] Works on compact, medium and expanded, and on web (URL state, no `dart:io`)
- [x] Test plan covers every required kind in `testing.md`

Wiring:
- [x] Every View callback maps to a controller action or navigation (Actions table)
- [x] Invalidation map covers every affected screen inside this feature; cross-feature screens recorded as a gap
- [x] Each failure type has a defined UI outcome
- [x] Role rules match the endpoint `Access` column (reads any member; writes `ManageOperations`)
- [x] Deep links and web refresh work (ids in path, project and status in query)

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| Approve changes project credit shown by other features, which cannot be invalidated from here | Medium | Those providers are auto-dispose and refetch on open; follow-up for a shared signal in `core/` |
| "Open project workspace" had no way back | Medium | Fixed in this step: the detail Page receives its own location from the route and passes `returnTo`/`returnLabel` |
| Submit and Revise use `ConfirmActionDialog`, which always creates a key | Low | Key ignored: those endpoints are not idempotent; the controller ignores a second call while one is running, so a double tap cannot submit twice |
| A refused write leaves stale state on screen | Medium | `InvalidStateFailure` invalidates the list and details |
| Search text not in the URL | Low | It filters loaded rows; status and project, which define the view, are in the URL |
| No independent subagent review | Low | Recorded |

#### Review findings, 2026-11-16 (external review, handled in this pass)
Each finding was checked against this code and the .NET and React sources before acting.

| # | Finding | Severity | Verified against | Resolution |
|---|---|---|---|---|
| R1 | After approve or revise the controller invalidates only this feature's providers; the doc claimed other screens are auto-dispose and refetch when opened, which is wrong under `StatefulShellRoute.indexedStack` | Medium | `lib/app/router/app_router.dart` (`StatefulShellRoute.indexedStack`, one branch per `PrimaryDestination`; Projects and Money are separate branches); `QuotationService.ApproveAsync` posts the quotation credit and reverses a superseded one; `wiring.md` "invalidate every provider that shows the changed data" | **Valid, partly fixed.** The wrong doc statement is corrected (Design, Invalidation). The project workspace now refreshes itself when its branch becomes visible again (`project_workspace_page.dart` `didChangeDependencies`, built by the projects feature), so the finding's main example, a stale remaining credit in the workspace, no longer happens there. Clients, the Projects list and Reports can still be stale. The suggested fix (a keep-alive revision counter in `core/` that other features watch) needs edits to `core/` and to those features, which this feature may not make, so it is not built here and its test could not be added. The controller's doc comment states the gap. Recorded as a follow-up. |
| R2 | The Revise confirmation said the source "is kept unchanged" for every status; on the server a Submitted or Rejected source becomes Superseded | Medium | `QuotationService.ReviseAsync`: `if (source.Status is QuotationStatus.Submitted or QuotationStatus.Rejected) source.Status = QuotationStatus.Superseded;`; `QuotationLifecycle.EnsureCanRevise` (Submitted, Approved, Rejected); `ApproveAsync` supersedes and reverses the earlier approved version | **Valid, fixed.** New `reviseConfirmMessage(QuotationStatus)` in `presentation/models/quotation_revisions.dart`, used by `showReviseQuotationDialog`. Submitted: "This submitted version is withdrawn: it becomes Superseded and can no longer be approved or rejected." Rejected: "This rejected version becomes Superseded." Approved: "This approved version stays in force, and keeps its project credit, until the new revision is approved." Unit tests per status, and a widget test per status in `quotation_detail_page_test.dart`. |
| R3 | The module cannot tell a project is closed, so Create, Edit, Approve and Revise are offered and then refused with `PROJECT_CLOSED` | Medium | `ProjectContracts.cs` `ProjectDto` (`ProjectStatus Status`, `ClosedAtUtc`); `Enums.cs` `ProjectStatus { Planned, Active, OnHold, Closed }`; `LedgerPostingService.EnsureProjectOpenAsync` called by `CreateAsync`, `UpdateAsync`, `ApproveAsync`, `ReviseAsync` (not by `SubmitAsync` or `RejectAsync`); UX doc §4.2 "Closed projects are routine-read-only" | **Valid, fixed.** `QuotationProjectModel` maps `status`; `QuotationProject.isClosed`. New read `GetQuotationProject` → `QuotationsRepository.getProject` → `GET /projects/{projectId}` (reads `data.project` of `ProjectDetailDto`), exposed as `quotationProjectProvider`. The projects domain `GetProject` use case was not used: wiring it needs the projects feature's providers or data classes, which this feature may not import, so a small quotations-side read was added (one of the two options the finding gave). List: Create disabled with `quotationProjectClosedReason`, and the picker labels closed projects "Closed". Detail: Edit, Approve and Revise shown disabled with the reason, plus a warning notice; Submit and Reject stay enabled because the server allows them. Tests: model, data source, repository, use case, availability, controller re-read after a refusal, list page and detail page. |

Approval for this pass: pre-approved by user on 2026-11-11 (incl. money/auth). The new read endpoint
(`GET /projects/{projectId}`) is a plan change under `workflow.md` "Changing course"; it is covered by that
pre-approval and logged under Deviations.

### Approval
**Approved:** pre-approved by user on 2026-11-11 (incl. money/auth), as stated in the orchestrating workflow's task
text. Approve posts a ledger credit server-side; the client only calls the idempotent endpoint and shows the server's
response.

## 3. Execution

### Changes
- Providers: `quotations_providers.dart` (composition root), `quotation_queries.dart`, `quotation_list_search.dart`,
  `quotation_mutation_controller.dart`, `quotation_mutation_state.dart`.
- Pages: `quotations_list_page.dart`, `quotation_detail_page.dart` (now takes `location`; project workspace handoff
  carries a return link), `quotation_dialogs.dart`.
- Routes: `quotations_routes.dart` (list and detail; detail passes `location`), `quotations_query.dart`.
- Tests: `test/features/quotations/helpers/quotations_router.dart` (new),
  `presentation/pages/quotations_list_page_test.dart` (new), `presentation/pages/quotation_detail_page_test.dart`
  (new), `presentation/providers/quotation_queries_test.dart`, `quotation_mutation_controller_test.dart`.

### Deviations from plan
1. The project workspace handoff return link was added during this review (logged above), not in the first pass.
2. 2026-11-16 review fixes R2 and R3: new read `GET /projects/{projectId}` (`GetQuotationProject`,
   `quotationProjectProvider`); `QuotationActionAvailability` takes `projectClosed`; `QuotationDetailActions` gained
   `editBlockedReason`, `approveBlockedReason` and `closedNotice`; `QuotationsListView` gained `createBlockedReason`;
   the revise confirmation copy depends on the source status. Files: `domain/entities/quotation_project.dart`,
   `domain/repositories/quotations_repository.dart`, `domain/usecases/get_quotation_project.dart` (new),
   `data/models/quotation_project_model.dart`, `data/datasources/quotations_remote_data_source.dart`,
   `data/repositories/quotations_repository_impl.dart`, `presentation/providers/quotations_providers.dart`,
   `quotation_queries.dart`, `quotation_mutation_controller.dart`, `presentation/models/quotation_permissions.dart`,
   `quotation_revisions.dart`, `presentation/pages/quotation_dialogs.dart`, `quotation_detail_page.dart`,
   `quotations_list_page.dart`, `presentation/widgets/quotation_detail_view.dart`, `quotations_list_view.dart`,
   `quotation_project_picker.dart`. Tests: `test/features/quotations/domain/usecases/get_quotation_project_test.dart`
   (new), and additions to the model, data source, repository, presentation models, controller, list page and detail
   page tests, plus `helpers/quotations_router.dart` (`projectClosed`).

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
| Manual check against the local API | Not run |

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

Re-run on 2026-11-16 after the review fixes R1-R3, scoped to this feature (other features were being edited in the
same tree):
- Codegen `C:\flutter\bin\dart.bat run build_runner build --force-jit`: `Built with build_runner/jit in 24s; wrote 12
  outputs.` (re-run after the tests: `Built with build_runner/jit in 28s; wrote 2 outputs.`)
- Format `C:\flutter\bin\dart.bat format lib/features/quotations test/features/quotations`: first run
  `Formatted 122 files (3 changed)`, final run `Formatted 122 files (0 changed) in 0.27 seconds.`
- `flutter analyze lib/features/quotations test/features/quotations`: first run `2 issues found.`
  (`avoid_redundant_argument_values` in the new detail page test, fixed), final run `No issues found! (ran in 3.0s)`
- Architecture boundary greps on `lib/features/quotations`: no `package:flutter/`, `riverpod` or `package:dio` in
  `domain/`; no `/data/` import in `presentation/pages` or `presentation/widgets`; no `dart:io`, `print(` or relative
  imports.
- `flutter test test/features/quotations`: `01:04 +203: All tests passed!`
- Not run: whole-project `flutter analyze` / `flutter test`, web and Windows builds, manual run against the API.

### Follow-ups
- Shared "project ledger changed" signal in `core/` (for example a keep-alive `@riverpod` revision counter) that the
  `projects`, `clients` and `reports` read providers watch, bumped by this controller after approve (and by any other
  ledger write), with a controller test that approve bumps it. Needed because `StatefulShellRoute.indexedStack` keeps
  other branches mounted (review R1). The project workspace already refreshes when shown again; Clients, the Projects
  list and Reports do not.
- The `projects` feature's workspace "Quotations" tab should link to `/money/quotations?projectId=<id>` with
  `returnTo`, and show its own project-scoped list from `GetProjectQuotations` (domain import allowed).
- Manual run against the local API on web and Windows, as Owner and as the seeded Site Supervisor.

## Integration note (2026-11-18)
Cross-module refresh now goes through the core `LedgerRevision` signal ([F13](../foundation/f13-ledger-revision.md)). This feature's money/ledger writes bump it after the server confirms, and its ledger-derived reads watch it, so open screens in other modules reload. Whole-app checks on 2026-11-18: analyze clean, 3061 tests passed, web, Windows and Android debug builds succeeded (output in F13).

### Approval update (2026-11-21)
Approved by user on 2026-11-19 (direct answer): money/ledger approval confirmed for quotation approval. Approve stays
offered as built. The PDF action is wired in [04-pdf-download.md](04-pdf-download.md).
