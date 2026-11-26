import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/network/content_disposition.dart';

void main() {
  group('ContentDisposition.fileName', () {
    test('reads the plain filename', () {
      expect(
        ContentDisposition.fileName('attachment; filename=Q-0042.pdf'),
        'Q-0042.pdf',
      );
    });

    test('unquotes a quoted filename', () {
      expect(
        ContentDisposition.fileName(
          'attachment; filename="Payroll week 3.pdf"',
        ),
        'Payroll week 3.pdf',
      );
    });

    test('prefers the RFC 5987 filename* that ASP.NET Core adds', () {
      expect(
        ContentDisposition.fileName(
          "attachment; filename=Settlement_P.pdf; filename*=UTF-8''Settlement%20%E2%80%93%20P.pdf",
        ),
        'Settlement – P.pdf',
      );
    });

    test('keeps a malformed filename* readable instead of throwing', () {
      expect(
        ContentDisposition.fileName("attachment; filename*=UTF-8''100%.pdf"),
        '100%.pdf',
      );
    });

    test('drops any directory from the name', () {
      expect(
        ContentDisposition.fileName('attachment; filename="../../etc/x.pdf"'),
        'x.pdf',
      );
    });

    test('returns null without a header or a name', () {
      expect(ContentDisposition.fileName(null), isNull);
      expect(ContentDisposition.fileName('inline'), isNull);
    });
  });
}
