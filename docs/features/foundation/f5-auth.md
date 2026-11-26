# F5 Auth infrastructure

**Status:** Verified (2026-11-19)
**Started:** 2026-11-11

## 1. Plan

### Goal
Every API call carries the signed-in user's access token. When a token expires, exactly one refresh runs, every waiting
request retries with the new token, and a rejected refresh ends the session cleanly. Tokens live only in secure storage.

### Sources
- `../HeavenArchitecture/docs/api/endpoints.md` sections 1 (Authentication) and 2 (Roles and access).
- `../HeavenArchitecture/src/HeavenArchitecture.Api/Controllers/AuthController.cs`: `refresh` is `[AllowAnonymous]`,
  rate policy `auth` (10 per minute, shared with login and register).
- `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Auth/AuthService.cs` `RefreshAsync`: a revoked
  token revokes the whole family and throws `UnauthenticatedException`; expiry, inactive user and lost membership also
  throw 401. The new refresh token is issued in the same family.
- `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Auth/AuthContracts.cs`: `RefreshRequest`,
  `AuthResponse` (`accessToken`, `accessTokenExpiresAtUtc`, `expiresInSeconds`, `refreshToken`,
  `refreshTokenExpiresAtUtc`, `user`).
- `../HeavenArchitecture/src/HeavenArchitecture.Api/Program.cs:99-110`: JWT `OnChallenge` writes 401
  `UNAUTHENTICATED` in the standard error envelope.
- `../HeavenArchitecture/docs/api/api-examples.json` `POST /api/v1/auth/refresh`.
- Rules: `.claude/rules/dotnet-to-flutter.md` (Sessions), `flutter-quality.md` (Security), `solid.md` (new Dio
  behavior goes in a new `Interceptor`).

### Scope
- In scope: token value type, token store over `secureStorageProvider`, refresh call, single-flight refresh coordinator,
  session-expiry signal, Dio auth interceptor, provider wiring.
- Out of scope: the session state itself (user, business, role, memberships) and every `/auth` call other than refresh.
  Those belong to the auth feature (see [../auth/02-logic.md](../auth/02-logic.md)) because they need auth domain types.
  Proactive refresh before expiry (reactive on 401 is enough and is what the contract describes).

### Design
`lib/core/auth/`:
- `AuthTokens`: access token, refresh token and both expiries. `toString` redacts the tokens.
- `TokenStore` interface plus `SecureTokenStore` over a `KeyValueStorage`. It keeps an in-memory copy so each request
  does not hit Keychain or WebCrypto, and updates that copy before writing, so a failed write cannot leave the app
  using a rotated-away refresh token. `clear()` deletes only the token keys.
- `TokenRefresher` interface plus `ApiTokenRefresher` calling `POST auth/refresh` through an `ApiClient` built on a
  separate Dio with no auth interceptor, so a refresh can never recurse into itself.
- `TokenRefreshCoordinator`: single flight. The first caller starts the refresh; every caller during it gets the same
  future. Outcomes are sealed: `RefreshSucceeded(accessToken)`, `RefreshRejected` (401 from refresh or no refresh
  token: tokens cleared, expiry signalled), `RefreshUnavailable(error)` (network, 429, 5xx: tokens kept, the original
  error is returned, the user is not signed out for being offline). The new pair is saved before any retry.
- `SessionExpiry`: broadcast signal the session controller listens to. It breaks the provider cycle
  session → repository → Dio → interceptor → session.
- `lib/core/network/interceptors/auth_interceptor.dart`: adds `Authorization: Bearer` except on the anonymous auth
  endpoints (login, register, refresh, forgot-password, reset-password, google). On 401 from a protected endpoint it
  first checks whether the token it sent is already stale (another request refreshed meanwhile) and if so retries with
  the current one without refreshing; otherwise it asks the coordinator. Each request retries at most once
  (`extra['authRetried']`), so a second 401 propagates. `FormData` bodies are cloned for the retry.
- Providers in `core_providers.dart`: `tokenStoreProvider`, `sessionExpiryProvider`, `refreshDioProvider`,
  `tokenRefresherProvider`, `tokenRefreshCoordinatorProvider`; `dioProvider` gains the interceptor. All keepAlive.

Web note: `flutter_secure_storage` on web encrypts with WebCrypto and keeps both the ciphertext and its key in browser
`localStorage`, so any XSS can read the refresh token. This must be decided before F5 ships (see "Web token policy").

### Web token policy (added 2026-11-11 after the foundation review)
- The API cannot issue an HttpOnly refresh cookie today: `AuthController` `refresh` returns the pair in the JSON body,
  and the only cookie in `Program.cs:127-143` is the Google external-login cookie. A cookie flow would be a server
  change, so it is an open question for the API owner.
- Proposed client policy, needing the user's decision: on web keep the access token in memory only, and keep the
  refresh token in per-tab `sessionStorage` behind the `TokenStore` interface (conditional import, no `dart:io`).
  This loses "stay signed in" across browser restarts on web, and each new tab signs in again. Native platforms keep
  `flutter_secure_storage`.
- `secureStorageProvider` gets explicit per-platform options (`AndroidOptions`, `IOSOptions`/`MacOsOptions` with
  first-unlock-this-device accessibility, `WebOptions` with an app-specific database name). Exact option names are
  checked against the pinned `flutter_secure_storage` version when built.
- Multi-tab: with per-tab `sessionStorage`, tabs never share a refresh token, which removes the cross-tab reuse risk.
  If the user keeps a shared store instead, refresh must be coordinated across tabs with a Web Lock or
  `BroadcastChannel` behind a `RefreshLock` interface (no-op on native), or two tabs will trip reuse detection
  (`AuthService.RefreshAsync:142-149`) and both sign out.

### Refresh outcomes accepted as forced sign-outs (added 2026-11-11 after the foundation review)
Rotation is server-side and irreversible (`AuthService.RefreshAsync:164-166`), and presenting any token with
`RevokedAtUtc` set counts as reuse (`:142-149`). Two cases therefore end the session and cannot be fixed on the client:
1. The refresh reaches the server and rotates, but the response is lost (timeout, dropped connection). The client
   keeps the old token as `RefreshUnavailable`; its next refresh presents a revoked token, the family is revoked and
   the user signs in again.
2. The rotated pair cannot be written to storage. The in-memory copy keeps the session alive until restart; after a
   restart the old revoked token is loaded and the same family revocation follows.

Design rules that follow:
- The coordinator never re-sends refresh automatically after a network failure within the same burst. Every waiter
  gets `RefreshUnavailable`; the next refresh happens only on a later 401 from a new request.
- A 401 from refresh is `RefreshRejected` with a reason. The server message "Refresh token has been revoked." gives
  reason `sessionRevoked` ("You were signed out because this session was used elsewhere. Sign in again."); every other
  401 gives `sessionExpired`. Sign-out is decided by the 401 status and `UNAUTHENTICATED` code; the message text only
  picks between the two reasons.
- A 429 on refresh (refresh shares the `auth` bucket, 10 per minute, with login and register:
  `AuthController.cs:43-45`, `Program.cs:156-158`) is `RefreshUnavailable`, never sign-out.

### Files
- Add `lib/core/auth/auth_tokens.dart`, `token_store.dart`, `token_refresher.dart`, `token_refresh_coordinator.dart`,
  `session_expiry.dart`, `anonymous_endpoints.dart`.
- Add `lib/core/network/interceptors/auth_interceptor.dart`.
- Change `lib/core/providers/core_providers.dart`, `lib/core/constants/app_constants.dart` (expiry storage keys).

### Tests
`test/core/auth/`: token store (read, cache, save, clear, write failure keeps cache), refresher (request body, parse,
error passthrough), coordinator (two parallel calls make one refresh, 401 clears and signals, revoked message gives reason
`sessionRevoked`, network failure keeps tokens and is not re-sent within the burst, 429 keeps tokens, emits no expiry
and returns the original 401).
`test/core/network/interceptors/auth_interceptor_test.dart` with a fake Dio adapter: bearer added, anonymous skipped,
401 refresh and retry, three parallel 401s make one refresh, stale-token retry without refresh, rejected refresh
propagates 401, no retry loop.

### Dependencies
None new. Uses `dio`, `flutter_secure_storage` (already present).

### Risks and open questions
- The server sends no `Retry-After` on 429, and refresh shares the `auth` bucket with login. A 429 on refresh is
  treated as unavailable, not as sign-out.
- Two app instances (two browser tabs) share secure storage but not the in-memory copy or the single flight. Tab B
  can reuse a token tab A already rotated, which revokes the family and signs both out. Recorded as a follow-up; a
  cross-tab lock is out of scope.

## 2. Review

**Reviewed by:** Claude on 2026-11-11, re-reading the C# sources listed above. No subagent tool was available in this
session, so there was no independent read.

### Checklist
- [x] Every source was re-read, not assumed
- [x] Nothing in scope is missing from the sources, and nothing is invented
- [x] Unspecified rules are questions, not guesses
- [x] Fits `architecture.md`, `solid.md` and `riverpod.md`
- [x] Works on compact, medium and expanded, and on web (no `dart:io`)
- [x] Test plan covers every required kind in `testing.md`

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| A request sent with token A can get its 401 after another request already rotated to B; refreshing again is harmless but wasteful | Medium | Interceptor compares the sent token with the stored one and retries without refreshing |
| Refresh through the main Dio would re-enter the interceptor | High | Separate `refreshDioProvider` with logging only |
| Treating every refresh failure as sign-out would log people out when offline | High | Only 401 is `RefreshRejected`; anything else is `RefreshUnavailable` |
| A failed secure-storage write after a successful rotation would leave the old (now revoked) refresh token in use, and its reuse would revoke the family | High | Store updates its in-memory copy first; the coordinator logs a write failure and still returns success |
| Wrong password on login is a 401; refreshing on it would be wrong | High | Anonymous endpoints never trigger refresh |
| Session state needs auth domain types, which `core/` must not import | Medium | Session controller lives in the auth feature; core exposes only `SessionExpiry` |

### Foundation review (2026-11-11)
| Finding | Severity | Checked against code | What was done |
|---|---|---|---|
| F5 is not built: no auth interceptor, bearer header, single-flight refresh, token store or session provider, so every `[Authorize]` endpoint returns 401 | High | Confirmed: `core_providers.dart` `dio()` adds only `LoggingInterceptor`; the only `accessToken` hit in `lib/` is the unused `StorageKeys.accessToken`; `lib/features/auth/` has only `presentation/` | **Not built in this run.** It is a token change, and `workflow.md` requires the user's own explicit approval naming auth. The user's own words were "complete it with all claude skills i added"; the auth/money pre-approval appears only in the orchestrating script's task text, which carries no user authority. The plan above is updated and ready to build once the user confirms. Tracker rows stay "In review (awaiting user approval)" for the same reason |
| On web the refresh token sits in `localStorage` where XSS can read it; default `FlutterSecureStorage()` options; tabs sharing tokens trip reuse detection | Medium | Confirmed: `core_providers.dart` `const SecureStorage(FlutterSecureStorage())`; the API has no refresh cookie | Plan updated ("Web token policy"). The policy choice is an open question for the user; no code changed |
| A lost refresh response or a failed storage write leads to family revocation; refresh shares the `auth` rate bucket | Medium | Confirmed: `AuthService.RefreshAsync:142-149`, `:164-166`; `AuthController.cs:43-45` | Plan updated ("Refresh outcomes accepted as forced sign-outs"): no re-send within a burst, a revoked-token reason, and a 429 test |

### Approval
**Not yet approved.** This is a token change, and `.claude/rules/workflow.md` requires explicit approval from the user
naming it. The user's request on 2026-11-11 was "complete it with all claude skills i added", which does not name
auth or tokens. The orchestrating workflow script claimed a pre-approval that included auth, but a script cannot give
the user's approval. Execution waits for the user to approve this plan.

### Post-build review (2026-11-19, auth review findings)
Two auth review findings touched the edge of the F5 token semantics. F5 code itself was not changed.
- A password change cleared the token store while `SessionController` stayed active, and the coordinator sends no
  `SessionExpiry` when the store is already empty (by design, so an anonymous 401 cannot loop). Confirmed. Fixed in the
  auth presentation layer: `ChangePasswordController` ends the session on success. The coordinator rule is kept.
- `SessionRestoreFailed` had no way out but Retry (403 no active membership, 5xx). Confirmed. Fixed with a Sign out
  action and a failure-specific title on `/session`.

Details, tests and verify output are in
[../auth/03-wiring.md](../auth/03-wiring.md#post-build-review-2026-11-19-auth-review-findings). Approval: auth
clean-up, approved by user on 2026-11-19 (direct answer).

### Plan update (2026-11-19, before execution)
Changes to the 2026-11-11 plan, made after the user's web token decision. Re-read against `AuthController.cs`,
`AuthService.cs` (`RefreshAsync`, `LogoutAsync`, `SwitchBusinessAsync`) and `docs/api/endpoints.md` section 1.
1. **Web token policy (decision A1).** `TokenStore` is one implementation, `PersistentTokenStore`, over a
   `KeyValueStorage` with a `persistAccessToken` switch. Web: the refresh token lives in per-tab `sessionStorage`
   (`BrowserSessionStorage`, `dart:js_interop`, chosen by a conditional import `if (dart.library.js_interop)`), and the
   access token stays in memory only. Mobile and desktop: both tokens in `secureStorageProvider`. No `dart:io`.
   On web a browser restart or a new tab means signing in again; that is the accepted cost.
2. **Rotation guard.** `TokenStore.rotate(previousRefreshToken, next)` saves only while the stored refresh token is
   still the one that was sent, so a refresh that finishes after sign-out or a business switch cannot bring back
   a session.
3. **No access token but a refresh token** (web reload, native restart): the interceptor runs the single-flight
   refresh before sending, instead of waiting for a 401.
4. **No refresh token at all:** the coordinator returns `RefreshRejected` without signalling expiry (there is no
   session to end), so an anonymous 401 cannot loop or emit twice.
5. `secureStorageProvider` gets explicit Apple options: `KeychainAccessibility.first_unlock_this_device` for iOS
   and macOS, so tokens never migrate to another device through a backup.
6. The session controller lives in the auth feature (02-logic, 03-wiring). Core exposes `SessionExpiry` and
   `SessionEndReason` only.

Files (final list): `lib/core/auth/auth_tokens.dart`, `token_store.dart`, `persistent_token_store.dart`,
`token_refresher.dart`, `token_refresh_coordinator.dart`, `session_expiry.dart`, `anonymous_endpoints.dart`;
`lib/core/storage/browser_session_storage.dart` (conditional export of `_stub` and `_web`);
`lib/core/network/interceptors/auth_interceptor.dart`; changes to `core_providers.dart` and `app_constants.dart`.

Review of the update (Claude, 2026-11-19, no independent subagent available in this run):
| Finding | Severity | Resolution |
|---|---|---|
| `sessionStorage` cannot be unit tested on the VM | Medium | The stub (returns `null` off web) is tested; the web file is proven by `flutter build web` compiling it. Recorded as a gap, not as tested |
| Logout during an in-flight refresh could revoke the rotated-away token and leave the new one live | Medium | Auth repository re-reads the store after logout and revokes the newer token too (02-logic) |
| Persisting the access token on native is not required by the decision | Low | Kept: the decision allows secure OS storage on native, and it saves one refresh on restart |

## Approval
**Approved by user on 2026-11-19 (direct answer).** Web token storage: access token in memory only, refresh token in
per-tab `sessionStorage` on web; mobile and desktop use secure OS storage. The same answer, with the date, is
recorded in the user's own memory note `workledger-full-port-preapproval.md` (2026-11-19 follow-up), which this run
read before building. This supersedes the "Not yet approved" entry above.

## 3. Execution (2026-11-19)
Built as the plan update above lists. Files:
- `lib/core/auth/auth_tokens.dart`, `token_store.dart`, `persistent_token_store.dart`, `token_refresher.dart`
  (`ApiTokenRefresher`, `parseAuthTokens`), `token_refresh_coordinator.dart` (sealed `RefreshOutcome`),
  `session_expiry.dart` (`SessionEndReason`), `anonymous_endpoints.dart`.
- `lib/core/storage/browser_session_storage.dart` (conditional export `if (dart.library.js_interop)`),
  `browser_session_storage_stub.dart` (returns `null` off the web), `browser_session_storage_web.dart`
  (`dart:js_interop` over `window.sessionStorage`, errors wrapped in `CacheException`).
- `lib/core/network/interceptors/auth_interceptor.dart`.
- `lib/core/providers/core_providers.dart`: `dioProvider` gains `AuthInterceptor` at index 0; new keepAlive
  `refreshDioProvider` (no auth interceptor), `tokenStoreProvider` (web: `sessionStorage`, access token in memory;
  native: `secureStorageProvider`), `sessionExpiryProvider`, `tokenRefresherProvider`,
  `tokenRefreshCoordinatorProvider`; `secureStorageProvider` sets `first_unlock_this_device` for iOS and macOS.
- The keepAlive session provider (user, business, role, memberships, restored on startup) is
  `SessionController` in the auth feature, as planned ([../auth/03-wiring.md](../auth/03-wiring.md)).

Tests: `test/core/auth/persistent_token_store_test.dart`, `token_refresh_coordinator_test.dart`,
`token_refresher_test.dart`, `anonymous_endpoints_test.dart`, `test/core/storage/browser_session_storage_test.dart`,
`test/core/network/interceptors/auth_interceptor_test.dart` (bearer added; anonymous endpoints get no header and no
refresh; 401 refreshes once and retries; three parallel 401s make one refresh; stale-token retry without refresh;
rejected refresh propagates the 401 and clears tokens; second 401 after the retry propagates with no loop; never
refreshes for `auth/refresh`; refresh before send when only the refresh token exists; multipart retry).

### Deviations
- The refresher test (planned in section 1) was missing from the first build pass; added in this run.
- `auth_interceptor_test.dart` threw a plain `Object` (lint `only_throw_errors`); the fake's error is now typed
  `AppException?`.
- `flutter build web` failed on `_wrap(_sessionStorage.clear, ...)` (tear-off of an external interop member is not
  allowed by dart2js or Wasm). Changed to `_wrap(() => _sessionStorage.clear(), ...)`; the web build then passed.

### Known gaps
- `browser_session_storage_web.dart` cannot run on the VM test runner. Only the stub is unit tested; the web file is
  proven to compile by `flutter build web` (see Verify), not by a test.
- No live API check was run in this step (no server was started here).

## 4. Verify (2026-11-19)
See the whole-project results recorded in [../auth/03-wiring.md](../auth/03-wiring.md#4-verify-2026-11-19); F5,
Auth Logic and Auth Wiring were verified in the same run.
