# Cashbook: Links between payments and cash movements (phase 2)

**Status:** Partial. The cashbook side is verified (2026-11-21; analyze and tests scoped to this feature). The scope
item "links from vendors, payroll and advances to the matching cashbook movement" is **open**: no sending module
hands off a `sourceType`/`sourceId` yet (see Review finding R1 below).
**Started:** 2026-11-21

Tracker follow-up: "vendors, payroll and advances to the matching cashbook movement". This step does the cashbook
side only (file ownership: `lib/features/cashbook/`); the sending modules are other features.

## 1. Plan

### Sources
- `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Cashbook/CashbookContracts.cs`:
  `CashbookEntryDto(Id, EntryDate, AccountId, AccountName, Direction, Amount, Description, SourceType, SourceId,
  ProjectId, ReconciliationState, ReversesEntryId, IsReversed)`; `CashbookQuery { From, To, AccountId }` (no source
  filter); no entry GET in `CashbookController.cs`.
- `../HeavenArchitecture/src/HeavenArchitecture.Application/Common/LedgerPostingService.cs`:
  - `PostCash(accountId, date, direction, amount, sourceType, sourceId, ...)` (lines 83-101): every cash movement
    carries the posting record's type and id.
  - `ReverseSourceAsync` (lines 107-180): a void appends a reversal with the **same** `SourceType`/`SourceId`,
    `ReversesEntryId = original.Id`, dated on the void date, and sets `IsReversed` on the original.
  - `LedgerSources` (lines 184-196): `ClientAdvance`, `VendorPayment`, `PayrollPayment`, `EmployeeAdvance`,
    `VehicleTransaction`, `AssetOrExpense`, ...
- `CashbookService.cs` lines 13-14, 94, 109-110: `ManualCashEntry`; `CashTransfer` posts an outflow and an inflow
  sharing one source id.
- Posting call sites and the id they use as `SourceId` (all returned by the API on the record's DTO):

  | Record (DTO) | Source type | `SourceId` = | Call site |
  |---|---|---|---|
  | `VendorPaymentDto(Id, VendorId, PaymentDate, Amount, Mode, CashAccountId, ...)` | `VendorPayment` | payment `Id` | `VendorService.cs:141` |
  | `PayrollPaymentDto` | `PayrollPayment` | payment line `Id` | `PayrollService.cs:169` |
  | `EmployeeAdvanceDto(Id, EmployeeId, AdvanceDate, Amount, ..., CashAccountId, ...)` | `EmployeeAdvance` | advance `Id` | `EmployeeService.cs:102` |
  | `ClientAdvanceDto(Id, ProjectId, ReceivedDate, Amount, Mode, CashAccountId, ...)` | `ClientAdvance` | receipt `Id` | `ProjectService.cs:185` |
  | vehicle transaction, asset or expense | `VehicleTransaction`, `AssetOrExpense` | record `Id` | `VehicleService.cs:146,150`, `AssetExpenseService.cs:138` |
- Existing Flutter handoff target: [03-wiring.md](03-wiring.md) "Handoff target" (`/money/cashbook?sourceType=
  &sourceId=&from=&to=&returnTo=&returnLabel=`), `CashbookQuery` in `lib/app/router/routes.dart`, `CashSourceTypes`
  in `domain/entities/cashbook_enums.dart`.
- React: `workledger-operations/src/components/ModulePage.tsx:248-253` ("View payment source" on paid vendor and
  payroll rows, "View cash source" in the cashbook), `:372-373` (handoff to `/money/cashbook`).

### Gaps found
1. The handoff opened the first entry matching `sourceType` + `sourceId`. For a voided payment the period can hold
   the original and its reversal (same source); the server's order decided which one opened.
2. The entry details had no way to reach the movement linked by the API's ids: the other leg of a transfer, the
   reversal of an entry, or the entry a reversal reverses.

### Design
- `presentation/models/cash_movement_links.dart` (pure, presentation):
  - `handoffCashMovement(entries, sourceType, sourceId)`: the original (non-reversal) match first, else the
    reversal.
  - `linkedCashMovements(entry, entries)` → `CashLinkedMovementViewData` with `CashMovementRelation`
    (`reversedEntry` by `reversesEntryId`; `reversal` by the other's `reversesEntryId`; `transferLeg` for the same
    `CashTransfer` source; `sameSource` otherwise). A reversal of a sibling is not listed (reached from the sibling).
  - Only the loaded period is searched (no entry GET, no source filter in the API).
- `CashEntryDetailsView`: `linked` + `onOpenLinked`; a "Linked movements" section with "Open" per row
  (semantic label "Open other side of transfer", etc.).
- `showCashEntryDetailsDialog`: closes the current dialog and opens the linked one.
- `CashbookPage`: handoff uses `handoffCashMovement`; `_openEntry` passes the links from the loaded period.

### Not built (other features' files)
The links **from** the payment records (vendor payments, payroll payment lines, employee advances, client receipts)
live in vendors, payroll, advances and projects. Each needs only `CashbookQuery` (`routes.dart`) and
`CashSourceTypes` (cashbook domain, importable):
`/money/cashbook?sourceType=<CashSourceTypes.x>&sourceId=<record id>&from=<date>&to=<date>&accountId=<cashAccountId>`
plus `ReturnContext` query keys. Returned as follow-ups. `advances_page.dart:164-169` today opens the cashbook with
only a return link.

## 2. Review
**Reviewed by:** Claude on 2026-11-21 against the sources above.

| Check | Result |
|---|---|
| Every link uses an id the API returns | Yes: `sourceType`, `sourceId`, `reversesEntryId` on `CashbookEntryDto` |
| Nothing invented | No entry GET, no source filter, no cross-period lookup; out-of-period links are simply not listed, and the existing "not in the selected period" message stays |
| Money figures | Shown as returned (`Decimal`), never combined |
| Layering | Pure helper in presentation `models/`; no data import; no cross-feature import |
| Writes | None: navigation only |

| Finding | Severity | Resolution |
|---|---|---|
| A voided payment's reversal may be dated outside the period | Low | Then only the original is listed; the reversal is found by widening the period. Documented in the helper |
| Sending modules are outside this step's ownership | Medium | Follow-ups with the exact query |

### Post-build review (2026-11-21)
| # | Finding | Verified? | Resolution |
|---|---|---|---|
| R1 (medium) | The links from payment records to their cashbook movement were not built, yet the step was marked Verified. Outside `lib/features/cashbook`, nothing uses `CashSourceTypes` or `CashbookQuery.sourceType`/`sourceId`; `advances_page.dart:164-169` opens the cashbook with only a return link; vendors and payroll have no cashbook handoff | Yes. Rechecked 2026-11-21: `CashbookQuery` is used only by its declaration (`routes.dart:298`) and `cashbook/presentation/cashbook_route_query.dart`; `advances_page.dart` `_openCashbook()` passes only `_here.toQueryParameters()`. The .NET `SourceId` for each record is its own id (`VendorService.cs:141`, `PayrollService.cs:169`, `EmployeeService.cs:102`, `ProjectService.cs:185`) | **Not fixed in code by this agent.** The fix touches `lib/features/{vendors,payroll,advances,projects}` and `lib/app/router/routes.dart` (shared location builder), which are outside this step's file ownership. A builder inside `lib/features/cashbook/presentation/` would not help, because the rules let other features import only the cashbook **domain**, and a domain file may not import `app/router/routes.dart`. Status changed from Verified to Partial; the four handoffs, the shared builder and their widget tests are follow-ups. The cashbook receiving side (`CashbookRouteState.fromUri`, `handoffCashMovement`) is built and tested, so each sender needs no cashbook change |

### Approval
Approved by user on 2026-11-19 (direct answer): decision 2 confirms money/ledger work for vendors (record payment),
payroll (mark paid) and advances (pay, record receipt), whose cash movements these links reach; decision 4 ("Do the
cleanup") covers the tracker's cross-module link follow-up. No write, posting or ledger behavior changes here.

## 3. Execution
Built 2026-11-21.

Files added:
- `lib/features/cashbook/presentation/models/cash_movement_links.dart`
- `test/features/cashbook/presentation/models/cash_movement_links_test.dart` (8 tests)

Files changed:
- `lib/features/cashbook/presentation/widgets/cash_entry_details_view.dart` (`linked`, `onOpenLinked`, private
  `_LinkedMovements`, `_LinkedMovementRow`)
- `lib/features/cashbook/presentation/pages/cashbook_dialogs.dart` (passes links; close-then-open)
- `lib/features/cashbook/presentation/pages/cashbook_page.dart` (handoff via `handoffCashMovement`; links on open;
  removed two null assertions by reading the source keys into locals)
- `test/features/cashbook/presentation/widgets/cash_entry_details_view_test.dart` (2 tests per width; layout matrix
  now includes a linked row)
- `test/features/cashbook/presentation/pages/cashbook_page_test.dart` (voided payment opens the original; transfer
  leg opens from the details)

### Deviations
- None from the plan above.

## 4. Verify
Run 2026-11-21 from `C:\Users\yasir\projects\heavens_architecture`. Scope: this feature (other features are being
built at the same time). Flutter builds were not run because no platform code, plugins or `pubspec.yaml` changed.

| Step | Command | Result |
|---|---|---|
| Codegen | `C:\flutter\bin\dart.bat run build_runner build --force-jit` (no cashbook declarations changed; run for the shared tree) | Pass: `Built with build_runner/jit in 39s; wrote 39 outputs.` |
| Format | `C:\flutter\bin\dart.bat format lib\features\settlement lib\features\cashbook test\features\settlement test\features\cashbook` | Pass: `Formatted 146 files (0 changed) in 0.49 seconds.` |
| Analyze | `flutter analyze lib\features\cashbook test\features\cashbook` | Pass: `No issues found! (ran in 2.2s)` |
| Boundaries | `powershell -NoProfile -ExecutionPolicy Bypass -File .claude\skills\verify\check_boundaries.ps1` | Pass: `exit code: 0`, `PASS: no import-boundary violations.` No hit under `features/cashbook/` |
| Greps | `dart:io`, `print(`, `Dio(`, `SharedPreferences.getInstance(`, `FlutterSecureStorage(`, `Connectivity(`, `// ignore` in hand-written cashbook files; `/data/` in `presentation/pages` and `widgets` | No matches |
| Tests | `flutter test test\features\cashbook` (includes `cash_movement_links_test.dart` and the new details and page tests) | Pass: `00:29 +183: All tests passed!` |

### Re-check after review R1 (2026-11-21)
Only docs changed (no code in `lib/` or `test/`), so codegen was not re-run.

| Step | Command | Result |
|---|---|---|
| Analyze | `C:\flutter\bin\flutter.bat analyze lib\features\cashbook lib\features\settlement test\features\cashbook test\features\settlement` | Pass: `No issues found! (ran in 8.1s)` |
| Tests | `C:\flutter\bin\flutter.bat test test\features\cashbook test\features\settlement` | Pass: `01:03 +342: All tests passed!` |

These checks cover the cashbook side only. The open scope item (R1) has no tests because it is not built.

## 5. Follow-ups
Open scope item from this step (R1). Each sender should get a widget test that checks the generated location.
- Vendors: "View payment source" on a payment row → cashbook handoff with `CashSourceTypes.vendorPayment`, the
  payment `id`, `from`/`to` = `paymentDate`, `accountId` = `cashAccountId`.
- Payroll: same for each paid payment line (`CashSourceTypes.payrollPayment`, payment line id, paid date).
- Advances: employee advance (`employeeAdvance`, advance id, `advanceDate`) and client receipt (`clientAdvance`,
  receipt id, `receivedDate`); today `advances_page.dart` opens the cashbook without the source.
- Fleet / equipment (optional): `vehicleTransaction`, `assetOrExpense`.
- Optional: a shared handoff-location builder next to `CashbookQuery` in `routes.dart` (app owner), so the four
  modules do not each assemble the query.
