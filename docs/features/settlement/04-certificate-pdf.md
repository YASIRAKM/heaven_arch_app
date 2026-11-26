# Settlement: Closing certificate PDF (phase 2)

**Status:** Verified (2026-11-21; analyze and tests scoped to this feature)
**Started:** 2026-11-21

Closes the "Certificate download" gap in [README.md](README.md) (Known gaps), [01-ui.md](01-ui.md) Q3 and tracker
open question B12 ("the certificate PDF needs a file package (A3)"). A3 is answered and the shared services exist
([F14](../foundation/f14-files-links.md)).

## 1. Plan

### Goal
A finalized settlement's detail page offers "Download certificate". It fetches `GET /settlements/{id}/pdf` as the
signed-in user and saves it on the device (save dialog on native, browser download on web) through the shared F14
`FileDownloader`.

### Sources
- `../HeavenArchitecture/src/HeavenArchitecture.Api/Controllers/SettlementsController.cs`: class policy
  `ManageOperations`; `[HttpGet("{settlementId:guid}/pdf")] [Produces("application/pdf")]` returns
  `File(file.Content, file.ContentType, file.FileName)`.
- `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Settlements/SettlementService.cs`:
  - `CertificateAsync` (lines 149-164): not Finalized → `InvalidStateException("The certificate is generated when
    the settlement is finalized.")`; opens the stored `CertificateAttachmentId`; if the stored file is missing,
    re-renders from the locked snapshot; file name `"{SettlementNumber}.pdf"`, type `application/pdf`.
  - `FinalizeAsync` (lines 120-146): renders the PDF and stores it with `StoreGeneratedAsync`, sets
    `CertificateAttachmentId`.
- `../HeavenArchitecture/docs/api/endpoints.md` §6.7: `GET /settlements/{settlementId}/pdf`, Owner, Admin, "The
  closing certificate (available after finalize)." §6.7 Files: `GET /files/{fileId}` (bearer or signed `?token`),
  `GET /files/{fileId}/info`.
- `docs/api/api-examples.json` line 6465: `"certificateUrl": "/api/v1/files/{id}?token=…"` (signed, short-lived).
- `../workledger-operations/docs/WorkLedger-Complete-UX-Flow.md` §4.15 ("Closed shows certificate, date and
  approver") and Journey D (certificate issued on close, kept in history after reopen).
- Flutter: `lib/core/files/file_downloader.dart` (`FileDownloader.downloadAndSave(path, {fallbackFileName})` →
  `FutureEither<Uri?>`, `Right(null)` = cancelled / no path on web), `lib/core/files/files_providers.dart`
  (`fileDownloaderProvider`), `test/helpers/file_fakes.dart`.

### Design
| Layer | File | What |
|---|---|---|
| Domain | `domain/repositories/settlement_certificate_repository.dart` | `SettlementCertificateRepository.saveCertificate({settlementId, fallbackFileName})` → `FutureEither<Uri?>`. Separate interface (ISP): only the detail download needs it |
| Domain | `domain/usecases/download_settlement_certificate.dart` | `DownloadSettlementCertificate(params: settlementId, settlementNumber?)`; fallback name `"{SettlementNumber}.pdf"` as the server names it, else `settlement-certificate.pdf` |
| Data | `data/repositories/settlement_certificate_repository_impl.dart` | Over core `FileDownloader` (already `guard()`ed); path `settlements/{id}/pdf` (id URL-encoded) |
| Wiring | `presentation/providers/settlement_providers.dart` | `settlementCertificateRepositoryProvider`, `downloadSettlementCertificateProvider` |
| Controller | `presentation/providers/settlement_certificate_controller.dart` | `SettlementCertificateController` (`AsyncValue<Uri?>`: idle/done data, loading, error = `Failure`); ignores a second tap while in flight; no invalidation (read only) |
| Permissions | `settlement_permissions.dart` | `certificateDisabledReason` (Owner, Admin) |
| View | `widgets/settlement_detail_view.dart` | Finalized only: "Download certificate" (`LucideIcons.fileDown`), "Downloading certificate…" and disabled while in flight |
| Page | `pages/settlement_detail_page.dart` | Binds the controller; `ref.listen` → snackbar "Certificate saved." when a location is returned, the shared `failureMessage` on failure; nothing on `null` (cancelled, or web download with no path) |

Error outcomes: `INVALID_STATE` (not finalized; the action is only offered on Finalized, but a stale page can hit
it) → server message; `FORBIDDEN` → message; `NOT_FOUND` → message; network → message, user can tap again;
`FileAccessFailure` (device save failed) → "Could not open or save the file on this device."

### Out of scope / not invented
- **Settlement attachments via a Files API helper.** The only settlement attachment is the certificate
  (`certificateAttachmentId`, `certificateUrl`). Core has no Files API helper (`GET /files/{id}`,
  `GET /files/{id}/info`); F14 provides a generic `FileDownloader` and `ExternalLinkLauncher` only. The
  `/settlements/{id}/pdf` endpoint already serves the stored attachment (and re-renders it if missing), so the
  certificate does not need `/files`. `certificateUrl` is a signed, 30-minute, server-relative URL; opening it would
  need an absolute base (tracker A4) and must not be stored (`dotnet-to-flutter.md`), so it is not used.
- Opening the PDF in a viewer after save: F14 has no "open local file" service. Saving is what the helper offers.

### Tests
Use case (fallback name, failure unchanged), repository impl (path, encoding, cancel, five failure kinds), controller
(idle, loading → data, loading → error, single flight), detail View (finalized offers it, disabled while
downloading, draft does not), detail page (saved snackbar, server message on failure, Viewer cannot download).

## 2. Review
**Reviewed by:** Claude on 2026-11-21, against `SettlementsController.cs`, `SettlementService.CertificateAsync`,
`endpoints.md` §6.7 and `lib/core/files/*`.

| Check | Result |
|---|---|
| Endpoint, access and response type match the source | Yes: GET, `ManageOperations` (Owner, Admin), `application/pdf` |
| Bearer token, not a signed URL in the app | Yes: `ApiClient.getBytes` via `FileDownloader`; no token in URLs or logs |
| No server rule reimplemented | Yes: "finalized only" stays server-side (`INVALID_STATE` shown); the UI only hides the action for other states |
| Six platforms, no `dart:io` | Yes: bytes + F14 `FileSaver` (save dialog native, browser download web) |
| Domain imports | `core/usecase`, `core/utils/typedefs.dart`, `freezed_annotation` only |
| Concrete classes only in providers | Yes (`settlement_providers.dart`) |
| Web `null` result is not an error | Yes: no snackbar, no failure |

| Finding | Severity | Resolution |
|---|---|---|
| `FileDownloader` is used directly by the repository impl rather than through a feature data source | Low | It is a core data-access abstraction (like `ApiClient`) and already returns `FutureEither`; a pass-through data source would add nothing |
| One-method interface triggers `one_member_abstracts` | Low | `// ignore:` with a reason on the same line, as F14 does for `FileDownloader` |
| "Settlement attachments via Files API helper": no helper in core | Medium | Not built; noted above and returned as a follow-up / open question |

### Approval
Approved by user on 2026-11-19 (direct answer): decision 2 confirms money/ledger work, decision 3 allows the file
packages "always behind an interface in core" (built in F14), and decision 4 names "quotation/settlement PDFs" in the
cleanup. This step is a read-only download; no money, ledger, auth or token behavior changes.

## 3. Execution
Built 2026-11-21.

Files added:
- `lib/features/settlement/domain/repositories/settlement_certificate_repository.dart`
- `lib/features/settlement/domain/usecases/download_settlement_certificate.dart`
- `lib/features/settlement/data/repositories/settlement_certificate_repository_impl.dart`
- `lib/features/settlement/presentation/providers/settlement_certificate_controller.dart` (needs codegen:
  `settlement_certificate_controller.g.dart`)
- `test/features/settlement/domain/usecases/download_settlement_certificate_test.dart`
- `test/features/settlement/data/repositories/settlement_certificate_repository_impl_test.dart`
- `test/features/settlement/presentation/providers/settlement_certificate_controller_test.dart`

Files changed:
- `lib/features/settlement/presentation/providers/settlement_providers.dart` (two providers; needs codegen)
- `lib/features/settlement/presentation/providers/settlement_permissions.dart` (`certificateDisabledReason`)
- `lib/features/settlement/presentation/widgets/settlement_detail_view.dart` (action + 3 params)
- `lib/features/settlement/presentation/pages/settlement_detail_page.dart` (binding, `ref.listen` snackbars)
- `test/features/settlement/helpers/settlement_mocks.dart` (`MockSettlementCertificateRepository`,
  `MockFileDownloader`)
- `test/features/settlement/presentation/widgets/settlement_detail_view_test.dart` (3 tests)
- `test/features/settlement/presentation/pages/settlement_pages_test.dart` (3 tests; certificate repository
  overridden in `pump`)

### Deviations
- None from the plan above.

## 4. Verify
Run 2026-11-21 from `C:\Users\yasir\projects\heavens_architecture`. Scope: this feature (other features are being
built at the same time). Flutter builds were not run because no platform code, plugins or `pubspec.yaml` changed.

| Step | Command | Result |
|---|---|---|
| Codegen | `C:\flutter\bin\dart.bat run build_runner build --force-jit` | Pass: `Built with build_runner/jit in 39s; wrote 39 outputs.` |
| Format | `C:\flutter\bin\dart.bat format lib\features\settlement lib\features\cashbook test\features\settlement test\features\cashbook` | Pass: `Formatted 146 files (0 changed) in 0.49 seconds.` |
| Analyze | `flutter analyze lib\features\settlement test\features\settlement` | Pass: `No issues found! (ran in 4.5s)` |
| Boundaries | `powershell -NoProfile -ExecutionPolicy Bypass -File .claude\skills\verify\check_boundaries.ps1` | Pass: `exit code: 0`, `PASS: no import-boundary violations.` No hit under `features/settlement/` |
| Greps | `dart:io`, `print(`, `Dio(`, `SharedPreferences.getInstance(`, `FlutterSecureStorage(`, `Connectivity(` in hand-written settlement files; `/data/` in `presentation/pages` and `widgets` | No matches. One `// ignore: one_member_abstracts` in `settlement_certificate_repository.dart`, with its reason on the same line (as planned) |
| Tests | `flutter test test\features\settlement` | Pass: `00:21 +159: All tests passed!` |

## 5. Follow-ups
- Core owner: a Files API helper (`GET /files/{id}`, `GET /files/{id}/info`) if any screen needs to open stored
  attachments by id; then settlement could also show the certificate's file info.
- Core owner (F14): an "open saved file" action after save, if the UX wants the PDF opened rather than saved.
- Projects feature: the workspace Settlements tab can offer the same download through this feature's domain
  use case.
