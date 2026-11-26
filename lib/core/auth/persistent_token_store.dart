import 'package:heavens_architecture/core/auth/auth_tokens.dart';
import 'package:heavens_architecture/core/auth/token_store.dart';
import 'package:heavens_architecture/core/constants/app_constants.dart';
import 'package:heavens_architecture/core/storage/key_value_storage.dart';

/// [TokenStore] over a [KeyValueStorage].
///
/// Native platforms pass secure storage with [persistAccessToken] `true`.
/// Web passes per-tab `sessionStorage` with [persistAccessToken] `false`, so
/// the access token lives in memory only (user decision, 2026-11-19).
final class PersistentTokenStore implements TokenStore {
  PersistentTokenStore(this._storage, {required this.persistAccessToken});

  final KeyValueStorage _storage;

  /// Whether the access token is written to [_storage] as well.
  final bool persistAccessToken;

  AuthTokens? _current;
  Future<AuthTokens?>? _loading;
  bool _loaded = false;

  @override
  Future<AuthTokens?> read() async {
    if (_loaded) return _current;
    return _loading ??= _load();
  }

  Future<AuthTokens?> _load() async {
    try {
      final stored = await _readStored();
      // A save or clear that happened while loading wins over disk.
      if (!_loaded) {
        _current = stored;
        _loaded = true;
      }
      return _current;
    } finally {
      _loading = null;
    }
  }

  Future<AuthTokens?> _readStored() async {
    final refresh = await _storage.read(StorageKeys.refreshToken);
    if (refresh == null || refresh.isEmpty) return null;
    final access = persistAccessToken
        ? await _storage.read(StorageKeys.accessToken)
        : null;
    final accessExpiry = persistAccessToken
        ? await _storage.read(StorageKeys.accessTokenExpiresAt)
        : null;
    final refreshExpiry = await _storage.read(
      StorageKeys.refreshTokenExpiresAt,
    );
    return AuthTokens(
      accessToken: (access == null || access.isEmpty) ? null : access,
      refreshToken: refresh,
      accessTokenExpiresAtUtc: _date(accessExpiry),
      refreshTokenExpiresAtUtc: _date(refreshExpiry),
    );
  }

  @override
  Future<void> save(AuthTokens tokens) async {
    _current = tokens;
    _loaded = true;
    await _persist(tokens);
  }

  @override
  Future<bool> rotate(String previousRefreshToken, AuthTokens next) async {
    final current = await read();
    if (current == null || current.refreshToken != previousRefreshToken) {
      return false;
    }
    await save(next);
    return true;
  }

  @override
  Future<void> clear() async {
    _current = null;
    _loaded = true;
    // Only the token keys: other data in the same storage is not ours.
    await _storage.delete(StorageKeys.refreshToken);
    await _storage.delete(StorageKeys.refreshTokenExpiresAt);
    await _storage.delete(StorageKeys.accessToken);
    await _storage.delete(StorageKeys.accessTokenExpiresAt);
  }

  Future<void> _persist(AuthTokens tokens) async {
    await _storage.write(StorageKeys.refreshToken, tokens.refreshToken);
    await _writeOrDelete(
      StorageKeys.refreshTokenExpiresAt,
      tokens.refreshTokenExpiresAtUtc?.toUtc().toIso8601String(),
    );
    if (persistAccessToken) {
      await _writeOrDelete(StorageKeys.accessToken, tokens.accessToken);
      await _writeOrDelete(
        StorageKeys.accessTokenExpiresAt,
        tokens.accessTokenExpiresAtUtc?.toUtc().toIso8601String(),
      );
    }
  }

  Future<void> _writeOrDelete(String key, String? value) =>
      value == null ? _storage.delete(key) : _storage.write(key, value);

  static DateTime? _date(String? value) =>
      value == null ? null : DateTime.tryParse(value)?.toUtc();
}
