// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_employee_option_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AttendanceEmployeeOptionModel _$AttendanceEmployeeOptionModelFromJson(
  Map<String, dynamic> json,
) => _AttendanceEmployeeOptionModel(
  id: json['id'] as String,
  fullName: json['fullName'] as String,
  role: json['role'] as String?,
);

Map<String, dynamic> _$AttendanceEmployeeOptionModelToJson(
  _AttendanceEmployeeOptionModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'fullName': instance.fullName,
  'role': instance.role,
};
