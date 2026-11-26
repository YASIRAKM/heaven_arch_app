/// Minimal key/value persistence contract.
///
/// Implemented by `SharedPrefsStorage` (plain data) and `SecureStorage`
/// (tokens and secrets). Both are fully substitutable (Liskov).
/// Implementations throw `CacheException` on failure.
abstract interface class KeyValueStorage {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
  Future<void> delete(String key);
  Future<void> clear();
}
