import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_draft.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_ledger.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_ledger_period.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_list_query.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_payment.dart';
import 'package:heavens_architecture/features/vendors/domain/repositories/vendors_repository.dart';
import 'package:heavens_architecture/features/vendors/domain/usecases/archive_vendor.dart';
import 'package:heavens_architecture/features/vendors/domain/usecases/create_vendor.dart';
import 'package:heavens_architecture/features/vendors/domain/usecases/get_vendor.dart';
import 'package:heavens_architecture/features/vendors/domain/usecases/get_vendor_ledger.dart';
import 'package:heavens_architecture/features/vendors/domain/usecases/get_vendor_payments.dart';
import 'package:heavens_architecture/features/vendors/domain/usecases/get_vendors.dart';
import 'package:heavens_architecture/features/vendors/domain/usecases/update_vendor.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/vendor_fixtures.dart';

class _MockRepository extends Mock implements VendorsRepository {}

void main() {
  late _MockRepository repository;
  final draft = VendorDraft(name: 'Bright', openingBalance: Decimal.zero);
  const failure = Failure.notFound(message: 'Vendor not found');

  setUpAll(() {
    registerFallbackValue(const VendorListQuery());
    registerFallbackValue(const VendorLedgerPeriod());
    registerFallbackValue(draft);
  });

  setUp(() => repository = _MockRepository());

  test('GetVendors delegates and returns the repository result', () async {
    final page = Right<Failure, Paged<Vendor>>(pagedVendors());
    when(() => repository.getVendors(any())).thenAnswer((_) async => page);

    final result = await GetVendors(repository)(const VendorListQuery());

    expect(result, page);
  });

  test('GetVendor returns the failure unchanged', () async {
    when(
      () => repository.getVendor(any()),
    ).thenAnswer((_) async => const Left(failure));

    final result = await GetVendor(repository)(vendorId);

    expect(result, const Left<Failure, Vendor>(failure));
  });

  test('CreateVendor delegates the draft', () async {
    when(
      () => repository.createVendor(any()),
    ).thenAnswer((_) async => Right(sampleVendor()));

    final result = await CreateVendor(repository)(draft);

    expect(result, Right<Failure, Vendor>(sampleVendor()));
    verify(() => repository.createVendor(draft)).called(1);
  });

  test('UpdateVendor delegates id and draft', () async {
    when(
      () => repository.updateVendor(any(), any()),
    ).thenAnswer((_) async => Right(sampleVendor()));

    await UpdateVendor(repository)(
      UpdateVendorParams(vendorId: vendorId, draft: draft),
    );

    verify(() => repository.updateVendor(vendorId, draft)).called(1);
  });

  test('ArchiveVendor delegates', () async {
    when(
      () => repository.archiveVendor(any()),
    ).thenAnswer((_) async => const Right(unit));

    final result = await ArchiveVendor(repository)(vendorId);

    expect(result, const Right<Failure, Unit>(unit));
  });

  test('GetVendorLedger delegates a valid period', () async {
    final period = VendorLedgerPeriod(
      from: DateTime.utc(2026, 9),
      to: DateTime.utc(2026, 9, 30),
    );
    when(
      () => repository.getVendorLedger(any(), any()),
    ).thenAnswer((_) async => Right(sampleLedger()));

    final result = await GetVendorLedger(repository)(
      GetVendorLedgerParams(vendorId: vendorId, period: period),
    );

    expect(result, Right<Failure, VendorLedger>(sampleLedger()));
    verify(() => repository.getVendorLedger(vendorId, period)).called(1);
  });

  test('GetVendorLedger rejects from after to without a request', () async {
    final result = await GetVendorLedger(repository)(
      GetVendorLedgerParams(
        vendorId: vendorId,
        period: VendorLedgerPeriod(
          from: DateTime.utc(2026, 10, 2),
          to: DateTime.utc(2026, 10),
        ),
      ),
    );

    final error = result.getLeft().toNullable();
    expect(error, isA<ValidationFailure>());
    expect((error! as ValidationFailure).fields.keys, ['from']);
    verifyNever(() => repository.getVendorLedger(any(), any()));
  });

  test('GetVendorPayments delegates', () async {
    when(
      () => repository.getVendorPayments(any()),
    ).thenAnswer((_) async => Right([samplePayment()]));

    final result = await GetVendorPayments(repository)(vendorId);

    expect(result.getRight().toNullable(), <VendorPayment>[samplePayment()]);
  });
}
