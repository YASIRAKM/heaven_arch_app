abstract final class AppConstants {
  static const appName = 'Heavens Architecture';
}

/// Keys used with `KeyValueStorage`. Keep every key here to avoid collisions.
abstract final class StorageKeys {
  static const accessToken = 'access_token';
  static const accessTokenExpiresAt = 'access_token_expires_at';
  static const refreshToken = 'refresh_token';
  static const refreshTokenExpiresAt = 'refresh_token_expires_at';
  static const themeMode = 'theme_mode';
}
