import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'vendor_draft.freezed.dart';

/// The fields of a vendor create or update (`VendorRequest`).
///
/// [openingBalance] and [openingBalanceDate] post to the vendor ledger when
/// they differ from what the server holds, so callers re-send the current
/// values on update unless the user means to correct them.
@freezed
abstract class VendorDraft with _$VendorDraft {
  const factory VendorDraft({
    required String name,
    required Decimal openingBalance,
    String? contactPerson,
    String? phone,
    String? email,
    String? category,
    String? address,
    String? gstin,
    DateTime? openingBalanceDate,
    String? notes,
  }) = _VendorDraft;
}
