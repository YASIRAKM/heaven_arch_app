import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/vendors/data/datasources/vendors_remote_data_source.dart';
import 'package:heavens_architecture/features/vendors/data/models/vendor_ledger_model.dart';
import 'package:heavens_architecture/features/vendors/data/models/vendor_model.dart';
import 'package:heavens_architecture/features/vendors/data/models/vendor_payment_model.dart';
import 'package:heavens_architecture/features/vendors/data/models/vendor_request_model.dart';
import 'package:heavens_architecture/features/vendors/data/repositories/vendors_repository_impl.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_draft.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_ledger_period.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_list_query.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/vendor_fixtures.dart';

class _MockRemote extends Mock implements VendorsRemoteDataSource {}

void main() {
  late _MockRemote remote;
  late VendorsRepositoryImpl repository;
  final draft = VendorDraft(name: 'Bright', openingBalance: Decimal.zero);

  setUpAll(() {
    registerFallbackValue(const VendorListQuery());
    registerFallbackValue(const VendorLedgerPeriod());
    registerFallbackValue(VendorRequestModel.fromDraft(draft));
  });

  setUp(() {
    remote = _MockRemote();
    repository = VendorsRepositoryImpl(remote: remote);
  });

  ServerException serverError(String code, int status) =>
      ServerException('Server says no', code: code, statusCode: status);

  test('getVendors returns entities with paging kept', () async {
    when(() => remote.getVendors(any())).thenAnswer(
      (_) async => Paged(
        items: [VendorModel.fromJson(vendorJson())],
        page: 1,
        pageSize: 25,
        totalCount: 1,
        totalPages: 1,
      ),
    );

    final result = await repository.getVendors(const VendorListQuery());

    expect(result.getRight().toNullable()!.items.single.id, vendorId);
  });

  test('getVendor maps NOT_FOUND to NotFoundFailure', () async {
    when(
      () => remote.getVendor(any()),
    ).thenThrow(serverError('NOT_FOUND', 404));

    final result = await repository.getVendor(vendorId);

    expect(result.getLeft().toNullable(), isA<NotFoundFailure>());
  });

  test('createVendor maps DUPLICATE_RECORD to ConflictFailure', () async {
    when(
      () => remote.createVendor(any()),
    ).thenThrow(serverError('DUPLICATE_RECORD', 409));

    final result = await repository.createVendor(draft);

    final failure = result.getLeft().toNullable();
    expect(failure, isA<ConflictFailure>());
    expect((failure! as ConflictFailure).code, 'DUPLICATE_RECORD');
  });

  test('createVendor maps VALIDATION_ERROR with fields', () async {
    when(() => remote.createVendor(any())).thenThrow(
      const ServerException(
        'Validation failed',
        code: 'VALIDATION_ERROR',
        statusCode: 400,
        fields: {
          'name': ["'Name' must not be empty."],
        },
      ),
    );

    final result = await repository.createVendor(draft);

    final failure = result.getLeft().toNullable();
    expect(failure, isA<ValidationFailure>());
    expect((failure! as ValidationFailure).fields.keys, ['name']);
  });

  test('updateVendor sends the draft and returns the vendor', () async {
    when(
      () => remote.updateVendor(any(), any()),
    ).thenAnswer((_) async => VendorModel.fromJson(vendorJson()));

    final result = await repository.updateVendor(vendorId, draft);

    expect(result.isRight(), isTrue);
    verify(
      () => remote.updateVendor(vendorId, VendorRequestModel.fromDraft(draft)),
    ).called(1);
  });

  test('updateVendor maps INVALID_STATE to InvalidStateFailure', () async {
    when(
      () => remote.updateVendor(any(), any()),
    ).thenThrow(serverError('INVALID_STATE', 409));

    final result = await repository.updateVendor(vendorId, draft);

    expect(result.getLeft().toNullable(), isA<InvalidStateFailure>());
  });

  test('archiveVendor returns unit', () async {
    when(() => remote.archiveVendor(any())).thenAnswer((_) async {});

    final result = await repository.archiveVendor(vendorId);

    expect(result, const Right<Failure, Unit>(unit));
  });

  test('archiveVendor maps FORBIDDEN to ForbiddenFailure', () async {
    when(
      () => remote.archiveVendor(any()),
    ).thenThrow(serverError('FORBIDDEN', 403));

    final result = await repository.archiveVendor(vendorId);

    expect(result.getLeft().toNullable(), isA<ForbiddenFailure>());
  });

  test('getVendorLedger returns the statement', () async {
    when(
      () => remote.getVendorLedger(any(), any()),
    ).thenAnswer((_) async => VendorLedgerModel.fromJson(ledgerJson()));

    final result = await repository.getVendorLedger(
      vendorId,
      const VendorLedgerPeriod(),
    );

    expect(
      result.getRight().toNullable()!.closingPayable,
      Decimal.parse('6298.3'),
    );
  });

  test('getVendorPayments returns NetworkFailure when offline', () async {
    when(
      () => remote.getVendorPayments(any()),
    ).thenThrow(const NetworkException('offline'));

    final result = await repository.getVendorPayments(vendorId);

    expect(result.getLeft().toNullable(), isA<NetworkFailure>());
  });

  test('getVendorPayments returns entities', () async {
    when(
      () => remote.getVendorPayments(any()),
    ).thenAnswer((_) async => [VendorPaymentModel.fromJson(paymentJson())]);

    final result = await repository.getVendorPayments(vendorId);

    expect(
      result.getRight().toNullable()!.single.amount,
      Decimal.parse('4000'),
    );
  });
}
