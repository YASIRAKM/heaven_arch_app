# Payroll: money approval record and run PDF download (phase 2)

**Status:** Verified (2026-11-21; analyze and tests for payroll and quotations paths)
**Date:** 2026-11-21
**Scope owner:** `lib/features/payroll/`, `test/features/payroll/`, `docs/features/payroll/`

## Approval
- Approved by user on 2026-11-19 (direct answer), decision 2: "Money/ledger approval CONFIRMED for: payroll
  (generate, approve, mark paid, cancel) ... Build/enable them faithfully to the .NET rules. Do not hold them back."
  This closes open question Q1 in [02-logic.md](02-logic.md) and [03-wiring.md](03-wiring.md).
- Approved by user on 2026-11-19 (direct answer), decision 3: six-platform packages for opening/saving PDFs and
  export links, behind core interfaces. Built in [F14](../foundation/f14-files-links.md); this step only adopts them.
- This step changes no money rule. The download is read only.

## 1. Plan

### Goal
1. Confirm generate, approve, mark paid and cancel are enabled (not held back) and match the .NET rules; record the
   approval.
2. Download the run PDF with the shared helper: `GET /payroll/runs/{runId}/pdf` through `FileDownloader`, saved with
   `FileSaver` (save dialog on native, browser download on web).
3. The existing `POST /exports` signed-link result (built 2026-11-16) gains "Open link" through
   `ExternalLinkLauncher`, beside "Copy link".

### Sources
- `../HeavenArchitecture/src/HeavenArchitecture.Api/Controllers/PeopleControllers.cs` lines 105-155
  (`PayrollController`, `[Authorize(Policy = Policies.ManageOperations)]`; `Pdf` at 129-135 returns
  `File(content, "application/pdf", name)`; `[Idempotent]` on generate 118-119, approve 125-126, mark-paid 138-139).
- `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Payroll/PayrollService.cs`: `GenerateAsync` 57,
  `ApproveAsync` 140-153, `MarkPaidAsync` 155-188, `CancelAsync` 190-213, `RunPdfAsync` 215-222 (file name
  `payroll_{WeekStart:yyyyMMdd}_{WeekEnd:yyyyMMdd}.pdf`, no status precondition).
- `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Payroll/PayrollContracts.cs` 63-105
  (`MarkPaidRequest`, `CancelPaymentRequest`, validators).
- `../HeavenArchitecture/docs/api/endpoints.md` line 361: `GET /payroll/runs/{runId}/pdf` Owner, Admin.
- `../workledger-operations/docs/WorkLedger-Complete-UX-Flow.md` line 266 (§4.12): "... → wage slip/snapshot",
  "View/print/export wage slip where supported".
- `lib/core/files/file_downloader.dart`, `external_link_launcher.dart`, `files_providers.dart` (F14).

### Money rules re-verified against .NET (2026-11-21)
| Action | .NET rule (PayrollService.cs) | Flutter (`PayrollActionRules`, flows) | Match |
|---|---|---|---|
| Who | `ManageOperations` (Owner, Administrator) on the whole controller | `canManage`: owner or administrator | Yes |
| Generate | Returns an Approved/Paid run unchanged (68); adds missing employees to a Draft; `[Idempotent]` | Generate dialog with idempotency key; "Add missing employees" only while Draft (`canAddMissingEmployees`). Result message follows the returned run status (fixed in post-review R-G1 below; it was "No" before: every result said "Payroll draft generated.") | Yes (after R-G1) |
| Approve | Approved/Paid → unchanged (143); not Draft → `INVALID_STATE` (144); no Pending payment → `BUSINESS_RULE_VIOLATION` (145) | `canApprove`: Draft with a Pending payment; key sent | Yes |
| Mark paid | Paid → unchanged (161); Cancelled → `INVALID_STATE` (162); run not Approved → `INVALID_STATE` (163); cash outflow of net pay, project labour debits, advances Recovered, run Paid when none Pending (164-182) | `canMarkPaid`: Approved run and Pending payment; date, mode, account, reference (max 200) sent; server decides postings | Yes |
| Cancel | Cancelled → unchanged (196); Paid → `INVALID_STATE` (197); reason required, max 500 (validator 105); totals recalculated; run Cancelled or Paid (207-208) | `canCancel`: Pending only; reason required | Yes |
| PDF | Owner/Admin, any status (`RunPdfAsync` has no precondition) | Download and PDF link offered to Owner/Admin on any status | Yes |

No action is disabled or hidden beyond these rules. The only "disabled" states in payroll are the role reason and
the settings-loading reasons on Generate (`payroll_page.dart`), which are not approval holds.

### Design
- Domain: `PayrollRunFileRepository.saveRunPdf(runId, {fallbackFileName})` → `FutureEither<Uri?>` (new, one method,
  separate from `PayrollRunRepository` for ISP); use case `DownloadPayrollRunPdf` with
  `DownloadPayrollRunPdfParams(runId, weekStart, weekEnd)`, whose `fallbackFileName` mirrors the server's name.
- Data: `PayrollRunFileRepositoryImpl(FileDownloader)` calls `downloadAndSave('payroll/runs/{id}/pdf', ...)`.
  `FileDownloader` already uses `ApiClient.getBytes` (bearer + refresh) and `guard()`.
- Wiring: `payrollRunFileRepositoryProvider` (from `fileDownloaderProvider`), `downloadPayrollRunPdfProvider`,
  `PayrollRunPdfDownloadController` (idle / loading / data / error; ignores a second request in flight).
- UI: run detail header "Download PDF" (disabled and labelled "Downloading PDF…" while in flight); the export
  action is renamed "PDF link" and its confirm "Create a PDF link?"; the link result has "Open link" and "Copy link".
  Snackbar: saved → "Payroll PDF saved."; null on web → "download started in your browser"; null on a device →
  "Save cancelled"; failure → shared `failureMessage`.

### Out of scope
- Any `lib/core`, `lib/shared`, `lib/app`, `pubspec.yaml` or tracker edit (owned elsewhere).
- Payroll list export (no payroll-list export endpoint; reports owns `POST /exports` families).

## 2. Review
| Finding | Severity | Resolution |
|---|---|---|
| Two PDF actions on the header may confuse | Low | Distinct labels: "Download PDF" (saves the file) and "PDF link" (signed link to share/open, 30 minutes) |
| On web `FileSaver` may return null after a successful download (F14 review) | Low | Null on web is reported as "download started", not as cancelled; branch uses `platformInfoProvider` |
| Opening a link can throw `FileAccessException` (launcher contract) | Low | Caught by that exact type in `PayrollPdfFlow._open`; user is told to copy the link |
| Download controller is auto-dispose and could be disposed mid-await | Medium | The page watches it (also drives the busy label); controller checks `ref.mounted` |
| Domain may not import `core/files` | Check | Domain returns `FutureEither<Uri?>` only; `FileDownloader` is used in data |
| Money rules | Check | Re-verified, table above; no change needed |
| Independent subagent review (feature-workflow asks for one on money stages) | Note | No subagent tool in this run; this step changes no money logic |

### Post-review findings (2026-11-21)
Each finding was checked against the sources before acting.

| Id | Finding | Verified | Resolution |
|---|---|---|---|
| R-G1 | Generate always said "Payroll draft generated." even when .NET returned an existing Approved or Paid run unchanged; the dialog note did not mention that case; this table wrongly marked the rule "Yes" | Confirmed: `PayrollService.cs` 68 `if (run is not null && run.Status != PayrollRunStatus.Draft) return Detail(run);`; `payroll_page.dart` mapped `generated` to that text for every result; `PayrollRunActionsController.generate` never read `detail.run.status` | Fixed. New `PayrollActionKind` values `generateFoundApproved`, `generateFoundPaid`, `generateFoundNotDraft` (cancelled/unknown, defensive). `generate` picks the kind from the returned status. Messages: "This week's run is already approved; nothing was generated." / "...already paid; ..." / "...is not a draft; ...". The page still opens the returned run. Dialog note now says an approved or paid week is opened unchanged and nothing is generated. Tests: controller (Approved and Paid) and page (Approved) |
| R-T1 | Tracker `docs/features/README.md` still shows payroll money approval Q1 open, A.2 not struck through, "None is answered yet", no phase-2 row entries | Confirmed (lines 71, 85, 92-98) | Not fixed here: the tracker is outside this lane's file ownership. Raised as a follow-up for the tracker owner |

## 3. Execution
Files added:
- `lib/features/payroll/domain/repositories/payroll_run_file_repository.dart`
- `lib/features/payroll/domain/usecases/download_payroll_run_pdf.dart`
- `lib/features/payroll/data/repositories/payroll_run_file_repository_impl.dart`
- `lib/features/payroll/presentation/providers/payroll_run_pdf_download_controller.dart` (needs codegen: `.g.dart`)
- `lib/features/payroll/presentation/models/payroll_pdf_messages.dart`

Files changed:
- `presentation/providers/payroll_providers.dart` (two providers; needs codegen)
- `presentation/pages/payroll_pdf_flow.dart` (`download`, `_open`, link confirm copy)
- `presentation/pages/payroll_run_detail_page.dart` (`onDownloadPdf`, `isDownloadingPdf`)
- `presentation/widgets/payroll_run_detail_view.dart` ("Download PDF", "PDF link")
- `presentation/widgets/payroll_run_pdf_result_view.dart` ("Open link")

Tests:
- New: `test/features/payroll/domain/usecases/download_payroll_run_pdf_test.dart`,
  `data/repositories/payroll_run_file_repository_impl_test.dart`,
  `presentation/providers/payroll_run_pdf_download_controller_test.dart`,
  `presentation/models/payroll_pdf_messages_test.dart`.
- Changed: `presentation/pages/payroll_run_detail_page_test.dart` (labels; "Open link" opens the absolute link;
  new "download PDF" group at 400 and 1280 wide: path, saved, cancelled, failure; viewer sees neither PDF action).

### Deviations
- None from the plan.
- Post-review R-G1 (2026-11-21): generate result kind follows run status; files `presentation/models/payroll_action_result.dart`,
  `presentation/providers/payroll_run_actions_controller.dart`, `presentation/pages/payroll_page.dart`,
  `presentation/pages/payroll_flows.dart`; tests in `payroll_action_controllers_test.dart` and `payroll_page_test.dart`.

## 4. Verify
### Re-verify after post-review fixes (2026-11-21)
Run from `C:/Users/yasir/projects/heavens_architecture`, shared with quotations.

- Codegen `C:/flutter/bin/dart.bat run build_runner build --force-jit`: `Built with build_runner/jit in 27s; wrote 8 outputs.`
  (no annotation changed in payroll; other outputs come from concurrent work in other features)
- Format `C:/flutter/bin/dart.bat format lib/features/payroll lib/features/quotations test/features/payroll test/features/quotations`:
  `Formatted 261 files (0 changed) in 0.89 seconds.`
- Analyze `flutter analyze lib/features/payroll test/features/payroll lib/features/quotations test/features/quotations`:
  `No issues found! (ran in 10.3s)`
- Import boundaries `check_boundaries.ps1`: `PASS: no import-boundary violations.` / `exit code: 0`
- Tests `flutter test test/features/payroll test/features/quotations`: `01:21 +518: All tests passed!`
  (515 earlier plus 3 new generate tests)
- Not run: full-project analyze/test and platform builds (same reasons as below).

### First verify (before post-review fixes)
Verify step 2026-11-21, run from `C:/Users/yasir/projects/heavens_architecture` (one shared run for payroll and
quotations). No source fixes were needed.

- Codegen `C:/flutter/bin/dart.bat run build_runner build --force-jit`:
  `Built with build_runner/jit in 30s; wrote 2 outputs.`
- Format `C:/flutter/bin/dart.bat format lib/features/payroll lib/features/quotations test/features/payroll test/features/quotations`:
  `Formatted 261 files (0 changed) in 0.71 seconds.`
- Analyze `flutter analyze lib/features/payroll lib/features/quotations test/features/payroll test/features/quotations`:
  `No issues found! (ran in 12.9s)`
- Import boundaries `check_boundaries.ps1`: `PASS: no import-boundary violations.` / `exit code: 0`
- Greps in payroll and quotations `lib/` (`dart:io`, `print(`, `Dio(`, `SharedPreferences.getInstance(`,
  `FlutterSecureStorage(`, `Connectivity(`; `/data/` in `presentation/pages` and `widgets`): no matches.
- Tests `flutter test test/features/payroll test/features/quotations`: `46:24 +480 -2: Some tests failed.` Both
  failures were load timeouts before any test in the file ran, while other agents were building on this machine:
  `loading .../quotations/presentation/widgets/quotation_builder_dialog_test.dart [E]` and
  `loading .../quotations/presentation/widgets/quotation_detail_view_test.dart [E]`, each
  `TimeoutException after 0:12:00.000000: Test timed out after 12 minutes.` Rerun of those two files alone:
  `00:20 +35: All tests passed!` (exit 0). Total: 515 tests passing, 0 failing.
- Not run: full-project `flutter analyze` and `flutter test` (other features are being built at the same time), and
  web and windows builds (no plugin or `pubspec.yaml` change in this stage). iOS and macOS can't be built on this
  Windows machine.
