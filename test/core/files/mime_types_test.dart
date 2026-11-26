import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/files/mime_types.dart';

void main() {
  test('maps known extensions case-insensitively', () {
    expect(MimeTypes.fromFileName('Bill.PDF'), MimeTypes.pdf);
    expect(MimeTypes.fromFileName('site.jpeg'), 'image/jpeg');
    expect(MimeTypes.fromFileName('plan.png'), 'image/png');
  });

  test('returns null for unknown or missing extensions', () {
    expect(MimeTypes.fromFileName('notes.xyz'), isNull);
    expect(MimeTypes.fromFileName('README'), isNull);
    expect(MimeTypes.fromFileName('trailing.'), isNull);
  });
}
