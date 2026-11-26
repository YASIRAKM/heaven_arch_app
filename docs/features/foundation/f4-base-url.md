# F4 API base URL

**Status:** Verified
**Started:** 2026-11-11

## 1. Plan

### Goal
`API_BASE_URL` always points at the versioned API root (`.../api/v1`) in every flavor, and a wrong value fails at
startup with a clear message instead of producing 404s later.

### Sources
- `../HeavenArchitecture/docs/api/endpoints.md` header ("Base URL: `http://localhost:5020` in development. Every
  route below is relative to `/api/v1`.")
- `../HeavenArchitecture/src/HeavenArchitecture.Api/Properties/launchSettings.json` (`http://localhost:5020`)
- `lib/core/config/app_config.dart` (default `https://api.example.com`, no `/api/v1`), `lib/core/providers/core_providers.dart`,
  `lib/bootstrap.dart`, `README.md`
- Dio 5 URL joining (`RequestOptions.uri` concatenates `baseUrl + path`)

### Design
- `AppConfig.resolve(flavor:, apiBaseUrl:)` (pure, testable). `dev` defaults to `http://localhost:5020/api/v1`;
  `staging` and `prod` have no default and must pass `API_BASE_URL`. The URL must be absolute `http` or `https`
  and its path must end in `/api/v1`; `prod` must use `https`. Otherwise it throws `ArgumentError` naming the
  value and the expected form.
- The stored URL is normalised to end in `/` so `client.get('/clients')` and `client.get('clients')` both resolve
  under `/api/v1/` (Dio concatenates and collapses `//`). A test proves this with Dio's own `RequestOptions.uri`.
- `bootstrap.dart` builds `AppConfig.fromEnvironment()` before `runApp` and overrides `appConfigProvider`, so a bad
  value fails at startup.
- README documents the flavors, the Android emulator host `http://10.0.2.2:5020/api/v1`, and platform notes.

### Files
`lib/core/config/app_config.dart`, `lib/bootstrap.dart`, `README.md`, `test/core/config/app_config_test.dart`.

### Tests
Dev default, trailing slash normalised, missing `/api/v1` rejected, staging and prod require a value, prod rejects
`http`, non-URL rejected, Dio joins paths under `/api/v1/`.

### Dependencies
None.

### Risks and open questions
- Plain `http` to `10.0.2.2` or a LAN IP is blocked by Android 9+ unless cleartext is allowed for debug; iOS ATS
  blocks plain `http` except `localhost`; the macOS sandbox lacks `com.apple.security.network.client`. These are
  platform-folder changes, which `platforms.md` says to avoid unless required, so they are recorded as follow-ups
  and documented in the README rather than changed here.

## 2. Review

**Reviewed by:** Claude on 2026-11-11.

### Checklist
- [x] Sources re-read; port 5020 and `/api/v1` confirmed in `launchSettings.json` and `endpoints.md`
- [x] Nothing invented: staging and prod URLs are unknown, so they have no default
- [x] Web-safe: no `dart:io`

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| Dio concatenates `baseUrl + path`, so a base without a trailing slash and a path without a leading slash gives `.../v1clients` | Medium | Normalise the base to end in `/` |
| `macos/Runner/*.entitlements` lacks `network.client`, so macOS cannot call the API at all | Medium | Follow-up (platform folder; cannot be verified on Windows) |
| Android debug manifest has no cleartext setting | Medium | Follow-up; README explains |

### Approval
**Pre-approved:** pre-approved by user on 2026-11-11 (incl. money/auth), as relayed by the workflow orchestrator. The user's own words in this session were "complete it with all claude skills i added"; the explicit money/auth naming came from the orchestrator's task text, so confirm it if that matters.

## 3. Execution

### Changes
- `lib/core/config/app_config.dart`: `AppConfig.resolve` validation and normalisation; dev default
  `http://localhost:5020/api/v1`.
- `lib/bootstrap.dart`: builds the config before `runApp` and overrides `appConfigProvider`.
- `README.md`: flavor table, Android emulator host, platform notes.
- Tests: `test/core/config/app_config_test.dart` (9), plus a `DioApiClient` path test.

### Deviations from plan
None.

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
- Android debug cleartext, iOS ATS for local `http`, macOS `com.apple.security.network.client`: platform-folder changes, need a plan and cannot all be verified on Windows.
