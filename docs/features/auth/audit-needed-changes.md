# Auth: Needed Changes

**Module:** `lib/features/auth/`, `test/features/auth/`, `docs/features/auth/`

## 1. Functional & UX Gaps
1. **Google Sign-In not ported (`AuthController.cs:104-144`, `auth/02-logic.md:125-131`):**
   - `GET /auth/google/start` and `/auth/google/complete` are listed in `AnonymousEndpoints.paths` (`lib/core/auth/anonymous_endpoints.dart:11-12`) but have no `AuthRemoteDataSource` method, use case, or button in `SignInView`.
   - Blocked on backend/product decision: native platforms need a server-side one-time-code exchange rather than URL-fragment token delivery, plus `Authentication:Google` credentials in config.
2. **Optional fields omitted in UI:**
   - `RegisterRequest.Currency` and `TimeZoneId` (`AuthContracts.cs:12-13`) are not exposed in `RegisterView` (defaults used on server).
   - `LoginRequest.BusinessId` (`AuthContracts.cs:15`) is wired in data layer but not exposed in `SignInView` (users switch business after sign-in via `/account/business`).
3. **App-level route & menu test gaps (`test/app/app_test.dart`):**
   - `/sign-in`, `/register`, `/forgot-password`, `/reset-password`, `/session`, `/account/password`, `/account/business` are not pumped through root `App` in `test/app/app_test.dart`.
   - `shows the account control in the top bar` (`app_test.dart:340-347`) does not verify `Business settings`, `Audit log`, or `Change password` items/navigation.

## 2. Backend & Verification Open Items
1. **Backend `GET /auth/me` deactivation edge case (`AuthService.cs:204`):** Uses `.First(...)` on active memberships; if a user is deactivated mid-session, `.NET` can throw 500 instead of 401/403 (`auth/01-ui.md:121-127`).
2. **Out-of-band password reset (`LoggingEmailSender`):** Reset codes and new-member temp passwords only go to server logs in development until real email delivery is configured.
3. **Unverified checks (`auth/01-ui.md:88-92`):** Live API sign-in/refresh rotation check and Chrome autofill/visual check have not been run yet.
