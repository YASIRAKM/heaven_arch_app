// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_update_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AttendanceUpdateRequestModel _$AttendanceUpdateRequestModelFromJson(
  Map<String, dynamic> json,
) => _AttendanceUpdateRequestModel(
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

Map<String, dynamic> _$AttendanceUpdateRequestModelToJson(
  _AttendanceUpdateRequestModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'projectId': instance.projectId,
  'overtimeHours': const DecimalConverter().toJson(instance.overtimeHours),
  'overtimeShifts': const DecimalConverter().toJson(instance.overtimeShifts),
  'note': instance.note,
};
