/// The `/auth` endpoints that are `[AllowAnonymous]` in `AuthController`.
/// They never carry a bearer token, and a 401 from them (a wrong password, a
/// rejected refresh token) never triggers a refresh.
abstract final class AnonymousEndpoints {
  static const paths = <String>{
    'auth/login',
    'auth/register',
    'auth/refresh',
    'auth/forgot-password',
    'auth/reset-password',
    'auth/google/start',
    'auth/google/complete',
  };

  /// Whether [path] (relative like `auth/login`, or absolute with the
  /// `/api/v1/` prefix) is one of [paths].
  static bool matches(String path) {
    var normalized = Uri.tryParse(path)?.path ?? path;
    const prefix = '/api/v1/';
    final index = normalized.indexOf(prefix);
    if (index >= 0) normalized = normalized.substring(index + prefix.length);
    while (normalized.startsWith('/')) {
      normalized = normalized.substring(1);
    }
    while (normalized.endsWith('/')) {
      normalized = normalized.substring(0, normalized.length - 1);
    }
    return paths.contains(normalized.toLowerCase());
  }
}
