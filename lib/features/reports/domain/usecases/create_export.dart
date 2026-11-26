import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/reports/domain/entities/export_job.dart';
import 'package:heavens_architecture/features/reports/domain/entities/export_request.dart';
import 'package:heavens_architecture/features/reports/domain/repositories/exports_repository.dart';
import 'package:heavens_architecture/features/reports/domain/rules/report_rules.dart';

/// An export intent: what to export and the key that makes a retry safe.
@immutable
final class CreateExportParams {
  const CreateExportParams({
    required this.request,
    required this.idempotencyKey,
  });

  final ExportRequest request;

  /// One per user intent; reuse it when retrying the same request.
  final IdempotencyKey idempotencyKey;

  @override
  bool operator ==(Object other) =>
      other is CreateExportParams &&
      other.request == request &&
      other.idempotencyKey == idempotencyKey;

  @override
  int get hashCode => Object.hash(request, idempotencyKey);
}

/// Creates an export file (`POST /exports`, idempotent, rate limited).
///
/// Returns the API's validation failure without a request when a mirrored
/// rule fails; otherwise the repository result unchanged. The server answers
/// with a completed or failed job; a failed job is data, not a failure.
final class CreateExport implements UseCase<ExportJob, CreateExportParams> {
  const CreateExport(this._repository);

  final ExportsRepository _repository;

  @override
  FutureEither<ExportJob> call(CreateExportParams params) async {
    final invalid = ReportRules.exportRequest(params.request);
    if (invalid != null) return Left(invalid);
    return _repository.createExport(
      params.request,
      idempotencyKey: params.idempotencyKey,
    );
  }
}
