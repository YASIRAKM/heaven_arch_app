// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payroll_run_pdf_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PayrollRunPdfModel _$PayrollRunPdfModelFromJson(Map<String, dynamic> json) =>
    _PayrollRunPdfModel(
      id: json['id'] as String,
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
    );

Map<String, dynamic> _$PayrollRunPdfModelToJson(
  _PayrollRunPdfModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'status': instance.status,
  'expiresAtUtc': const UtcDateTimeConverter().toJson(instance.expiresAtUtc),
  'createdAtUtc': const UtcDateTimeConverter().toJson(instance.createdAtUtc),
  'fileName': instance.fileName,
  'sizeBytes': instance.sizeBytes,
  'downloadUrl': instance.downloadUrl,
  'error': instance.error,
};
