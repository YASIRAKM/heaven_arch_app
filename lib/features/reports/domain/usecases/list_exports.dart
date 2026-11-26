import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/reports/domain/entities/export_job.dart';
import 'package:heavens_architecture/features/reports/domain/repositories/exports_repository.dart';

/// Lists export jobs, newest first (`GET /exports`).
final class ListExports implements UseCase<Paged<ExportJob>, PageRequest> {
  const ListExports(this._repository);

  final ExportsRepository _repository;

  @override
  FutureEither<Paged<ExportJob>> call(PageRequest params) =>
      _repository.listExports(params);
}
