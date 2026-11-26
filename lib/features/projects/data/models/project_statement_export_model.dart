import 'package:heavens_architecture/core/json/json_read.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_statement_export.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_statement_export_request.dart';

/// Wire form of a project statement export: the `ExportRequest` body and the
/// `ExportJobDto` answer.
final class ProjectStatementExportModel {
  const ProjectStatementExportModel(this._export);

  factory ProjectStatementExportModel.fromJson(Json json) =>
      ProjectStatementExportModel(
        ProjectStatementExport(
          id: json.str('id'),
          format: json.readEnum(
            'format',
            ProjectExportFormat.values,
            ProjectExportFormat.unknown,
          ),
          status: json.readEnum(
            'status',
            ProjectExportStatus.values,
            ProjectExportStatus.unknown,
          ),
          expiresAtUtc: json.utc('expiresAtUtc'),
          fileName: json.strOrNull('fileName'),
          sizeBytes: json.integerOrNull('sizeBytes'),
          downloadUrl: json.strOrNull('downloadUrl'),
          error: json.strOrNull('error'),
        ),
      );

  /// `reportType` of a project statement.
  static const reportType = 'ProjectStatement';

  final ProjectStatementExport _export;

  /// The `ExportRequest` body. Filters other than the project are null;
  /// `includeAttachments` stays false (the workspace does not offer it).
  static Json requestJson(ProjectStatementExportRequest request) => {
    'reportType': reportType,
    'format': enumToWire(request.format),
    'from': dateToJson(request.from),
    'to': dateToJson(request.to),
    'projectId': request.projectId,
    'vendorId': null,
    'employeeId': null,
    'vehicleId': null,
    'accountId': null,
    'quotationId': null,
    'settlementId': null,
    'payrollRunId': null,
    'includeAttachments': false,
  };

  Json toJson() => {
    'id': _export.id,
    'reportType': reportType,
    'format': enumToWire(_export.format),
    'status': enumToWire(_export.status),
    'fileName': _export.fileName,
    'sizeBytes': _export.sizeBytes,
    'downloadUrl': _export.downloadUrl,
    'expiresAtUtc': _export.expiresAtUtc.toUtc().toIso8601String(),
    'error': _export.error,
  };

  ProjectStatementExport toEntity() => _export;
}
