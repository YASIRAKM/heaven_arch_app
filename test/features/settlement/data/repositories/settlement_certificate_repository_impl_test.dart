import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/settlement/data/repositories/settlement_certificate_repository_impl.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/settlement_domain_fixtures.dart';
import '../../helpers/settlement_mocks.dart';

void main() {
  late MockFileDownloader downloader;
  late SettlementCertificateRepositoryImpl repository;

  setUp(() {
    downloader = MockFileDownloader();
    repository = SettlementCertificateRepositoryImpl(downloader);
  });

  test('downloads GET settlements/{id}/pdf with the fallback name', () async {
    final saved = Uri.parse('file:///ST-2026-0004.pdf');
    when(
      () => downloader.downloadAndSave(
        any(),
        fallbackFileName: any(named: 'fallbackFileName'),
      ),
    ).thenAnswer((_) async => Right<Failure, Uri?>(saved));

    final result = await repository.saveCertificate(
      settlementId: settlementId,
      fallbackFileName: 'ST-2026-0004.pdf',
    );

    expect(result, Right<Failure, Uri?>(saved));
    verify(
      () => downloader.downloadAndSave(
        'settlements/$settlementId/pdf',
        fallbackFileName: 'ST-2026-0004.pdf',
      ),
    ).called(1);
  });

  test('encodes the settlement id in the path', () {
    expect(
      SettlementCertificateRepositoryImpl.certificatePath('a/b'),
      'settlements/a%2Fb/pdf',
    );
  });

  test('returns a cancelled save as Right(null)', () async {
    when(
      () => downloader.downloadAndSave(
        any(),
        fallbackFileName: any(named: 'fallbackFileName'),
      ),
    ).thenAnswer((_) async => const Right<Failure, Uri?>(null));

    final result = await repository.saveCertificate(
      settlementId: settlementId,
      fallbackFileName: 'x.pdf',
    );

    expect(result, const Right<Failure, Uri?>(null));
  });

  for (final failure in const <Failure>[
    Failure.invalidState(message: 'Not finalized', code: 'INVALID_STATE'),
    Failure.forbidden(message: 'Owner or Administrator only'),
    Failure.notFound(message: 'Settlement not found'),
    Failure.network(),
    Failure.fileAccess(message: 'Could not save'),
  ]) {
    test('returns ${failure.runtimeType} unchanged', () async {
      when(
        () => downloader.downloadAndSave(
          any(),
          fallbackFileName: any(named: 'fallbackFileName'),
        ),
      ).thenAnswer((_) async => Left<Failure, Uri?>(failure));

      final result = await repository.saveCertificate(
        settlementId: settlementId,
        fallbackFileName: 'x.pdf',
      );

      expect(result, Left<Failure, Uri?>(failure));
    });
  }
}
