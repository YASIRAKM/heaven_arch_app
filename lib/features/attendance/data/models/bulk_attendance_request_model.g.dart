// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bulk_attendance_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BulkAttendanceRequestModel _$BulkAttendanceRequestModelFromJson(
  Map<String, dynamic> json,
) => _BulkAttendanceRequestModel(
  records: (json['records'] as List<dynamic>)
      .map((e) => AttendanceRequestModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  overwriteExisting: json['overwriteExisting'] as bool,
);

Map<String, dynamic> _$BulkAttendanceRequestModelToJson(
  _BulkAttendanceRequestModel instance,
) => <String, dynamic>{
  'records': instance.records.map((e) => e.toJson()).toList(),
  'overwriteExisting': instance.overwriteExisting,
};
