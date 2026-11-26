import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_enums.dart';

part 'export_job.freezed.dart';

/// An export file (`ExportJobDto`).
///
/// [downloadUrl] is a short-lived signed link, relative to the API host,
/// present only while the job is completed. Fetch a fresh one with
/// `GetExport`; never store it.
@freezed
abstract class ExportJob with _$ExportJob {
  const factory ExportJob({
    required String id,
    required ExportReportType reportType,
    required ExportFormat format,
    required ExportStatus status,
    required DateTime expiresAtUtc,
    required DateTime createdAtUtc,
    String? fileName,
    int? sizeBytes,
    String? downloadUrl,
    String? error,
    DateTime? completedAtUtc,
  }) = _ExportJob;
}
