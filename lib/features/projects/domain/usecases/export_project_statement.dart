import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_statement_export.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_statement_export_request.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/project_workspace_repository.dart';

/// Exports the project statement (ledger and totals by kind) as a file
/// through `POST /exports`. Mirrors `ExportRequestValidator`'s range check
/// (`to` on or after `from`); the server decides everything else.
final class ExportProjectStatement
    implements UseCase<ProjectStatementExport, ProjectStatementExportRequest> {
  const ExportProjectStatement(this._repository);

  final ProjectWorkspaceRepository _repository;

  @override
  FutureEither<ProjectStatementExport> call(
    ProjectStatementExportRequest params,
  ) async {
    final from = params.from;
    final to = params.to;
    if (from != null && to != null && to.isBefore(from)) {
      return const Left(
        Failure.validation(
          message: "'To' must be on or after 'From'.",
          fields: {
            'to': ["'To' must be on or after 'From'."],
          },
        ),
      );
    }
    return _repository.exportStatement(params);
  }
}
