# Files and shared links: Logic

**Status:** In progress (built; scoped verify passed 2026-11-21; route registration, whole-project verify and live API check pending)
**Started:** 2026-11-21

## 1. Plan

### Goal
Read a stored file's metadata, open it outside the app through a fresh signed link, save it on the device, and
save a public share link's file. All as domain use cases other features can reuse.

### Sources
- `../HeavenArchitecture/docs/api/endpoints.md` §5 ("The signed URL is `/files/{id}?token=…` and works without a
  bearer token for 30 minutes"; `/shared/{token}` is revocable and expiring) and §6.7 "Shared" and "Files":
  `GET /shared/{token}` anonymous; `GET /files/{fileId}/info` any member; `GET /files/{fileId}` anonymous with
  `?token`.
- `src/HeavenArchitecture.Api/Controllers/ReportsController.cs`: `FilesController.Info` (`[Authorize]`),
  `FilesController.Download` (`[AllowAnonymous]`; when the caller **is** authenticated the token is not needed and the
  business comes from the bearer token; otherwise `VerifyFileToken` or 401 `UNAUTHENTICATED`), `SharedController`
  (`OpenSharedAsync`, returns `File(...)`).
- `src/HeavenArchitecture.Application/Features/Files/AttachmentService.cs`: `AttachmentDto(Id, OriginalFileName,
  ContentType, SizeBytes, PageCount, OwnerType, OwnerId, Url, CreatedAtUtc)`; `SignedUrlMinutes = 30`;
  `FileUrlTemplate = "/api/v1/files/{id}?token={token}"`; `OpenAsync` throws `NotFoundException` for an expired
  generated file.
- `docs/api/api-examples.json` keys `"GET /api/v1/files/{fileId}/info"`, `"GET /api/v1/files/{fileId}"`,
  `"GET /api/v1/shared/{token}"`.
- `docs/features/foundation/f14-files-links.md`: `ApiClient.getBytes`, `FileSaver`, `ExternalLinkLauncher`.
- `lib/features/reports/presentation/models/report_links.dart` (`resolveApiLink`, same link rule).

### Endpoint table
| Method and path | Access | Request | Response | Idempotent | Error codes | Use case |
|---|---|---|---|---|---|---|
| GET `/files/{fileId}/info` | any member | none | `AttachmentDto` | n/a | 401, 404 `NOT_FOUND` | `GetFileInfo`, `OpenFile` |
| GET `/files/{fileId}` | anonymous (`?token`) or bearer | none | file bytes | n/a | 401 `UNAUTHENTICATED`, 404 | `SaveFile` |
| GET `/shared/{token}` | anonymous | none | file bytes | n/a | 404 (revoked or expired) | `SaveSharedFile` |

### Rules
| Rule | Classification |
|---|---|
| Signed links expire after 30 minutes | Never stored: `FileInfo` has no `url`; `OpenFile` fetches info and opens the link in one call |
| Download as the signed-in member | `GET /files/{id}` through `ApiClient.getBytes`, so the bearer token is used and no token goes in a URL the app builds |
| Server-relative links | Resolved against `AppConfig.apiBaseUrl` (`ApiLinkResolver`); tracker question A4 still applies |

### Design
- Domain: `FileInfo` (freezed, `isPdf`, `isImage`), `FileInfoReader` and `FileTransfer` interfaces (read and
  transfer split) joined as `FilesRepository`; use cases `GetFileInfo`, `SaveFile`, `OpenFile`, `SaveSharedFile`.
- Data: `FileInfoModel`, `FilesRemoteDataSource(Impl)` (`getInfo`, `download`, `downloadShared`), `ApiLinkResolver`,
  `FilesRepositoryImpl` (remote + `FileSaver` + `ExternalLinkLauncher` + resolver, all calls in `guard()`).
- Providers: `presentation/providers/files_feature_providers.dart` (named to avoid clashing with
  `core/files/files_providers.dart`).

### Tests
Use cases; model (example payload, nulls, round trip, url kept out of the entity); resolver (relative, absolute,
blank); data source (paths, encoded share token, fallback names); repository (info, save, open with a fresh absolute
link, 404 share, device save error to `FileAccessFailure`, network, 403).

### Dependencies
F14 (verified 2026-11-20). No new package.

### Risks and open questions
- A4: links are made absolute with the API base URL. Correct only if the API's public host is that URL.
- The share URL example contains a literal `{token}.` prefix (tracker B13). The token is passed through unchanged.

## 2. Review
**Reviewed by:** Claude on 2026-11-21 (sources re-opened).

| Finding | Severity | Resolution |
|---|---|---|
| Opening a stale signed link would fail after 30 minutes | High | `OpenFile` always re-fetches `/info`; the url never leaves the data layer |
| `AuthInterceptor` adds the bearer to `/files` and `/shared` (not in `AnonymousEndpoints`) | Low | Wanted for `/files/{id}` (controller uses the bearer's business); harmless for `[AllowAnonymous]` `/shared` |
| On web, `FileSaver.save` may return null after a successful browser download | Low | Treated as "no location" and kept silent, never as an error |
| Same link rule as reports' `resolveApiLink` (duplication) | Low | Feature may not import reports' presentation; follow-up to move a shared helper into `core/` |

### Approval
Approved by user on 2026-11-19 (direct answer): decision 3 (file packages, F14) and decision 4, "Do the cleanup: ...
missing APIs (... Files/Shared ...)". No money, ledger, auth or token logic changes; the bearer token is still added
only by the existing `AuthInterceptor`.

## 3. Execution

### Changes
- Domain: `lib/features/files/domain/entities/file_info.dart`, `domain/repositories/files_repository.dart`,
  `domain/usecases/get_file_info.dart`, `save_file.dart`, `open_file.dart`, `save_shared_file.dart`.
- Data: `data/models/file_info_model.dart`, `data/datasources/files_remote_data_source.dart`,
  `data/datasources/api_link_resolver.dart`, `data/repositories/files_repository_impl.dart`.
- Providers: `presentation/providers/files_feature_providers.dart`.
- Tests: `test/features/files/fixtures/files_fixtures.dart`, `domain/files_usecases_test.dart`,
  `data/files_data_test.dart`.

### Deviations from plan
None.

### Verification
Scoped verify step run 2026-11-21 (other features were being built at the same time, so whole-project
`flutter analyze` / `flutter test` were not run here).

| Check | Result |
|---|---|
| Codegen | `C:\flutter\bin\dart.bat run build_runner build --force-jit`: `Built with build_runner/jit in 26s; wrote 2 outputs.` |
| Format | `dart format` on the three feature lib and test dirs: `Formatted 93 files (0 changed)` |
| `flutter analyze lib/features/files test/features/files` | `No issues found!` (the first run reported 6 infos across audit and business_settings; fixed as above) |
| Architecture boundaries | `check_boundaries.ps1`: `PASS: no import-boundary violations.`, exit code 0 |
| Grep checks | No `/data/` imports in pages or widgets; no `dart:io`, `print(`, `Dio(`, `SharedPreferences.getInstance(`, `FlutterSecureStorage(` or `Connectivity(` in the feature |
| `flutter test test/features/files` | `+34: All tests passed!` (all three features together: `+119: All tests passed!`) |
| Whole-project analyze and test | Not run in this step |
| Live API | Not checked against a live API |
| Route registration | Not done: the route is not yet registered in `lib/app` (outside this step's files) |
| iOS and macOS | Not verified: cannot build on Windows |

### Follow-ups
- Move the link resolver into `core/` and use it from reports and files.
- Other features (project attachments, bill sources, fleet and equipment attachments) can link to the file viewer
  route or bind these use cases through `app/di`.
