# F6 Request options and F7 Uploads

**Status:** Verified
**Started:** 2026-11-11

## 1. Plan

### Goal
Data sources can send an `Idempotency-Key` (and other per-request headers) and upload files from bytes, all through
`ApiClient`, without importing Dio.

### Sources
- `../HeavenArchitecture/src/HeavenArchitecture.Api/Filters/IdempotentAttribute.cs` (header `Idempotency-Key`,
  max 200 characters, 24 h, `IDEMPOTENCY_CONFLICT` on a different body)
- `../HeavenArchitecture/docs/api/endpoints.md` section 3 (Idempotency, Uploads, rate limits)
- `../HeavenArchitecture/src/HeavenArchitecture.Api/Controllers/FormHelpers.cs` (`files` field repeats; extra form
  fields such as `type`, `title`, `target`, `projectId`, `vendorId`; voice uses `audio` and `transcript`; uses
  `IFormFile.FileName` and `ContentType`)
- `CapturesController.cs`, `MaterialBillsController.cs`, `ProjectsController.cs` (all uploads are `POST`)
- `.claude/rules/dotnet-to-flutter.md` (Writes, Uploads), `solid.md` (Interface Segregation), current
  `lib/core/network/api_client.dart`, `dio_api_client.dart`

### Design
F6:
- `ApiRequestOptions` (`lib/core/network/api_request_options.dart`): `headers` (`Map<String, String>`) and
  `idempotencyKey`. Every `ApiClient` method takes an optional `ApiRequestOptions? options`.
- `IdempotencyKey` (`lib/core/usecase/idempotency_key.dart`, domain-visible): a value type, non-empty, at most 200
  characters. Use case params carry it so the controller can create one per user intent and reuse it on retry.
- `IdempotencyKeyGenerator` interface with `RandomIdempotencyKeyGenerator` (UUID v4 text from `Random.secure()`,
  web-safe, no new package) and a `@Riverpod(keepAlive: true)` provider returning the interface.
- `ApiHeaders.idempotencyKey = 'Idempotency-Key'`. `DioApiClient` maps options to Dio `Options`.

F7:
- `UploadFile` (`fieldName` default `files`, `fileName`, `bytes` as `Uint8List`, `contentType`) and
  `MultipartBody` (`fields` `Map<String, String>`, `files` `List<UploadFile>`), in
  `lib/core/network/multipart_body.dart`.
- `ApiClient.postMultipart<T>(path, {required MultipartBody body, queryParameters, options, onSendProgress})`.
  Adding it to the shared interface is justified: uploads are cross-cutting (captures, bills, project attachments,
  files). `DioApiClient` builds `FormData` with `MultipartFile.fromBytes`, which works on web.
- No client-side size or count limit: the server decides (25 MB, 10 files). Mirroring is a later UX choice.

### Files
`lib/core/network/api_client.dart`, `dio_api_client.dart`, `api_request_options.dart` (new), `api_headers.dart` (new),
`multipart_body.dart` (new), `lib/core/usecase/idempotency_key.dart` (new),
`lib/core/utils/idempotency_key_generator.dart` (new), `lib/core/providers/core_providers.dart`; tests.

### Tests
`DioApiClient` through a fake `HttpClientAdapter`: sends `Idempotency-Key` and custom headers, sends multipart with
repeated `files` and fields, reports progress; `IdempotencyKey` validation; generator format and uniqueness.

### Dependencies
None (no `uuid` package needed).

### Risks and open questions
- None blocking. Key lifetime (per intent, regenerate on payload change) is the controller's job and is documented
  on `IdempotencyKey`.

## 2. Review

**Reviewed by:** Claude on 2026-11-11.

### Checklist
- [x] Sources re-read (filter, form models, controllers)
- [x] Nothing invented; limits left to the server
- [x] `solid.md`: data sources still depend only on `ApiClient`; no Dio type leaks
- [x] Web-safe: bytes, not paths; `Random.secure()` works on web

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| `Random.secure()` throws `UnsupportedError` if no secure source exists | Low | All six targets provide one; noted |
| Adding a method to `ApiClient` breaks every `implements ApiClient` | Low | Only `DioApiClient` and the mocktail mock implement it |
| CORS exposes `Idempotent-Replayed`, but nothing needs it yet | Low | Not read; follow-up if a screen needs it |

### Approval
**Pre-approved:** pre-approved by user on 2026-11-11 (incl. money/auth), as relayed by the workflow orchestrator. The user's own words in this session were "complete it with all claude skills i added"; the explicit money/auth naming came from the orchestrator's task text, so confirm it if that matters.

## 3. Execution

### Changes
- `lib/core/network/api_request_options.dart`, `api_headers.dart`, `multipart_body.dart` (new).
- `lib/core/network/api_client.dart`: `options` on every method; `postMultipart`; `UploadProgressCallback`.
- `lib/core/network/dio_api_client.dart`: maps options to Dio `Options`; builds `FormData` from bytes.
- `lib/core/usecase/idempotency_key.dart`, `lib/core/utils/idempotency_key_generator.dart` (new);
  `idempotencyKeyGeneratorProvider` in `lib/core/providers/core_providers.dart`.
- Tests: `test/core/network/dio_api_client_test.dart` (6, through a fake `HttpClientAdapter`),
  `api_request_options_test.dart` (3), `test/core/usecase/idempotency_key_test.dart` (4),
  `test/core/utils/idempotency_key_generator_test.dart` (4).

### Deviations from plan
1. The progress typedef is `UploadProgressCallback`, because `ProgressCallback` clashes with Dio's own name.
2. `@immutable` comes through `freezed_annotation` (which re-exports `meta`), as `meta` is not a direct dependency.

### Verification
Run on 2026-11-11 after all five foundation items were built (one shared run).

| Check | Result |
|---|---|
| Codegen | Pass: `C:\flutter\bin\dart.bat run build_runner build --force-jit` -> `Built with build_runner/jit in 16s; wrote 9 outputs.` |
| Format | Pass: `Formatted 119 files (0 changed) in 0.26 seconds.` |
| `flutter analyze` | Pass: `No issues found! (ran in 3.3s)` |
| Architecture boundaries | Pass: no Flutter, Riverpod or Dio import in `lib/core/usecase`, `lib/core/json`, `date_only.dart`; only hits were a doc comment mentioning `dart:io` and `checkConnectivity(` (false positives) |
| `flutter test` | Pass: `00:22 +766: All tests passed!` |
| `flutter build web` | Pass: `Built build\web` |
| `flutter build windows` | Pass: `Built build\windows\x64\runner\Release\heavens_architecture.exe` |
| Android, Linux | Not built |
| iOS and macOS | Not verified: cannot build on Windows |
| Live API | Not checked against a running API |

### Follow-ups
- Optional client-side checks (25 MB, 10 files, allowed types) are a UX decision for the capture feature.
- `Idempotent-Replayed` response header is not surfaced.
