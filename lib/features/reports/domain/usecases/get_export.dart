import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/reports/domain/entities/export_job.dart';
import 'package:heavens_architecture/features/reports/domain/repositories/exports_repository.dart';

/// Reloads one export with a fresh download link (`GET /exports/{exportId}`).
///
/// [call] takes the export id.
final class GetExport implements UseCase<ExportJob, String> {
  const GetExport(this._repository);

  final ExportsRepository _repository;

  @override
  FutureEither<ExportJob> call(String params) => _repository.getExport(params);
}
