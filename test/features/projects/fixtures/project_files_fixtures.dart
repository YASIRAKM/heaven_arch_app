import 'dart:typed_data';

import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_attachment_upload.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_statement_export.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_statement_export_request.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_upload_file.dart';

import 'projects_fixtures.dart';

// Plan files and statement exports, shaped like `ProjectAttachmentDto` and
// `ExportJobDto`. The API's signed links are relative to the host
// (`FileUrlTemplate = /api/v1/files/{id}?token={token}`).

const exportId = '9a1c2b7a-0000-4000-8000-0000000000e1';

Json relativeAttachmentJson() => {
  'id': 'att-2',
  'type': 'ThreeD',
  'title': '3D view',
  'file': {
    'id': 'file-2',
    'originalFileName': 'render.png',
    'contentType': 'image/png',
    'sizeBytes': 2048,
    'pageCount': null,
    'url': '/api/v1/files/file-2?token=abc',
    'createdAtUtc': '2026-11-20T10:00:00Z',
  },
};

ProjectAttachment sampleRelativeAttachment() => ProjectAttachment(
  id: 'att-2',
  type: ProjectAttachmentType.threeD,
  title: '3D view',
  file: ProjectFile(
    id: 'file-2',
    originalFileName: 'render.png',
    contentType: 'image/png',
    sizeBytes: 2048,
    url: '/api/v1/files/file-2?token=abc',
    createdAtUtc: DateTime.utc(2026, 11, 20, 10),
  ),
);

ProjectAttachment sampleAttachment() => sampleDetail().attachments.single;

final pdfBytes = Uint8List.fromList([0x25, 0x50, 0x44, 0x46, 0x2d]);

ProjectUploadFile sampleUploadFile() => ProjectUploadFile(
  fileName: 'ground.pdf',
  bytes: pdfBytes,
  contentType: 'application/pdf',
);

ProjectAttachmentUpload sampleUpload({
  String? title = '  Ground floor v3 ',
  List<ProjectUploadFile>? files,
}) => ProjectAttachmentUpload(
  projectId: projectId,
  type: ProjectAttachmentType.groundFloor,
  title: title,
  files: files ?? [sampleUploadFile()],
);

final exportKey = IdempotencyKey('export-key-1');

ProjectStatementExportRequest sampleExportRequest({
  DateTime? from,
  DateTime? to,
  ProjectExportFormat format = ProjectExportFormat.pdf,
}) => ProjectStatementExportRequest(
  projectId: projectId,
  format: format,
  idempotencyKey: exportKey,
  from: from,
  to: to,
);

Json exportJson({
  String status = 'Completed',
  String? downloadUrl = '/api/v1/files/file-9?token=xyz',
  String? error,
}) => {
  'id': exportId,
  'reportType': 'ProjectStatement',
  'format': 'Pdf',
  'status': status,
  'fileName': status == 'Completed' ? 'projectstatement_20261121.pdf' : null,
  'sizeBytes': status == 'Completed' ? 40960 : null,
  'downloadUrl': downloadUrl,
  'expiresAtUtc': '2026-11-22T09:00:00Z',
  'error': error,
  'createdAtUtc': '2026-11-21T09:00:00Z',
  'completedAtUtc': status == 'Completed' ? '2026-11-21T09:00:01Z' : null,
};

ProjectStatementExport sampleExport({
  ProjectExportStatus status = ProjectExportStatus.completed,
  String? downloadUrl = '/api/v1/files/file-9?token=xyz',
  String? error,
}) {
  final done = status == ProjectExportStatus.completed;
  return ProjectStatementExport(
    id: exportId,
    format: ProjectExportFormat.pdf,
    status: status,
    expiresAtUtc: DateTime.utc(2026, 11, 22, 9),
    fileName: done ? 'projectstatement_20261121.pdf' : null,
    sizeBytes: done ? 40960 : null,
    downloadUrl: downloadUrl,
    error: error,
  );
}
