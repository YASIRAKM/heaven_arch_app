import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/date_only_converter.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:heavens_architecture/features/vendors/data/models/vendor_wire_enums.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_payment.dart';

part 'vendor_payment_model.freezed.dart';
part 'vendor_payment_model.g.dart';

/// `VendorPaymentDto` on the wire.
@freezed
abstract class VendorPaymentModel with _$VendorPaymentModel {
  const factory VendorPaymentModel({
    required String id,
    required String vendorId,
    @DateOnlyConverter() required DateTime paymentDate,
    @DecimalConverter() required Decimal amount,
    required String mode,
    required String cashAccountId,
    required String? projectId,
    required String? reference,
    required String? notes,
    required String status,
    @UtcDateTimeConverter() required DateTime createdAtUtc,
  }) = _VendorPaymentModel;

  const VendorPaymentModel._();

  factory VendorPaymentModel.fromJson(Map<String, dynamic> json) =>
      _$VendorPaymentModelFromJson(json);

  VendorPayment toEntity() => VendorPayment(
    id: id,
    vendorId: vendorId,
    paymentDate: paymentDate,
    amount: amount,
    mode: paymentModeFromWire(mode),
    cashAccountId: cashAccountId,
    projectId: projectId,
    reference: reference,
    notes: notes,
    status: recordStatusFromWire(status),
    createdAtUtc: createdAtUtc,
  );
}
