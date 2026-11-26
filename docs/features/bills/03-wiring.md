# Bills review: Wiring

**Status:** Verified 2026-11-14. Post, returns and voiding a posted bill are not offered, awaiting the
user's explicit approval (Q1).
**Started:** 2026-11-12

## 1. Plan

### Goal
`/money/bills` and `/money/bills/:billId` show live data. A reviewer can filter, search, page, open the next draft,
mark a draft reviewed, hand a bill to Materials & bills for editing, void an unposted bill, and jump to the vendor and
the project workspace, with a way back.

### Sources
[01-ui.md](01-ui.md), [02-logic.md](02-logic.md), `endpoints.md` §2 and §6.3 `Access`, `f11-shell.md` routing pattern,
`f12-module-kit.md` (confirm dialog, form dialog, handoff), `.claude/rules/wiring.md`, UX §4.9, Journey B,
`lib/features/projects/presentation/widgets/workspace_tab.dart` (`WorkspaceTab.bills.slug` = `bills`),
`lib/features/materials/presentation/materials_query_keys.dart` (`editBill`).

### Scope
- In scope: routes, pages, controllers, dialog hosts, invalidation, role rules, failures, handoffs.
- Out of scope until Q1: "Confirm & post bill" (with the confirmed net and an idempotency key), returns, void of a
  posted bill.

### Design
**Screen binding**
| View | Route | Controller / providers | Use cases | Role rules |
|---|---|---|---|---|
| `BillsListView` | `/money/bills?status=` | `billsPage(status)`, `billsMetrics`, `BillsListQueryController(scope)` | `GetMaterialBills` | any member |
| `BillDetailView` | `/money/bills/:billId?returnTo&returnLabel` | `billDetail(billId)`, `BillActionsController(billId)` | `GetMaterialBill`, `ReviewMaterialBill`, `VoidMaterialBill` | review/edit: O, A, S; void: O, A |

**Actions**
| Callback | Controller method | Use case | Success | Failure |
|---|---|---|---|---|
| Status chip | URL `?status=` | `GetMaterialBills` | list reloads | list error with retry |
| Search, page | `BillsListQueryController` | `GetMaterialBills` | | |
| Review next bill | navigation to `metrics.nextDraftId` | none | detail opens | disabled with reason when no draft |
| Open bill (row) | navigation with `returnTo` | none | | detail not found → "Back to bills" |
| Go to Materials & bills (empty) | navigation | none | | |
| Mark reviewed | `BillActionsController.review` in `ConfirmActionDialog` | `ReviewMaterialBill` | dialog closes, snackbar | message in dialog; Cancel leaves the bill unchanged |
| Edit bill | handoff to `/operations/materials?editBill=:id&returnTo` | `UpdateMaterialBill` (materials) | back to this bill | editor shows the failure |
| Void bill (unposted) | `BillActionsController.voidBill` in a reason form | `VoidMaterialBill` | dialog closes, snackbar | field/callout, input kept |
| Open vendor | `/money/vendors/:vendorId?returnTo` | none | | vendor page handles access |
| Open project workspace | `/projects/:projectId/workspace/bills` | none | | projects page handles 404 |
| Retry | invalidate `billsPage`, `billsMetrics` / `billDetail` | | | |

**Invalidation**
| Action | Providers | Why |
|---|---|---|
| Review, void (this module), create/edit (materials) | `MaterialBillsRevision.bump()` → `billsPage`, `billsMetrics`, `billDetail`, `materialsBillsPage`, `materialsMetrics`, `materialBillForEdit`, `captureDetail` | status and counts change in both modules |
| Post, returns, void posted | n/a in this build | would also need vendor, project ledger and report providers (Q1) |

**Failures**: shared mapper; invalid state (e.g. already reviewed elsewhere) shows the server message in the dialog;
not found / forbidden on the detail show "Back to bills"; network keeps the dialog open.

**Role rules**: `BillsPermissions` from `currentUserRoleProvider`. Viewer and no session: read only. Owner and
Administrator also see a note that posting (unposted bill) or returns and voiding (posted bill) are not available.

**Gaps**: post, returns, void posted (Q1); attachment preview (Q9).

### Files
`lib/features/bills/presentation/`: `bills_routes.dart`, `bills_query.dart`, `bills_permissions.dart`,
`providers/bills_read_providers.dart`, `providers/bills_list_query_controller.dart`,
`providers/bill_actions_controller.dart`, `providers/bills_mutation_state.dart`, `pages/bills_page.dart`,
`pages/bill_detail_page.dart`, `pages/bill_review_host.dart`, `pages/bill_void_host.dart`.

### Tests
`test/features/bills/presentation/providers/bills_providers_test.dart` (page loading → data / error, status and page
sent, metrics and next draft, month boundaries, review success bumps revision, void failure kept, double submit
ignored, detail reload on revision, debounce); `test/features/bills/presentation/pages/bills_pages_test.dart` (queue at
400 and 1280, URL status, empty, error retry, detail actions per role and status at both widths, posting note, review
success and failure, not found, handoff key equals the materials key).

### Dependencies
Materials Logic and the materials editor (handoff target). F5 Auth for live data.

### Risks and open questions
- **Q1**: approval for post (with the confirmed net and an idempotency key), returns, void posted.
- Q2: supervisor review follows the API, not UX §4.9.
- Q5: "Review next bill" opens the first draft in the server's order; reviewer assignment is not in the API.
- The project workspace tab slug `bills` is written here as a string because this module may not import the projects
  presentation layer.

## 2. Review

**Reviewed by:** Claude on 2026-11-12 (self-review).

### Checklist
Common:
- [x] Every source was re-read, not assumed
- [x] Nothing in scope is missing from the sources, and nothing is invented
- [x] Unspecified rules are questions, not guesses
- [ ] Fits `architecture.md`, `solid.md` and `riverpod.md`: the `materials/di/` import (see 02-logic)
- [x] Works on compact, medium and expanded, and on web
- [x] Test plan covers every required kind in `testing.md`

Wiring:
- [x] Every View callback maps to a controller action or navigation
- [x] Invalidation map covers every affected screen
- [x] Each failure type has a defined UI outcome
- [x] Role rules match the endpoint `Access` column
- [x] Deep links and web refresh work (status in the URL, id in the path, way back in the query)

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| React row action "Confirm & post bill" moves money | High | Not offered; Owner/Admin see why (Q1) |
| Voiding a draft or reviewed bill has no ledger effect (`MaterialBillService.VoidAsync` reverses only posted bills) | Medium | Offered to O, A for unposted bills only |
| The edit key is owned by materials presentation | Low | Repeated in `BillsQueryKeys.materialsEditBill`; a test checks it equals `MaterialsQueryKeys.editBill` |
| Review/void share one controller | Low | Each dialog shows only its own action's state and resets on open |

### Review findings, 2026-11-16 (external review of materials and bills)
Checked against the code and sources first. The full table for both modules is in
[../materials/03-wiring.md](../materials/03-wiring.md) (R1 to R5); the ones that touch Bills review:

| # | Finding | Verdict | What was done |
|---|---|---|---|
| R2 | "Confirm & post bill" (React `ModulePage.tsx:247`), returns and voiding a posted bill are hard-disabled (`bills_permissions.dart` `canPostToLedgers => false`) although `MaterialBillsController.cs` offers `POST {id}/post` (`ManageOperations`, `[Idempotent]`, `confirmedNetAmount` must equal the server net, `MaterialBillCalculator.EnsureConfirmedTotal`), `{id}/returns` (`[Idempotent]`, amount ≤ `NetAmount − PostedReturnTotal`) and `{id}/void` (posted bills get reversals) | Correct as a description | **Not done.** The finding's fix first needs the user's own approval naming money/ledger work. This run only received "continue" from the user; the pre-approval is in the workflow's computed task text. Switching `canPostToLedgers` on was refused by the session's permission check, and the refusal was not worked around. Planned shape for when it is approved: `ConfirmActionDialog` showing bill, vendor, project and server `netAmount`, sending it as `confirmedNetAmount` with the dialog's idempotency key; a return form (date, reason, lines) that previews the amount and refuses more than `netAfterReturns`, with an idempotency key; void of a posted bill with a reversal warning; each bumps `MaterialBillsRevision` and must also refresh the vendor and project ledgers (needs R3's shared signal). Remains Q1. |
| R3 | Project workspace Bills tab stale after a materials handoff | Correct | Not done: `lib/features/projects` / `lib/core` are outside this run's ownership. Follow-up. |

### Approval
Non-money wiring: as in [02-logic.md](02-logic.md). Post, returns and void posted: **not approved** (Q1).

## 3. Execution

### Changes
Added (2026-11-12): every file listed under Files; `bills_routes.dart` placeholder replaced by `BillsPage` and
`BillDetailPage`. Tests listed under Tests.

### Deviations from plan
1. Built in the same run as UI and Logic, before the serialized verify step, as the task directs.

### Verification
| Check | Result |
|---|---|
| Codegen | Pass: `build_runner build --force-jit` wrote 27 outputs after the retry change; no generator errors |
| Format | Pass: `Formatted 208 files (0 changed)` on the final run |
| `flutter analyze` | Pass: `No issues found! (ran in 5.1s)` for `lib/features/{materials,bills}` and `test/features/{materials,bills}` |
| Architecture boundaries | Pass, with the documented exception: bills imports `lib/features/materials/di/materials_providers.dart` (2 files). Otherwise no `/data/` import in `pages/` or `widgets/`, no `dart:io`, `print(`/`debugPrint(`, concrete plugin constructors, `TODO` or `UnimplementedError` in `lib/features/bills` |
| `flutter test` | Pass. `flutter test test/features/bills`: `00:03 +25: All tests passed!` (first run: 2 failures, fixed, see below) |
| `flutter build web` | Not run: this step ran per-feature analyze and tests only; a whole-app build depends on features other agents are editing now |
| `flutter build windows` | Not run: same reason as web |
| iOS and macOS | Not verified: cannot build on Windows |
| Manual check | Not run: sign-in (F5) not built |

Verify step run 2026-11-14 (commands from `C:\Users\yasir\projects\heavens_architecture`):
- `C:\flutter\bin\dart.bat run build_runner build --force-jit`: first run `wrote 0 outputs` (all parts present); after the retry change below `Built with build_runner/jit in 27s; wrote 27 outputs.`
- `C:\flutter\bin\dart.bat format lib/features/materials lib/features/bills test/features/materials test/features/bills`: final `Formatted 208 files (0 changed)`.
- `flutter analyze lib/features/materials test/features/materials lib/features/bills test/features/bills`: first run 26 `info` lints (6 in bills paths, none errors); final `No issues found! (ran in 5.1s)`.
- `flutter test test/features/bills`: final `00:03 +25: All tests passed!`.

Verify step re-run 2026-11-16 after the review findings (no bills code changed):
- `C:\flutter\bin\dart.bat run build_runner build --force-jit`: `Built with build_runner/jit in 33s; wrote 4 outputs.`
- `C:\flutter\bin\dart.bat format lib/features/materials lib/features/bills test/features/materials test/features/bills`: `Formatted 209 files (0 changed) in 0.64 seconds.`
- `flutter analyze lib/features/materials test/features/materials lib/features/bills test/features/bills`: `No issues found! (ran in 53.9s)`.
- `flutter test test/features/materials test/features/bills`: `01:09 +156: All tests passed!`.

Fixes made in the verify step (small corrections inside the approved scope):
1. Lints: `dart fix --apply` (null-aware element in `bill_returns_card.dart`); cascades for `container()..listen(...)` in `bills_providers_test.dart`.
2. Riverpod 3 retries a failed provider by default, so `billsPage(null).future` never completed with the 404 in the "loading to the failure" test (`disposed during loading state`), and in the app a 403/404/rate limit would be retried automatically, against `wiring.md`. `billsPage`, `billsMetrics` and `billDetail` now use `@Riverpod(retry: noBillsRetry)` (defined in `presentation/providers/bills_mutation_state.dart`).
3. Page test: at 400 px the queue rows are built lazily below the metrics and flow panel, so the compact test now scrolls to the row (`scrollUntilVisible`) and checks no exception.

### Follow-ups
- Q1, then add "Confirm & post bill" (`ConfirmActionDialog` naming bill, vendor, project, net and the ledger effects;
  `PostMaterialBill` with the dialog's idempotency key; invalidate vendor and project ledger providers), returns and
  void posted.
- Tracker row in `docs/features/README.md` (not owned by this run).

## Integration note (2026-11-18)
Cross-module refresh now goes through the core `LedgerRevision` signal ([F13](../foundation/f13-ledger-revision.md)). This feature's money/ledger writes bump it after the server confirms, and its ledger-derived reads watch it, so open screens in other modules reload. Whole-app checks on 2026-11-18: analyze clean, 3061 tests passed, web, Windows and Android debug builds succeeded (output in F13).

## Superseded (2026-11-21)
The "not approved (Q1)" and R2 entries above are superseded: approved by user on 2026-11-19 (direct answer) and built
in [04-ledger-actions.md](04-ledger-actions.md) (verify pending).
