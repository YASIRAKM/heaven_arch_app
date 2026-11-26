import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_ledger_entry.dart';

part 'vendor_ledger.freezed.dart';

/// A vendor statement for a period. Every figure is the server's.
@freezed
abstract class VendorLedger with _$VendorLedger {
  const factory VendorLedger({
    required String vendorId,
    required String vendorName,
    required Decimal openingPayable,
    required Decimal credits,
    required Decimal debits,
    required Decimal closingPayable,
    required String signConvention,
    required List<VendorLedgerEntry> entries,
    DateTime? from,
    DateTime? to,
  }) = _VendorLedger;
}
