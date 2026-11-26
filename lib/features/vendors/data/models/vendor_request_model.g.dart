// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vendor_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VendorRequestModel _$VendorRequestModelFromJson(Map<String, dynamic> json) =>
    _VendorRequestModel(
      name: json['name'] as String,
      contactPerson: json['contactPerson'] as String?,
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      category: json['category'] as String?,
      address: json['address'] as String?,
      gstin: json['gstin'] as String?,
      openingBalance: const DecimalConverter().fromJson(
        json['openingBalance'] as Object,
      ),
      openingBalanceDate: const NullableDateOnlyConverter().fromJson(
        json['openingBalanceDate'] as String?,
      ),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$VendorRequestModelToJson(
  _VendorRequestModel instance,
) => <String, dynamic>{
  'name': instance.name,
  'contactPerson': instance.contactPerson,
  'phone': instance.phone,
  'email': instance.email,
  'category': instance.category,
  'address': instance.address,
  'gstin': instance.gstin,
  'openingBalance': const DecimalConverter().toJson(instance.openingBalance),
  'openingBalanceDate': const NullableDateOnlyConverter().toJson(
    instance.openingBalanceDate,
  ),
  'notes': instance.notes,
};
