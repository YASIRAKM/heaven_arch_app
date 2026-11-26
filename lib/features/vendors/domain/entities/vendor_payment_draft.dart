import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_enums.dart';

part 'vendor_payment_draft.freezed.dart';

/// The fields of a vendor payment (`VendorPaymentRequest`).
///
/// A payment debits the vendor ledger and posts a cashbook outflow from
/// [cashAccountId], or from the default active account when it is null.
@freezed
abstract class VendorPaymentDraft with _$VendorPaymentDraft {
  const factory VendorPaymentDraft({
    /// Date-only (`DateTime.utc(y, m, d)`).
    required DateTime paymentDate,
    required Decimal amount,
    required PaymentMode mode,
    String? cashAccountId,

    /// Optional project attribution. The vendor payment screen does not set
    /// it: UX §4.11 allows attribution only when the source has a project.
    String? projectId,
    String? reference,
    String? notes,
  }) = _VendorPaymentDraft;
}
