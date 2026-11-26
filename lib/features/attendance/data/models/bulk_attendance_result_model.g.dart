// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bulk_attendance_result_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BulkAttendanceResultModel _$BulkAttendanceResultModelFromJson(
  Map<String, dynamic> json,
) => _BulkAttendanceResultModel(
  created: (json['created'] as num).toInt(),
  updated: (json['updated'] as num).toInt(),
  skipped: (json['skipped'] as num).toInt(),
  records: (json['records'] as List<dynamic>)
      .map((e) => AttendanceRecordModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$BulkAttendanceResultModelToJson(
  _BulkAttendanceResultModel instance,
) => <String, dynamic>{
  'created': instance.created,
  'updated': instance.updated,
  'skipped': instance.skipped,
  'records': instance.records.map((e) => e.toJson()).toList(),
};
