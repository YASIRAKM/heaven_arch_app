import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_run_file_repository.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/download_payroll_run_pdf.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_providers.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_run_pdf_download_controller.dart';
import 'package:mocktail/mocktail.dart';

class _MockFiles extends Mock implements PayrollRunFileRepository {}

void main() {
  late _MockFiles files;
  late ProviderContainer c;
  final params = DownloadPayrollRunPdfParams(
    runId: 'r1',
    weekStart: DateTime.utc(2023, 2, 6),
    weekEnd: DateTime.utc(2023, 2, 12),
  );
  final saved = Uri.parse('file:///downloads/payroll.pdf');

  void stub(Either<Failure, Uri?> result) => when(
    () => files.saveRunPdf(
      any(),
      fallbackFileName: any(named: 'fallbackFileName'),
    ),
  ).thenAnswer((_) async => result);

  setUp(() {
    files = _MockFiles();
    c = ProviderContainer.test(
      overrides: [payrollRunFileRepositoryProvider.overrideWithValue(files)],
    )..listen(payrollRunPdfDownloadControllerProvider, (_, _) {});
  });

  test('goes loading then data with where the file was saved', () async {
    stub(Right(saved));
    final notifier = c.read(payrollRunPdfDownloadControllerProvider.notifier);

    final future = notifier.download(params);
    expect(c.read(payrollRunPdfDownloadControllerProvider).isLoading, isTrue);
    final result = await future;

    expect(result, Right<Failure, Uri?>(saved));
    expect(c.read(payrollRunPdfDownloadControllerProvider).value, saved);
  });

  test('goes loading then error with the failure', () async {
    stub(const Left(Failure.fileAccess(message: 'x')));
    final notifier = c.read(payrollRunPdfDownloadControllerProvider.notifier);

    final future = notifier.download(params);
    expect(c.read(payrollRunPdfDownloadControllerProvider).isLoading, isTrue);
    await future;

    expect(
      c.read(payrollRunPdfDownloadControllerProvider).error,
      isA<FileAccessFailure>(),
    );
  });

  test('ignores a second request while one is in flight', () async {
    stub(Right(saved));
    final notifier = c.read(payrollRunPdfDownloadControllerProvider.notifier);

    final results = await Future.wait([
      notifier.download(params),
      notifier.download(params),
    ]);

    expect(results.last, isNull);
    verify(
      () => files.saveRunPdf(
        'r1',
        fallbackFileName: 'payroll_20230206_20230212.pdf',
      ),
    ).called(1);
  });
}
