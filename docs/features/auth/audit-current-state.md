# Auth: Current State Audit

**Module:** `lib/features/auth/` (44 non-generated `.dart` files) · `test/features/auth/` (21 `.dart` files)
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Auth/`, `docs/api/endpoints.md` §1, §6.1
**React/UX source:** None (Auth is a Flutter-designed flow outside the prototype)

## 1. What Currently Exists

### Routes & Entry Points
- `lib/features/auth/presentation/auth_routes.dart:12-50` mounted in `lib/app/router/app_router.dart:79`:
  - `/sign-in`, `/register`, `/forgot-password`, `/reset-password`, `/session`, `/account/password`, `/account/business`.
- `AccountMenuButton` (`lib/features/auth/presentation/pages/account_menu_button.dart:19-96`) is mounted in `ShellTopBar` (`app_shell.dart:83`) and opens `AccountMenu` with `Change password`, `Business settings`, `Audit log` (Owner/Admin only), `Switch business` (when `memberships.length > 1`), and `Sign out`.
- `authRedirect` (`lib/app/router/auth_redirect.dart`) guards shell and account routes behind session restoration/sign-in.

### Architecture Layers
- **Domain:** 8 entities (`account`, `business_summary`, `membership`, `password_change`, `password_reset`, `registration`, `signed_in_user`, `sign_in_credentials`), `AuthRepository`, 9 use cases (`change_password`, `get_account`, `has_saved_session`, `register`, `request_password_reset`, `reset_password`, `sign_in`, `sign_out`, `switch_business`).
- **Data:** `AuthRemoteDataSource` (all `/auth/*` endpoints except Google), `AuthRepositoryImpl`, 7 model files. Single-flight rotating refresh token handling lives in `lib/core/auth/` (`F5`).
- **Presentation:** `SessionController`, 5 form/action controllers, `AuthValidators`, 9 pages, 10 widgets.

### Responsive & Test Coverage
- Signed-out views use centered constrained cards (`~420px`) via `AuthLayout` and full-screen scrolling on narrow viewports.
- `test/features/auth/presentation/widgets/auth_forms_test.dart` and `auth_status_views_test.dart` run **`testLayoutMatrix` (22 calls)** across `SignInView`, `RegisterView`, `ForgotPasswordView`, `ResetPasswordView`, `ChangePasswordView`, `SwitchBusinessView`, `SessionLoadingView`, and `AccountMenu` (error, long-text, loading, and keyboard cases).
