import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/features/projects/data/models/project_statement_export_model.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';

import '../../fixtures/project_files_fixtures.dart';
import '../../fixtures/projects_fixtures.dart';

void main() {
  test('parses a completed ExportJobDto', () {
    expect(
      ProjectStatementExportModel.fromJson(exportJson()).toEntity(),
      sampleExport(),
    );
  });

  test('parses a failed export with the server reason', () {
    final export = ProjectStatementExportModel.fromJson(
      exportJson(status: 'Failed', downloadUrl: null, error: 'Render failed'),
    ).toEntity();

    expect(export.status, ProjectExportStatus.failed);
    expect(export.downloadUrl, isNull);
    expect(export.error, 'Render failed');
  });

  test('an unknown status or format does not crash', () {
    final export = ProjectStatementExportModel.fromJson({
      ...exportJson(),
      'status': 'Archived',
      'format': 'Docx',
    }).toEntity();

    expect(export.status, ProjectExportStatus.unknown);
    expect(export.format, ProjectExportFormat.unknown);
  });

  test('toJson round-trips through fromJson', () {
    final json = ProjectStatementExportModel(sampleExport()).toJson();

    expect(
      ProjectStatementExportModel.fromJson(json).toEntity(),
      sampleExport(),
    );
  });

  test('throws ServerException without an id', () {
    expect(
      () => ProjectStatementExportModel.fromJson({...exportJson(), 'id': null}),
      throwsA(isA<ServerException>()),
    );
  });

  test('requestJson sends a ProjectStatement request in API spelling', () {
    final json = ProjectStatementExportModel.requestJson(
      sampleExportRequest(
        from: DateTime.utc(2026, 10),
        to: DateTime.utc(2026, 10, 31),
        format: ProjectExportFormat.xlsx,
      ),
    );

    expect(json, {
      'reportType': 'ProjectStatement',
      'format': 'Xlsx',
      'from': '2026-10-01',
      'to': '2026-10-31',
      'projectId': projectId,
      'vendorId': null,
      'employeeId': null,
      'vehicleId': null,
      'accountId': null,
      'quotationId': null,
      'settlementId': null,
      'payrollRunId': null,
      'includeAttachments': false,
    });
  });

  test('requestJson leaves the range null for the server default', () {
    final json = ProjectStatementExportModel.requestJson(sampleExportRequest());

    expect(json['from'], isNull);
    expect(json['to'], isNull);
    expect(json['format'], 'Pdf');
  });
}
