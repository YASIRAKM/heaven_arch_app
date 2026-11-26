import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_enums.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_parties.dart';
import 'package:heavens_architecture/features/advances/domain/entities/client_advance.dart';
import 'package:heavens_architecture/features/advances/domain/entities/employee_advance.dart';
import 'package:heavens_architecture/features/advances/presentation/providers/advances_mutations.dart';
import 'package:heavens_architecture/features/advances/presentation/providers/advances_providers.dart';
import 'package:heavens_architecture/features/advances/presentation/providers/advances_queries.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/advances_fixtures.dart';
import '../../helpers/advances_mocks.dart';

void main() {
  late MockClientAdvancesRepository clients;
  late MockEmployeeAdvancesRepository employees;
  late MockCashAccountsRepository accounts;
  late ProviderContainer container;
  final key = IdempotencyKey('intent-1');

  setUpAll(() {
    registerFallbackValue(sampleReceiptDraft());
    registerFallbackValue(sampleAdvanceDraft());
    registerFallbackValue(key);
  });

  setUp(() {
    clients = MockClientAdvancesRepository();
    employees = MockEmployeeAdvancesRepository();
    accounts = MockCashAccountsRepository();
    container = ProviderContainer.test(
      overrides: [
        clientAdvancesRepositoryProvider.overrideWithValue(clients),
        employeeAdvancesRepositoryProvider.overrideWithValue(employees),
        cashAccountsRepositoryProvider.overrideWithValue(accounts),
      ],
    );
  });

  group('RecordClientAdvanceController', () {
    test(
      'goes loading then data and re-fetches receipts and balance',
      () async {
        var listCalls = 0;
        var summaryCalls = 0;
        when(() => clients.listClientAdvances(projectId)).thenAnswer((_) async {
          listCalls++;
          return Right<Failure, List<ClientAdvance>>([sampleReceipt()]);
        });
        when(() => clients.getProjectSummary(projectId)).thenAnswer((_) async {
          summaryCalls++;
          return Right<Failure, AdvanceProjectSummary>(sampleSummary());
        });
        container
          ..listen(clientAdvancesProvider(projectId), (_, _) {})
          ..listen(advanceProjectSummaryProvider(projectId), (_, _) {});
        await container.read(clientAdvancesProvider(projectId).future);
        await container.read(advanceProjectSummaryProvider(projectId).future);
        when(
          () => clients.recordClientAdvance(
            projectId: projectId,
            draft: any(named: 'draft'),
            key: key,
          ),
        ).thenAnswer((_) async => Right(sampleReceipt()));
        final states = <AsyncValue<ClientAdvance?>>[];
        container.listen(
          recordClientAdvanceControllerProvider,
          (_, next) => states.add(next),
        );

        await container
            .read(recordClientAdvanceControllerProvider.notifier)
            .record(
              projectId: projectId,
              draft: sampleReceiptDraft(),
              key: key,
            );
        await container.read(clientAdvancesProvider(projectId).future);
        await container.read(advanceProjectSummaryProvider(projectId).future);

        expect(states.first.isLoading, isTrue);
        expect(states.last.value, sampleReceipt());
        expect(listCalls, 2);
        expect(summaryCalls, 2);
      },
    );

    test('goes loading then error and changes no figure', () async {
      const failure = Failure.invalidState(
        message: 'Project is closed.',
        code: 'PROJECT_CLOSED',
      );
      when(
        () => clients.recordClientAdvance(
          projectId: projectId,
          draft: any(named: 'draft'),
          key: key,
        ),
      ).thenAnswer((_) async => const Left(failure));

      await container
          .read(recordClientAdvanceControllerProvider.notifier)
          .record(projectId: projectId, draft: sampleReceiptDraft(), key: key);

      expect(
        container.read(recordClientAdvanceControllerProvider).error,
        failure,
      );
      verifyNever(() => clients.listClientAdvances(any()));
    });

    test('a retry of the same submit reuses its key', () async {
      when(
        () => clients.recordClientAdvance(
          projectId: projectId,
          draft: any(named: 'draft'),
          key: any(named: 'key'),
        ),
      ).thenAnswer((_) async => const Left(Failure.network()));
      final notifier = container.read(
        recordClientAdvanceControllerProvider.notifier,
      );

      await notifier.record(
        projectId: projectId,
        draft: sampleReceiptDraft(),
        key: key,
      );
      await notifier.record(
        projectId: projectId,
        draft: sampleReceiptDraft(),
        key: key,
      );

      final keys = verify(
        () => clients.recordClientAdvance(
          projectId: projectId,
          draft: any(named: 'draft'),
          key: captureAny(named: 'key'),
        ),
      ).captured;
      expect(keys, [key, key]);
    });
  });

  group('PayEmployeeAdvanceController', () {
    test('reports the paid advance and re-fetches the balance', () async {
      var employeeCalls = 0;
      when(() => employees.getEmployee(employeeId)).thenAnswer((_) async {
        employeeCalls++;
        return Right<Failure, AdvanceEmployee>(sampleEmployee());
      });
      container.listen(advanceEmployeeProvider(employeeId), (_, _) {});
      await container.read(advanceEmployeeProvider(employeeId).future);
      when(
        () => employees.payEmployeeAdvance(
          employeeId: employeeId,
          draft: any(named: 'draft'),
          key: key,
        ),
      ).thenAnswer((_) async => Right(sampleAdvance()));

      await container
          .read(payEmployeeAdvanceControllerProvider.notifier)
          .pay(employeeId: employeeId, draft: sampleAdvanceDraft(), key: key);
      await container.read(advanceEmployeeProvider(employeeId).future);

      expect(
        container.read(payEmployeeAdvanceControllerProvider).value,
        sampleAdvance(),
      );
      expect(employeeCalls, 2);
    });

    test('reports an inactive employee as a failure', () async {
      const failure = Failure.invalidState(message: 'Inactive.');
      when(
        () => employees.payEmployeeAdvance(
          employeeId: employeeId,
          draft: any(named: 'draft'),
          key: key,
        ),
      ).thenAnswer((_) async => const Left(failure));

      await container
          .read(payEmployeeAdvanceControllerProvider.notifier)
          .pay(employeeId: employeeId, draft: sampleAdvanceDraft(), key: key);

      expect(
        container.read(payEmployeeAdvanceControllerProvider).error,
        failure,
      );
    });
  });

  group('CancelEmployeeAdvanceController', () {
    test('reports the cancelled advance', () async {
      when(
        () => employees.cancelEmployeeAdvance(
          employeeId: employeeId,
          advanceId: 'ea-1',
          reason: 'Duplicate',
        ),
      ).thenAnswer(
        (_) async => Right(sampleAdvance(status: AdvanceStatus.cancelled)),
      );

      await container
          .read(cancelEmployeeAdvanceControllerProvider.notifier)
          .cancel(
            employeeId: employeeId,
            advanceId: 'ea-1',
            reason: 'Duplicate',
          );

      expect(
        container.read(cancelEmployeeAdvanceControllerProvider).value?.status,
        AdvanceStatus.cancelled,
      );
    });

    test('reports a recovered advance as a failure', () async {
      const failure = Failure.invalidState(message: 'Recovered.');
      when(
        () => employees.cancelEmployeeAdvance(
          employeeId: employeeId,
          advanceId: 'ea-1',
          reason: 'x',
        ),
      ).thenAnswer((_) async => const Left(failure));

      await container
          .read(cancelEmployeeAdvanceControllerProvider.notifier)
          .cancel(employeeId: employeeId, advanceId: 'ea-1', reason: 'x');

      expect(
        container.read(cancelEmployeeAdvanceControllerProvider).error,
        failure,
      );
    });
  });

  group('cashAccounts', () {
    test('keeps active accounts only', () async {
      when(accounts.listCashAccounts).thenAnswer(
        (_) async => Right([
          sampleAccount,
          sampleAccount.copyWith(id: 'old', isActive: false),
        ]),
      );

      expect(await container.read(cashAccountsProvider.future), [
        sampleAccount,
      ]);
    });

    test('surfaces a forbidden failure', () async {
      when(accounts.listCashAccounts).thenAnswer(
        (_) async => const Left(Failure.forbidden(message: 'No.')),
      );

      await expectLater(
        container.read(cashAccountsProvider.future),
        throwsA(isA<ForbiddenFailure>()),
      );
    });
  });

  group('reads', () {
    test('employeeAdvances loads then errors on failure', () async {
      when(() => employees.listEmployeeAdvances(employeeId)).thenAnswer(
        (_) async => const Left(Failure.network()),
      );

      container.listen(employeeAdvancesProvider(employeeId), (_, _) {});

      expect(
        container.read(employeeAdvancesProvider(employeeId)),
        isA<AsyncLoading<List<EmployeeAdvance>>>(),
      );
      await expectLater(
        container.read(employeeAdvancesProvider(employeeId).future),
        throwsA(isA<NetworkFailure>()),
      );
    });
  });
  group('ledger revision', () {
    int revision() => container.read(ledgerRevisionProvider);

    test('a confirmed receipt bumps it once', () async {
      when(
        () => clients.recordClientAdvance(
          projectId: projectId,
          draft: any(named: 'draft'),
          key: key,
        ),
      ).thenAnswer((_) async => Right(sampleReceipt()));

      await container
          .read(recordClientAdvanceControllerProvider.notifier)
          .record(projectId: projectId, draft: sampleReceiptDraft(), key: key);

      expect(revision(), 1);
    });

    test('a confirmed advance payment bumps it once', () async {
      when(
        () => employees.payEmployeeAdvance(
          employeeId: employeeId,
          draft: any(named: 'draft'),
          key: key,
        ),
      ).thenAnswer((_) async => Right(sampleAdvance()));

      await container
          .read(payEmployeeAdvanceControllerProvider.notifier)
          .pay(employeeId: employeeId, draft: sampleAdvanceDraft(), key: key);

      expect(revision(), 1);
    });

    test('a confirmed cancel bumps it once', () async {
      when(
        () => employees.cancelEmployeeAdvance(
          employeeId: employeeId,
          advanceId: 'ea-1',
          reason: 'Duplicate',
        ),
      ).thenAnswer(
        (_) async => Right(sampleAdvance(status: AdvanceStatus.cancelled)),
      );

      await container
          .read(cancelEmployeeAdvanceControllerProvider.notifier)
          .cancel(
            employeeId: employeeId,
            advanceId: 'ea-1',
            reason: 'Duplicate',
          );

      expect(revision(), 1);
    });

    test('a failed money write leaves it unchanged', () async {
      when(
        () => clients.recordClientAdvance(
          projectId: projectId,
          draft: any(named: 'draft'),
          key: key,
        ),
      ).thenAnswer(
        (_) async => const Left(Failure.network()),
      );
      when(
        () => employees.payEmployeeAdvance(
          employeeId: employeeId,
          draft: any(named: 'draft'),
          key: key,
        ),
      ).thenAnswer(
        (_) async => const Left(Failure.invalidState(message: 'Inactive.')),
      );
      when(
        () => employees.cancelEmployeeAdvance(
          employeeId: employeeId,
          advanceId: 'ea-1',
          reason: 'x',
        ),
      ).thenAnswer(
        (_) async => const Left(Failure.invalidState(message: 'Linked.')),
      );

      await container
          .read(recordClientAdvanceControllerProvider.notifier)
          .record(projectId: projectId, draft: sampleReceiptDraft(), key: key);
      await container
          .read(payEmployeeAdvanceControllerProvider.notifier)
          .pay(employeeId: employeeId, draft: sampleAdvanceDraft(), key: key);
      await container
          .read(cancelEmployeeAdvanceControllerProvider.notifier)
          .cancel(employeeId: employeeId, advanceId: 'ea-1', reason: 'x');

      expect(revision(), 0);
    });
  });

  group('CancelEmployeeAdvanceController re-fetch', () {
    test('a confirmed cancel re-fetches the advances list', () async {
      var listCalls = 0;
      when(() => employees.listEmployeeAdvances(employeeId)).thenAnswer((
        _,
      ) async {
        listCalls++;
        return Right<Failure, List<EmployeeAdvance>>([sampleAdvance()]);
      });
      container.listen(employeeAdvancesProvider(employeeId), (_, _) {});
      await container.read(employeeAdvancesProvider(employeeId).future);
      when(
        () => employees.cancelEmployeeAdvance(
          employeeId: employeeId,
          advanceId: 'ea-1',
          reason: 'Duplicate',
        ),
      ).thenAnswer(
        (_) async => Right(sampleAdvance(status: AdvanceStatus.cancelled)),
      );

      await container
          .read(cancelEmployeeAdvanceControllerProvider.notifier)
          .cancel(
            employeeId: employeeId,
            advanceId: 'ea-1',
            reason: 'Duplicate',
          );
      await container.read(employeeAdvancesProvider(employeeId).future);

      expect(listCalls, 2);
    });
  });
}
