# Auth: Logic

**Status:** Verified (2026-11-19)
**Started:** 2026-11-11

## 1. Plan

### Goal
Tested domain and data layers for every `/auth` endpoint the auth UI needs, with use-case providers ready for wiring.
Tokens never leave the data layer: the repository saves them through F5's `TokenStore` and returns domain types.

### Sources
- `../HeavenArchitecture/src/HeavenArchitecture.Api/Controllers/AuthController.cs`
- `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Auth/AuthContracts.cs` (requests, DTOs, validators)
- `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Auth/AuthService.cs` (exceptions per call)
- `../HeavenArchitecture/src/HeavenArchitecture.Domain/Enums/Enums.cs` (`UserRole`: Owner 1, Administrator 2,
  SiteSupervisor 3, Viewer 4)
- `../HeavenArchitecture/docs/api/endpoints.md` sections 1 to 3 and the Auth table (lines 164 to 178)
- `../HeavenArchitecture/docs/api/api-examples.json` entries `POST /api/v1/auth/*` and `GET /api/v1/auth/me`
- [01-ui.md](01-ui.md) hand-off notes

### Endpoints
| Method and path | Access | Request | Response | Idempotent | Error codes | Use case |
|---|---|---|---|---|---|---|
| POST `auth/login` | anonymous, rate `auth` | `email`, `password`, `businessId?`, `deviceId?` | 200 `AuthResponse` | No | 400 VALIDATION_ERROR, 401 UNAUTHENTICATED (bad credentials, inactive), 403 FORBIDDEN (no active membership, not a member of `businessId`), 429 | `SignIn` |
| POST `auth/register` | anonymous, rate `auth` | `businessName`, `fullName`, `email`, `password`, `phone?`, `currency?`, `timeZoneId?` | 201 `AuthResponse` | No | 400, 409 DUPLICATE_RECORD (no `fields`), 429 | `Register` |
| POST `auth/refresh` | anonymous, rate `auth` | `refreshToken` | 200 `AuthResponse` | No | 401, 429 | F5 `TokenRefresher` (not a use case) |
| POST `auth/logout` | any member | `refreshToken?` | 204 | No | 401 | `SignOut` |
| GET `auth/me` | any member | none | 200 `MeResponse` | n/a | 401, 500 (backend gap, see 01-ui) | `GetAccount` |
| POST `auth/switch-business` | any member | `businessId` | 200 `AuthResponse` | No | 401, 403 | `SwitchBusiness` |
| POST `auth/change-password` | any member | `currentPassword`, `newPassword` | 204 | No | 400 (`fields.currentPassword`), 401 | `ChangePassword` |
| POST `auth/forgot-password` | anonymous, rate `password` | `email` | 202 `{ message }` | No | 400, 429 | `RequestPasswordReset` |
| POST `auth/reset-password` | anonymous, rate `password` | `email`, `token`, `newPassword` | 204 | No | 400 (`fields.token`), 429 | `ResetPassword` |
| GET `auth/google/start`, `google/complete` | anonymous | browser redirect | redirect or `AuthResponse` | n/a | 400 GOOGLE_NOT_CONFIGURED | Not ported (follow-up) |

Rules classification: all server-only. Client-side field checks already exist in `auth_validators.dart` (mirrored
FluentValidation lengths). No calculators.

### Design
- Domain entities (`@freezed`, pure): `UserRole` enum (with `unknown`), `AuthUser` (id, fullName, email, role,
  businessId, businessName), `Account` (id, fullName, email, phone, role, `BusinessSummary`, `List<Membership>`),
  `BusinessSummary`, `Membership`.
- `AuthRepository`: `signIn`, `register`, `getAccount`, `switchBusiness`, `signOut`, `changePassword`,
  `requestPasswordReset`, `resetPassword`, `hasSavedSession`.
- Repository behavior owned by the server's contract:
  - sign-in, register, switch-business: save the token pair before returning.
  - switch-business: afterwards, best effort `logout` with the old refresh token, because the server leaves it live.
  - sign-out: send the stored `refreshToken` (never empty, or the server revokes every device), then clear local
    tokens even if the call fails.
  - change-password: the server revokes all refresh tokens, so local tokens are cleared on success.
- Data: `AuthResponseModel`, `AuthUserModel`, `MeResponseModel`, `BusinessSummaryModel`, `MembershipModel`, request
  models; `@JsonEnum(fieldRename: FieldRename.pascal)` with `unknownEnumValue`; UTC converters for expiries.
- `deviceId` is sent as null: nothing in the UI or spec defines a device identity.

### Tests
Model round trips with the real `api-examples.json` payloads plus an unknown role; request JSON shape; remote data
source paths and bodies; repository success and each error code; token save, clear and old-token revoke; one test per
use case.

### Risks and open questions
- Google sign-in needs a browser redirect, an allow-listed `returnUrl` and a fragment parser per platform, and the
  server is not configured (`GOOGLE_NOT_CONFIGURED`). Not trivially supported: follow-up.
- `GET auth/me` returns 500 for a member deactivated while holding a valid token (backend gap from 01-ui).

## 2. Review

**Reviewed by:** Claude on 2026-11-11, re-reading the C# sources. No subagent tool was available in this session.

### Checklist
- [x] Types match `openapi.json` names and the real payloads in `api-examples.json`
- [x] Money, quantity and rate use `Decimal` (none in auth)
- [x] No server-owned rule is reimplemented
- [x] Each error code the endpoints can return is handled through the shared failure mapping
- [x] Idempotent writes identified (none in auth)
- [x] Any ported calculator has parity values (none)

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| Login 403 when the user has no active membership | Medium | Mapped to `ForbiddenFailure`, message shown on the form |
| Logout without a token revokes every device | High | Repository always sends the stored token; if none is stored it skips the call |
| Old refresh token stays live after switch-business | Medium | Best-effort revoke after saving the new pair |

### Approval
**Not yet approved.** Auth and token changes need the user's explicit approval (`workflow.md`). The user's request did
not name auth; a script's claim of pre-approval is not the user's approval.

**Approved by user on 2026-11-19 (direct answer).** The user's answers of 2026-11-19 (web token storage decision,
and "Do the cleanup" with auth wiring) are recorded in the user's memory note `workledger-full-port-preapproval.md`
(2026-11-19 follow-up), which names auth and token changes. This supersedes the "Not yet approved" entry above.

### Review re-run before execution (Claude, 2026-11-19)
Re-read `docs/api/endpoints.md` section 6.1 (Auth table) and `api-examples.json` auth entries. The table matches
the plan: every `/auth` endpoint is covered (login with optional `businessId`, register, refresh in F5, logout, me,
switch-business, change, forgot and reset password). Google start/complete stay out (see follow-up below).
No subagent tool was used for an independent read.

## 3. Execution (2026-11-19)
- Domain: `entities/` (`Account`, `SignedInUser`, `BusinessSummary`, `Membership` as `@freezed`; `SignInCredentials`
  with optional `businessId`, `Registration`, `PasswordChange`, `PasswordReset` as final classes with no
  `toString`), `repositories/auth_repository.dart`, use cases `SignIn`, `Register`, `GetAccount`, `SwitchBusiness`,
  `SignOut`, `ChangePassword`, `RequestPasswordReset`, `ResetPassword`, `HasSavedSession`. `UserRole` is the core
  enum in `lib/core/session/user_role.dart`.
- Data: `AuthRemoteDataSource(Impl)` (paths relative to `/api/v1/`), `AuthResponseModel` (plain class, redacting
  `toString`, tokens parsed by core `parseAuthTokens`), `AuthUserModel`, `MeResponseModel`, `BusinessSummaryModel`,
  `MembershipModel`, `UserRoleModel` (`@JsonEnum(fieldRename: pascal)`, `unknown` fallback), request builders in
  `auth_request_models.dart`, `AuthRepositoryImpl` over `TokenStore`.
- Repository rules as planned: tokens saved before returning; switch-business revokes the old refresh token (best
  effort); sign-out sends the stored token, never an empty body, revokes a token rotated during the call, and clears
  local tokens even offline; change and reset password clear local tokens on success.
- Providers: `presentation/providers/auth_providers.dart` (keepAlive, abstractions only).

Tests added this run: `test/features/auth/data/models/auth_models_test.dart` (real `api-examples.json` payloads,
unknown and `SiteSupervisor` roles, redacted `toString`, request JSON shapes),
`data/datasources/auth_remote_data_source_test.dart`, `data/repositories/auth_repository_impl_test.dart` (success,
401/403/409/429/400-with-fields/offline mapping, token save, write failure, switch revoke, sign-out paths, password
token clearing), one test file per use case under `domain/usecases/`.

### Deviations
- None to the endpoint scope. `deviceId` is sent as `null`, as planned.
- The sign-in screen has no business picker, so `businessId` is supported by `SignIn` but not offered in the UI;
  switching is done after sign-in from the account menu.

### Follow-ups
- **Google sign-in not ported.** `AuthController.GoogleStart/GoogleComplete` is a cookie-based browser redirect:
  tokens come back either in the URL fragment of an allow-listed `returnUrl` or as JSON in the browser tab that
  ran `/complete`. Native apps cannot read that tab, and a fragment flow puts tokens in a URL
  (`flutter-quality.md` Security forbids tokens in URLs) and needs per-platform callback schemes plus server
  `AllowedReturnUrls` config; the server also answers `GOOGLE_NOT_CONFIGURED` until configured. A cross-platform
  port needs a server-side code-exchange (one-time code in the redirect, tokens via POST). Recorded as an API-owner
  question.
- `GET auth/me` returning 500 for a member deactivated while holding a valid token (backend gap, 01-ui) is still
  open; the app shows it as a restore failure with retry.

## 4. Verify (2026-11-19)
See [03-wiring.md](03-wiring.md#4-verify-2026-11-19): one whole-project run covered F5, Logic and Wiring.
