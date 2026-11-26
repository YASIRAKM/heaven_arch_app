import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/quotations/domain/repositories/quotation_file_repository.dart';
import 'package:heavens_architecture/features/quotations/domain/usecases/download_quotation_pdf.dart';
import 'package:heavens_architecture/features/quotations/presentation/providers/quotation_pdf_download_controller.dart';
import 'package:heavens_architecture/features/quotations/presentation/providers/quotations_providers.dart';
import 'package:mocktail/mocktail.dart';

class _MockFiles extends Mock implements QuotationFileRepository {}

void main() {
  late _MockFiles files;
  late ProviderContainer c;
  const params = DownloadQuotationPdfParams(
    quotationId: 'q1',
    quotationNumber: 'QT-2043',
    version: 1,
  );
  final saved = Uri.parse('file:///downloads/QT-2043-v1.pdf');

  void stub(Either<Failure, Uri?> result) => when(
    () => files.saveQuotationPdf(
      any(),
      fallbackFileName: any(named: 'fallbackFileName'),
    ),
  ).thenAnswer((_) async => result);

  setUp(() {
    files = _MockFiles();
    c = ProviderContainer.test(
      overrides: [quotationFileRepositoryProvider.overrideWithValue(files)],
    )..listen(quotationPdfDownloadControllerProvider, (_, _) {});
  });

  test('goes loading then data with where the file was saved', () async {
    stub(Right(saved));
    final notifier = c.read(quotationPdfDownloadControllerProvider.notifier);

    final future = notifier.download(params);
    expect(c.read(quotationPdfDownloadControllerProvider).isLoading, isTrue);
    final result = await future;

    expect(result, Right<Failure, Uri?>(saved));
    expect(c.read(quotationPdfDownloadControllerProvider).value, saved);
  });

  test('goes loading then error with the failure', () async {
    stub(const Left(Failure.fileAccess(message: 'x')));
    final notifier = c.read(quotationPdfDownloadControllerProvider.notifier);

    final future = notifier.download(params);
    expect(c.read(quotationPdfDownloadControllerProvider).isLoading, isTrue);
    await future;

    expect(
      c.read(quotationPdfDownloadControllerProvider).error,
      isA<FileAccessFailure>(),
    );
  });

  test('ignores a second request while one is in flight', () async {
    stub(Right(saved));
    final notifier = c.read(quotationPdfDownloadControllerProvider.notifier);

    final results = await Future.wait([
      notifier.download(params),
      notifier.download(params),
    ]);

    expect(results.last, isNull);
    verify(
      () => files.saveQuotationPdf('q1', fallbackFileName: 'QT-2043-v1.pdf'),
    ).called(1);
  });
}
