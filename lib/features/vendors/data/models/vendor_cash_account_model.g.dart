// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vendor_cash_account_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VendorCashAccountModel _$VendorCashAccountModelFromJson(
  Map<String, dynamic> json,
) => _VendorCashAccountModel(
  id: json['id'] as String,
  name: json['name'] as String,
  type: json['type'] as String,
  isDefault: json['isDefault'] as bool,
  isActive: json['isActive'] as bool,
);

Map<String, dynamic> _$VendorCashAccountModelToJson(
  _VendorCashAccountModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'type': instance.type,
  'isDefault': instance.isDefault,
  'isActive': instance.isActive,
};
