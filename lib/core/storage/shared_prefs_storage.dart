import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/storage/key_value_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Non-sensitive storage backed by [SharedPreferences]
/// (localStorage on web, platform preferences elsewhere).
final class SharedPrefsStorage implements KeyValueStorage {
  const SharedPrefsStorage(this._prefs);

  final SharedPreferences _prefs;

  @override
  Future<String?> read(String key) async => _prefs.getString(key);

  @override
  Future<void> write(String key, String value) async {
    if (!await _prefs.setString(key, value)) {
      throw CacheException('Failed to write "$key"');
    }
  }

  @override
  Future<void> delete(String key) async {
    await _prefs.remove(key);
  }

  @override
  Future<void> clear() async {
    await _prefs.clear();
  }
}
