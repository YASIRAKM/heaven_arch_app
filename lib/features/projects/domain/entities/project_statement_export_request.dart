import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';

/// `ExportRequest` with `reportType=ProjectStatement`. With no [from] and
/// [to] the server covers the current month up to today
/// (`DateRange.Resolve`).
@immutable
final class ProjectStatementExportRequest {
  const ProjectStatementExportRequest({
    required this.projectId,
    required this.format,
    required this.idempotencyKey,
    this.from,
    this.to,
  });

  final String projectId;
  final ProjectExportFormat format;

  /// One key per export intent, reused when retrying it.
  final IdempotencyKey idempotencyKey;
  final DateTime? from;
  final DateTime? to;

  @override
  bool operator ==(Object other) =>
      other is ProjectStatementExportRequest &&
      other.projectId == projectId &&
      other.format == format &&
      other.idempotencyKey == idempotencyKey &&
      other.from == from &&
      other.to == to;

  @override
  int get hashCode => Object.hash(projectId, format, idempotencyKey, from, to);
}
