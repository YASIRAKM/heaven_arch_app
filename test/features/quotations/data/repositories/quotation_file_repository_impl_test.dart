import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/files/file_downloader.dart';
import 'package:heavens_architecture/features/quotations/data/repositories/quotation_file_repository_impl.dart';
import 'package:mocktail/mocktail.dart';

class _MockDownloader extends Mock implements FileDownloader {}

void main() {
  late _MockDownloader downloader;
  late QuotationFileRepositoryImpl repository;

  void stubAny(Either<Failure, Uri?> result) => when(
    () => downloader.downloadAndSave(
      any(),
      fallbackFileName: any(named: 'fallbackFileName'),
    ),
  ).thenAnswer((_) async => result);

  setUp(() {
    downloader = _MockDownloader();
    repository = QuotationFileRepositoryImpl(downloader);
  });

  test('downloads quotations/{id}/pdf with the fallback name', () async {
    final saved = Uri.parse('file:///downloads/QT-2043-v1.pdf');
    when(
      () => downloader.downloadAndSave(
        'quotations/q%2F1/pdf',
        fallbackFileName: 'QT-2043-v1.pdf',
      ),
    ).thenAnswer((_) async => Right<Failure, Uri?>(saved));

    final result = await repository.saveQuotationPdf(
      'q/1',
      fallbackFileName: 'QT-2043-v1.pdf',
    );

    expect(result, Right<Failure, Uri?>(saved));
  });

  test('passes a cancelled save through as Right(null)', () async {
    stubAny(const Right(null));

    final result = await repository.saveQuotationPdf(
      'q1',
      fallbackFileName: 'x.pdf',
    );

    expect(result, const Right<Failure, Uri?>(null));
  });

  test('passes failures through unchanged', () async {
    stubAny(const Left(Failure.notFound(message: 'Quotation not found')));

    final result = await repository.saveQuotationPdf(
      'q1',
      fallbackFileName: 'x.pdf',
    );

    expect(
      result,
      const Left<Failure, Uri?>(
        Failure.notFound(message: 'Quotation not found'),
      ),
    );
  });
}
