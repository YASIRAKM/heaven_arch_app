import 'dart:js_interop';

import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/storage/key_value_storage.dart';

/// The browser's per-tab `sessionStorage`.
KeyValueStorage? createBrowserSessionStorage() => const BrowserSessionStorage();

@JS('sessionStorage')
external _WebStorage get _sessionStorage;

extension type _WebStorage._(JSObject _) implements JSObject {
  external String? getItem(String key);
  external void setItem(String key, String value);
  external void removeItem(String key);
  external void clear();
}

/// [KeyValueStorage] over `window.sessionStorage`. Values survive a reload
/// of the tab but not closing it, and other tabs never see them, so tabs
/// never share (and never trip reuse detection on) one refresh token.
final class BrowserSessionStorage implements KeyValueStorage {
  const BrowserSessionStorage();

  @override
  Future<String?> read(String key) async =>
      _wrap(() => _sessionStorage.getItem(key), 'read "$key"');

  @override
  Future<void> write(String key, String value) async =>
      _wrap(() => _sessionStorage.setItem(key, value), 'write "$key"');

  @override
  Future<void> delete(String key) async =>
      _wrap(() => _sessionStorage.removeItem(key), 'delete "$key"');

  @override
  Future<void> clear() async => _wrap(() => _sessionStorage.clear(), 'clear');

  // Storage can throw (quota, privacy mode); the contract allows only
  // CacheException.
  T _wrap<T>(T Function() action, String operation) {
    try {
      return action();
    } on Object catch (e) {
      throw CacheException('Session storage failed to $operation: $e');
    }
  }
}
