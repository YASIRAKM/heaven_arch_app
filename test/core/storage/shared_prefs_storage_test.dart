import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/storage/key_value_storage.dart';
import 'package:heavens_architecture/core/storage/shared_prefs_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late KeyValueStorage storage;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    storage = SharedPrefsStorage(await SharedPreferences.getInstance());
  });

  test('write then read returns the value', () async {
    await storage.write('k', 'v');
    expect(await storage.read('k'), 'v');
  });

  test('delete removes the value', () async {
    await storage.write('k', 'v');
    await storage.delete('k');
    expect(await storage.read('k'), isNull);
  });
}
