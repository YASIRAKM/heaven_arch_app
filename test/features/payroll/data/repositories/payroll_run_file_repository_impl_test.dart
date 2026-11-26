import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/files/file_downloader.dart';
import 'package:heavens_architecture/features/payroll/data/repositories/payroll_run_file_repository_impl.dart';
import 'package:mocktail/mocktail.dart';

class _MockDownloader extends Mock implements FileDownloader {}

void main() {
  late _MockDownloader downloader;
  late PayrollRunFileRepositoryImpl repository;

  void stubAny(Either<Failure, Uri?> result) => when(
    () => downloader.downloadAndSave(
      any(),
      fallbackFileName: any(named: 'fallbackFileName'),
    ),
  ).thenAnswer((_) async => result);

  setUp(() {
    downloader = _MockDownloader();
    repository = PayrollRunFileRepositoryImpl(downloader);
  });

  test('downloads payroll/runs/{runId}/pdf with the fallback name', () async {
    final saved = Uri.parse('file:///downloads/payroll.pdf');
    when(
      () => downloader.downloadAndSave(
        'payroll/runs/r%2F1/pdf',
        fallbackFileName: 'payroll_20230206_20230212.pdf',
      ),
    ).thenAnswer((_) async => Right<Failure, Uri?>(saved));

    final result = await repository.saveRunPdf(
      'r/1',
      fallbackFileName: 'payroll_20230206_20230212.pdf',
    );

    expect(result, Right<Failure, Uri?>(saved));
  });

  test('passes a cancelled save through as Right(null)', () async {
    stubAny(const Right(null));

    final result = await repository.saveRunPdf(
      'r1',
      fallbackFileName: 'x.pdf',
    );

    expect(result, const Right<Failure, Uri?>(null));
  });

  test('passes failures through unchanged', () async {
    stubAny(const Left(Failure.fileAccess(message: 'disk full')));

    final result = await repository.saveRunPdf(
      'r1',
      fallbackFileName: 'x.pdf',
    );

    expect(
      result,
      const Left<Failure, Uri?>(Failure.fileAccess(message: 'disk full')),
    );
  });
}
