// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AttendanceRequestModel _$AttendanceRequestModelFromJson(
  Map<String, dynamic> json,
) => _AttendanceRequestModel(
  employeeId: json['employeeId'] as String,
  workDate: const DateOnlyConverter().fromJson(json['workDate'] as String),
  status: json['status'] as String,
  projectId: json['projectId'] as String?,
  overtimeHours: const DecimalConverter().fromJson(
    json['overtimeHours'] as Object,
  ),
  overtimeShifts: const DecimalConverter().fromJson(
    json['overtimeShifts'] as Object,
  ),
  note: json['note'] as String?,
);

Map<String, dynamic> _$AttendanceRequestModelToJson(
  _AttendanceRequestModel instance,
) => <String, dynamic>{
  'employeeId': instance.employeeId,
  'workDate': const DateOnlyConverter().toJson(instance.workDate),
  'status': instance.status,
  'projectId': instance.projectId,
  'overtimeHours': const DecimalConverter().toJson(instance.overtimeHours),
  'overtimeShifts': const DecimalConverter().toJson(instance.overtimeShifts),
  'note': instance.note,
};
