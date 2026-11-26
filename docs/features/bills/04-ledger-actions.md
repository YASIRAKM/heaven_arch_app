# Bills review: ledger actions and attachments (Wiring, phase 2)

**Status:** Verified 2026-11-21 (codegen, format, scoped analyze, boundaries and scoped tests passed; no web/windows build or live API run)
**Started:** 2026-11-21

The shared plan, sources, review and approval are in
[../materials/04-ledger-actions-and-uploads.md](../materials/04-ledger-actions-and-uploads.md). This doc records the
Bills review part.

## 1. Plan (Bills part)

### Endpoints and .NET rules
| Action | Endpoint | Policy | Rule (`MaterialBillService.cs`) |
|---|---|---|---|
| Confirm & post bill | `POST /material-bills/{id}/post` `{ confirmedNetAmount }` | `ManageOperations`, `[Idempotent]` | Draft or Reviewed; Posted returns unchanged; `EnsureConfirmedTotal` (l. 112-135) |
| Void bill (any but Voided) | `POST /material-bills/{id}/void` `{ reason }` | `ManageOperations` | posted: reverse bill and every return, dated business today (l. 137-159); reason required ≤ 500 |
| Record return | `POST /material-bills/{id}/returns` | `ManageOperations`, `[Idempotent]` | Posted only; amount = round(Σ round(q×r)) > 0 and ≤ net − posted returns (l. 161-189); line item ≤ 300, quantity > 0, unit ≤ 20, rate ≥ 0, reason ≤ 500 |
| Attach files | `POST /material-bills/{id}/attachments` (multipart `files`) | `SiteWork` | not Voided (l. 191-199); images or PDFs |

### Screen binding
| View callback | Page | Controller | Use case |
|---|---|---|---|
| `onPost` (Draft/Reviewed, O/A) | `BillPostHost` (`ConfirmActionDialog`: bill, vendor, project, net, ledger effects, "not a payment") | `BillActionsController.post(net, key)` | `PostMaterialBill` |
| `onRecordReturn` (Posted, `netAfterReturns` > 0, O/A) | `BillReturnHost` → `BillReturnDialog` | `BillActionsController.recordReturn(input, key)` | `RecordMaterialReturn` |
| `onVoid` (Draft/Reviewed/Posted, O/A) | `BillVoidHost(isPosted:)` | `BillActionsController.voidBill(reason)` | `VoidMaterialBill` |
| `onAttach` (not Voided, O/A/S) | snackbar | `BillActionsController.attach()` (picker `imageOrPdf`, several) | `AttachMaterialBillFiles` |

Use cases come from `bills_providers.dart` over `billsMaterialBillRepositoryProvider` (bound in
`lib/app/di/feature_bindings.dart`, F15); no materials `data/` or `di/` import.

Invalidation: every success bumps `DataRevision(materialBills)` → `LedgerRevision` (vendor, project, cashbook,
settlement, reports reload).

## 2. Review
See the shared doc's Review. Bills-specific findings: void wording now depends on the posted state (finding 1); the
return limit uses `netAfterReturns` (finding 3); return quantity must be above zero (finding 4); the old "not
available" notes and their tests were replaced (finding 7). The post-verify findings R1 (field reasons not shown in
the post dialog), R2 (stale net never reloaded after a refusal) and R3 (stale README/tracker status) are recorded
with their checks in the shared doc's "Post-verify review".

### Approval
**Approved by user on 2026-11-19 (direct answer).** User decision 2 confirms money/ledger work for materials/bills
(post, void posted, returns, capture confirm); decision 3 covers the file picker. Quoted in full in the shared doc.

## 3. Execution (2026-11-21)

### Changes
- `presentation/bills_permissions.dart`: `canPostToLedgers` removed; `canAttach` (`SiteWork`) added.
- `presentation/providers/bills_providers.dart`: `postMaterialBill`, `recordMaterialReturn`, `attachMaterialBillFiles`.
- `presentation/providers/bill_actions_controller.dart`: `post`, `recordReturn`, `attach` (+ `attachedCount`);
  `BillAction` gains `post`, `recordReturn`, `attach`.
- `presentation/pages/bill_post_host.dart`, `bill_return_host.dart` (new); `bill_void_host.dart` (`isPosted` note);
  `bill_detail_page.dart` (new actions, attach snackbar listener, unavailable flag removed).
- `presentation/widgets/bill_return_dialog.dart` (new: `BillReturnRules`, `BillReturnDialog`,
  `ReturnLineControllers`); `bill_detail_view.dart` (actions `Confirm & post bill`, `Record return`, `Attach files`;
  "not available" notes removed).

### Tests
- `test/features/bills/presentation/providers/bill_actions_controller_test.dart` (new): post sends net and key and
  bumps the materials and ledger revisions; post failure kept, no bump; return sends input and key; double submit
  ignored; void sends reason; attach picks `imageOrPdf` (several) and uploads every file; cancelled pick stays idle;
  refused upload kept.
- `test/features/bills/presentation/pages/bills_pages_test.dart`: owner actions on a draft and on a posted bill at
  compact and expanded; post dialog content and the sent net/key; refused post keeps the dialog; void posted warns
  about reversals; return preview and sent input; return over the remaining amount refused before sending; return
  quantity zero refused; attach reports "1 file attached."; supervisor may attach only; viewer has no writes; voided
  bill offers no writes. The old "posting is not offered" and "posted bill is read-only" tests were replaced.

### Deviations from plan
1. `BillDetailPage.build` is now longer than the ~80-line guideline in `solid.md` (it binds eight callbacks). It only
   binds state; splitting it is a follow-up.
2. Nothing was run in the Execute step, by the task's instruction. The verify step later ran codegen and removed an
   unused import from `bill_detail_view.dart` (see Verification).

### Verification
Run 2026-11-21 in the verify step, from `C:\Users\yasir\projects\heavens_architecture`. Analyze and tests were
scoped to `lib/features/{materials,bills}` and `test/features/{materials,bills}` because other features were being
built at the same time. No web or windows build was run (no plugin, platform or `pubspec.yaml` change in this step).
No live API run. iOS and macOS cannot be built on this machine.

1. Codegen, `C:\flutter\bin\dart.bat run build_runner build --force-jit`: pass.
   ```
   17s riverpod_generator on 1516 inputs: 1490 skipped, 8 same, 18 no-op; spent 13s analyzing, 3s resolving
   ...
   Built with build_runner/jit in 27s; wrote 16 outputs.
   ```
   `file_capture_controller.g.dart`, `bills_providers.g.dart` and `bill_actions_controller.g.dart` were generated.
2. Format, `C:\flutter\bin\dart.bat format lib/features/materials lib/features/bills test/features/materials test/features/bills`:
   the first run reformatted 5 files (`materials_page.dart`, `bill_detail_page.dart`, `materials_pages_test.dart`,
   `bills_pages_test.dart` and a fifth file whose name was cut off by `tail` in the captured output). The final run printed `Formatted 217 files (0 changed) in 0.48 seconds.`
3. Analyze, `flutter analyze lib/features/materials lib/features/bills test/features/materials test/features/bills`.
   The first run failed with 3 issues:
   ```
   warning - Unused import: '.../materials/domain/entities/material_bill_status.dart' - lib\features\bills\presentation\widgets\bill_detail_view.dart:8:8 - unused_import
      info - The value of the argument is redundant because it matches the default value - lib\features\materials\presentation\providers\file_capture_controller.dart:73:17 - avoid_redundant_argument_values
      info - The value of the argument is redundant because it matches the default value - lib\features\materials\presentation\providers\file_capture_controller.dart:102:15 - avoid_redundant_argument_values
   ```
   Fixes: removed the unused import in `bill_detail_view.dart`. In `file_capture_controller.dart`, removed
   `upload: const MutationState.idle()` (the default) and `target: CaptureTarget.materialBill` (the `CaptureUpload`
   default), then removed the `capture_target.dart` import that was no longer used. The final run passed:
   ```
   Analyzing 4 items...
   No issues found! (ran in 3.8s)
   ```
4. Boundaries, `powershell -NoProfile -ExecutionPolicy Bypass -File .claude\skills\verify\check_boundaries.ps1`: pass.
   ```
   == cross-feature data/presentation/di imports (lib/features) ==
   (end)
   == shared/core importing feature data/presentation/di ==
   (end)
   == domain importing flutter/riverpod/dio (lib/**/domain) ==
   (end)
   == relative imports (lib) ==
   (end)
   PASS: no import-boundary violations.
   exit code: 0
   ```
   Grep checks on `lib/features/{materials,bills}` found no `/data/` imports in `presentation/pages` or `widgets`,
   and no `dart:io`, `print(`, `Dio(`, `SharedPreferences.getInstance(`, `FlutterSecureStorage(` or `Connectivity(`.
5. Tests, `flutter test test/features/materials test/features/bills`: pass.
   ```
   01:03 +190: .../bill_editor_test.dart: (tearDownAll)
   01:03 +190: All tests passed!
   ```

### Post-verify fixes (2026-11-21)
- `bill_post_host.dart`: the dialog's failure now includes the server's field reasons; a `confirmedNetAmount`
  refusal invalidates `billDetailProvider(billId)` and asks the user to reopen the dialog for the updated net (R1, R2).
- `capture_confirm_host.dart` (materials): the same for `captureDetailProvider`.
- Tests: "a refused post keeps the dialog open with the reason" replaced by "a refused net shows the server field
  reason and reloads the bill" (stubs the real server shape, asserts the reason, the reload hint and one re-fetch of
  `getBill`) and "a refusal on another field shows it without reloading". Materials: "a net mismatch keeps the
  confirm dialog open" replaced by "a net mismatch shows the server field reason and reloads the capture" and "a
  missing draft field is shown without reloading".
- No codegen needed (no `@riverpod`/`@freezed` change), so build_runner was not re-run.

Results (2026-11-21, `C:\Users\yasir\projects\heavens_architecture`):
1. Format, `C:\flutter\bin\dart.bat format lib/features/bills lib/features/materials test/features/bills test/features/materials`:
   `Formatted 217 files (0 changed) in 0.45 seconds.` (later runs after the lint fixes: `Formatted 34 files (0 changed)`).
2. Analyze, `flutter analyze lib/features/bills lib/features/materials test/features/bills test/features/materials`.
   First run: 4 infos (`no_adjacent_strings_in_list` in both hosts and both tests); second: 2
   `prefer_adjacent_string_concatenation`; third: 1 `unnecessary_parenthesis`. The strings were moved to consts.
   Final run:
   ```
   Analyzing 4 items...
   No issues found! (ran in 3.6s)
   ```
3. Tests, `flutter test test/features/bills test/features/materials`:
   ```
   00:44 +192: .../bill_editor_test.dart: (tearDownAll)
   00:44 +192: All tests passed!
   ```
Not run: full `flutter analyze`/`flutter test`, boundaries script, web/windows build, live API.

### Follow-ups
- Open an attachment (signed link) once A4 is answered (Q9).
- Split `BillDetailPage.build` callbacks into a small binder if it grows further.
