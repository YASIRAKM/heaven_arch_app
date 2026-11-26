import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/vendors/data/datasources/vendor_cash_accounts_remote_data_source.dart';
import 'package:heavens_architecture/features/vendors/data/datasources/vendors_remote_data_source.dart';
import 'package:heavens_architecture/features/vendors/data/models/vendor_cash_account_model.dart';
import 'package:heavens_architecture/features/vendors/data/models/vendor_payment_model.dart';
import 'package:heavens_architecture/features/vendors/data/models/vendor_payment_request_model.dart';
import 'package:heavens_architecture/features/vendors/data/repositories/vendor_cash_accounts_repository_impl.dart';
import 'package:heavens_architecture/features/vendors/data/repositories/vendors_repository_impl.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_enums.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/vendor_fixtures.dart';

class _MockRemote extends Mock implements VendorsRemoteDataSource {}

class _MockAccountsRemote extends Mock
    implements VendorCashAccountsRemoteDataSource {}

void main() {
  final key = IdempotencyKey('key-1');

  setUpAll(() {
    registerFallbackValue(
      VendorPaymentRequestModel.fromDraft(samplePaymentDraft()),
    );
    registerFallbackValue(IdempotencyKey('fallback'));
  });

  group('VendorsRepositoryImpl.recordVendorPayment', () {
    late _MockRemote remote;
    late VendorsRepositoryImpl repository;

    setUp(() {
      remote = _MockRemote();
      repository = VendorsRepositoryImpl(remote: remote);
    });

    void stubThrow(Object error) => when(
      () => remote.recordVendorPayment(any(), any(), any()),
    ).thenThrow(error);

    Future<Failure?> failureFor(Object error) async {
      stubThrow(error);
      final result = await repository.recordVendorPayment(
        vendorId,
        samplePaymentDraft(),
        key,
      );
      return result.getLeft().toNullable();
    }

    test('sends the draft as a request with the key', () async {
      when(
        () => remote.recordVendorPayment(any(), any(), any()),
      ).thenAnswer((_) async => VendorPaymentModel.fromJson(paymentJson()));
      final draft = samplePaymentDraft();

      final result = await repository.recordVendorPayment(
        vendorId,
        draft,
        key,
      );

      final payment = result.getRight().toNullable()!;
      expect(payment.mode, PaymentMode.upi);
      verify(
        () => remote.recordVendorPayment(
          vendorId,
          VendorPaymentRequestModel.fromDraft(draft),
          key,
        ),
      ).called(1);
    });

    test('maps PROJECT_CLOSED to InvalidStateFailure', () async {
      final failure = await failureFor(
        const ServerException(
          'Project is closed.',
          code: 'PROJECT_CLOSED',
          statusCode: 409,
        ),
      );

      expect(failure, isA<InvalidStateFailure>());
    });

    test(
      'maps BUSINESS_RULE_VIOLATION (no cash account) to BusinessRuleFailure',
      () async {
        final failure = await failureFor(
          const ServerException(
            'No cash or bank account exists.',
            code: 'BUSINESS_RULE_VIOLATION',
            statusCode: 422,
          ),
        );

        expect(failure, isA<BusinessRuleFailure>());
      },
    );

    test(
      'maps IDEMPOTENCY_CONFLICT to ConflictFailure with the code',
      () async {
        final failure = await failureFor(
          const ServerException(
            'Key reused with a different body.',
            code: 'IDEMPOTENCY_CONFLICT',
            statusCode: 409,
          ),
        );

        expect(failure, isA<ConflictFailure>());
        expect((failure! as ConflictFailure).code, 'IDEMPOTENCY_CONFLICT');
      },
    );

    test(
      'maps NOT_FOUND (unknown account or vendor) to NotFoundFailure',
      () async {
        final failure = await failureFor(
          const ServerException(
            'Cash account not found.',
            code: 'NOT_FOUND',
            statusCode: 404,
          ),
        );

        expect(failure, isA<NotFoundFailure>());
      },
    );

    test('maps VALIDATION_ERROR with the field errors', () async {
      final failure = await failureFor(
        const ServerException(
          'One or more validation errors occurred.',
          code: 'VALIDATION_ERROR',
          statusCode: 400,
          fields: {
            'amount': ["'Amount' must be greater than '0'."],
          },
        ),
      );

      expect((failure! as ValidationFailure).fields.keys, ['amount']);
    });

    test('maps a network error to NetworkFailure', () async {
      final failure = await failureFor(
        const NetworkException('Offline'),
      );

      expect(failure, isA<NetworkFailure>());
    });
  });

  group('VendorCashAccountsRepositoryImpl', () {
    late _MockAccountsRemote remote;
    late VendorCashAccountsRepositoryImpl repository;

    setUp(() {
      remote = _MockAccountsRemote();
      repository = VendorCashAccountsRepositoryImpl(remote: remote);
    });

    test('returns the accounts as entities', () async {
      when(() => remote.getCashAccounts()).thenAnswer(
        (_) async => [VendorCashAccountModel.fromJson(cashAccountJson())],
      );

      final result = await repository.getCashAccounts();

      expect(result.getRight().toNullable()!.single.name, 'Bank');
    });

    test('maps FORBIDDEN to ForbiddenFailure', () async {
      when(() => remote.getCashAccounts()).thenThrow(
        const ServerException('Forbidden', code: 'FORBIDDEN', statusCode: 403),
      );

      final result = await repository.getCashAccounts();

      expect(result.getLeft().toNullable(), isA<ForbiddenFailure>());
    });
  });
}
