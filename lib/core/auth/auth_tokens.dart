/// The token pair the API issues on sign-in, register, refresh and business
/// switch (`AuthResponse`). [toString] never prints a token, so a pair that
/// reaches a log by accident leaks nothing.
final class AuthTokens {
  const AuthTokens({
    required this.accessToken,
    required this.refreshToken,
    this.accessTokenExpiresAtUtc,
    this.refreshTokenExpiresAtUtc,
  });

  /// `null` when only the refresh token survived a restart (web keeps the
  /// access token in memory only).
  final String? accessToken;
  final String refreshToken;
  final DateTime? accessTokenExpiresAtUtc;
  final DateTime? refreshTokenExpiresAtUtc;

  @override
  String toString() =>
      'AuthTokens(accessToken: ${accessToken == null ? 'none' : 'redacted'}, '
      'refreshToken: redacted)';
}
