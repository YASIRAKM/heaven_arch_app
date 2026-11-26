import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_draft.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_ledger.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_ledger_period.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_list_query.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_payment.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_payment_draft.dart';

/// The WorkLedger Vendors API (`/vendors`). The server owns every balance.
abstract interface class VendorsRepository {
  FutureEither<Paged<Vendor>> getVendors(VendorListQuery query);

  FutureEither<Vendor> getVendor(String vendorId);

  FutureEither<Vendor> createVendor(VendorDraft draft);

  FutureEither<Vendor> updateVendor(String vendorId, VendorDraft draft);

  /// Archives the vendor; history is kept.
  FutureEither<Unit> archiveVendor(String vendorId);

  FutureEither<VendorLedger> getVendorLedger(
    String vendorId,
    VendorLedgerPeriod period,
  );

  FutureEither<List<VendorPayment>> getVendorPayments(String vendorId);

  /// Pays the vendor: vendor ledger debit and cashbook outflow. Idempotent:
  /// resending the same [key] with the same draft returns the first result.
  FutureEither<VendorPayment> recordVendorPayment(
    String vendorId,
    VendorPaymentDraft draft,
    IdempotencyKey key,
  );
}
