import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';

/// The `ExportJobDto` of a project statement export (`POST /exports`).
///
/// The server renders the file inline, so the answer is normally
/// [ProjectExportStatus.completed] with a [downloadUrl], or
/// [ProjectExportStatus.failed] with [error]. [downloadUrl] is a short-lived
/// signed link relative to the API host; it is never stored.
@immutable
final class ProjectStatementExport {
  const ProjectStatementExport({
    required this.id,
    required this.format,
    required this.status,
    required this.expiresAtUtc,
    this.fileName,
    this.sizeBytes,
    this.downloadUrl,
    this.error,
  });

  final String id;
  final ProjectExportFormat format;
  final ProjectExportStatus status;
  final DateTime expiresAtUtc;
  final String? fileName;
  final int? sizeBytes;
  final String? downloadUrl;
  final String? error;

  @override
  bool operator ==(Object other) =>
      other is ProjectStatementExport &&
      other.id == id &&
      other.format == format &&
      other.status == status &&
      other.expiresAtUtc == expiresAtUtc &&
      other.fileName == fileName &&
      other.sizeBytes == sizeBytes &&
      other.downloadUrl == downloadUrl &&
      other.error == error;

  @override
  int get hashCode => Object.hash(
    id,
    format,
    status,
    expiresAtUtc,
    fileName,
    sizeBytes,
    downloadUrl,
    error,
  );
}
