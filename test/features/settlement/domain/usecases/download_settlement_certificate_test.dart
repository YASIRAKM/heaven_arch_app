import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/settlement/domain/usecases/download_settlement_certificate.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/settlement_domain_fixtures.dart';
import '../../helpers/settlement_mocks.dart';

void main() {
  late MockSettlementCertificateRepository repository;
  late DownloadSettlementCertificate useCase;

  setUp(() {
    repository = MockSettlementCertificateRepository();
    useCase = DownloadSettlementCertificate(repository);
  });

  test('saves with the settlement number as the fallback file name', () async {
    final expected = Right<Failure, Uri?>(
      Uri.parse('file:///ST-2026-0004.pdf'),
    );
    when(
      () => repository.saveCertificate(
        settlementId: settlementId,
        fallbackFileName: 'ST-2026-0004.pdf',
      ),
    ).thenAnswer((_) async => expected);

    final result = await useCase(
      const DownloadSettlementCertificateParams(
        settlementId: settlementId,
        settlementNumber: 'ST-2026-0004',
      ),
    );

    expect(result, expected);
  });

  test('returns INVALID_STATE unchanged', () async {
    const expected = Left<Failure, Uri?>(
      Failure.invalidState(
        message:
            'The certificate is generated when the settlement is '
            'finalized.',
      ),
    );
    when(
      () => repository.saveCertificate(
        settlementId: settlementId,
        fallbackFileName: any(named: 'fallbackFileName'),
      ),
    ).thenAnswer((_) async => expected);

    final result = await useCase(
      const DownloadSettlementCertificateParams(settlementId: settlementId),
    );

    expect(result, expected);
  });

  test('falls back to a generic name without a settlement number', () {
    expect(
      DownloadSettlementCertificate.fallbackFileName(null),
      'settlement-certificate.pdf',
    );
    expect(
      DownloadSettlementCertificate.fallbackFileName('  '),
      'settlement-certificate.pdf',
    );
  });
}
