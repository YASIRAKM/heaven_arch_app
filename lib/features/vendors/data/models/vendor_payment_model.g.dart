// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vendor_payment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VendorPaymentModel _$VendorPaymentModelFromJson(Map<String, dynamic> json) =>
    _VendorPaymentModel(
      id: json['id'] as String,
      vendorId: json['vendorId'] as String,
      paymentDate: const DateOnlyConverter().fromJson(
        json['paymentDate'] as String,
      ),
      amount: const DecimalConverter().fromJson(json['amount'] as Object),
      mode: json['mode'] as String,
      cashAccountId: json['cashAccountId'] as String,
      projectId: json['projectId'] as String?,
      reference: json['reference'] as String?,
      notes: json['notes'] as String?,
      status: json['status'] as String,
      createdAtUtc: const UtcDateTimeConverter().fromJson(
        json['createdAtUtc'] as String,
      ),
    );

Map<String, dynamic> _$VendorPaymentModelToJson(
  _VendorPaymentModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'vendorId': instance.vendorId,
  'paymentDate': const DateOnlyConverter().toJson(instance.paymentDate),
  'amount': const DecimalConverter().toJson(instance.amount),
  'mode': instance.mode,
  'cashAccountId': instance.cashAccountId,
  'projectId': instance.projectId,
  'reference': instance.reference,
  'notes': instance.notes,
  'status': instance.status,
  'createdAtUtc': const UtcDateTimeConverter().toJson(instance.createdAtUtc),
};
