import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/payroll/presentation/models/payroll_pdf_messages.dart';

void main() {
  test('a saved file is reported as saved on any platform', () {
    final uri = Uri.parse('file:///x.pdf');
    expect(payrollPdfSavedMessage(uri, isWeb: false), 'Payroll PDF saved.');
    expect(payrollPdfSavedMessage(uri, isWeb: true), 'Payroll PDF saved.');
  });

  test('no path on web means the browser took the download', () {
    expect(
      payrollPdfSavedMessage(null, isWeb: true),
      'Payroll PDF download started in your browser.',
    );
  });

  test('no path on a device means the save was cancelled', () {
    expect(
      payrollPdfSavedMessage(null, isWeb: false),
      'Save cancelled. The payroll PDF was not saved.',
    );
  });
}
