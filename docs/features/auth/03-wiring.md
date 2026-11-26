# Auth: Wiring

**Status:** Verified (2026-11-19)
**Started:** 2026-11-11

## 1. Plan

### Goal
The auth Views from [01-ui.md](01-ui.md) work against the API: sign in, create business, forgot and reset password,
session restore, a router guard, the account menu in the shell, change password and switch business.

### Depends on
[F5](../foundation/f5-auth.md) and [02-logic.md](02-logic.md), both awaiting approval, and [F11](../foundation/f11-shell.md).

### Screen binding
| View | Route | Controller | Use cases | Role rules |
|---|---|---|---|---|
| `SignInView` | `/sign-in?from=` | `SignInController` | `SignIn` | anonymous |
| `RegisterView` | `/register` | `RegisterController` | `Register` | anonymous |
| `ForgotPasswordView` | `/forgot-password` | `ForgotPasswordController` | `RequestPasswordReset` | anonymous |
| `ResetPasswordView` | `/reset-password` | `ResetPasswordController` | `ResetPassword` | anonymous |
| `SessionLoadingView` | `/session?from=` | `SessionController` (keepAlive) | `HasSavedSession`, `GetAccount` | n/a |
| `ChangePasswordView` | `/account/password` | `ChangePasswordController` | `ChangePassword` | any member |
| `SwitchBusinessView` | `/account/business` | `SwitchBusinessController` | `SwitchBusiness`, `GetAccount` | any member |
| `AccountMenu` | shell top bar | `SessionController` | `SignOut`, `GetAccount` | any member |

### Session and guard
`SessionController` (keepAlive) states: restoring, signed out (reason: signed out, session expired, password
changed), active (`Account`), restore failed (`Failure`, keeps tokens so offline is not a sign-out). It listens to F5's
`SessionExpiry`. The go_router `redirect` is a pure function of session state and location: signed out on a
protected route goes to `/sign-in?from=<location>`; restoring or failed goes to `/session?from=`; active on a public
route returns to `from` (only same-app paths) or home. The F11 shell's `currentUserRoleProvider` then reads the role
from the session.

### Actions
| Callback | Controller method | Use case | Success | Failure |
|---|---|---|---|---|
| Sign in submit | `SignInController.submit` | `SignIn` then `GetAccount` | `finishAutofillContext`, redirect to `from` | message on form; 401 shows the server text |
| Create business | `RegisterController.submit` | `Register` | as sign in | `DUPLICATE_RECORD` mapped to the email field |
| Forgot submit | `ForgotPasswordController.submit` | `RequestPasswordReset` | `isSent` | message; 429 worded without a wait time |
| Reset submit | `ResetPasswordController.submit` | `ResetPassword` | `isComplete` | `fields.token` on the code field |
| Change password | `ChangePasswordController.submit` | `ChangePassword` | `isComplete`; "Sign in again" ends the session (reason password changed) | `fields.currentPassword` inline |
| Switch business | `SwitchBusinessController.select` | `SwitchBusiness` then `GetAccount` | go home | message, list kept |
| Sign out | `SessionController.signOut` | `SignOut` | signed out | local tokens cleared anyway |

### Invalidation
| Action | Invalidate | Why |
|---|---|---|
| Switch business | everything business-scoped | Feature providers watch `currentBusinessIdProvider`, so they rebuild; the app goes home |
| Sign out, expiry | shell unmounts | Auto-dispose providers go with it |

### Risks and open questions
- Google sign-in is a follow-up (see 02-logic).
- Two browser tabs share stored tokens but not the single-flight refresh (see F5).

## 2. Review

**Reviewed by:** Claude on 2026-11-11. No subagent tool was available.

### Checklist
- [x] Every View callback maps to a controller action
- [x] Invalidation map covers every affected screen
- [x] Each failure type has a defined UI outcome (shared `failureMessage`)
- [x] Role rules match the endpoint `Access` column
- [x] Deep links and web refresh work (`from` survives in the query; session restored from secure storage)

### Foundation review (2026-11-11)
| Finding | Severity | Checked against code | What was done |
|---|---|---|---|
| No auth guard and no auth routes; an anonymous user saw every module, including Owner/Administrator-only Payroll, Cashbook, Settlement and Fleet; the auth Views are unreachable | High | Confirmed: `app_router.dart` mounts only the `StatefulShellRoute`; `shellRedirect` has no session input; `AppModule.isVisibleTo(null)` returned `true` | **Partly fixed.** The no-session case now fails closed: `isVisibleTo(null)` is treated like `UserRole.unknown`, so only modules every member can read are shown and deep links to role-gated modules redirect (logged in [F11](../foundation/f11-shell.md)). The `/sign-in`, `/register`, `/forgot-password`, `/reset-password`, `/session` and `/account/*` routes and the session guard are **not built**: they need this stage's session controller and F5, both auth changes awaiting the user's explicit approval |

Plan additions from that review, to build with this stage: the redirect becomes a pure function
`authRedirect(SessionState, Uri location)` applied before `shellRedirect`; `refreshListenable` comes from the session
controller; `from` is accepted only when it starts with `/` and not `//`; redirect tests cover restoring, signed out
(each reason), active on a public route, active with a hostile `from`, and restore failed.

### Approval
**Not yet approved.** Auth and session changes need the user's explicit approval (`workflow.md`).

**Approved by user on 2026-11-19 (direct answer).** Recorded in the user's memory note
`workledger-full-port-preapproval.md` (2026-11-19 follow-up), which names the web token policy and the auth
clean-up. This supersedes the "Not yet approved" entry above.

### Post-build review (2026-11-19, auth review findings)
Two findings from a review of the built auth stages. Each was checked against the code before fixing. Approval: auth
clean-up, approved by user on 2026-11-19 (direct answer), as recorded under Approval above.

| Finding | Severity | Checked against code | What was done |
|---|---|---|---|
| After a successful password change the session stays `SessionActive` with no tokens until the person taps "Sign in again". Back (app bar, system or browser) returns to the shell; every request then goes out without a bearer, the 401 reaches the coordinator, which finds no tokens and returns `RefreshRejected` without a `SessionExpiry` signal, so nothing redirects to sign-in | Medium | **Confirmed.** `AuthRepositoryImpl.changePassword` clears the token store right after the call. `ChangePasswordController` only set `AuthFormState(isDone: true)`. `AccountPageFrame` has a `BackButton` that pops or goes home. `TokenRefreshCoordinator` returns `RefreshRejected` with no expiry signal when the store is empty. `SessionController` changed state only on expiry, sign-out, `endAfterPasswordChange` or reload | **Fixed.** `ChangePasswordController.submit` calls `SessionController.endAfterPasswordChange()` on `Right`, right after setting `isDone`. The guard then sends the person to sign-in with the existing "Password changed. Sign in with your new password." notice, so the shell can no longer show without tokens. The completed view and its "Sign in again" button stay (calling it again is harmless), but in the app the guard leaves the page first. Tests: `auth_form_controllers_test.dart` "ends the active session as soon as the change succeeds" (active → `signedOut(passwordChanged)`) and "keeps the session when the change fails" |
| `SessionRestoreFailed` is a dead end. Every `GET auth/me` failure except a 401 that cleared the tokens becomes `restoreFailed`, including the 403 "This account has no active business membership." (`AuthService.cs:276`, `LoadCurrentUserAsync`) and 5xx. `/session` offered only Retry under "Could not reach WorkLedger", and the guard sends every other path (including `/sign-in` and `/account/*`) back to `/session`, so the person could not sign out. Native tokens persist, so a restart repeats it | Medium | **Confirmed.** `SessionController._loadAccount` maps every other `Left` to `restoreFailed`; `SessionPage` passed only `onRetry`; `SessionLoadingView` had a fixed title and no sign-out; `authRedirect` sends `SessionRestoring()` and `SessionRestoreFailed()` to `/session` | **Fixed.** `SessionLoadingView` gains `errorTitle` and `onSignOut`; in the error state it shows a "Sign out" text button below the error. `SessionPage` wires it to `SessionController.signOut()`, which clears local tokens even offline, and sets the title from the new `AuthLabels.restoreFailedTitle`: "Could not reach WorkLedger" only for `NetworkFailure`, otherwise "Could not load your account". Tests: `auth_status_views_test.dart` "offers a sign-out on failure" and "shows no sign-out while loading" (the layout matrix now uses a long title and both actions); `auth_pages_test.dart` "SessionPage does not blame the connection for a 403" and "SessionPage signs out from a failed restore" |

Not changed: after a password change the guard still keeps `from=/account/password` (the existing `auth_redirect_test`
"sends an account screen to sign-in" expects it), so after signing in again the person lands on a fresh
change-password form rather than home. Harmless; left as designed.

Verify for these fixes (whole project, output pasted as printed):

| Check | Result |
|---|---|
| `C:\flutter\bin\dart.bat run build_runner build --force-jit` | `Built with build_runner/jit in 26s; wrote 4 outputs.` |
| `C:\flutter\bin\dart.bat format lib test` | first run `Formatted 1632 files (1 changed) in 3.53 seconds.`; final run `Formatted 1632 files (0 changed) in 4.89 seconds.` |
| `flutter analyze` (first run) | `2 issues found.` (`cascade_invocations` in the two new controller tests); fixed |
| `flutter analyze` (final) | `No issues found! (ran in 6.8s)` |
| `flutter test test/features/auth test/app/router` (first run) | `+494 -1: Some tests failed.` ("SessionPage signs out from a failed restore": `pumpAndSettle timed out`, because with no router in the test the signed-out page shows its spinner); changed to `pump()` |
| `flutter test test/features/auth test/app/router` | `+495: All tests passed!` |
| `flutter test` (whole project, final) | `+3202: All tests passed!` |

Doc note: while this section was being added, a doc-edit script that used the Windows default encoding emptied this
file. It was rebuilt from the session transcripts (the last full read plus the later appends); the rebuilt headings and
lines 56 to 136 were checked against reads taken just before the loss and matched exactly.

## 3. Execution (2026-11-19)
- Controllers (`presentation/providers/`): `SessionController` (keepAlive; restoring, signed out with reason, active,
  restore failed; listens to F5 `SessionExpiry`; publishes the role to core `currentUserRoleProvider`, which drives
  the F11 shell's role visibility; clears the shared search text on sign-out, expiry and business switch),
  `SignInController`, `RegisterController`, `ForgotPasswordController`, `ResetPasswordController`,
  `ChangePasswordController`, `SwitchBusinessController`. Shared `AuthFormState`, `SessionState`.
- Pages (`presentation/pages/`): `SignInPage`, `RegisterPage`, `ForgotPasswordPage`, `ResetPasswordPage`,
  `SessionPage`, `ChangePasswordPage`, `SwitchBusinessPage` (with `AccountPageFrame`), and `AccountMenuButton`
  (initials, opens `AccountMenu` with change password, switch business and sign out).
- Routes: `presentation/auth_routes.dart` mounted outside the shell in `app/router/app_router.dart`; paths and names in
  `routes.dart` (`/sign-in`, `/register`, `/forgot-password`, `/reset-password`, `/session`, `/account/password`,
  `/account/business`), `RouteQuery.from`.
- Guard: `app/router/auth_redirect.dart` `authRedirect(SessionState, Uri)`, applied before `shellRedirect`;
  `refreshListenable` bumps on session and role changes. `from` is honoured only for same-app paths (not `//`, no
  scheme or authority, no backslash, not an auth, session or switch-business screen).
- Shell: `AppShell` puts `AccountMenuButton` in `ShellTopBar`.

### Deviations
- The invalidation plan named a `currentBusinessIdProvider`; none was needed. A switch passes through
  `SessionState.restoring`, which the guard sends to `/session`, so the shell and every auto-dispose feature
  provider unmount and rebuild for the new business. The only keepAlive feature state is the
  `MaterialBillsRevision` counter, which holds no business data.

Tests added this run: `test/app/router/auth_redirect_test.dart` (restoring, restore failed, signed out on protected
and public paths, session screen keeps `from`, active on public and session screens, hostile `from` values),
`test/features/auth/presentation/providers/session_controller_test.dart` (restoring → signed out, → active with role
published, → restore failed offline, 401 with tokens gone → session expired, expiry signal with revoked reason,
sign-out clears search, switch reload passes through restoring, password-change end),
`auth_form_controllers_test.dart` (each form controller: submitting → done and → failure; sign-in and register load
the session; switch business reloads, forbidden keeps the list), `presentation/pages/auth_pages_test.dart` (sign-out
notice, server message on a failed sign-in, session retry view, memberships list, account menu sign-out). The
existing `test/app/app_test.dart` already covers the guard end to end (signed-out visitor sent to sign-in keeping the
target; return to the target once active; account control in the top bar).

## 4. Verify (2026-11-19)
One whole-project run covering F5, Auth Logic and Auth Wiring. Output pasted as printed.

| Check | Result |
|---|---|
| `C:\flutter\bin\dart.bat run build_runner build --force-jit` | `Built with build_runner/jit in 33s; wrote 2 outputs.` |
| `C:\flutter\bin\dart.bat format lib test` | `Formatted 1632 files (0 changed) in 3.65 seconds.` (after the final fix) |
| `flutter analyze` (first run, before this run's fixes) | `1 issue found.` (`only_throw_errors` in `auth_interceptor_test.dart:73`), then 9 issues in the new tests (inference, import order); all fixed |
| `flutter analyze` (final) | `No issues found! (ran in 11.1s)` |
| `flutter test --reporter failures-only` test/features/auth, test/app/router, test/core/auth, test/core/storage, test/core/network/interceptors | `+525: All tests passed!` |
| `flutter test --reporter failures-only` (whole project) | `+3194: All tests passed!` |
| `flutter build web` (first run) | **Failed**: `browser_session_storage_web.dart:38:55: Error: Tear-offs of external extension type interop member 'clear' are disallowed.` |
| `flutter build web` (after the fix) | `Wasm dry run succeeded.` ... `√ Built build\web` |
| Live API sign-in | Not run: no API server was started in this step |
| `flutter build windows`, `apk`; iOS, macOS, Linux | Not run in this step |

The web fix (a closure instead of a tear-off of the external `clear`) touched only the web-only file, which the VM
test run does not compile; the whole-project test run above was made before it, `flutter analyze` and
`flutter build web` after it.
