# Payroll: Wiring

**Status:** Verified (2026-11-12; re-verified 2026-11-14; analyze and tests for payroll paths)
**Money approval:** approved by user on 2026-11-19 (direct answer); Q1 closed (see "Approval update (2026-11-21)" at the end).
**Started:** 2026-11-11

## 1. Plan

### Goal
The payroll Views show real API data through Riverpod controllers: list and filter runs, open a run by URL, generate,
approve, mark each line paid, cancel a line, and manage deductions, with role-aware actions, server-confirmed
results, invalidation and the shared failure handling.

### Sources
- 01-ui.md and 02-logic.md in this folder (Views, use cases, endpoints, error codes, idempotency).
- `../HeavenArchitecture/docs/api/endpoints.md` §2 (roles) and §6.5 Payroll (`Access` column: Owner, Admin on every
  `/payroll` route), §4 (mark-paid posts the cashbook outflow and project labour debits; recovered advances marked).
- `../HeavenArchitecture/src/HeavenArchitecture.Api/Controllers/PeopleControllers.cs` `PayrollController`
  (`ManageOperations` policy, `[Idempotent]` on generate, approve, mark-paid).
- `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Payroll/PayrollService.cs` (preconditions used
  to hide actions that cannot succeed; ordering: runs by week descending, deductions by date descending, lines by
  employee name).
- `../workledger-operations/src/components/ModulePage.tsx` (Attendance → Payroll handoff, payment source →
  Cashbook handoff), UX §4.12 and §2 cross-module rule.
- This repo: `lib/app/router/routes.dart` (`AppRoutes.payroll`, `payrollRunDetail*`, `RouteParams.runId`,
  `projectWorkspace`, `cashbook`), `docs/features/foundation/f11-shell.md` routing pattern, `lib/core/session/
  current_user_role.dart`, F12 kit (`RecordFormDialog`, `ConfirmActionDialog`, `IdempotencyKeyTracker`, handoff).

### Scope
- In scope: controllers, pages, `payroll_routes.dart`, dialogs bound to controllers, invalidation, role rules,
  failure handling, handoffs out to project workspace and cashbook, the Attendance handoff in (`?week=`).
- Out of scope: cross-feature invalidation of cashbook, project ledger and employee advances (those features have no
  published providers payroll may import; follow-up), the PDF, the sign-in guard (Auth Wiring).

### Design

**Screen binding**

| View | Route | Controller | Use cases | Role rules |
|---|---|---|---|---|
| `PayrollRunsListView` | `/money/payroll?status&page&week` | `payrollRunsControllerProvider(PayrollRunsQuery)`, `payrollWeekConventionProvider`, `payrollEmployeeOptionsProvider` | `ListPayrollRuns`, `GetPayrollWeekConvention`, `ListPayrollEmployeeOptions` | Generate only for Owner/Admin; lookups loaded only for them |
| `PayrollDeductionsListView` | `/money/payroll?view=deductions&page` | `payrollDeductionsControllerProvider(page)` | `ListPayrollDeductions` | Add/edit/delete only for Owner/Admin |
| `PayrollRunDetailView` | `/money/payroll/:runId` | `payrollRunDetailControllerProvider(runId)` | `GetPayrollRun` | Approve, add missing employees, mark paid, cancel only for Owner/Admin |
| Forms and confirms | dialogs | `payrollRunActionsControllerProvider`, `payrollDeductionActionsControllerProvider`, `payrollCashAccountsProvider` | `GeneratePayrollRun`, `ApprovePayrollRun`, `MarkPayrollPaymentPaid`, `CancelPayrollPayment`, `Create/Update/DeletePayrollDeduction`, `ListPayrollCashAccounts` | as above |

Roles come from `currentUserRoleProvider`; `PayrollActionRules.canManage` is Owner or Administrator (endpoint
`Access` column). Supervisor and Viewer get no payroll actions (UX §8: "no payroll approval/payment authority").
A null role (no session yet) is treated as no access. The API still enforces; a 403 renders "Not available".

**Actions**

| Callback | Controller method | Use case | Success result | Failure result |
|---|---|---|---|---|
| `onGenerate` → form submit | `PayrollRunActionsController.generate` | `GeneratePayrollRun` | Dialog closes, snackbar, go to the run | Form stays open with input; field errors on fields |
| `onAddMissingEmployees` → confirm | `generate` (same week) | `GeneratePayrollRun` | Snackbar, run refreshed | Message in dialog |
| `onApprove` → confirm | `approve` | `ApprovePayrollRun` | Snackbar "No payment was made", run and list refreshed | Message in dialog; invalid state or business rule also refreshes the run |
| Line "Mark paid" → form | `markPaid(params, runId:)` | `MarkPayrollPaymentPaid` | Snackbar "recorded in the cashbook", run and list refreshed | Form keeps input; same key on retry; invalid state refreshes the run |
| Line "Cancel payment" → form | `cancelPayment(params, runId:)` | `CancelPayrollPayment` | Snackbar, run and list refreshed | Form keeps input; invalid state refreshes the run |
| Line "Open project" | page navigation | none | `/projects/:projectId/workspace?returnTo=…` | n/a |
| Line "View cashbook" (paid lines) | page navigation | none | `/money/cashbook?returnTo=…` | n/a |
| `onAdd` / Edit deduction → form | `PayrollDeductionActionsController.create` / `update` | `Create/UpdatePayrollDeduction` | Snackbar, list refreshed | Form keeps input; invalid state refreshes the list |
| Delete deduction → confirm | `delete` | `DeletePayrollDeduction` | Snackbar, list refreshed | Message; invalid state refreshes the list |
| `onFilterChanged`, `onPageChanged`, `onViewChanged` | URL query (`context.goNamed`) | `ListPayrollRuns` / `ListPayrollDeductions` | New controller family member loads | n/a |
| `onOpenRun` | `goNamed(payrollRunDetailName)` | `GetPayrollRun` | Detail loads by id | Not found: Back to payroll |
| `onRetry`, `onReloadLookups` | `ref.invalidate` | same reads | Reload | Same states |

**Invalidation**

| Action | Providers to invalidate | Why |
|---|---|---|
| Generate, approve, mark paid, cancel payment (success) | `payrollRunsControllerProvider` (all), `payrollRunDetailControllerProvider(runId)` | Totals, counts and statuses change |
| Run write refused with `INVALID_STATE` or `BUSINESS_RULE_VIOLATION` | Same | The screen was stale (`wiring.md`: refresh the record) |
| Deduction create, update, delete (success or invalid state) | `payrollDeductionsControllerProvider` (all) | List changed or was stale; existing runs do not change (deductions apply at generation) |
| Mark paid | Cashbook, project ledger, employee advances screens | **Not invalidated: known stale-data defect** (corrected 2026-11-16, R2). This row used to say those screens "are auto-dispose and load fresh when opened"; that is wrong. The router is a `StatefulShellRoute.indexedStack` (`app_router.dart`), so the Projects branch stays mounted offstage and its `projectLedger` / `projectDetail` providers stay alive while watched. A workspace opened earlier, or reached through this run's own "open project" handoff, keeps the ledger without the new `LaborAllocation` debit until the user refreshes it |

**Failures**: dialogs use the kit's mapping (`failureMessage`, field errors matched to field keys, Network keeps
input and retries with the same key, `IDEMPOTENCY_CONFLICT` makes a new key). Reads use `AsyncValueView` (Not found
and Forbidden show Back, others Try again). Automatic Riverpod retry is off (`payrollNoRetry`).

**Idempotency**: generate and mark-paid take the key from `RecordFormSubmission` (same values → same key); approve
and add-missing take the key `ConfirmActionDialog` created when it opened. Cancel and deduction writes have no
`[Idempotent]` and send none.

**Deep links**: list view, status, page and handoff week are query parameters (`PayrollQueryKeys`); the run id is
the path. Both survive a web refresh.

### Gaps
- `View cashbook` cannot pre-select the outflow: the payment DTO has no cashbook entry id. It opens the cashbook with
  a return link.
- Wage slip: built 2026-11-16 as "Payroll PDF" on the run header (`PayrollPdfFlow`), through `POST /exports`. The
  app has no URL launcher, so the signed link is shown selectable with Copy link, as in Reports.
- Project ledger, cashbook and advances are not refreshed after mark-paid (stale-data defect, R2).

### Files
`lib/features/payroll/presentation/`: `payroll_routes.dart`, `pages/payroll_page.dart`,
`pages/payroll_run_detail_page.dart`, `pages/payroll_flows.dart`, `pages/payroll_action_dialogs.dart`,
`providers/payroll_runs_controller.dart`, `payroll_run_detail_controller.dart`, `payroll_deductions_controller.dart`,
`payroll_lookup_providers.dart`, `payroll_run_actions_controller.dart`, `payroll_deduction_actions_controller.dart`,
`payroll_retry.dart`, `models/payroll_action_result.dart`, `models/payroll_action_rules.dart`.

### Tests
- `test/features/payroll/presentation/providers/payroll_query_controllers_test.dart`: loading → data and loading →
  error for runs, detail, deductions and the three lookups; filter and page sent.
- `.../providers/payroll_action_controllers_test.dart`: each write's success and failure, in-flight state, duplicate
  submit ignored, invalidation on success, refresh on invalid state, no refresh on validation, reset.
- `.../pages/payroll_page_test.dart` and `payroll_run_detail_page_test.dart` (real routes in a `GoRouter`,
  `test/features/payroll/helpers/payroll_router.dart`): compact (400) and expanded (1280); error and empty; filter in
  the URL; open run by route; viewer sees no actions and loads no settings; Attendance handoff; generate sends the
  resolved week and key and opens the run; server field error stays on the form; required week; not found → Back;
  approve sends key-1; draft line cannot be paid; retried mark-paid reuses its key; cancel needs a reason; project
  handoff carries `returnTo`.
- `.../models/payroll_presentation_models_test.dart`: URL query round trip, action rules per state and role.

### Dependencies
UI and Logic of this feature (both built, pending the verify step), F11 routes, F12 kit. No new packages.

### Risks and open questions
- Q1 (from 02-logic.md): explicit user approval naming money for mark-paid is outstanding.
- No sign-in guard yet (F5/Auth Wiring): with no session the role is null, so every payroll action is hidden; the
  list request would get 401 from a live API.

## 2. Review

**Reviewed by:** Claude on 2026-11-12 (self-review; no subagent tool available), re-reading the pages, controllers,
flows and `PayrollService` preconditions against the tables above.

### Checklist
Common:
- [x] Every source was re-read, not assumed
- [x] Nothing in scope is missing from the sources, and nothing is invented
- [x] Unspecified rules are questions, not guesses
- [x] Fits `architecture.md`, `solid.md` and `riverpod.md`
- [x] Works on compact, medium and expanded, and on web
- [x] Test plan covers every required kind in `testing.md`

Wiring:
- [x] Every View callback maps to a controller action (Actions table)
- [x] Invalidation map covers every affected screen inside payroll; cross-feature screens are a recorded follow-up
- [x] Each failure type has a defined UI outcome
- [x] Role rules match the endpoint `Access` column (Owner, Admin)
- [x] Deep links and web refresh work (path id, query filters)

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| Run and deduction writes refreshed screens only on success; `wiring.md` asks to refresh the record after an invalid state or business rule failure | Medium | Fixed in this run: both action controllers invalidate on `InvalidStateFailure` / `BusinessRuleFailure`; mark-paid and cancel take the `runId` so the stale run is refreshed; tested |
| No controller or page tests existed | High | Added (Tests above) |
| Mark-paid changes cashbook, project ledger and advances, owned by other features | Medium | Not invalidated from payroll (no imports of other features' presentation allowed); follow-up |
| `PayrollQueryKeys` belong in `RouteQuery` (`routes.dart`), which this feature may not edit | Low | Kept local; follow-up |
| Approval of money-moving actions | High | Recorded as Q1, see Approval |

Review of 2026-11-16 (review-findings run). Each finding was checked against the code and sources first.
Approved: pre-approved by user on 2026-11-11 (incl. money/auth) (orchestrating script text; the user's own words
for this run were "continue").

| Finding | Severity | Checked against | Verdict | What was done |
|---|---|---|---|---|
| R1. Run PDF / wage slip step not wired; the byte-response blocker is not real (`POST /exports` returns a signed link) | Medium | UX §4.12 and the flow graph (`Payroll: period / review / approve / pay / slip`); `ExportService.cs:186-188`; `endpoints.md` §5 | Valid | Wired: `PayrollRunPdfController` (idle/loading/data/error, ignores a second request in flight, no invalidation because nothing changes), `PayrollPdfFlow` (confirm dialog with a key created when it opens and reused on retry; result dialog `PayrollRunPdfResultView` with status, file, size, expiry, a failed job's server error, the link made absolute against `appConfigProvider.apiBaseUrl`, Copy link), "Payroll PDF" header action on the run detail, offered to Owner/Administrator (the dedicated PDF endpoint's access) on any run status (`RunPdfAsync` has no precondition). Tests: controller (loading → data, loading → error, duplicate ignored, reset); page at 400, 800 and 1280 wide (key-1 sent, absolute link shown), failed job shows the server error, a network failure keeps the dialog and the retry reuses key-1, a viewer is not offered the action |
| R2. Mark-paid posts a project `LaborAllocation` debit but nothing refreshes the project ledger; the claim that other screens "load fresh when opened" is wrong under `StatefulShellRoute.indexedStack` | Medium | `PayrollService.MarkPaidAsync` (`_ledger.PostProjectAsync(... LaborAllocation ...)` per allocation), `endpoints.md` ("Mark payroll payment paid: − LaborAllocation"), `lib/app/router/app_router.dart` (`StatefulShellRoute.indexedStack`, one branch per destination), `lib/features/projects/presentation/providers/projects_queries.dart` (`projectLedger`, `projectDetail`: auto-dispose but alive while the offstage branch watches them) | Valid | Doc claim corrected (Invalidation table) and recorded as a known stale-data defect. **Not fixed in code**: the fix needs either a `core/` keep-alive ledger revision signal that the projects queries watch and payroll bumps, or payroll invalidating `projects/presentation` providers. This run may not edit `lib/core` or other features, and `architecture.md` forbids importing another feature's presentation. Returned as a follow-up |

### Approval
- Orchestrating script text (not the user's words): "Approved: pre-approved by user on 2026-11-11 (incl.
  money/auth)".
- The user's own words relayed for this run: "continue". Per `workflow.md`, money changes need the user's explicit
  approval naming money; that is still outstanding (Q1). The code was continued because the user asked to continue;
  nothing reaches live data before the sign-in guard lands, and with no session every payroll action is hidden.

## 3. Execution

### Changes
- 2026-11-11 run: all files in Files above.
- 2026-11-12 run: `providers/payroll_run_actions_controller.dart` (refresh on invalid state/business rule; `runId`
  on `markPaid` and `cancelPayment`), `providers/payroll_deduction_actions_controller.dart` (refresh on invalid
  state), `pages/payroll_flows.dart` (passes `payment.payrollRunId`). Tests: `test/features/payroll/helpers/
  payroll_router.dart`, `presentation/providers/payroll_query_controllers_test.dart`,
  `presentation/providers/payroll_action_controllers_test.dart`, `presentation/pages/payroll_page_test.dart`,
  `presentation/pages/payroll_run_detail_page_test.dart`, `presentation/models/payroll_presentation_models_test.dart`,
  `presentation/widgets/payroll_views_test.dart`.

- 2026-11-16 run (review findings): `providers/payroll_run_pdf_controller.dart`, `pages/payroll_pdf_flow.dart`,
  `pages/payroll_run_detail_page.dart` (`onExportPdf`), `providers/payroll_providers.dart`
  (`exportPayrollRunPdfProvider`). Tests: `presentation/providers/payroll_run_pdf_controller_test.dart`, the payroll
  PDF group in `presentation/pages/payroll_run_detail_page_test.dart`.

### Deviations from plan
1. The skill requires UI and Logic to be Verified before Wiring; all three stages were built before any verify step
   ran, because the workflow script runs verification separately after this step.
2. Payroll-specific dialog bindings (`PayrollActionFormDialog`, `PayrollActionConfirmDialog`) close themselves on a
   confirmed result with `ref.listen`, instead of the page listening, so each flow returns the result to the page.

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
| Manual check against the local API | Not run: no session (F5 not built) |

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
- R2 stale-data defect: add a `core/` keep-alive ledger revision provider; the projects (`projectLedger`,
  `projectDetail`), cashbook and advances queries watch it; payroll bumps it after mark-paid and cancel. Needs a
  `core/` change and edits to the projects feature, outside this feature's ownership.
- Move `PayrollQueryKeys` into `RouteQuery` in `lib/app/router/routes.dart` (foundation change).
- Attendance: hand over with `?week=yyyy-MM-dd` and `returnTo`.
- Searchable employee picker beyond 200 active employees.

## Integration note (2026-11-18)
Cross-module refresh now goes through the core `LedgerRevision` signal ([F13](../foundation/f13-ledger-revision.md)). This feature's money/ledger writes bump it after the server confirms, and its ledger-derived reads watch it, so open screens in other modules reload. Whole-app checks on 2026-11-18: analyze clean, 3061 tests passed, web, Windows and Android debug builds succeeded (output in F13).

### Approval update (2026-11-21)
Approved by user on 2026-11-19 (direct answer): money/ledger approval confirmed for payroll generate, approve, mark
paid and cancel. Q1 is closed; all four stay offered to Owner/Administrator as built. "Download PDF" and "Open link"
are wired in [04-pdf-download.md](04-pdf-download.md).
