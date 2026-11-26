import 'package:heavens_architecture/features/reports/domain/entities/export_request.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_enums.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_query.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_family.dart';

/// The export request for the report on screen: the same period and filters
/// as the preview, so the file matches what the user saw.
///
/// The attachment list exists only for a project statement
/// (`ExportRequest.IncludeAttachments`), so it is dropped for other families.
ExportRequest reportExportRequest({
  required ReportFamily family,
  required ReportQuery query,
  required ExportFormat format,
  bool includeAttachments = false,
}) => ExportRequest(
  reportType: family.exportType,
  format: format,
  from: query.from,
  to: query.to,
  projectId: query.projectId,
  vendorId: query.vendorId,
  employeeId: query.employeeId,
  vehicleId: query.vehicleId,
  accountId: query.accountId,
  includeAttachments:
      family == ReportFamily.projectStatement && includeAttachments,
);
