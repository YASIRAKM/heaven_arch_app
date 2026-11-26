import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_enums.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_ledger_entry.dart';

/// Limits from `VendorRequestValidator` and `VendorPaymentRequestValidator`
/// (`VendorContracts.cs`). Mirrored so a bad value fails fast with the same
/// field key; the server still decides.
abstract final class VendorLimits {
  /// `OpeningBalance` is `InclusiveBetween(0, 1_000_000_000)`.
  static final maxOpeningBalance = Decimal.fromInt(1000000000);

  static const paymentReferenceMaxLength = 200;
  static const paymentNotesMaxLength = 1000;
}

/// Whether the server posted to the vendor ledger's opening entry, judged
/// only from what the server returned.
///
/// On create ([before] is null) a non-zero opening balance is posted
/// (`LedgerPostingService.PostVendor` skips zero). On update a changed
/// balance or date means a corrected opening entry was posted
/// (`VendorService.UpdateAsync`). The previous entry is reversed only when it
/// is the original one; see [hasUnreversibleOpeningCorrection].
bool openingEntryPosted({required Vendor after, Vendor? before}) {
  if (before == null) return after.openingBalance != Decimal.zero;
  return after.openingBalance != before.openingBalance ||
      after.openingBalanceDate != before.openingBalanceDate;
}

/// Whether [entries] (an all-dates vendor statement) hold a live opening
/// entry that a further opening-balance change cannot reverse.
///
/// `VendorService.UpdateAsync` reverses only opening entries whose source id
/// is the vendor id, but posts each corrected entry under a fresh
/// `Guid.NewGuid()` source id (`LedgerPostingService.ReverseSourceAsync`
/// matches on source id). Once such an entry exists, another change adds a
/// second opening credit without removing the first, so the payable double
/// counts. This only detects that state; it does not decide what to do
/// about it (open question, 02-logic.md §4.1 Q1).
bool hasUnreversibleOpeningCorrection(
  Iterable<VendorLedgerEntry> entries, {
  required String vendorId,
}) {
  final id = vendorId.toLowerCase();
  return entries.any(
    (e) =>
        e.kind == VendorLedgerKind.openingBalance &&
        e.sourceType == VendorLedgerEntry.vendorOpeningSource &&
        !e.isReversed &&
        e.sourceId.toLowerCase() != id,
  );
}
