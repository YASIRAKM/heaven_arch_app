// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employee_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EmployeeModel _$EmployeeModelFromJson(Map<String, dynamic> json) =>
    _EmployeeModel(
      id: json['id'] as String,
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
      effectiveDailyRate: const DecimalConverter().fromJson(
        json['effectiveDailyRate'] as Object,
      ),
      hourlyOtRate: const DecimalConverter().fromJson(
        json['hourlyOtRate'] as Object,
      ),
      shiftOtRate: const DecimalConverter().fromJson(
        json['shiftOtRate'] as Object,
      ),
      payeeDetails: json['payeeDetails'] as String?,
      isActive: json['isActive'] as bool,
      notes: json['notes'] as String?,
      openAdvances: const DecimalConverter().fromJson(
        json['openAdvances'] as Object,
      ),
      createdAtUtc: const UtcDateTimeConverter().fromJson(
        json['createdAtUtc'] as String,
      ),
      updatedAtUtc: const UtcDateTimeConverter().fromJson(
        json['updatedAtUtc'] as String,
      ),
    );

Map<String, dynamic> _$EmployeeModelToJson(
  _EmployeeModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'fullName': instance.fullName,
  'role': instance.role,
  'phone': instance.phone,
  'email': instance.email,
  'joiningDate': const DateOnlyConverter().toJson(instance.joiningDate),
  'wageType': instance.wageType,
  'dailyRate': const DecimalConverter().toJson(instance.dailyRate),
  'monthlySalary': const DecimalConverter().toJson(instance.monthlySalary),
  'effectiveDailyRate': const DecimalConverter().toJson(
    instance.effectiveDailyRate,
  ),
  'hourlyOtRate': const DecimalConverter().toJson(instance.hourlyOtRate),
  'shiftOtRate': const DecimalConverter().toJson(instance.shiftOtRate),
  'payeeDetails': instance.payeeDetails,
  'isActive': instance.isActive,
  'notes': instance.notes,
  'openAdvances': const DecimalConverter().toJson(instance.openAdvances),
  'createdAtUtc': const UtcDateTimeConverter().toJson(instance.createdAtUtc),
  'updatedAtUtc': const UtcDateTimeConverter().toJson(instance.updatedAtUtc),
};
