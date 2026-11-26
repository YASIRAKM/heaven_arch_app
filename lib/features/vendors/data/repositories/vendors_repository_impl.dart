import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/vendors/data/datasources/vendors_remote_data_source.dart';
import 'package:heavens_architecture/features/vendors/data/models/vendor_payment_request_model.dart';
import 'package:heavens_architecture/features/vendors/data/models/vendor_request_model.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_draft.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_ledger.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_ledger_period.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_list_query.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_payment.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_payment_draft.dart';
import 'package:heavens_architecture/features/vendors/domain/repositories/vendors_repository.dart';

final class VendorsRepositoryImpl implements VendorsRepository {
  const VendorsRepositoryImpl({required VendorsRemoteDataSource remote})
    : _remote = remote;

  final VendorsRemoteDataSource _remote;

  @override
  FutureEither<Paged<Vendor>> getVendors(VendorListQuery query) => guard(
    () async => (await _remote.getVendors(query)).map((m) => m.toEntity()),
  );

  @override
  FutureEither<Vendor> getVendor(String vendorId) =>
      guard(() async => (await _remote.getVendor(vendorId)).toEntity());

  @override
  FutureEither<Vendor> createVendor(VendorDraft draft) => guard(
    () async => (await _remote.createVendor(
      VendorRequestModel.fromDraft(draft),
    )).toEntity(),
  );

  @override
  FutureEither<Vendor> updateVendor(String vendorId, VendorDraft draft) =>
      guard(
        () async => (await _remote.updateVendor(
          vendorId,
          VendorRequestModel.fromDraft(draft),
        )).toEntity(),
      );

  @override
  FutureEither<Unit> archiveVendor(String vendorId) => guard(() async {
    await _remote.archiveVendor(vendorId);
    return unit;
  });

  @override
  FutureEither<VendorLedger> getVendorLedger(
    String vendorId,
    VendorLedgerPeriod period,
  ) => guard(
    () async => (await _remote.getVendorLedger(vendorId, period)).toEntity(),
  );

  @override
  FutureEither<List<VendorPayment>> getVendorPayments(String vendorId) => guard(
    () async => [
      for (final payment in await _remote.getVendorPayments(vendorId))
        payment.toEntity(),
    ],
  );

  @override
  FutureEither<VendorPayment> recordVendorPayment(
    String vendorId,
    VendorPaymentDraft draft,
    IdempotencyKey key,
  ) => guard(
    () async => (await _remote.recordVendorPayment(
      vendorId,
      VendorPaymentRequestModel.fromDraft(draft),
      key,
    )).toEntity(),
  );
}
