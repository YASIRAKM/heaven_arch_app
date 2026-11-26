// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'export_job_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ExportJobModel _$ExportJobModelFromJson(Map<String, dynamic> json) =>
    _ExportJobModel(
      id: json['id'] as String,
      reportType: json['reportType'] as String,
      format: json['format'] as String,
      status: json['status'] as String,
      expiresAtUtc: const UtcDateTimeConverter().fromJson(
        json['expiresAtUtc'] as String,
      ),
      createdAtUtc: const UtcDateTimeConverter().fromJson(
        json['createdAtUtc'] as String,
      ),
      fileName: json['fileName'] as String?,
      sizeBytes: (json['sizeBytes'] as num?)?.toInt(),
      downloadUrl: json['downloadUrl'] as String?,
      error: json['error'] as String?,
      completedAtUtc: const NullableUtcDateTimeConverter().fromJson(
        json['completedAtUtc'] as String?,
      ),
    );

Map<String, dynamic> _$ExportJobModelToJson(
  _ExportJobModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'reportType': instance.reportType,
  'format': instance.format,
  'status': instance.status,
  'expiresAtUtc': const UtcDateTimeConverter().toJson(instance.expiresAtUtc),
  'createdAtUtc': const UtcDateTimeConverter().toJson(instance.createdAtUtc),
  'fileName': instance.fileName,
  'sizeBytes': instance.sizeBytes,
  'downloadUrl': instance.downloadUrl,
  'error': instance.error,
  'completedAtUtc': const NullableUtcDateTimeConverter().toJson(
    instance.completedAtUtc,
  ),
};
