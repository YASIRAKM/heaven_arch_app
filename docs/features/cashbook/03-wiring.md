# Cashbook: Wiring

**Status:** Verified (2026-11-16; analyze and tests scoped to this feature)
**Started:** 2026-11-11

## 1. Plan

### Goal
`/money/cashbook` shows the live cashbook for Owners and Administrators: period and account chosen in the URL,
server totals, filtered movements, entry details with reconcile, and the record-movement, transfer and account forms
posting through the Logic stage's use cases with idempotency keys.

### Sources
- [01-ui.md](01-ui.md) (Views and callbacks), [02-logic.md](02-logic.md) (use cases, errors, idempotent writes).
- `lib/features/cashbook/presentation/cashbook_routes.dart` (placeholder), `lib/app/router/routes.dart`
  (`AppRoutes.cashbook`, `cashbookName`; no detail path because the API has no entry GET),
  `docs/features/foundation/f11-shell.md` (routing pattern), `f12-module-kit.md` (form and dialog usage).
- `../HeavenArchitecture/docs/api/endpoints.md` §2 and §6.4 (every cashbook endpoint is Owner, Admin) and §4 (which
  other modules post cashbook entries).
- `lib/core/session/current_user_role.dart`, `lib/shared/search/global_search_controller.dart`.

### Scope
- In scope: controllers, `CashbookPage`, dialog binders, route builder, URL state, invalidation, role gating,
  failure display, tests.
- Out of scope: invalidating other features' providers (vendors, payroll, advances, reports do not exist yet).

### Design

**Screen binding**

| View | Route | Controller | Use cases | Role rules |
|---|---|---|---|---|
| `CashbookView` → `CashbookDaybookView` | `/money/cashbook?tab=daybook&from&to&accountId&filter&q` | `CashbookController(CashbookPeriod)` (AsyncNotifier family) | `GetCashbook` | read: Owner, Admin; others see the server's 403 message |
| `CashbookView` → `CashAccountsView` | `/money/cashbook?tab=accounts` | `CashAccountsController` | `GetCashAccounts` | Owner, Admin |
| `CashEntryDetailsView` (dialog) | same route | `CashReconcileController` | `ReconcileCashEntries` | Owner, Admin |
| `RecordFormDialog` + `CashEntryForm` | same route | `CashEntryController` | `AddManualCashEntry` (idempotent) | Owner, Admin |
| `RecordFormDialog` + `CashTransferForm` | same route | `CashTransferController` | `TransferCash` (idempotent) | Owner, Admin |
| `RecordFormDialog` + `CashAccountForm` | same route | `CashAccountFormController` | `CreateCashAccount`, `UpdateCashAccount` | Owner, Admin |

**Handoff target (added 2026-11-12, code review CR-5).** Vendors, payroll and advances hand off to
`/money/cashbook?sourceType=...&sourceId=...&from=...&to=...&returnTo=...&returnLabel=...` (React
`ModulePage.tsx:372-373`). The page reads `ReturnContext.fromUri` and passes it with `onReturn`
(`context.go(returnContext.path)`) to `CashbookDaybookView`. The API has no entry GET and no source filter, so once
the period loads the page opens `CashEntryDetailsView` for the movement whose `sourceType` and `sourceId` match; if
none is in the period it shows an info callout ("This payment's cash movement is not in the selected period.") and
keeps the period picker. The calling module sets `from`/`to` to the payment date. The query keys `sourceType` and
`sourceId` are defined in `cashbook_routes.dart`; the sending modules build the link.

URL query keys (`tab`, `from`, `to`, `accountId`, `filter`, `q`, `sourceType`, `sourceId`) are defined in the feature's routes file; dates are
`yyyy-MM-dd`. Filtering by direction, reconciliation and search runs on the loaded period in a pure presentation
helper (the API filters only by period and account), and the result is wrapped in a one-page `Paged<T>`.

**Actions**

| Callback | Controller method | Use case | Success result | Failure result |
|---|---|---|---|---|
| `onTabChanged`, `onFilterChanged`, `onSearchChanged` (debounced), `onAccountChanged` | none (URL update) | none | new URL, list re-filters or re-fetches | n/a |
| `onPickPeriod` | none (date range picker, URL update) | `GetCashbook` via family | new period loads; old rows stay while loading | range error from the server shown in the list error callout |
| `onRetry` | `ref.invalidate` of the family | `GetCashbook` / `GetCashAccounts` | data | error state |
| `onRecordMovement` | `CashEntryController.submit` | `AddManualCashEntry` | dialog closes, snackbar "Cash movement recorded.", invalidate | form stays open; fields mapped; `PROJECT_CLOSED`, 404 shown in the form callout |
| `onTransfer` | `CashTransferController.submit` | `TransferCash` | same | `toAccountId` error inline |
| `onReconcileShown` | `CashReconcileController.reconcile(ids, true)` | `ReconcileCashEntries` | `ConfirmActionDialog` closes, snackbar "N entries marked reconciled." | callout in the dialog |
| `onOpenEntry` | none | none | details dialog | n/a |
| `onToggleReconciled` | `CashReconcileController.reconcile([id], !isReconciled)` | `ReconcileCashEntries` | dialog closes, snackbar | callout in the dialog |
| `onReturn` | none | none | `context.go(returnContext.path)` | n/a |
| `onOpenProject` | none | none | `context.goNamed(AppRoutes.projectWorkspaceName, {projectId})` with a return link | not found handled by the target |
| `onAddAccount`, `onEditAccount` | `CashAccountFormController.create/update` | `CreateCashAccount` / `UpdateCashAccount` | dialog closes, snackbar | `DUPLICATE_RECORD` on the form; name errors inline |

**Invalidation**

| Action | Providers to invalidate | Why |
|---|---|---|
| Manual entry, transfer | `cashbookControllerProvider` (all periods), `cashAccountsControllerProvider` | totals, rows and current balances change |
| Reconcile | `cashbookControllerProvider` | reconciliation badge |
| Create or update account | `cashAccountsControllerProvider`, `cashbookControllerProvider` | balances, names and default flag |
| (other features) | Reports cashbook and dashboard, project ledger when `projectId` is set | listed for those features; they do not exist yet |

**Failures** go through `failureMessage` and the kit: validation inline, conflict and duplicate in the form callout,
forbidden without retry, not found with a way back, network with retry and input kept, `IDEMPOTENCY_CONFLICT` resets
the key (kit).

**Idempotency.** The form kit gives one key per submitted payload; the controller passes it to the use case, so a
retry of the same payload reuses it. Reconcile is not idempotent and is not auto-retried.

**Roles.** `canManage = role is Owner or Administrator`. Other roles (and a null role before Auth Wiring) see every
write disabled with "Only an Owner or Administrator can record cash movements." The shell already hides the module
from Site Supervisors and Viewers.

### Gaps
| Gap | Resolution |
|---|---|
| No entry detail GET; the dialog shows the row as loaded | Re-fetch via invalidation after reconcile |
| No source drill-down beyond project | Open question (01-ui Q2) |
| Project link on manual entries | Not offered until a projects domain exists (README Known gaps) |
| Bulk reconcile over 500 ids | Disabled with a reason ("Narrow the period to 500 movements or fewer") |

### Files
`presentation/providers/` `cashbook_controller.dart`, `cash_accounts_controller.dart`, `cash_entry_controller.dart`,
`cash_transfer_controller.dart`, `cash_reconcile_controller.dart`, `cash_account_form_controller.dart`;
`presentation/models/` `cashbook_route_state.dart`, `cashbook_view_mapper.dart`, `cashbook_entry_filter.dart`;
`presentation/pages/` `cashbook_page.dart`, `cashbook_dialogs.dart`; `presentation/cashbook_routes.dart`; tests under
`test/features/cashbook/presentation/`.

### Tests
Controllers (loading → data, loading → error, each write's success and failure, invalidation), the page with mocked
repositories at 400 and 1280 wide (states, role gating, dialog submit reaches the use case with the key, server field
errors on the right field), route state round trip, entry filter helper.

### Dependencies
Cashbook UI (built, verify pending) and Logic (awaiting approval). F5 Auth Wiring for live data.

### Risks and open questions
- Until Auth Wiring lands, the role is null and every write is disabled; reads return 401.

## 2. Review

**Reviewed by:** Claude on 2026-11-11, against the UI Views' callbacks, the Logic plan and `endpoints.md`.

### Checklist
- [x] Every View callback maps to a controller action or a navigation
- [x] Invalidation map covers every affected screen in this feature; cross-feature ones are listed
- [x] Each failure type has a defined UI outcome
- [x] Role rules match the endpoint `Access` column (all Owner, Admin)
- [x] Deep links and web refresh work (all view state in the URL)

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| The family key includes `accountId`; invalidating the family invalidates every period | Low | Intended: any write can change any period's totals |
| Bulk reconcile is a money-adjacent state change without idempotency | Medium | Confirmation dialog names the count; no auto-retry |

### Code review findings (2026-11-12)
| # | Finding | Severity | Verdict | What was done |
|---|---|---|---|---|
| CR-1 | Route still shows `ModulePlaceholderPage` (`cashbook_routes.dart:13`); no controllers, page, invalidation or AsyncValue wiring | High | Valid | Not built: waits for the user's explicit money/ledger approval (see Approval). The orchestrating workflow's task text again states a pre-approval "incl. money/auth" dated 2026-11-11. That text is script output; the user's own message for this run was "continue", which does not name money or ledger work, so `workflow.md` still requires explicit approval in the user's words. |
| CR-5 | Handoffs need a return link and a deep-linkable way to open the handed-off movement | Medium | Valid | View part fixed in the UI stage ([01-ui.md](01-ui.md)). This plan now binds `returnContext`/`onReturn` and opens the entry from `?sourceType=&sourceId=` (Design, "Handoff target"; Actions, `onReturn`). Built with the rest of Wiring on approval |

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
- `presentation/cashbook_routes.dart`: `/money/cashbook` now builds `CashbookPage(uri)`; the placeholder is gone.
- `presentation/cashbook_route_query.dart`: `CashbookQuery` keys and `CashbookRouteState` (tab, from, to,
  accountId, filter, q, sourceType, sourceId), parsed from and written to the URL.
- `presentation/providers/cashbook_queries.dart`: `cashbookProvider(CashbookPeriod)` and
  `cashbookAccountsProvider`, both with automatic retry off.
- `presentation/providers/cashbook_mutations.dart`: `CashEntryController`, `CashTransferController`,
  `CashReconcileController`, `CashAccountFormController`. Entry, transfer and account saves invalidate every
  `cashbookProvider` period and `cashbookAccountsProvider`; reconcile invalidates `cashbookProvider`.
- `presentation/providers/cashbook_permissions.dart`: Owner or Administrator may write; others see "Only an Owner
  or Administrator can record cash movements."
- `presentation/models/cashbook_view_mapper.dart`: entity to View data, source labels, and the local
  direction/reconciliation/search filter over the loaded period.
- `presentation/pages/cashbook_page.dart` and `cashbook_dialogs.dart`: daybook and accounts tabs, period picker,
  account menu, debounced search (300 ms) in the URL, record movement and transfer (form key sent as
  `Idempotency-Key`), mark shown reconciled (confirmation names the count; disabled over 500), entry details with
  reconcile toggle and Open project (go to the project workspace with a return link), account add and edit, the
  `returnTo` link, and the handoff that opens the movement matching `sourceType` and `sourceId`.
- Tests: `presentation/providers/cashbook_controllers_test.dart`, `presentation/cashbook_route_query_test.dart`,
  `presentation/pages/cashbook_page_test.dart` (400 and 1280 wide: totals for the URL period, handoff opens the
  movement; read error; record movement reaches the use case with `key-1` and closes on success; Viewer cannot open
  the form; Accounts tab).

### Deviations
- Reads are functional family providers (`cashbookProvider`, `cashbookAccountsProvider`) rather than
  `CashbookController` / `CashAccountsController` notifiers; the invalidation targets are those providers.
- When a handed-off movement is not in the period, the page shows a snackbar instead of an info callout: the View
  has no slot for extra notices and Views belong to the UI stage.
- A new period is a new family key, so it shows loading rather than the previous period's rows.
- Record movement is disabled with "Add an active cash account first." when no account is active; transfer needs two
  active accounts. These are usability aids; the server still decides.
- Manual entries are still sent with `projectId: null` (README Known gaps): a project picker is new UI.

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

## Integration note (2026-11-18)
Cross-module refresh now goes through the core `LedgerRevision` signal ([F13](../foundation/f13-ledger-revision.md)). This feature's money/ledger writes bump it after the server confirms, and its ledger-derived reads watch it, so open screens in other modules reload. Whole-app checks on 2026-11-18: analyze clean, 3061 tests passed, web, Windows and Android debug builds succeeded (output in F13).
