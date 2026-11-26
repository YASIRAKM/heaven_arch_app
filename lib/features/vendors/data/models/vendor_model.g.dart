// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vendor_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VendorModel _$VendorModelFromJson(Map<String, dynamic> json) => _VendorModel(
  id: json['id'] as String,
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
  isArchived: json['isArchived'] as bool,
  remainingPayable: const DecimalConverter().fromJson(
    json['remainingPayable'] as Object,
  ),
  createdAtUtc: const UtcDateTimeConverter().fromJson(
    json['createdAtUtc'] as String,
  ),
  updatedAtUtc: const UtcDateTimeConverter().fromJson(
    json['updatedAtUtc'] as String,
  ),
);

Map<String, dynamic> _$VendorModelToJson(
  _VendorModel instance,
) => <String, dynamic>{
  'id': instance.id,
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
  'isArchived': instance.isArchived,
  'remainingPayable': const DecimalConverter().toJson(
    instance.remainingPayable,
  ),
  'createdAtUtc': const UtcDateTimeConverter().toJson(instance.createdAtUtc),
  'updatedAtUtc': const UtcDateTimeConverter().toJson(instance.updatedAtUtc),
};
