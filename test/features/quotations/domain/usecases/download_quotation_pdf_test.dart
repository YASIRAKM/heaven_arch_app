import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/quotations/domain/repositories/quotation_file_repository.dart';
import 'package:heavens_architecture/features/quotations/domain/usecases/download_quotation_pdf.dart';
import 'package:mocktail/mocktail.dart';

class _MockFiles extends Mock implements QuotationFileRepository {}

void main() {
  late _MockFiles files;
  const params = DownloadQuotationPdfParams(
    quotationId: 'q1',
    quotationNumber: 'QT-2043',
    version: 2,
  );

  setUp(() => files = _MockFiles());

  test('names the fallback file like the server', () {
    expect(params.fallbackFileName, 'QT-2043-v2.pdf');
  });

  test('delegates to the repository and returns where it was saved', () async {
    final saved = Uri.parse('file:///downloads/QT-2043-v2.pdf');
    when(
      () => files.saveQuotationPdf('q1', fallbackFileName: 'QT-2043-v2.pdf'),
    ).thenAnswer((_) async => Right<Failure, Uri?>(saved));

    final result = await DownloadQuotationPdf(files).call(params);

    expect(result, Right<Failure, Uri?>(saved));
  });

  test('returns the failure unchanged', () async {
    when(
      () => files.saveQuotationPdf(
        any(),
        fallbackFileName: any(named: 'fallbackFileName'),
      ),
    ).thenAnswer(
      (_) async => const Left<Failure, Uri?>(Failure.notFound(message: 'x')),
    );

    final result = await DownloadQuotationPdf(files).call(params);

    expect(result, const Left<Failure, Uri?>(Failure.notFound(message: 'x')));
  });

  test('params with the same values are equal', () {
    expect(
      params,
      const DownloadQuotationPdfParams(
        quotationId: 'q1',
        quotationNumber: 'QT-2043',
        version: 2,
      ),
    );
  });
}
