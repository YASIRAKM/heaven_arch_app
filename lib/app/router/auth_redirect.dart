import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/features/auth/presentation/providers/session_state.dart';

/// Signed-out screens. An active session never stays on them.
const Set<String> authPublicPaths = {
  AppRoutes.signIn,
  AppRoutes.register,
  AppRoutes.forgotPassword,
  AppRoutes.resetPassword,
};

/// The router's session guard, applied before `shellRedirect`. Kept pure so
/// it can be tested without a widget tree. Returns `null` to stay.
///
/// * Restoring or restore failed: the session screen, remembering where the
///   person was going in `?from=`.
/// * Signed out on a protected path: sign-in, with `?from=`.
/// * Active on a signed-out or session screen: back to `from` when it is a
///   safe same-app path, otherwise home.
String? authRedirect(SessionState session, Uri location) {
  final path = location.path;
  final isPublic = authPublicPaths.contains(path);
  final isSession = path == AppRoutes.session;
  final from = isPublic || isSession
      ? safeReturnPath(location.queryParameters[RouteQuery.from])
      : safeReturnPath(location.toString());

  switch (session) {
    case SessionRestoring() || SessionRestoreFailed():
      return isSession ? null : _withFrom(AppRoutes.session, from);
    case SessionSignedOut():
      if (isPublic) return null;
      return _withFrom(AppRoutes.signIn, from);
    case SessionActive():
      if (!isPublic && !isSession) return null;
      return from ?? AppRoutes.home;
  }
}

/// [value] when it is a path inside this app worth returning to, else null.
/// Rejects other origins (`//host`, `https:`), backslash tricks, the auth
/// screens themselves and the switch business screen (after a switch the
/// person starts again from home).
String? safeReturnPath(String? value) {
  if (value == null || value.isEmpty) return null;
  if (!value.startsWith('/') || value.startsWith('//')) return null;
  if (value.contains(r'\')) return null;
  final uri = Uri.tryParse(value);
  if (uri == null || uri.hasScheme || uri.hasAuthority) return null;
  final path = uri.path;
  if (authPublicPaths.contains(path) ||
      path == AppRoutes.session ||
      path == AppRoutes.accountBusiness) {
    return null;
  }
  return value;
}

String _withFrom(String target, String? from) =>
    from == null || from == AppRoutes.home
    ? target
    : Uri(path: target, queryParameters: {RouteQuery.from: from}).toString();
