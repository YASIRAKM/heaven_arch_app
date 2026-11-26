import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/storage/browser_session_storage.dart';

void main() {
  test('off the web there is no browser session storage', () {
    // The VM test runner picks the stub; the web file is covered by
    // `flutter build web` compiling it, not by this test.
    expect(createBrowserSessionStorage(), isNull);
  });
}
