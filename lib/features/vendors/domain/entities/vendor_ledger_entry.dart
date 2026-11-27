import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_enums.dart';

part 'vendor_ledger_entry.freezed.dart';

/// One row of a vendor statement, with the running payable after it.
@freezed
abstract class VendorLedgerEntry with _$VendorLedgerEntry {
  const factory VendorLedgerEntry({
    required String id,

    /// Date-only.
    required DateTime entryDate,
    required LedgerDirection direction,
    required VendorLedgerKind kind,
    required Decimal amount,
    required String description,

    /// The posting source, such as `MaterialBill` or `VendorPayment`.
    required String sourceType,
    required String sourceId,
    required bool isReversed,
    required Decimal runningPayable,
    String? projectId,
    String? reversesEntryId,
  }) = _VendorLedgerEntry;

  const VendorLedgerEntry._();

  /// Source type the API uses for a posted material bill.
  static const materialBillSource = 'MaterialBill';

  /// Source type of an opening-balance entry (`LedgerSources.VendorOpening`).
  static const vendorOpeningSource = 'VendorOpeningBalance';

  /// Source type of a vendor payment (`LedgerSources.VendorPayment`).
  static const vendorPaymentSource = 'VendorPayment';

  bool get isBillSource => sourceType == materialBillSource;
  bool get isPaymentSource => sourceType == vendorPaymentSource;
}
