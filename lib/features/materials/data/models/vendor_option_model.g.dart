// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vendor_option_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VendorOptionModel _$VendorOptionModelFromJson(Map<String, dynamic> json) =>
    _VendorOptionModel(
      id: json['id'] as String,
      name: json['name'] as String,
      isArchived: json['isArchived'] as bool? ?? false,
    );

Map<String, dynamic> _$VendorOptionModelToJson(_VendorOptionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'isArchived': instance.isArchived,
    };
