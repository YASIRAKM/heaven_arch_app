// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payroll_lookup_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PayrollEmployeeOptionModel _$PayrollEmployeeOptionModelFromJson(
  Map<String, dynamic> json,
) => _PayrollEmployeeOptionModel(
  id: json['id'] as String,
  fullName: json['fullName'] as String,
  role: json['role'] as String?,
);

Map<String, dynamic> _$PayrollEmployeeOptionModelToJson(
  _PayrollEmployeeOptionModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'fullName': instance.fullName,
  'role': instance.role,
};

_PayrollCashAccountModel _$PayrollCashAccountModelFromJson(
  Map<String, dynamic> json,
) => _PayrollCashAccountModel(
  id: json['id'] as String,
  name: json['name'] as String,
  isDefault: json['isDefault'] as bool,
  isActive: json['isActive'] as bool,
);

Map<String, dynamic> _$PayrollCashAccountModelToJson(
  _PayrollCashAccountModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'isDefault': instance.isDefault,
  'isActive': instance.isActive,
};
