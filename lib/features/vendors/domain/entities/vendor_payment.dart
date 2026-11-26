import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_enums.dart';

part 'vendor_payment.freezed.dart';

/// An actual payment made to a vendor (a cash outflow).
@freezed
abstract class VendorPayment with _$VendorPayment {
  const factory VendorPayment({
    required String id,
    required String vendorId,

    /// Date-only.
    required DateTime paymentDate,
    required Decimal amount,
    required PaymentMode mode,
    required String cashAccountId,
    required RecordStatus status,
    required DateTime createdAtUtc,
    String? projectId,
    String? reference,
    String? notes,
  }) = _VendorPayment;
}
