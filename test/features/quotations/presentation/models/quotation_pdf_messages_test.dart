import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/quotations/presentation/models/quotation_pdf_messages.dart';

void main() {
  const name = 'QT-2043-v1.pdf';

  test('a saved file is reported as saved on any platform', () {
    final uri = Uri.parse('file:///x.pdf');
    expect(
      quotationPdfSavedMessage(uri, fileName: name, isWeb: false),
      'QT-2043-v1.pdf saved.',
    );
    expect(
      quotationPdfSavedMessage(uri, fileName: name, isWeb: true),
      'QT-2043-v1.pdf saved.',
    );
  });

  test('no path on web means the browser took the download', () {
    expect(
      quotationPdfSavedMessage(null, fileName: name, isWeb: true),
      'QT-2043-v1.pdf download started in your browser.',
    );
  });

  test('no path on a device means the save was cancelled', () {
    expect(
      quotationPdfSavedMessage(null, fileName: name, isWeb: false),
      'Save cancelled. QT-2043-v1.pdf was not saved.',
    );
  });
}
