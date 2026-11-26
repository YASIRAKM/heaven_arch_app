# Materials & bills: ledger actions and file capture (Wiring, phase 2)

**Status:** Verified 2026-11-21 (codegen, format, scoped analyze, boundaries and scoped tests passed; no web/windows build or live API run)
**Started:** 2026-11-21
**Covers:** `lib/features/materials/` and `lib/features/bills/` (Bills review has its own short doc,
[../bills/04-ledger-actions.md](../bills/04-ledger-actions.md), which points here for the shared plan).

## 1. Plan

### Goal
Turn on the money/ledger actions that were held back for approval (Q1 in [03-wiring.md](03-wiring.md) and
[../bills/03-wiring.md](../bills/03-wiring.md)), and the photo/PDF capture and bill attachment uploads that waited for a
file picker (Q3 / R4), following the .NET rules exactly:

1. Post a bill with the confirmed net (`POST /material-bills/{id}/post`).
2. Void a posted bill (reversal entries), in addition to the existing void of an unposted bill.
3. Record a return against a posted bill (`POST /material-bills/{id}/returns`).
4. Confirm a reviewed material-bill capture (`POST /captures/{id}/confirm`), which creates and posts the bill.
5. Upload bill photos or PDFs as a new capture (`POST /captures/images`, `POST /captures/pdfs`).
6. Attach photos or PDFs to an existing bill (`POST /material-bills/{id}/attachments`).

Remove the "not available in this version" placeholders that these cover.

### Sources (re-read 2026-11-21)
.NET (read only, `../HeavenArchitecture/src/`):
- `HeavenArchitecture.Api/Controllers/MaterialBillsController.cs`: `POST {billId}/post` (`ManageOperations`,
  `[Idempotent]`), `POST {billId}/void` (`ManageOperations`), `POST {billId}/returns` (`ManageOperations`,
  `[Idempotent]`, 201), `POST {billId}/attachments` (`SiteWork`, multipart field `files`, `uploads` rate limit).
- `HeavenArchitecture.Api/Controllers/CapturesController.cs`: `POST images` / `POST pdfs` (`SiteWork`, multipart
  `files`, `target`, `projectId`, `vendorId`), `POST {captureId}/confirm` (`ManageOperations`, not `[Idempotent]`).
- `HeavenArchitecture.Application/Features/MaterialBills/MaterialBillService.cs`:
  - `PostAsync` (l. 112-135): a Posted bill is returned unchanged; only Draft or Reviewed may be posted
    (`InvalidStateException`); `MaterialBillCalculator.EnsureConfirmedTotal(b.NetAmount, request.ConfirmedNetAmount)`;
    posts a vendor ledger credit (`BillPosted`) and, when the bill has a project, a project ledger debit
    (`MaterialCost`).
  - `VoidAsync` (l. 137-159): a Voided bill is a no-op; a Posted bill gets `ReverseSourceAsync` for the bill and every
    return, dated the business "today"; then status Voided with the trimmed reason.
  - `AddReturnAsync` (l. 161-189): Posted bills only; amount = `Money.Round(Σ LineAmount(q, r))`; must be > 0 and
    ≤ `Money.Round(NetAmount − PostedReturnTotal)`; vendor ledger debit (`Return`) and project ledger credit
    (`MaterialReturn`).
  - `AddAttachmentsAsync` (l. 191-199): refused for a Voided bill; `UploadKind.ImageOrPdf`.
- `HeavenArchitecture.Application/Features/MaterialBills/MaterialBillContracts.cs`: `PostMaterialBillRequestValidator`
  (confirmed net ≥ 0), `VoidMaterialBillRequestValidator` (reason required, ≤ 500),
  `MaterialReturnRequestValidator` (reason ≤ 500, lines not empty) and `MaterialReturnLineRequestValidator` (item
  required ≤ 300, quantity > 0, rate ≥ 0, unit required ≤ 20). `MaterialBillDto.NetAfterReturns` =
  `Money.Round(NetAmount − PostedReturnTotal)`.
- `HeavenArchitecture.Domain/Calculations/MaterialBillCalculator.cs` l. 64-69: `EnsureConfirmedTotal` rejects with a
  `confirmedNetAmount` validation error unless `Money.Round(confirmed) == computed`.
- `HeavenArchitecture.Application/Features/Captures/CaptureService.cs`: `CreateFromFilesAsync` (l. 77-88);
  `ConfirmAsync` (l. 150-201): Confirmed is a no-op, Rejected is refused, an unreviewed capture is refused; a
  material bill draft needs vendor, bill number, date, at least one line and `confirmedNetAmount`, then
  `CreateAsync` + `PostAsync` in one transaction; an expense draft needs a cash account choice
  (`ConfirmCaptureRequest.CashAccountId`, `PaidFromCashAccount`).
- `HeavenArchitecture.Application/Features/Captures/CaptureContracts.cs` l. 63, 107-110: `ConfirmCaptureRequest`,
  `ConfirmCaptureRequestValidator`.
- `HeavenArchitecture.Application/Features/Files/AttachmentService.cs` l. 66-111: at least one file, at most
  `MaxFilesPerRequest` (configurable, default 10), each ≤ `MaxUploadBytes` (configurable, default 25 MB), jpeg/png/webp/
  heic/pdf only, extension and signature checked; images endpoint refuses PDFs and the PDF endpoint refuses images.

UX (`../workledger-operations/docs/WorkLedger-Complete-UX-Flow.md`): §4.5 l. 184 ("explicitly confirm final
amount/Post, subject to configured elevated permission"), §4.5 l. 188 (posting is not payment), §4.9 l. 230
("Confirm names bill, project, vendor, net and ledger effects; cancel or confirm"), l. 258 (returns reduce payable).
React: `src/components/ModulePage.tsx` l. 245-247 (`Continue bill review`, `Confirm & post bill`).

Flutter foundation used: `lib/core/files/file_picker_service.dart` (`FilePickerService`, `PickableFileKind`, F14),
`lib/core/files/files_providers.dart` (`filePickerServiceProvider`), `lib/core/network/multipart_body.dart`
(`UploadFile`, F7), `lib/core/error/error_mapper.dart` (`guard`), `lib/core/sync/data_revision.dart`
(`DataTopic.materialBills` bumps `LedgerRevision`, F13/F15),
`lib/shared/widgets/module/form/confirm_action_dialog.dart` (one idempotency key per dialog),
`lib/shared/widgets/module/form/idempotency_key_tracker.dart`. Fakes: `test/helpers/file_fakes.dart`.

Already built and unit tested (02-logic): `PostMaterialBill`, `VoidMaterialBill`, `RecordMaterialReturn`,
`ConfirmCapture`, `CaptureImages`, `CapturePdfs`, `AttachMaterialBillFiles`, their repository methods and data sources
(multipart for uploads, `Idempotency-Key` for post and returns).

### Scope
In scope (presentation and one domain helper only; no new endpoint, dependency or `core/` change):
- Materials: `MaterialsPermissions` (drop `canPostToLedgers`/`wouldPostToLedgers`), `CaptureActionRules` (confirm for
  Owner/Admin on an open material-bill capture), capture confirm dialog host, photo/PDF capture controller, dialog
  and host, capture mode dialog wired to them.
- Bills: `BillsPermissions` (drop `canPostToLedgers`), `bills_providers.dart` (post, return and attach use cases over
  the bound repository), `BillActionsController` (post, record return, attach), post host, return dialog and host,
  void host wording for posted bills, bill detail actions.
- Domain helper: `MaterialBillCalculator.returnAmount` (port of the return amount sum in `AddReturnAsync`) for the
  return form preview only.

Out of scope (not invented):
- Expense capture confirm: needs a cash account choice, and which module confirms expense captures is open (B6). The
  confirm button stays disabled for expense captures with that reason.
- Opening or previewing an attachment's signed link (Q9): the URL is server-relative and its public host is open
  question A4.
- Client-side file count and size limits: both are server configuration (`UploadLimits`), so the server's
  `FILE_UPLOAD_FAILED` message is shown instead of guessing.

### Design
**Role rules** (`Access` column = controller policies):
| Action | Policy | Status rule (server) | Shown when |
|---|---|---|---|
| Confirm & post bill | `ManageOperations` | Draft or Reviewed | O, A; status Draft or Reviewed |
| Void bill | `ManageOperations` | not Voided (Voided is a no-op) | O, A; Draft, Reviewed or Posted |
| Record return | `ManageOperations` | Posted, amount ≤ net after returns | O, A; Posted and `netAfterReturns` > 0 |
| Attach files | `SiteWork` | not Voided | O, A, S; Draft, Reviewed or Posted |
| Confirm capture | `ManageOperations` | not Confirmed/Rejected, reviewed | O, A; open material-bill capture; disabled until reviewed with a net |
| Photo / PDF capture | `SiteWork` | | O, A, S |

**Actions**
| Callback | Controller method | Use case | Success | Failure |
|---|---|---|---|---|
| Bill "Confirm & post bill" | `BillActionsController.post(net, key)` in `ConfirmActionDialog` | `PostMaterialBill` with the dialog's idempotency key and the net shown in the dialog | dialog closes, snackbar "Bill … posted" | message in dialog plus the server's field reasons (the mismatch text is in `fields.confirmedNetAmount`; the top-level message is the generic "One or more fields are invalid."); a net mismatch reloads the bill (R1, R2); retry reuses the key |
| Bill "Void bill" (posted) | `BillActionsController.voidBill(reason)` | `VoidMaterialBill` | as today | as today |
| Bill "Record return" | `BillActionsController.recordReturn(input, key)` | `RecordMaterialReturn` with an `IdempotencyKeyTracker` key | dialog closes, snackbar | dialog keeps input and shows the reason; field errors listed |
| Bill "Attach files" | `BillActionsController.attach()`: pick (images or PDFs, several) then upload | `AttachMaterialBillFiles` | snackbar "n files attached" | snackbar with the failure; cancel does nothing |
| Capture "Confirm & post bill" | `CaptureDetailController.confirm(net)` in `ConfirmActionDialog` | `ConfirmCapture` | dialog closes, snackbar, "Open posted bill" appears | message in dialog plus the field reasons (`vendorId`, `billNumber`, `date`, `lines`, `confirmedNetAmount`); a net mismatch reloads the capture (R1, R2) |
| Capture bill → Photos / PDF | `FileCaptureController.pick/remove/submit` | `CaptureImages` / `CapturePdfs` | opens the new capture | callout in dialog, files kept |

**Confirmed net.** The dialog shows the server's `netAmount` (bill) or `reviewedNetAmount` (capture) as loaded and sends
exactly that value. If the bill changed on the server in between, `EnsureConfirmedTotal` rejects it with
`fields.confirmedNetAmount`. The host then shows that reason, invalidates the bill or capture detail, and tells the
user to close the dialog and open it again, which takes the reloaded net. (Corrected 2026-11-21, R2: no revision
follows a failure, so the earlier "reloads on the next revision" was wrong.)

**Invalidation.** Every success bumps `DataRevision(materialBills)`, which bumps `LedgerRevision`
(`DataTopic.materialBills.postsToLedger`), so vendor, project, cashbook, settlement and report reads reload (F13).

**Failures.** Shared `failureMessage`/`failureFieldErrors`. Picker failures (`FileAccessException`) are mapped through
`guard()` to `FileAccessFailure`.

### Files
Materials: `presentation/materials_permissions.dart`, `presentation/capture_action_rules.dart`,
`presentation/pages/capture_detail_page.dart`, `presentation/pages/capture_confirm_host.dart` (new),
`presentation/pages/file_capture_host.dart` (new), `presentation/pages/materials_page.dart`,
`presentation/providers/file_capture_controller.dart` (new), `presentation/widgets/capture_detail_view.dart`,
`presentation/widgets/capture_mode_dialog.dart`, `presentation/widgets/file_capture_dialog.dart` (new),
`domain/calculations/material_bill_calculator.dart`.
Bills: `presentation/bills_permissions.dart`, `presentation/providers/bills_providers.dart`,
`presentation/providers/bill_actions_controller.dart`, `presentation/pages/bill_detail_page.dart`,
`presentation/pages/bill_post_host.dart` (new), `presentation/pages/bill_return_host.dart` (new),
`presentation/pages/bill_void_host.dart`, `presentation/widgets/bill_detail_view.dart`,
`presentation/widgets/bill_return_dialog.dart` (new).

### Tests
- Unit: `MaterialBillCalculator.returnAmount`; `CaptureActionRules`/`MaterialsPermissions`; `FileCaptureController`
  (pick, cancel, picker failure, empty submit refused, upload success bumps revision, failure keeps files, PDF route);
  `BillActionsController` (post sends net and key and bumps revision; post failure kept; return; attach success, cancel
  and failure; double submit ignored).
- Widget: bill detail at compact and expanded (post offered to owner; supervisor sees no post/return/void; posted bill
  offers return and void with the reversal warning); post dialog names bill, vendor, project, net and sends the net;
  return dialog preview, over-limit refusal and submit; capture confirm shown and sends the reviewed net; capture mode
  dialog photo path uploads and opens the capture; supervisor must pick a project.

### Dependencies
UI, Logic and Wiring of materials and bills (Verified 2026-11-14/16); F7, F13, F14, F15 (Verified).

### Risks and open questions
- Expense capture confirm (cash account choice) stays out: B6 in the tracker.
- Attachment preview (signed link host) stays out: Q9 / A4.
- `POST /captures/{id}/confirm` is not `[Idempotent]`, but `ConfirmAsync` returns a confirmed capture unchanged, so a
  repeat after a lost response does not post twice. The controller still never retries automatically.
- Posting is allowed from Draft as well as Reviewed (the .NET rule). UX §4.9 describes review first; the API is
  followed (same reading as Q2).

## 2. Review

**Reviewed by:** Claude on 2026-11-21 (self-review; no independent subagent is available inside this workflow step,
recorded as a deviation from the feature-workflow skill's "independent read" for money stages).

### Checklist
Common:
- [x] Every source was re-read, not assumed (service line ranges above)
- [x] Nothing in scope is missing from the sources, and nothing is invented
- [x] Unspecified rules are questions, not guesses (expense confirm, attachment preview, upload limits)
- [x] Fits `architecture.md`, `solid.md` and `riverpod.md`: bills reaches the use cases through
  `billsMaterialBillRepositoryProvider` (bound in `lib/app/di/feature_bindings.dart`), no new cross-feature import
- [x] Works on compact, medium and expanded, and on web (bytes-only uploads)
- [x] Test plan covers every required kind in `testing.md`

Wiring:
- [x] Every View callback maps to a controller action or navigation
- [x] Invalidation map covers every affected screen (`LedgerRevision` through `DataTopic.materialBills`)
- [x] Each failure type has a defined UI outcome
- [x] Role rules match the controller policies
- [x] Deep links and web refresh unaffected (dialogs only; state is on the server)

### Findings
| # | Finding | Severity | Resolution |
|---|---|---|---|
| 1 | The void dialog says "never posted, changes no ledger", which is wrong once posted bills can be voided | High | Note now depends on the status; posted names the reversals of the bill and every return, dated the business day |
| 2 | Sending a recomputed net instead of the shown one would hide a stale bill | High | The host captures the net at open time and sends it unchanged |
| 3 | Return amount must be checked against `NetAfterReturns`, not `NetAmount` | High | Preview and submit guard use `netAfterReturns`; the server re-checks |
| 4 | Return lines must have quantity > 0 (bill lines allow 0) | Medium | Separate validator in the return dialog |
| 5 | The file picker throws `FileAccessException`; presentation must not catch exceptions ad hoc | Medium | Picks run through `guard()` and become `FileAccessFailure` |
| 6 | A supervisor's capture must name a project (`CheckRefsAsync`) | Medium | File capture dialog reuses `mustLinkProject` |
| 7 | Bills tests assert the old "not available" notes | Low | Tests updated to the new behaviour |

### Approval
**Approved by user on 2026-11-19 (direct answer).** User decision 2: "Money/ledger approval CONFIRMED for ...
materials/bills (post, void posted, returns, capture confirm) ... Build/enable them faithfully to the .NET rules."
Recorded in the user's own memory note `workledger-full-port-preapproval.md` (2026-11-19 follow-up: "Money approval
confirmed for ... materials/bills (post, void, returns, capture confirm)"). Decision 3 covers the file picker
("six-platform packages for file picking ... behind an interface in core", built as F14). This supersedes the
"not approved (Q1)" entries in [03-wiring.md](03-wiring.md) and [../bills/03-wiring.md](../bills/03-wiring.md).

### Post-verify review (2026-11-21)
An external review of phase 2 raised three findings. Each was checked against the sources before acting.

| # | Finding | Check | Resolution |
|---|---|---|---|
| R1 | Post and capture-confirm dialogs show only "One or more fields are invalid." on a net mismatch or a missing draft field | Confirmed. `ValidationException(string field, string error)` (`DomainExceptions.cs`) keeps the default message and puts the text in `Fields`; `ExceptionHandlingMiddleware.cs` l. 51 sends `Message = v.Message, Fields = v.Fields`; `MaterialBillCalculator.EnsureConfirmedTotal` (l. 67) and `CaptureService.ConfirmAsync` (`vendorId`, `billNumber`, `date`, `lines`, `confirmedNetAmount`) use that shape. `ConfirmActionDialog` renders only `failureMessage(failure)`. The old tests stubbed the reason as the top-level message, which the server never sends. | `BillPostHost` and `CaptureConfirmHost` fold `failureFieldErrors(failure).values` into the message they pass to `ConfirmActionDialog` (`_withServerReasons`). `ConfirmActionDialog` is in `lib/shared` (not owned by this step), so the fix sits in the two hosts; moving it into the shared dialog is a follow-up. Tests now stub `message: 'One or more fields are invalid.', fields: {...}` and assert the field text. |
| R2 | After a net refusal the stale net stays and nothing reloads it | Confirmed. Both controllers bump `DataRevision` only on success; the net is taken when the dialog opens; the detail offers refresh only on a load error. | On a `ValidationFailure` whose `fields` contain `confirmedNetAmount`, the host invalidates `billDetailProvider(billId)` / `captureDetailProvider(captureId)` and adds "... has been reloaded. Close this dialog and ... again ..." to the message. The dialog never re-sends a newer net by itself, so the user still confirms the amount they saw (reopening takes the reloaded net). Other field refusals do not reload. |
| R3 | Tracker and feature READMEs still say "not offered" / "not yet verified" | Confirmed for both READMEs (stale "built but not yet verified" gap line) and for tracker rows and open question 2. | Removed the stale gap lines from `materials/README.md` and `bills/README.md`. The tracker `docs/features/README.md` is not owned by this step; its update is listed as a follow-up with the exact status to record. |

## 3. Execution (2026-11-21)

### Changes
See the Files list; every listed file was created or edited. Details:
- Materials permissions and rules: `canPostToLedgers`/`wouldPostToLedgers`/`showConfirmUnavailable` removed;
  `MaterialsPermissions.canConfirmCaptures` (= `canManage`) added; `showConfirm` = Owner/Admin on an open capture;
  expense captures keep a disabled confirm with the cash account reason. `CaptureDetailView` lost its
  "not available" callout and `showConfirmUnavailable` parameter; `CaptureDetailPage` binds `onConfirm`.
- `BillsPermissions.canAttach` (`SiteWork`) added.
- `CaptureConfirmHost`: `ConfirmActionDialog` naming vendor, bill number, project and the reviewed net, then
  `CaptureDetailController.confirm(net)`.
- `FileCaptureController` (family by `FileCaptureKind`), `FileCaptureDialog`, `FileCaptureHost`; `CaptureModeDialog`
  photo and PDF tiles call them; `fileCaptureUnavailable` removed.
- `MaterialBillCalculator.returnAmount`.
- Bills: `BillsPermissions.canPostToLedgers` removed; `postMaterialBillProvider`, `recordMaterialReturnProvider`,
  `attachMaterialBillFilesProvider` in `bills_providers.dart`; `BillActionsController.post/recordReturn/attach`;
  `BillPostHost`, `BillReturnHost`, `BillReturnDialog`; `BillVoidHost` takes `isPosted`; `BillDetailView` actions
  `Confirm & post bill`, `Record return`, `Attach files`; unavailable notes removed.
- Tests: see [../bills/04-ledger-actions.md](../bills/04-ledger-actions.md) and the list below.

Tests added or changed:
- `test/features/materials/domain/calculations/material_bill_calculator_test.dart` (return amount)
- `test/features/materials/presentation/capture_action_rules_test.dart` (rewritten for confirm)
- `test/features/materials/presentation/providers/file_capture_controller_test.dart` (new)
- `test/features/materials/presentation/pages/materials_pages_test.dart` (confirm, photo capture)
- `test/features/bills/presentation/providers/bill_actions_controller_test.dart` (new)
- `test/features/bills/presentation/pages/bills_pages_test.dart` (post, return, void posted, attach, roles)

### Deviations from plan
1. Review was a self-review (see Review).
2. Nothing was run in the Execute step (no build_runner, analyze, test or build), by the task's instruction. The
   verify step later ran codegen and fixed three analyzer findings (see Verification).
3. Client-side file limits were left to the server as planned; the dialogs only refuse an empty file list.
4. `BillDetailPage.build` exceeds the ~80-line guideline (binding only); see the bills doc.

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
R1 and R2 fixed in `lib/features/bills/presentation/pages/bill_post_host.dart` and
`lib/features/materials/presentation/pages/capture_confirm_host.dart`; tests rewritten in `bills_pages_test.dart` and
`materials_pages_test.dart`. Commands and real output are in
[../bills/04-ledger-actions.md](../bills/04-ledger-actions.md) "Post-verify fixes": scoped analyze `No issues found!`,
scoped tests `+192: All tests passed!`. No codegen needed. Not run: full analyze/test, boundaries script, web/windows
build, live API.

### Follow-ups
- Expense capture confirm with a cash account choice, once B6 is answered.
- Open an attachment through `ExternalLinkLauncher` once A4 (public host for signed links) is answered.
- Tracker `docs/features/README.md` (not owned by this step): rows 64 and 68 and open question 2 still say post, void
  posted, returns and capture confirm are "not offered (awaiting approval)". They should link this doc and
  [../bills/04-ledger-actions.md](../bills/04-ledger-actions.md) with: built; scoped analyze and scoped tests passed;
  no full analyze, web/windows build or live API run (R3).
- Move the field-reason display into the shared `ConfirmActionDialog` (`lib/shared`), then drop the hosts'
  `_withServerReasons` (R1).
