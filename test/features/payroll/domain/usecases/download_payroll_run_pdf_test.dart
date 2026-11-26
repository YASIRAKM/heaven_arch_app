import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_run_file_repository.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/download_payroll_run_pdf.dart';
import 'package:mocktail/mocktail.dart';

class _MockFiles extends Mock implements PayrollRunFileRepository {}

void main() {
  late _MockFiles files;
  final params = DownloadPayrollRunPdfParams(
    runId: 'r1',
    weekStart: DateTime.utc(2023, 2, 6),
    weekEnd: DateTime.utc(2023, 2, 12),
  );

  setUp(() => files = _MockFiles());

  test('names the fallback file like the server', () {
    expect(params.fallbackFileName, 'payroll_20230206_20230212.pdf');
  });

  test('delegates to the repository and returns where it was saved', () async {
    final saved = Uri.parse('file:///downloads/payroll.pdf');
    when(
      () => files.saveRunPdf(
        'r1',
        fallbackFileName: 'payroll_20230206_20230212.pdf',
      ),
    ).thenAnswer((_) async => Right<Failure, Uri?>(saved));

    final result = await DownloadPayrollRunPdf(files).call(params);

    expect(result, Right<Failure, Uri?>(saved));
  });

  test('returns the failure unchanged', () async {
    when(
      () => files.saveRunPdf(
        any(),
        fallbackFileName: any(named: 'fallbackFileName'),
      ),
    ).thenAnswer(
      (_) async => const Left<Failure, Uri?>(Failure.forbidden(message: 'no')),
    );

    final result = await DownloadPayrollRunPdf(files).call(params);

    expect(
      result,
      const Left<Failure, Uri?>(Failure.forbidden(message: 'no')),
    );
  });

  test('params with the same values are equal', () {
    expect(
      params,
      DownloadPayrollRunPdfParams(
        runId: 'r1',
        weekStart: DateTime.utc(2023, 2, 6),
        weekEnd: DateTime.utc(2023, 2, 12),
      ),
    );
  });
}
