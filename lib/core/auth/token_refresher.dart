import 'package:heavens_architecture/core/auth/auth_tokens.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/api_envelope.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';

/// Exchanges a refresh token for a new pair (`POST auth/refresh`). The server
/// rotates the refresh token on every call and treats reuse of an old one as
/// theft (`AuthService.RefreshAsync`).
// A one-method seam on purpose: tests fake it, and a cookie flow could
// replace it.
// ignore: one_member_abstracts
abstract interface class TokenRefresher {
  /// Throws `ServerException` (401 when the token is rejected) or
  /// `NetworkException`.
  Future<AuthTokens> refresh(String refreshToken);
}

/// [TokenRefresher] over an [ApiClient] that must NOT carry the auth
/// interceptor, so a refresh can never recurse into itself.
final class ApiTokenRefresher implements TokenRefresher {
  const ApiTokenRefresher(this._api);

  final ApiClient _api;

  static const path = 'auth/refresh';

  @override
  Future<AuthTokens> refresh(String refreshToken) async {
    final body = await _api.post<Object?>(
      path,
      data: {'refreshToken': refreshToken},
    );
    return unwrapObject(body, parseAuthTokens);
  }
}

/// Reads the token fields of an `AuthResponse`. The auth feature reads the
/// same response from login, register and switch-business.
AuthTokens parseAuthTokens(Json json) {
  final access = json['accessToken'];
  final refresh = json['refreshToken'];
  if (access is! String || refresh is! String || refresh.isEmpty) {
    throw const ServerException('Unexpected response from the server.');
  }
  return AuthTokens(
    accessToken: access.isEmpty ? null : access,
    refreshToken: refresh,
    accessTokenExpiresAtUtc: _date(json['accessTokenExpiresAtUtc']),
    refreshTokenExpiresAtUtc: _date(json['refreshTokenExpiresAtUtc']),
  );
}

DateTime? _date(Object? value) =>
    value is String ? const UtcDateTimeConverter().fromJson(value) : null;
