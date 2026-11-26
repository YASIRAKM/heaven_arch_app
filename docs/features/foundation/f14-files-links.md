# F14 File picking, saving, links and authenticated downloads

**Status:** Verified (2026-11-20)
**Started:** 2026-11-19 (phase 2 cleanup). The first attempt was interrupted twice by session shutdowns. It was
resumed on 2026-11-20 from the files already on disk. Nothing was reverted or duplicated.

## 1. Plan

### Goal
Answer tracker open question A3. Features need to:
- pick files as bytes for F7 uploads (bill capture photos/PDFs, project and bill attachments, fleet and equipment
  attachments)
- save binary API responses (quotation, payroll run and settlement PDFs)
- open signed export links and public share links

All of this has to work on all six platforms, behind core interfaces, with fakes for tests.

### Sources
- `../HeavenArchitecture/docs/api/endpoints.md`:
  - `GET /quotations/{quotationId}/pdf` (any member)
  - `GET /payroll/runs/{runId}/pdf` (Owner, Admin)
  - `GET /settlements/{settlementId}/pdf` (Owner, Admin, after finalize)
  - `POST /exports` returns a signed `downloadUrl` (`/files/{id}?token=…`) that works without a bearer token for 30
    minutes
  - `POST /shares` gives `/shared/{token}`
  - Uploads take repeated `files` fields: JPEG, PNG, WebP, HEIC, PDF and audio, each up to 25 MB, with magic bytes
    checked against the declared type.
- PDF responses use ASP.NET Core `File(content, contentType, name)` in `QuotationsController.cs:69`,
  `PeopleControllers.cs:134` (payroll) and `SettlementsController.cs:34`. That writes `Content-Disposition` with both
  `filename` and `filename*`.

### Packages (user decision 3)
| Package | Version | Platforms on pub.dev | SDK constraint | Why |
|---|---|---|---|---|
| `file_picker` | 13.4.0 (pinned, latest) | android, ios, windows, linux, macos, web | `sdk >=3.10.0`, `flutter >=3.38.0` | Picking files as bytes, and `saveFile` (save dialog on native, browser download on web) |
| `url_launcher` | 6.3.2 (pinned; 6.3.3 is latest) | android, ios, windows, linux, macos, web | `sdk ^3.6.0`, `flutter >=3.27.0` | Opening signed export URLs and share links in the browser |

The platform tags come from `https://pub.dev/api/packages/<name>/score` and were checked on 2026-11-20 (see
Verify). Both packages are federated, with a default implementation for each of the six platforms in their
`pubspec.yaml`.

### Design (`lib/core/files/`)
- `FilePickerService.pickFiles({kind, allowMultiple, fieldName})` returns `List<UploadFile>` (name, bytes, MIME type,
  multipart field). An empty list means the user cancelled. `PickableFileKind` is `any`, `image`, `pdf` or
  `imageOrPdf`. `PlatformFilePickerService` wraps `file_picker`. The MIME type is the platform's own when it has one,
  else `MimeTypes.fromFileName`. The API checks the declared type against the file's signature.
- `FileSaver.save(DownloadedFile)` returns `Uri?`, where null means cancelled. `PlatformFileSaver` wraps
  `FilePicker.saveFile`.
- `ExternalLinkLauncher.open(Uri)`: `UrlLauncherLinkLauncher` wraps `launchUrl(mode: externalApplication)`.
- `FileDownloader.downloadAndSave(path, {fallbackFileName, queryParameters})` returns `FutureEither<Uri?>`.
  `ApiFileDownloader` calls `ApiClient.getBytes`, so the auth interceptor adds the bearer token and refreshes it on a
  401. It then calls `FileSaver.save`, all wrapped in `guard()`.
- `DownloadedFile` (file name, bytes, MIME type) and `MimeTypes` (extension to type).
- Providers: `files_providers.dart` declares keep-alive `filePickerServiceProvider`, `fileSaverProvider`,
  `externalLinkLauncherProvider` and `fileDownloaderProvider`. Each one returns its interface.
- Cross-cutting additions:
  - `ApiClient.getBytes(path, {fallbackFileName, queryParameters, options})`. The interface had no binary read before
    this.
  - `DioApiClient.getBytes` uses `ResponseType.bytes`. It reads the name from `Content-Disposition` (new
    `ContentDisposition.fileName`: prefers `filename*`, decodes leniently, strips directories) and the type from
    `Content-Type`. When either header is missing it falls back to the caller's name and its extension's type.
    Error bodies arrive as bytes, so they are decoded before `parseServerError` reads them as JSON.
  - `FileAccessException` maps to `Failure.fileAccess` (`error_mapper.dart`), and `failureMessage` shows "Could not
    open or save the file on this device."
- Plugin errors are caught only at the plugin boundary (`on Object catch`) and rethrown as `FileAccessException`.
  That is the only exception these contracts allow (LSP).
- Test fakes in `test/helpers/file_fakes.dart`: `FakeFilePickerService`, `FakeFileSaver`, `FakeExternalLinkLauncher`
  and `FakeFileDownloader`.

### Out of scope
- Using these services in features: the upload buttons, the PDF buttons and opening export links. Those are later
  steps of the phase 2 cleanup.
- Any new endpoint.

## 2. Review
| Finding | Severity | Resolution |
|---|---|---|
| Adding a method to the shared `ApiClient` (`solid.md`, Interface Segregation) | Medium | Allowed: binary GET is cross-cutting (three PDF endpoints across three features), not one feature's need. The task statement allows it too |
| `file_picker` 13 has no `allowMultiple` flag | Low | The service keeps only the first file unless the caller allows several. Covered by a test |
| On web, `saveFile` triggers a browser download and the returned `Uri` may be null even on success | Low | Contract documents null as "cancelled or no path". Callers must not treat null as an error |
| A malicious `Content-Disposition` could carry a path | Low | `ContentDisposition` keeps only the base name |
| Signed export URLs contain a short-lived token | Low | They are opened in the browser, never logged. Bearer tokens are never put in URLs; PDFs go through `getBytes` with the header |
| No `dart:io` in shared code | Check | None: the plugins handle platform paths |
| Platform setup | Check | Neither plugin needs Android manifest changes for these uses. macOS needs the `com.apple.security.files.user-selected.read-write` entitlement for the picker and save dialog. Not done or verified here (no Xcode on this machine); listed as a follow-up |

### Approval
Approved by user on 2026-11-19 (direct answer): decision 3, "Packages allowed: six-platform packages for file picking
and for opening/saving PDFs and export links (e.g. file_picker, url_launcher), always behind an interface in core." No
money, ledger or auth logic changes in this step. The bearer token is still added only by the existing
`AuthInterceptor`.

## 3. Execution
Files added:
- `lib/core/files/downloaded_file.dart`, `mime_types.dart`, `file_picker_service.dart`, `file_saver.dart`,
  `external_link_launcher.dart`, `file_downloader.dart`, `files_providers.dart` (+ generated `.g.dart`)
- `lib/core/network/content_disposition.dart`
- `test/helpers/file_fakes.dart`
- `test/core/files/file_picker_service_test.dart`, `file_saver_and_launcher_test.dart`, `file_downloader_test.dart`,
  `mime_types_test.dart`, `files_providers_test.dart`
- `test/core/network/content_disposition_test.dart`, `dio_api_client_bytes_test.dart`

Files changed:
- `pubspec.yaml` / `pubspec.lock` (`file_picker: 13.4.0`, `url_launcher: 6.3.2`)
- `lib/core/network/api_client.dart`, `dio_api_client.dart` (`getBytes`)
- `lib/core/error/exceptions.dart`, `failures.dart` (+ freezed), `error_mapper.dart`
- `lib/shared/error/failure_message.dart`
- `test/app/app_test.dart` (its fake `ApiClient` implements `getBytes`)

### Deviations
- `test/core/json/json_read_test.dart`: expected `DateTime(2026, 11, 19)` for a date-only field, but `JsonRead.date`
  uses `DateOnly.parse`, which returns `DateTime.utc` (the F8 convention). This was the only failing test in the
  suite, a stale expectation left by an earlier step. Changed it to `DateTime.utc(2026, 11, 19)`. No `lib/` change.

## 4. Verify (2026-11-20, whole app)
```
pub.dev score tags (2026-11-20):
  file_picker   -> platform:android, ios, windows, linux, macos, web; latest 13.4.0
  url_launcher  -> platform:android, ios, windows, linux, macos, web; latest 6.3.3
flutter --version                                          ->  Flutter 3.38.7 • Dart 3.10.7
flutter pub get --dry-run                                  ->  No dependencies would change.
flutter pub get                                            ->  Got dependencies!
C:\flutter\bin\dart.bat run build_runner build --force-jit  ->  Built with build_runner/jit in 48s; wrote 6 outputs.
C:\flutter\bin\dart.bat format lib test                    ->  Formatted 1652 files (0 changed) in 7.36 seconds.
flutter analyze                                            ->  No issues found! (ran in 146.2s)
flutter test (first run)                                   ->  07:27 +3251 -1: Some tests failed.  (json_read_test, see Deviations)
flutter test (after the fix)                               ->  07:18 +3252: All tests passed!
```
Not run in this step: `flutter build web | windows | apk` and a manual pick/save/open on a device. iOS, macOS and
Linux are not verified on this Windows machine.

## 5. Follow-ups
- Use `FilePickerService` in the upload flows (bill capture, project and bill attachments, fleet and equipment).
- Use `FileDownloader` for the quotation, payroll run and settlement PDF buttons, and `ExternalLinkLauncher` for
  export `downloadUrl` and share links. Replace "copy link" where the prototype opens or downloads.
- macOS: add `com.apple.security.files.user-selected.read-write` (and `com.apple.security.network.client` if not
  present) to both entitlements files, then verify on a Mac. Note this in README.
- Build web, windows and apk once a feature uses the plugins.
