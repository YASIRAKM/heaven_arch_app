import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_enums.dart';

part 'export_request.freezed.dart';

/// What to export (`ExportRequest`). The ids a report type needs are checked
/// by `ReportRules.exportRequest` before sending, as the API's validator does.
@freezed
abstract class ExportRequest with _$ExportRequest {
  const factory ExportRequest({
    required ExportReportType reportType,
    required ExportFormat format,
    DateTime? from,
    DateTime? to,
    String? projectId,
    String? vendorId,
    String? employeeId,
    String? vehicleId,
    String? accountId,
    String? quotationId,
    String? settlementId,
    String? payrollRunId,

    /// Adds the project's attachment list to a project statement export.
    @Default(false) bool includeAttachments,
  }) = _ExportRequest;
}
