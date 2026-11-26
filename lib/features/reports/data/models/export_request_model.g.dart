// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'export_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ExportRequestModel _$ExportRequestModelFromJson(Map<String, dynamic> json) =>
    _ExportRequestModel(
      reportType: json['reportType'] as String,
      format: json['format'] as String,
      from: const NullableDateOnlyConverter().fromJson(json['from'] as String?),
      to: const NullableDateOnlyConverter().fromJson(json['to'] as String?),
      projectId: json['projectId'] as String?,
      vendorId: json['vendorId'] as String?,
      employeeId: json['employeeId'] as String?,
      vehicleId: json['vehicleId'] as String?,
      accountId: json['accountId'] as String?,
      quotationId: json['quotationId'] as String?,
      settlementId: json['settlementId'] as String?,
      payrollRunId: json['payrollRunId'] as String?,
      includeAttachments: json['includeAttachments'] as bool? ?? false,
    );

Map<String, dynamic> _$ExportRequestModelToJson(_ExportRequestModel instance) =>
    <String, dynamic>{
      'reportType': instance.reportType,
      'format': instance.format,
      'from': const NullableDateOnlyConverter().toJson(instance.from),
      'to': const NullableDateOnlyConverter().toJson(instance.to),
      'projectId': instance.projectId,
      'vendorId': instance.vendorId,
      'employeeId': instance.employeeId,
      'vehicleId': instance.vehicleId,
      'accountId': instance.accountId,
      'quotationId': instance.quotationId,
      'settlementId': instance.settlementId,
      'payrollRunId': instance.payrollRunId,
      'includeAttachments': instance.includeAttachments,
    };
