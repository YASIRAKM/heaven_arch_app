import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/date_only_converter.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/features/vendors/data/models/vendor_wire_enums.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_payment_draft.dart';

part 'vendor_payment_request_model.freezed.dart';
part 'vendor_payment_request_model.g.dart';

/// `VendorPaymentRequest` on the wire. `mode` is the API's enum name
/// (`Cash`, `Bank`, `Upi`, `Cheque`).
@freezed
abstract class VendorPaymentRequestModel with _$VendorPaymentRequestModel {
  const factory VendorPaymentRequestModel({
    @DateOnlyConverter() required DateTime paymentDate,
    @DecimalConverter() required Decimal amount,
    required String mode,
    required String? cashAccountId,
    required String? projectId,
    required String? reference,
    required String? notes,
  }) = _VendorPaymentRequestModel;

  factory VendorPaymentRequestModel.fromDraft(VendorPaymentDraft draft) =>
      VendorPaymentRequestModel(
        paymentDate: draft.paymentDate,
        amount: draft.amount,
        mode: paymentModeToWire(draft.mode),
        cashAccountId: draft.cashAccountId,
        projectId: draft.projectId,
        reference: draft.reference,
        notes: draft.notes,
      );

  factory VendorPaymentRequestModel.fromJson(Map<String, dynamic> json) =>
      _$VendorPaymentRequestModelFromJson(json);
}
