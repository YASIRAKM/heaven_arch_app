// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_project_option_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AttendanceProjectOptionModel _$AttendanceProjectOptionModelFromJson(
  Map<String, dynamic> json,
) => _AttendanceProjectOptionModel(
  id: json['id'] as String,
  name: json['name'] as String,
  status: json['status'] as String,
  clientName: json['clientName'] as String?,
);

Map<String, dynamic> _$AttendanceProjectOptionModelToJson(
  _AttendanceProjectOptionModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'status': instance.status,
  'clientName': instance.clientName,
};
