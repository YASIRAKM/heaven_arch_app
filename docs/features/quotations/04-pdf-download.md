# Quotations: approval record and quotation PDF download (phase 2)

**Status:** Verified (2026-11-21; analyze and tests for payroll and quotations paths)
**Date:** 2026-11-21
**Scope owner:** `lib/features/quotations/`, `test/features/quotations/`, `docs/features/quotations/`

## Approval
- Approved by user on 2026-11-19 (direct answer), decision 2: money/ledger approval confirmed for "quotation
  approval". Approve posts one project credit server-side and was already built and offered; this records the
  user's own approval in place of the earlier orchestrator-text pre-approval.
- Approved by user on 2026-11-19 (direct answer), decision 3: six-platform packages for opening/saving PDFs, behind
  core interfaces ([F14](../foundation/f14-files-links.md)). Closes 02-logic.md Q1 (PDF).
- This step changes no money rule. The download is read only.

## 1. Plan

### Goal
1. Confirm quotation approve is enabled and faithful to .NET; record the approval.
2. Port `GET /quotations/{quotationId}/pdf` with the shared `FileDownloader` (save dialog on native, browser download
   on web).

### Sources
- `../HeavenArchitecture/src/HeavenArchitecture.Api/Controllers/QuotationsController.cs`: `Approve` 44-49
  (`ManageOperations`, `[Idempotent]`), `Pdf` 64-70 (no policy beyond `[Authorize]`, returns
  `File(content, "application/pdf", name)`).
- `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Quotations/QuotationService.cs`: `ApproveAsync`
  112-150, `PdfAsync` 203-213 (`EnsureCanAccessAsync` on the project; file name `{QuotationNumber}-v{Version}.pdf`;
  no status precondition).
- `../HeavenArchitecture/src/HeavenArchitecture.Domain/Calculations/QuotationCalculator.cs` 122-145
  (`QuotationLifecycle`).
- `../HeavenArchitecture/docs/api/endpoints.md` line 249: `GET /quotations/{quotationId}/pdf` any member.
- `lib/core/files/file_downloader.dart`, `files_providers.dart` (F14).

### Approve rules re-verified against .NET (2026-11-21)
| .NET rule | Flutter | Match |
|---|---|---|
| `ManageOperations` (Owner, Administrator) | `canManageQuotations` | Yes |
| Already Approved → returned unchanged (117) | Approve offered only for Submitted; server answer shown | Yes |
| `EnsureCanDecide`: only Submitted (137 in `QuotationCalculator.cs`) | `canDecide = status == submitted` | Yes |
| `EnsureProjectOpenAsync` (119) | Approve shown disabled with `quotationProjectClosedReason` on a closed project | Yes |
| Second approved Initial on a project → `INVALID_STATE` (126-128) | Server decides; its message shown in the dialog | Yes (no client guess) |
| Supersedes and reverses earlier approved version of the same root (130-135), posts one credit of `GrandTotal` (141-144) | Server only; success copy "Project credit updated; no cash receipt was recorded."; `LedgerRevision` bump (F13) | Yes |
| `[Idempotent]` | Key created per intent, reused on retry, reset on `IDEMPOTENCY_CONFLICT` | Yes |
| Notes appended (139) | Optional notes sent as `{ "notes": ... }` | Yes |

Approve is not held back anywhere in the feature.

### Design
- Domain: `QuotationFileRepository.saveQuotationPdf(quotationId, {fallbackFileName})` → `FutureEither<Uri?>` (new,
  separate from `QuotationsRepository` for ISP); use case `DownloadQuotationPdf` with
  `DownloadQuotationPdfParams(quotationId, quotationNumber, version)`; `fallbackFileName` = `QT-…-v{n}.pdf`.
- Data: `QuotationFileRepositoryImpl(FileDownloader)` → `downloadAndSave('quotations/{id}/pdf', ...)`.
- Wiring: `quotationFileRepositoryProvider`, `downloadQuotationPdfProvider`, `QuotationPdfDownloadController`.
- UI: detail header "Download PDF" for every role and status (the endpoint is any member; access is the project's);
  disabled and labelled "Downloading PDF…" in flight. Snackbar: saved → "{file} saved."; null on web → "download
  started in your browser"; null on a device → "Save cancelled"; failure → shared `failureMessage`.

### Out of scope
- `lib/core`, `lib/shared`, `lib/app`, `pubspec.yaml`, tracker. List-row PDF action (not in React; detail is enough).

## 2. Review
| Finding | Severity | Resolution |
|---|---|---|
| Viewers and Site Supervisors get the action | Check | Correct: `endpoints.md` "any member"; the server's `EnsureCanAccessAsync` returns 404 for unassigned projects, shown through `failureMessage` |
| A draft PDF could be mistaken for an approved quotation | Low | The server renders the status; the app does not alter the document. Not gated, as the API is not |
| Web null result | Low | Reported as "download started", not cancelled |
| Auto-dispose controller | Medium | Watched by the page; `ref.mounted` checked |
| Independent subagent review | Note | No subagent tool in this run; no money logic changed |

### Post-review findings (2026-11-21)
| Id | Finding | Verified | Resolution |
|---|---|---|---|
| R-T1 | Tracker `docs/features/README.md`: Quotations row has no phase-2 entry; open question A.2 (quotation approval) not marked answered; "None is answered yet" is wrong | Confirmed (lines 67, 85, 92-98) | Not fixed here: the tracker is outside this lane's file ownership. Raised as a follow-up for the tracker owner. No quotations code finding in this review |

## 3. Execution
Files added:
- `lib/features/quotations/domain/repositories/quotation_file_repository.dart`
- `lib/features/quotations/domain/usecases/download_quotation_pdf.dart`
- `lib/features/quotations/data/repositories/quotation_file_repository_impl.dart`
- `lib/features/quotations/presentation/providers/quotation_pdf_download_controller.dart` (needs codegen)
- `lib/features/quotations/presentation/models/quotation_pdf_messages.dart`

Files changed:
- `presentation/providers/quotations_providers.dart` (two providers; needs codegen)
- `presentation/widgets/quotation_detail_view.dart` (`onDownloadPdf`, `isDownloadingPdf` on `QuotationDetailActions`)
- `presentation/pages/quotation_detail_page.dart` (`_downloadPdf`)

Tests:
- New: `test/features/quotations/domain/usecases/download_quotation_pdf_test.dart`,
  `data/repositories/quotation_file_repository_impl_test.dart`,
  `presentation/providers/quotation_pdf_download_controller_test.dart`,
  `presentation/models/quotation_pdf_messages_test.dart`.
- Changed: `presentation/pages/quotation_detail_page_test.dart` ("download PDF" group: path and saved message at 400
  and 1280 wide, a viewer on a draft can download and a cancelled save is reported, failure message).

### Deviations
- None from the plan.

## 4. Verify
### Re-verify after post-review fixes (2026-11-21)
Shared run with payroll (no quotations source change). Analyze
`flutter analyze lib/features/payroll test/features/payroll lib/features/quotations test/features/quotations`:
`No issues found! (ran in 10.3s)`. Tests `flutter test test/features/payroll test/features/quotations`:
`01:21 +518: All tests passed!`. Format: `Formatted 261 files (0 changed)`. Boundaries: `PASS` / `exit code: 0`.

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
