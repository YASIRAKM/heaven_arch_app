import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/auth/presentation/pages/change_password_page.dart';
import 'package:heavens_architecture/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:heavens_architecture/features/auth/presentation/pages/register_page.dart';
import 'package:heavens_architecture/features/auth/presentation/pages/reset_password_page.dart';
import 'package:heavens_architecture/features/auth/presentation/pages/session_page.dart';
import 'package:heavens_architecture/features/auth/presentation/pages/sign_in_page.dart';
import 'package:heavens_architecture/features/auth/presentation/pages/switch_business_page.dart';

/// Top-level auth and account routes, outside the shell.
List<RouteBase> authRoutes() => [
  GoRoute(
    path: AppRoutes.signIn,
    name: AppRoutes.signInName,
    builder: (_, _) => const SignInPage(),
  ),
  GoRoute(
    path: AppRoutes.register,
    name: AppRoutes.registerName,
    builder: (_, _) => const RegisterPage(),
  ),
  GoRoute(
    path: AppRoutes.forgotPassword,
    name: AppRoutes.forgotPasswordName,
    builder: (_, _) => const ForgotPasswordPage(),
  ),
  GoRoute(
    path: AppRoutes.resetPassword,
    name: AppRoutes.resetPasswordName,
    builder: (_, state) => ResetPasswordPage(
      initialEmail: state.extra is String ? state.extra! as String : null,
    ),
  ),
  GoRoute(
    path: AppRoutes.session,
    name: AppRoutes.sessionName,
    builder: (_, _) => const SessionPage(),
  ),
  GoRoute(
    path: AppRoutes.accountPassword,
    name: AppRoutes.accountPasswordName,
    builder: (_, _) => const ChangePasswordPage(),
  ),
  GoRoute(
    path: AppRoutes.accountBusiness,
    name: AppRoutes.accountBusinessName,
    builder: (_, _) => const SwitchBusinessPage(),
  ),
];
