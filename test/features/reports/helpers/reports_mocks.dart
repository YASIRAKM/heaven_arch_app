import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/reports/data/datasources/exports_remote_data_source.dart';
import 'package:heavens_architecture/features/reports/data/datasources/report_lookup_remote_data_source.dart';
import 'package:heavens_architecture/features/reports/data/datasources/reports_remote_data_source.dart';
import 'package:heavens_architecture/features/reports/data/models/export_request_model.dart';
import 'package:heavens_architecture/features/reports/data/models/share_link_model.dart';
import 'package:heavens_architecture/features/reports/domain/entities/export_request.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_enums.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_lookup.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_query.dart';
import 'package:heavens_architecture/features/reports/domain/entities/share_link.dart';
import 'package:heavens_architecture/features/reports/domain/repositories/exports_repository.dart';
import 'package:heavens_architecture/features/reports/domain/repositories/report_lookup_repository.dart';
import 'package:heavens_architecture/features/reports/domain/repositories/reports_repository.dart';
import 'package:mocktail/mocktail.dart';

class MockReportsRepository extends Mock implements ReportsRepository {}

class MockExportsRepository extends Mock implements ExportsRepository {}

class MockReportLookupRepository extends Mock
    implements ReportLookupRepository {}

class MockReportsRemoteDataSource extends Mock
    implements ReportsRemoteDataSource {}

class MockExportsRemoteDataSource extends Mock
    implements ExportsRemoteDataSource {}

class MockReportLookupRemoteDataSource extends Mock
    implements ReportLookupRemoteDataSource {}

/// Fallbacks for `any()` on the reports parameter types.
void registerReportsFallbacks() {
  registerFallbackValue(const ReportQuery());
  registerFallbackValue(const StatementParams(subjectId: 'x'));
  registerFallbackValue(const PageRequest());
  registerFallbackValue(
    const ExportRequest(
      reportType: ExportReportType.dashboard,
      format: ExportFormat.pdf,
    ),
  );
  registerFallbackValue(
    const ExportRequestModel(reportType: 'Dashboard', format: 'Pdf'),
  );
  registerFallbackValue(const ShareRequest(exportId: 'x'));
  registerFallbackValue(const ShareRequestModel(exportId: 'x'));
  registerFallbackValue(
    const ReportLookupQuery(kind: ReportLookupKind.client),
  );
  registerFallbackValue(IdempotencyKey('fallback-key'));
}
