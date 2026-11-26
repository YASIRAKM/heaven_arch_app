import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_ledger.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_records.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_statement_export.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_statement_export_request.dart';

/// Read-only views of one project's ledger and source records for the
/// project workspace tabs, and the ledger's statement export.
abstract interface class ProjectWorkspaceRepository {
  FutureEither<ProjectLedger> getLedger({
    required String projectId,
    DateTime? from,
    DateTime? to,
  });

  FutureEither<List<ProjectQuotation>> listQuotations(String projectId);

  FutureEither<Paged<ProjectBill>> listBills({
    required String projectId,
    required int page,
  });

  /// Owner and Administrator only.
  FutureEither<List<ProjectSettlement>> listSettlements(String projectId);

  /// Live calculation from the ledger; nothing is saved. Owner and
  /// Administrator only.
  FutureEither<ProjectSettlement> getSettlementPreview(String projectId);

  /// `POST /exports` with `reportType=ProjectStatement` (any member,
  /// idempotent). Creates a file; changes no business record.
  FutureEither<ProjectStatementExport> exportStatement(
    ProjectStatementExportRequest request,
  );
}
