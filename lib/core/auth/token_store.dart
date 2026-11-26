import 'package:heavens_architecture/core/auth/auth_tokens.dart';

/// Holds the signed-in user's tokens. Implementations keep an in-memory copy
/// so requests never wait on Keychain or WebCrypto, and update that copy
/// before persisting, so a failed write can never leave the app using a
/// refresh token the server already rotated away.
///
/// Persistence failures throw `CacheException` after the in-memory copy is
/// updated.
abstract interface class TokenStore {
  /// The current tokens, loading the persisted ones on first use. `null` when
  /// signed out.
  Future<AuthTokens?> read();

  /// Replaces the stored pair (sign-in, register, business switch).
  Future<void> save(AuthTokens tokens);

  /// Saves [next] only if the stored refresh token is still
  /// [previousRefreshToken]. Returns `false` when the session changed while
  /// the refresh was in flight (sign-out, business switch), so a late
  /// refresh cannot bring a session back.
  Future<bool> rotate(String previousRefreshToken, AuthTokens next);

  /// Forgets both tokens.
  Future<void> clear();
}
