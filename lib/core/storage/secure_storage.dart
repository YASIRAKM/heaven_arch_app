import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/storage/key_value_storage.dart';

/// Encrypted storage for tokens and secrets
/// (Keychain / Keystore / DPAPI / libsecret / WebCrypto).
final class SecureStorage implements KeyValueStorage {
  const SecureStorage(this._storage);

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read(String key) =>
      _wrap(() => _storage.read(key: key), 'read "$key"');

  @override
  Future<void> write(String key, String value) =>
      _wrap(() => _storage.write(key: key, value: value), 'write "$key"');

  @override
  Future<void> delete(String key) =>
      _wrap(() => _storage.delete(key: key), 'delete "$key"');

  @override
  Future<void> clear() => _wrap(_storage.deleteAll, 'clear');

  Future<T> _wrap<T>(Future<T> Function() action, String operation) async {
    try {
      return await action();
    } on Object catch (e) {
      throw CacheException('Secure storage failed to $operation: $e');
    }
  }
}
