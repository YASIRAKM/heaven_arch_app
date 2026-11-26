# Advances: Wiring

**Status:** Approved by user on 2026-11-19 (direct answer); money writes enabled. Re-check of 2026-11-21 built and **Verified (automated checks, feature-scoped, 2026-11-21)**. Live API check not yet done.
**Started:** 2026-11-11

## 1. Plan

### Goal
`/money/advances` shows live client receipts and employee advances, with the flow, party and filter in the URL,
Owner/Administrator money actions that succeed only after the server confirms, invalidation of every figure the
write changes, and the project workspace handoff ("Add project credit") opening the receipt form with a way back.

### Sources
02-logic.md use cases, 01-ui.md Views, `f11-shell.md` routing pattern, `endpoints.md` §2 and Access column,
UX §4.10 ("On confirmed success show links and updated balances"; "duplicate-safe production submits").

### Scope
- In scope: `advances_routes.dart`, `AdvancesPage`, `advance_dialogs.dart`, `advances_queries.dart`,
  `advances_mutations.dart`, `advance_permissions.dart`, `advances_route_query.dart`.
- Out of scope: editing `routes.dart`/`app_router.dart`, cashbook and payroll screens.

### Design
**Screen binding**
| View | Route | Providers | Use cases | Role rules |
|---|---|---|---|---|
| `ClientReceiptsView` | `/money/advances?flow=client&projectId&status` | `advanceProjectSummaryProvider`, `clientAdvancesProvider`, `cashAccountsProvider` (Owner, Admin) | `GetAdvanceProjectSummary`, `ListClientAdvances`, `ListCashAccounts` | record: Owner, Admin; read: any member |
| `EmployeeAdvancesView` | `/money/advances?flow=employee&employeeId&status` | `advanceEmployeeProvider`, `employeeAdvancesProvider`, `cashAccountsProvider` | `GetAdvanceEmployee`, `ListEmployeeAdvances` | Owner, Admin only; others see a role notice and nothing is requested |
| `PartyPickerDialog` | dialog | `advanceProjectsProvider`, `advanceEmployeesProvider` | `SearchAdvanceProjects`, `SearchAdvanceEmployees` | employee picker only reachable by Owner, Admin |

**Actions**
| Callback | Controller method | Use case | Success | Failure |
|---|---|---|---|---|
| Record client receipt | `RecordClientAdvanceController.record` | `RecordClientAdvance` (key) | dialog closes, snackbar with "View ledger" link | field errors inline; `PROJECT_CLOSED`, no account, conflict shown in the form; input kept |
| Issue employee advance | `PayEmployeeAdvanceController.pay` | `PayEmployeeAdvance` (key) | dialog closes, snackbar | inactive employee (`INVALID_STATE`) and others in the form |
| Cancel advance | `CancelEmployeeAdvanceController.cancel` | `CancelEmployeeAdvance` | dialog closes, snackbar | `INVALID_STATE` (recovered) in the form |
| Choose project / employee | navigation (URL) | search use cases | page reloads for the party | picker shows error + retry |
| Flow switch, status filter | navigation (URL) | none | view changes | n/a |
| View receipt / advance | detail dialog | none | links: project ledger, cashbook (Owner, Admin); cancel (eligible) | n/a |
| Back to (handoff) | `context.go(returnTo)` | none | n/a | n/a |

**Invalidation**
| Action | Providers to invalidate | Why |
|---|---|---|
| Record receipt | `clientAdvancesProvider(projectId)`, `advanceProjectSummaryProvider(projectId)`, `cashAccountsProvider` | receipts list, advances received, project balance, account balance |
| Record receipt (other module) | project workspace detail and ledger | via the `returned` marker on the workspace link and return path, and (since 2026-11-14) a re-fetch whenever the Projects shell branch becomes visible again (03-wiring of projects) |
| Pay / cancel advance | `employeeAdvancesProvider(id)`, `advanceEmployeeProvider(id)`, `advanceEmployeesProvider`, `cashAccountsProvider` | list, outstanding balance, picker balances, account balance |

Cashbook and payroll screens are other features; they re-fetch on open (auto-dispose providers) but a kept-alive
shell branch can show old figures until refreshed. The project workspace now re-fetches when its branch is shown
again; cashbook and payroll are not owned here. Recorded as a follow-up for a core-level signal.

**Handoff in:** `flow=client&projectId=…&action=record&returnTo=…` from the project workspace. Once the project
loads, the receipt form opens once (only for Owner/Admin and an open project); `action` is removed from the URL
when the form closes, so a refresh does not reopen it.

**Failures:** shared `failureMessage` in forms and records card; not found/forbidden show no retry; reads never
auto-retry (`retry: noAdvanceRetry`); money writes are never retried automatically, and a manual resubmit of the
same values reuses its key.

### Files
Listed in Scope.

### Tests
Controllers (record/pay/cancel success and failure, invalidation re-fetches, a retried submit reuses its key,
active accounts only, read errors), page at 400 and 1280 (no party, receipts with balance, employee advances),
URL filter, flow switch keeps the way back, viewer cannot record and never loads accounts, supervisor never loads
employee advances, closed project, handoff auto-open and URL cleanup, submit sends draft and key and closes with a
snackbar, failed submit keeps the form, cancel offered only for an open unrecovered advance, unknown project.

### Dependencies
UI and Logic of this feature (same pass, pending verify). F11 route `/money/advances`. F5 Auth not built.

### Risks and open questions
- Money writes need the user's explicit approval per `workflow.md`; only the orchestrator text claims it.
- UI/Logic were not Verified before Wiring (single verify step after this one); recorded deviation.
- The `returned` marker shared with the projects workspace is a plain string in each feature, because the key
  cannot be added to `routes.dart` here.

## 2. Review

**Reviewed by:** Claude (self-review) on 2026-11-12

### Checklist
Common:
- [x] Every source was re-read, not assumed
- [x] Nothing in scope is missing from the sources, and nothing is invented
- [x] Unspecified rules are questions, not guesses
- [x] Fits `architecture.md`, `solid.md` and `riverpod.md`
- [x] Works on compact, medium and expanded, and on web
- [x] Test plan covers every required kind in `testing.md`

Wiring:
- [x] Every View callback maps to a controller action, dialog or navigation
- [x] Invalidation map covers every affected screen (cross-feature via URL marker; cashbook/payroll as follow-up)
- [x] Each failure type has a defined UI outcome
- [x] Role rules match the endpoint `Access` column
- [x] Deep links and web refresh work (flow, party and filter in the URL)

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| Auto-open subscription could refire after the summary is invalidated | High | One-shot guard (`_autoRecordPending`) |
| Navigating while the auto-opened dialog is open could drop it | Medium | URL cleanup deferred until the dialog closes |
| `GET /employees/{id}/advances` is Owner/Admin but the employee list is also Supervisor | Medium | Employee flow gated on Owner/Admin |
| `test/app/app_test.dart` expects a placeholder at `/money/advances` | Medium | Not owned here; follow-up |

**External review, 2026-11-14** (each finding checked against the code and .NET before acting):

| Finding | Severity | Verified? | Resolution |
|---|---|---|---|
| After a receipt here, the project workspace in the kept-alive Projects branch showed the old balance and ledger when reached through the nav destination | Medium | Confirmed (`StatefulShellRoute.indexedStack`; `RecordClientAdvanceController` invalidates only this feature's providers) | Fixed on the projects side, where the stale providers live: the workspace re-fetches when its branch becomes visible (`projects/03-wiring.md`). Advances may not import projects presentation, and the `core/` signal is outside file ownership (follow-up). |
| Employee picker listed only active employees, so an inactive employee's open advances could not be viewed or cancelled | Medium | Confirmed. .NET `EmployeeService.ListAdvancesAsync` and `CancelAdvanceAsync` do not check `IsActive`; only `AddAdvanceAsync` throws "Advances cannot be paid to an inactive employee."; `PayrollService.cs:75` generates only for `e.IsActive`, so cancelling is the only way to clear such an advance. Archived (soft-deleted) employees stay hidden by the server's query filter. | Fixed: `searchEmployees` no longer sends `isActive=true`; the picker shows an "Inactive" `StatusBadge` and inactive employees stay choosable (`PartyOption.badge`). "Issue employee advance" stays disabled for them (unchanged); "Cancel advance" is still offered for an open, unrecovered advance (no `isActive` gate). Empty-state and inactive copy updated. Tests: the picker lists an inactive employee with the badge and choosing it puts its id in the URL; an inactive employee cannot be paid but an open advance can be cancelled. |
| Central tracker `docs/features/README.md` lists Advances as Not started x3 | Medium | Confirmed (line 58) | Not changed: the tracker is outside this task's file ownership. Follow-up: set Advances UI/Logic/Wiring to "Blocked: awaiting explicit money approval" and link this folder. |

### Approval
**Pre-approved (superseded):** per the orchestrating workflow's task text, "pre-approved by user on 2026-11-11 (incl.
money/auth)". The user's own message for that run was "continue", so the stage was held as Blocked.

**Approved by user on 2026-11-19 (direct answer).** Through the question dialog the user confirmed money/ledger approval for advances: record client receipt, pay employee advance and cancel employee advance, to be built and enabled faithfully to the .NET rules.

## 3. Execution

### Changes
- `presentation/advances_routes.dart`: placeholder replaced by `AdvancesPage`.
- Added `presentation/advances_route_query.dart`, `pages/advances_page.dart`, `pages/advance_dialogs.dart`,
  `providers/advance_permissions.dart`. `providers/advances_queries.dart` and `advances_mutations.dart` existed from
  the earlier run.
- 2026-11-14 (review fix): the employee picker lists inactive employees with an "Inactive" badge
  (`advance_dialogs.dart`, `party_picker_dialog.dart`, `employee_advances_view.dart` copy).
- Tests: `test/features/advances/presentation/providers/advances_controllers_test.dart`,
  `advance_permissions_test.dart`, `presentation/pages/advances_page_test.dart`, `helpers/advances_router.dart`.

### Deviations from plan
- Built together with UI and Logic (see Risks).

### Verification
Re-run on 2026-11-14 after the external review fixes (Flutter 3.38.7, Dart 3.10.7 via `C:\flutter\bin\dart.bat`),
from `C:\Users\yasir\projects\heavens_architecture`.

```
> C:\flutter\bin\dart.bat run build_runner build --force-jit
  0s freezed on 1129 inputs: 1116 skipped, 13 no-op
  3s json_serializable on 2258 inputs: 2221 skipped, 37 no-op; spent 3s analyzing
  1s source_gen:combining_builder on 2258 inputs: 2254 skipped, 4 same; spent 1s tracking
  Built with build_runner/jit in 49s; wrote 8 outputs.
```
(No `@riverpod`/`@freezed`/`@JsonSerializable` declaration changed in this fix pass; the 8 outputs written belong
to other features being edited concurrently.)

```
> C:\flutter\bin\dart.bat format lib/features/projects lib/features/advances test/features/projects test/features/advances
Formatted 166 files (0 changed) in 3.07 seconds.

> flutter analyze lib/features/projects lib/features/advances test/features/projects test/features/advances
Analyzing 4 items...
No issues found! (ran in 20.7s)
```

```
> flutter test test/features/advances
00:42 +104: All tests passed!

> flutter test test/features/projects test/features/advances
01:55 +231: All tests passed!
```

| Check | Result |
|---|---|
| Codegen | Pass (output above) |
| Format | Pass (0 files changed) |
| `flutter analyze` (projects and advances lib and test paths) | Pass: `No issues found!` |
| Architecture boundaries (grep: Flutter/Riverpod/Dio in domain; `/data/`, `dart:io`, `print(` in pages and widgets; relative imports) | Pass: no matches in `lib/features/advances` |
| `flutter test test/features/advances` | Pass: 104 tests (102 before plus two inactive-employee page tests) |
| Whole-app `flutter analyze` / `flutter test` | Not run: other features are being built concurrently. `test/app/app_test.dart` (foundation) was failing at the previous run because it expects `ModulePlaceholderPage` on module routes |
| `flutter build web` / `flutter build windows` | Not run: no platform folder or `pubspec.yaml` change in this feature |
| iOS and macOS | Not verified: cannot build on Windows |
| Manual check against the local API | Not done: Auth (F5) is not built, so there is no session |

**Status at that run (2026-11-14): Blocked, not Verified.** (Superseded by the 2026-11-19 approval and the 2026-11-21 re-check below.) Every automated check above passes. This stage's Approval section requires
the user's explicit confirmation of the money-moving writes (`POST /projects/{id}/advances`,
`POST /employees/{id}/advances`, cancel advance) before it can be marked Verified, and `workflow.md` says
money changes need explicit user approval. The pre-approval came from the workflow script's task text; the user's
only message in this run was "continue". Once the user confirms, set Status to Verified; no further checks are needed.


### Follow-ups
- Update `test/app/app_test.dart` for the real Advances page (foundation owner).
- Core-level cross-feature invalidation (cashbook, payroll, project workspace) to replace URL markers.
- Central tracker `docs/features/README.md` line 58: set Advances to Blocked (awaiting explicit money approval) x3
  (not owned here).
- Move `AdvancesQuery` keys into `RouteQuery`.

## Integration note (2026-11-18)
Cross-module refresh now goes through the core `LedgerRevision` signal ([F13](../foundation/f13-ledger-revision.md)). This feature's money/ledger writes bump it after the server confirms, and its ledger-derived reads watch it, so open screens in other modules reload. Whole-app checks on 2026-11-18: analyze clean, 3061 tests passed, web, Windows and Android debug builds succeeded (output in F13).

## Re-check after approval (2026-11-21)

### Plan
Re-check the three money actions' wiring against the .NET rules listed in `02-logic.md` (Re-check): role gates
(`Api/Security/Policies.cs` 23-24), one idempotency key per intent and no automatic retry
(`Api/Filters/IdempotentAttribute.cs`), success only after the server confirms, invalidation plus the
`LedgerRevision` bump, and the inactive-employee and closed-project gates (`EmployeeService.cs` 90,
`LedgerPostingService.cs` 26). Add tests where behavior was untested. No route, screen or provider is added.

### Review
**Reviewed by:** Claude (self-review) on 2026-11-21.

| Action | Gate in the app | .NET | Result |
|---|---|---|---|
| Record client receipt | Owner/Admin; project loaded and not Closed; handoff auto-open only then | `ManageOperations`; `PROJECT_CLOSED` | OK |
| Pay employee advance | Owner/Admin; employee active | `ManageOperations`; inactive → `INVALID_STATE` | OK |
| Cancel employee advance | Owner/Admin; `isCancellable` (Open, not linked to a payment); inactive employees allowed | `ManageOperations`; `CancelAdvanceAsync` guard; no `IsActive` check | OK |
| Idempotency | Key from the form tracker on both POSTs; none on cancel; submit disabled in flight | Only 2xx stored; cancel is not `[Idempotent]` | OK |
| Refresh | Invalidate list, party summary, picker balances, accounts; `LedgerRevision.bump()` on success only | n/a | OK; tests were missing (added) |

External review, 2026-11-21: the central tracker (`docs/features/README.md` line 69 and open question A2) still says
Blocked for advances. Confirmed, but not fixed in this task because the tracker is outside the advances file
ownership; see the finding in `02-logic.md` (Re-check, Review) and the Follow-ups below.

Approval: the 2026-11-19 direct answer above.

### Execution
- No wiring logic changed; the detail dialog's recovery field now uses `payrollRecovery` (`advances_page.dart`).
- Tests added in `advances_controllers_test.dart`: each confirmed write bumps `LedgerRevision` once; failed writes
  leave it unchanged; a confirmed cancel re-fetches the advances list. Page test for an advance in unpaid payroll
  (see `01-ui.md`).

### Verification
Verify step run on 2026-11-21. Full output is in [02-logic.md](02-logic.md#verification-1). Codegen wrote 140 outputs.
Format: `0 changed`. `flutter analyze` (advances paths): `No issues found!`. Boundaries: `PASS` (exit 0).
`flutter test test/features/advances`: `00:25 +123: All tests passed!`. That result came after a test-only fix: the
inactive-employee page test now calls `ensureVisible` on "View advance" before tapping it, because the longer notice
pushed the row below the 900 px viewport.

A live check against the API as Owner and as Site Supervisor is still not done. F5 is built, but it needs a running API
and test accounts.

### Follow-ups
- Central tracker `docs/features/README.md`, Advances row and open question A2: change from Blocked to "Approved
  2026-11-19; 2026-11-21 re-check Verified (automated, feature-scoped)" (outside this task's file ownership).
- The detail's "Paid from" / "Received into" shows `—` for an account that is now inactive, because
  `cashAccountsProvider` keeps active accounts only (for the forms). An unfiltered read needs a new provider and codegen.
