// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employee_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EmployeeRequestModel _$EmployeeRequestModelFromJson(
  Map<String, dynamic> json,
) => _EmployeeRequestModel(
  fullName: json['fullName'] as String,
  role: json['role'] as String?,
  phone: json['phone'] as String?,
  email: json['email'] as String?,
  joiningDate: const DateOnlyConverter().fromJson(
    json['joiningDate'] as String,
  ),
  wageType: json['wageType'] as String,
  dailyRate: const DecimalConverter().fromJson(json['dailyRate'] as Object),
  monthlySalary: const DecimalConverter().fromJson(
    json['monthlySalary'] as Object,
  ),
  hourlyOtRate: const DecimalConverter().fromJson(
    json['hourlyOtRate'] as Object,
  ),
  shiftOtRate: const DecimalConverter().fromJson(json['shiftOtRate'] as Object),
  payeeDetails: json['payeeDetails'] as String?,
  isActive: json['isActive'] as bool,
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$EmployeeRequestModelToJson(
  _EmployeeRequestModel instance,
) => <String, dynamic>{
  'fullName': instance.fullName,
  'role': instance.role,
  'phone': instance.phone,
  'email': instance.email,
  'joiningDate': const DateOnlyConverter().toJson(instance.joiningDate),
  'wageType': instance.wageType,
  'dailyRate': const DecimalConverter().toJson(instance.dailyRate),
  'monthlySalary': const DecimalConverter().toJson(instance.monthlySalary),
  'hourlyOtRate': const DecimalConverter().toJson(instance.hourlyOtRate),
  'shiftOtRate': const DecimalConverter().toJson(instance.shiftOtRate),
  'payeeDetails': instance.payeeDetails,
  'isActive': instance.isActive,
  'notes': instance.notes,
};
