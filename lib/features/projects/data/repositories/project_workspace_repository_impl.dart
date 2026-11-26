import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/data/datasources/projects_remote_data_source.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_ledger.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_records.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_statement_export.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_statement_export_request.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/project_workspace_repository.dart';

final class ProjectWorkspaceRepositoryImpl
    implements ProjectWorkspaceRepository {
  const ProjectWorkspaceRepositoryImpl(this._remote);

  final ProjectsRemoteDataSource _remote;

  @override
  FutureEither<ProjectLedger> getLedger({
    required String projectId,
    DateTime? from,
    DateTime? to,
  }) => guard(
    () async =>
        (await _remote.getLedger(projectId, from: from, to: to)).toEntity(),
  );

  @override
  FutureEither<List<ProjectQuotation>> listQuotations(String projectId) =>
      guard(
        () async => [
          for (final m in await _remote.listQuotations(projectId)) m.toEntity(),
        ],
      );

  @override
  FutureEither<Paged<ProjectBill>> listBills({
    required String projectId,
    required int page,
  }) => guard(
    () async => (await _remote.listBills(
      projectId,
      page: page,
    )).map((m) => m.toEntity()),
  );

  @override
  FutureEither<List<ProjectSettlement>> listSettlements(String projectId) =>
      guard(
        () async => [
          for (final m in await _remote.listSettlements(projectId))
            m.toEntity(),
        ],
      );

  @override
  FutureEither<ProjectSettlement> getSettlementPreview(String projectId) =>
      guard(
        () async => (await _remote.getSettlementPreview(projectId)).toEntity(),
      );

  @override
  FutureEither<ProjectStatementExport> exportStatement(
    ProjectStatementExportRequest request,
  ) => guard(
    () async => (await _remote.exportStatement(request)).toEntity(),
  );
}
