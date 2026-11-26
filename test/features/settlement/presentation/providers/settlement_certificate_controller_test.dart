import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/settlement/presentation/providers/settlement_certificate_controller.dart';
import 'package:heavens_architecture/features/settlement/presentation/providers/settlement_providers.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/settlement_domain_fixtures.dart';
import '../../helpers/settlement_mocks.dart';

void main() {
  late MockSettlementCertificateRepository certificates;
  late ProviderContainer container;

  setUp(() {
    certificates = MockSettlementCertificateRepository();
    container = ProviderContainer.test(
      overrides: [
        settlementCertificateRepositoryProvider.overrideWithValue(
          certificates,
        ),
      ],
    );
  });

  void stub(Future<Either<Failure, Uri?>> Function() answer) => when(
    () => certificates.saveCertificate(
      settlementId: any(named: 'settlementId'),
      fallbackFileName: any(named: 'fallbackFileName'),
    ),
  ).thenAnswer((_) => answer());

  List<AsyncValue<Uri?>> listen() {
    final states = <AsyncValue<Uri?>>[];
    container.listen(
      settlementCertificateControllerProvider,
      (_, next) => states.add(next),
      fireImmediately: true,
    );
    return states;
  }

  test('starts idle', () {
    expect(
      container.read(settlementCertificateControllerProvider),
      const AsyncData<Uri?>(null),
    );
  });

  test('goes loading then data with the saved location', () async {
    final saved = Uri.parse('file:///ST-2026-0004.pdf');
    stub(() async => Right<Failure, Uri?>(saved));
    final states = listen();

    await container
        .read(settlementCertificateControllerProvider.notifier)
        .download(settlementId: settlementId, settlementNumber: 'ST-2026-0004');

    expect(states[1].isLoading, isTrue);
    expect(states.last, AsyncData<Uri?>(saved));
    verify(
      () => certificates.saveCertificate(
        settlementId: settlementId,
        fallbackFileName: 'ST-2026-0004.pdf',
      ),
    ).called(1);
  });

  test('goes loading then error with the failure', () async {
    const failure = Failure.invalidState(message: 'Not finalized');
    stub(() async => const Left<Failure, Uri?>(failure));
    final states = listen();

    await container
        .read(settlementCertificateControllerProvider.notifier)
        .download(settlementId: settlementId);

    expect(states[1].isLoading, isTrue);
    expect(states.last.error, failure);
  });

  test('ignores a second request while one is in flight', () async {
    final pending = Completer<Either<Failure, Uri?>>();
    stub(() => pending.future);
    listen();
    final notifier = container.read(
      settlementCertificateControllerProvider.notifier,
    );

    final first = notifier.download(settlementId: settlementId);
    await notifier.download(settlementId: settlementId);
    pending.complete(const Right<Failure, Uri?>(null));
    await first;

    verify(
      () => certificates.saveCertificate(
        settlementId: settlementId,
        fallbackFileName: any(named: 'fallbackFileName'),
      ),
    ).called(1);
    expect(
      container.read(settlementCertificateControllerProvider),
      const AsyncData<Uri?>(null),
    );
  });
}
