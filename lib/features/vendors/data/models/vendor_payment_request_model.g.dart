// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vendor_payment_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VendorPaymentRequestModel _$VendorPaymentRequestModelFromJson(
  Map<String, dynamic> json,
) => _VendorPaymentRequestModel(
  paymentDate: const DateOnlyConverter().fromJson(
    json['paymentDate'] as String,
  ),
  amount: const DecimalConverter().fromJson(json['amount'] as Object),
  mode: json['mode'] as String,
  cashAccountId: json['cashAccountId'] as String?,
  projectId: json['projectId'] as String?,
  reference: json['reference'] as String?,
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$VendorPaymentRequestModelToJson(
  _VendorPaymentRequestModel instance,
) => <String, dynamic>{
  'paymentDate': const DateOnlyConverter().toJson(instance.paymentDate),
  'amount': const DecimalConverter().toJson(instance.amount),
  'mode': instance.mode,
  'cashAccountId': instance.cashAccountId,
  'projectId': instance.projectId,
  'reference': instance.reference,
  'notes': instance.notes,
};
