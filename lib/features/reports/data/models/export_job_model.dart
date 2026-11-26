import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:heavens_architecture/features/reports/data/models/wire_enum.dart';
import 'package:heavens_architecture/features/reports/domain/entities/export_job.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_enums.dart';

part 'export_job_model.freezed.dart';
part 'export_job_model.g.dart';

/// Wire form of `ExportJobDto`.
@freezed
abstract class ExportJobModel with _$ExportJobModel {
  const factory ExportJobModel({
    required String id,
    required String reportType,
    required String format,
    required String status,
    @UtcDateTimeConverter() required DateTime expiresAtUtc,
    @UtcDateTimeConverter() required DateTime createdAtUtc,
    String? fileName,
    int? sizeBytes,
    String? downloadUrl,
    String? error,
    @NullableUtcDateTimeConverter() DateTime? completedAtUtc,
  }) = _ExportJobModel;

  const ExportJobModel._();

  factory ExportJobModel.fromJson(Map<String, dynamic> json) =>
      _$ExportJobModelFromJson(json);

  ExportJob toEntity() => ExportJob(
    id: id,
    reportType: WireEnum.parse(
      ExportReportType.values,
      reportType,
      ExportReportType.unknown,
    ),
    format: WireEnum.parse(ExportFormat.values, format, ExportFormat.unknown),
    status: WireEnum.parse(ExportStatus.values, status, ExportStatus.unknown),
    expiresAtUtc: expiresAtUtc,
    createdAtUtc: createdAtUtc,
    fileName: fileName,
    sizeBytes: sizeBytes,
    downloadUrl: downloadUrl,
    error: error,
    completedAtUtc: completedAtUtc,
  );
}
