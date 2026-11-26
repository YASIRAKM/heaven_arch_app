import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/api_error_codes.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/reports/data/models/dashboard_report_model.dart';
import 'package:heavens_architecture/features/reports/data/models/export_job_model.dart';
import 'package:heavens_architecture/features/reports/data/models/export_request_model.dart';
import 'package:heavens_architecture/features/reports/data/models/profit_loss_report_model.dart';
import 'package:heavens_architecture/features/reports/data/models/project_statement_model.dart';
import 'package:heavens_architecture/features/reports/data/models/report_lookup_option_model.dart';
import 'package:heavens_architecture/features/reports/data/models/share_link_model.dart';
import 'package:heavens_architecture/features/reports/data/repositories/exports_repository_impl.dart';
import 'package:heavens_architecture/features/reports/data/repositories/report_lookup_repository_impl.dart';
import 'package:heavens_architecture/features/reports/data/repositories/reports_repository_impl.dart';
import 'package:heavens_architecture/features/reports/domain/entities/export_request.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_enums.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_lookup.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_query.dart';
import 'package:heavens_architecture/features/reports/domain/entities/share_link.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/reports_fixtures.dart';
import '../../helpers/reports_mocks.dart';

ServerException _server(String code, int status) =>
    ServerException('Server says no', code: code, statusCode: status);

void main() {
  setUpAll(registerReportsFallbacks);

  group('ReportsRepositoryImpl', () {
    late MockReportsRemoteDataSource remote;
    late ReportsRepositoryImpl repository;

    setUp(() {
      remote = MockReportsRemoteDataSource();
      repository = ReportsRepositoryImpl(remote);
    });

    test('returns the dashboard entity', () async {
      when(() => remote.dashboard(any())).thenAnswer(
        (_) async => DashboardReportModel.fromJson(dashboardJson()),
      );

      final result = await repository.dashboard(const ReportQuery());

      expect(result.getRight().toNullable(), dashboardReport());
    });

    test('returns the project statement entity', () async {
      when(() => remote.projectStatement(any())).thenAnswer(
        (_) async => ProjectStatementModel.fromJson(projectStatementJson()),
      );

      final result = await repository.projectStatement(
        const StatementParams(subjectId: projectId),
      );

      expect(result.getRight().toNullable(), projectStatement());
    });

    test('returns the profit and loss entity', () async {
      when(() => remote.profitLoss(any())).thenAnswer(
        (_) async => ProfitLossReportModel.fromJson(profitLossJson()),
      );

      final result = await repository.profitLoss(const ReportQuery());

      expect(result.getRight().toNullable(), profitLossReport());
    });

    final cases = <(String, AppException, Matcher)>[
      (
        'VALIDATION_ERROR',
        _server(ApiErrorCodes.validation, 400),
        isA<ValidationFailure>(),
      ),
      (
        'FORBIDDEN',
        _server(ApiErrorCodes.forbidden, 403),
        isA<ForbiddenFailure>(),
      ),
      (
        'NOT_FOUND',
        _server(ApiErrorCodes.notFound, 404),
        isA<NotFoundFailure>(),
      ),
      ('network', const NetworkException('offline'), isA<NetworkFailure>()),
    ];
    for (final (name, exception, type) in cases) {
      test('maps $name to its failure', () async {
        when(() => remote.profitLoss(any())).thenThrow(exception);

        final result = await repository.profitLoss(const ReportQuery());

        expect(result.getLeft().toNullable(), type);
      });
    }
  });

  group('ExportsRepositoryImpl', () {
    late MockExportsRemoteDataSource remote;
    late ExportsRepositoryImpl repository;
    final key = IdempotencyKey('key-1');
    const request = ExportRequest(
      reportType: ExportReportType.projectStatement,
      format: ExportFormat.xlsx,
      projectId: projectId,
    );

    setUp(() {
      remote = MockExportsRemoteDataSource();
      repository = ExportsRepositoryImpl(remote);
    });

    test('createExport sends the wire request with the key', () async {
      when(
        () => remote.createExport(any(), idempotencyKey: key),
      ).thenAnswer((_) async => ExportJobModel.fromJson(exportJobJson()));

      final result = await repository.createExport(
        request,
        idempotencyKey: key,
      );

      expect(result.getRight().toNullable()?.status, ExportStatus.completed);
      final sent =
          verify(
                () => remote.createExport(
                  captureAny(),
                  idempotencyKey: key,
                ),
              ).captured.single
              as ExportRequestModel;
      expect(sent.reportType, 'ProjectStatement');
      expect(sent.projectId, projectId);
    });

    final writeCases = <(String, AppException, Matcher)>[
      (
        'IDEMPOTENCY_CONFLICT',
        _server(ApiErrorCodes.idempotencyConflict, 409),
        isA<ConflictFailure>(),
      ),
      (
        'RATE_LIMITED',
        _server(ApiErrorCodes.rateLimited, 429),
        isA<RateLimitedFailure>(),
      ),
      (
        'NOT_FOUND',
        _server(ApiErrorCodes.notFound, 404),
        isA<NotFoundFailure>(),
      ),
    ];
    for (final (name, exception, type) in writeCases) {
      test('createExport maps $name to its failure', () async {
        when(
          () => remote.createExport(any(), idempotencyKey: key),
        ).thenThrow(exception);

        final result = await repository.createExport(
          request,
          idempotencyKey: key,
        );

        expect(result.getLeft().toNullable(), type);
      });
    }

    test('listExports maps the page', () async {
      when(() => remote.listExports(any())).thenAnswer(
        (_) async => Paged(
          items: [ExportJobModel.fromJson(exportJobJson())],
          page: 1,
          pageSize: 25,
          totalCount: 1,
          totalPages: 1,
        ),
      );

      final result = await repository.listExports(const PageRequest());

      expect(result.getRight().toNullable()?.items.single.id, exportId);
    });

    test('createShare maps INVALID_STATE', () async {
      when(
        () => remote.createShare(any()),
      ).thenThrow(_server(ApiErrorCodes.invalidState, 409));

      final result = await repository.createShare(
        const ShareRequest(exportId: exportId),
      );

      expect(result.getLeft().toNullable(), isA<InvalidStateFailure>());
    });

    test('listShares maps every link', () async {
      when(
        () => remote.listShares(),
      ).thenAnswer((_) async => [ShareLinkModel.fromJson(shareJson())]);

      final result = await repository.listShares();

      expect(result.getRight().toNullable()?.single.id, shareId);
    });

    test('revokeShare maps FORBIDDEN', () async {
      when(
        () => remote.revokeShare(shareId),
      ).thenThrow(_server(ApiErrorCodes.forbidden, 403));

      final result = await repository.revokeShare(shareId);

      expect(result.getLeft().toNullable(), isA<ForbiddenFailure>());
    });
  });

  group('ReportLookupRepositoryImpl', () {
    test('maps options and network failures', () async {
      final remote = MockReportLookupRemoteDataSource();
      final repository = ReportLookupRepositoryImpl(remote);
      const query = ReportLookupQuery(kind: ReportLookupKind.client);
      when(() => remote.options(query)).thenAnswer(
        (_) async => const Paged(
          items: [
            ReportLookupOptionModel(id: 'c1', label: 'Rahul', isArchived: true),
          ],
          page: 1,
          pageSize: 200,
          totalCount: 340,
          totalPages: 2,
        ),
      );

      final ok = await repository.options(query);
      expect(
        ok.getRight().toNullable(),
        const ReportLookupResult(
          options: [
            ReportLookupOption(id: 'c1', label: 'Rahul', isArchived: true),
          ],
          totalCount: 340,
        ),
      );

      when(
        () => remote.options(query),
      ).thenThrow(const NetworkException('offline'));
      final failed = await repository.options(query);
      expect(failed.getLeft().toNullable(), isA<NetworkFailure>());
    });
  });
}
