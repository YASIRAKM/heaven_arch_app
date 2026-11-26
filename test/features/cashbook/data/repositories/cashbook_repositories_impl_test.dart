import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/cashbook/data/models/cash_account_model.dart';
import 'package:heavens_architecture/features/cashbook/data/models/cashbook_model.dart';
import 'package:heavens_architecture/features/cashbook/data/models/cashbook_request_models.dart';
import 'package:heavens_architecture/features/cashbook/data/repositories/cashbook_repositories_impl.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_inputs.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/cashbook_domain_fixtures.dart';
import '../../helpers/cashbook_mocks.dart';

void main() {
  late MockCashbookRemoteDataSource remote;
  final key = IdempotencyKey('intent-1');

  setUpAll(() {
    registerFallbackValue(CashAccountRequestModel(sampleAccountDraft()));
    registerFallbackValue(ManualCashEntryRequestModel(sampleEntryDraft()));
    registerFallbackValue(CashTransferRequestModel(sampleTransferDraft()));
    registerFallbackValue(
      const ReconcileRequestModel(entryIds: [], reconciled: true),
    );
    registerFallbackValue(const CashbookPeriod());
    registerFallbackValue(key);
  });

  setUp(() => remote = MockCashbookRemoteDataSource());

  group('CashAccountsRepositoryImpl', () {
    test('listAccounts returns the entities', () async {
      when(
        remote.listAccounts,
      ).thenAnswer((_) async => [CashAccountModel(sampleCashAccount())]);

      final result = await CashAccountsRepositoryImpl(remote).listAccounts();

      expect(result.getRight().toNullable(), [sampleCashAccount()]);
    });

    test('createAccount maps DUPLICATE_RECORD to ConflictFailure', () async {
      when(() => remote.createAccount(any())).thenThrow(
        const ServerException(
          'An account named Bank already exists.',
          statusCode: 409,
          code: 'DUPLICATE_RECORD',
        ),
      );

      final result = await CashAccountsRepositoryImpl(
        remote,
      ).createAccount(sampleAccountDraft());

      expect(result.getLeft().toNullable(), isA<ConflictFailure>());
    });

    test('updateAccount maps NOT_FOUND to NotFoundFailure', () async {
      when(() => remote.updateAccount(any(), any())).thenThrow(
        const ServerException('Missing', statusCode: 404, code: 'NOT_FOUND'),
      );

      final result = await CashAccountsRepositoryImpl(
        remote,
      ).updateAccount(accountId: 'x', draft: sampleAccountDraft());

      expect(result.getLeft().toNullable(), isA<NotFoundFailure>());
    });
  });

  group('CashbookRepositoryImpl', () {
    test('getCashbook returns the entity', () async {
      when(
        () => remote.getCashbook(any()),
      ).thenAnswer((_) async => CashbookModel(sampleCashbook()));

      final result = await CashbookRepositoryImpl(
        remote,
      ).getCashbook(const CashbookPeriod());

      expect(result, Right<Failure, dynamic>(sampleCashbook()));
    });

    test('getCashbook maps VALIDATION_ERROR with fields', () async {
      when(() => remote.getCashbook(any())).thenThrow(
        const ServerException(
          "'from' must be on or before 'to'.",
          statusCode: 400,
          code: 'VALIDATION_ERROR',
          fields: {
            'from': ["'from' must be on or before 'to'."],
          },
        ),
      );

      final result = await CashbookRepositoryImpl(
        remote,
      ).getCashbook(const CashbookPeriod());

      final failure = result.getLeft().toNullable()! as ValidationFailure;
      expect(failure.fields.keys, ['from']);
    });

    test('addManualEntry passes the key and maps PROJECT_CLOSED', () async {
      when(() => remote.addManualEntry(any(), key)).thenThrow(
        const ServerException(
          'Project is closed.',
          statusCode: 409,
          code: 'PROJECT_CLOSED',
        ),
      );

      final result = await CashbookRepositoryImpl(
        remote,
      ).addManualEntry(draft: sampleEntryDraft(), key: key);

      expect(result.getLeft().toNullable(), isA<InvalidStateFailure>());
    });

    test('transfer returns both entries', () async {
      when(() => remote.transfer(any(), key)).thenAnswer(
        (_) async => [
          CashbookEntryModel(sampleEntry()),
          CashbookEntryModel(sampleEntry(id: 'in')),
        ],
      );

      final result = await CashbookRepositoryImpl(
        remote,
      ).transfer(draft: sampleTransferDraft(), key: key);

      expect(result.getRight().toNullable(), hasLength(2));
    });

    test('transfer maps IDEMPOTENCY_CONFLICT to ConflictFailure', () async {
      when(() => remote.transfer(any(), key)).thenThrow(
        const ServerException(
          'Key reused',
          statusCode: 409,
          code: 'IDEMPOTENCY_CONFLICT',
        ),
      );

      final result = await CashbookRepositoryImpl(
        remote,
      ).transfer(draft: sampleTransferDraft(), key: key);

      final failure = result.getLeft().toNullable()! as ConflictFailure;
      expect(failure.code, 'IDEMPOTENCY_CONFLICT');
    });

    test('reconcile maps a network error to NetworkFailure', () async {
      when(() => remote.reconcile(any())).thenThrow(
        const NetworkException('Offline'),
      );

      final result = await CashbookRepositoryImpl(
        remote,
      ).reconcile(entryIds: [transferEntryId], reconciled: true);

      expect(result.getLeft().toNullable(), isA<NetworkFailure>());
    });

    test('reconcile maps FORBIDDEN to ForbiddenFailure', () async {
      when(() => remote.reconcile(any())).thenThrow(
        const ServerException('No', statusCode: 403, code: 'FORBIDDEN'),
      );

      final result = await CashbookRepositoryImpl(
        remote,
      ).reconcile(entryIds: [transferEntryId], reconciled: true);

      expect(result.getLeft().toNullable(), isA<ForbiddenFailure>());
    });
  });
}
