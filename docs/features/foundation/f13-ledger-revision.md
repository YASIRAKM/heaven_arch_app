# F13 Cross-module ledger revision signal

**Status:** Verified (2026-11-18)
**Started:** 2026-11-18 (integration step after all module lanes finished)

## 1. Plan

### Goal
After a confirmed money or ledger write in one module, screens in other modules that show figures derived from that
ledger reload from the server. Before this, features could not invalidate each other's providers (`architecture.md`
allows only another feature's domain), so a project ledger, client roll-up, cashbook or vendor statement kept alive in
another shell branch showed stale numbers. Payroll recorded this as open defect R2; clients, projects, advances,
quotations, materials/bills, fleet, equipment and cashbook/settlement lanes all asked for the same signal.

### Design
- `lib/core/sync/ledger_revision.dart`: `LedgerRevision`, a keep-alive `@Riverpod` notifier holding an `int`. `bump()`
  increments it. No money is computed on the client; the counter only makes reads re-run.
- Writers call `ref.read(ledgerRevisionProvider.notifier).bump()` only after the server confirms:
  - advances: record client receipt, pay employee advance, cancel employee advance (`advances_mutations.dart`)
  - cashbook: manual entry, transfer, account create/edit (`cashbook_mutations.dart`; reconcile does not move money)
  - settlement: finalize, reopen (`settlement_mutations.dart`)
  - payroll: generate, approve, mark paid, cancel payment (`payroll_run_actions_controller.dart`)
  - quotations: approve and revise (`quotation_mutation_controller.dart`)
  - materials and bills: every `MaterialBillsRevision.bump()` also bumps the ledger revision (`materials/di/materials_providers.dart`)
  - fleet entries and vehicles, equipment records (`fleet_mutation_controllers.dart`, `equipment_mutation_controllers.dart`)
  - projects: create, update, reopen (`project_mutations.dart`), so client profiles and settlement lists refresh
- Readers that watch it:
  - projects: `projectsList`, `projectStatusCounts`, `projectDetail`, `projectLedger`, `projectQuotations`,
    `projectBills`, `projectSettlements`, `settlementPreview`
  - clients: `ClientsListController`, `ClientProfileController`, `ClientProjectsController`
  - cashbook: `cashbook`, `cashbookAccounts`
  - advances: every query in `advances_queries.dart`
  - vendors: `vendorDetail`, `vendorLedger`, `vendorPayments`
  - settlement: every query in `settlement_queries.dart`
  - reports: `ReportPreviewController`
- The existing `returned` URL markers in projects and advances stay. They still work and are now redundant for
  refresh; removing them is a follow-up.

### Tests
- `test/core/sync/ledger_revision_test.dart`: starts at 0, bump increments, a watching read reloads after a bump.
- `test/features/payroll/presentation/providers/payroll_action_controllers_test.dart`: mark paid bumps the revision;
  a validation failure does not.

## 2. Review
| Finding | Severity | Resolution |
|---|---|---|
| Bumping before the server confirms would refresh into old data and hide a failure | High | Bumps sit only in the success branch of each `fold` |
| A keep-alive counter is global mutable state | Low | It is a Riverpod provider (allowed for app-wide signals per `riverpod.md`), not a singleton |
| Bills draft saves also bump, causing extra reloads | Low | Accepted: one GET per open screen; simpler than splitting the materials signal |
| Payroll screens themselves do not watch the revision, so an advance paid elsewhere does not refresh an open run | Low | Left as is: payroll generation reads advances server-side when the run is generated; follow-up if wanted |

Checklist: no domain or data file changed; no new dependency; no `dart:io`; no money logic added on the client.

### Approval
Approved: pre-approved by user on 2026-11-11 (incl. money/auth), recorded in the user's memory note
`workledger-full-port-preapproval.md`. This change adds no money write; it only refreshes reads after writes that
already exist.

## 3. Execution
Files added: `lib/core/sync/ledger_revision.dart`, `test/core/sync/ledger_revision_test.dart`.
Files changed: the writers and readers listed above, plus the payroll action test.

## 4. Verify (2026-11-18, whole app)
```
C:\flutter\bin\dart.bat run build_runner build --force-jit   ->  Built with build_runner/jit in 46s; wrote 58 outputs.
C:\flutter\bin\dart.bat format lib test                     ->  Formatted 1526 files (0 changed) in 5.88 seconds.
flutter analyze                                             ->  No issues found! (ran in 28.9s)
flutter test                                                ->  03:16 +3061: All tests passed!
flutter build web                                           ->  √ Built build\web
flutter build windows                                       ->  √ Built build\windows\x64\runner\Release\heavens_architecture.exe
flutter build apk --debug                                   ->  √ Built build\app\outputs\flutter-apk\app-debug.apk
```
iOS and macOS: not verified (no Xcode on this Windows machine). Linux: not built on this machine.
Not done: a manual check against a live API (blocked by F5 auth, see the tracker).
