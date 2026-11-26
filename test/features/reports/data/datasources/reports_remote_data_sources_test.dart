import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/network/api_request_options.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/reports/data/datasources/exports_remote_data_source.dart';
import 'package:heavens_architecture/features/reports/data/datasources/report_lookup_remote_data_source.dart';
import 'package:heavens_architecture/features/reports/data/datasources/reports_remote_data_source.dart';
import 'package:heavens_architecture/features/reports/data/models/export_request_model.dart';
import 'package:heavens_architecture/features/reports/data/models/share_link_model.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_lookup.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_query.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/mocks.dart';
import '../../fixtures/reports_fixtures.dart';

// The three report data sources share one API mock, so they are tested in
// one file: paths, query parameters, the idempotency header and parsing.
void main() {
  late MockApiClient api;

  setUp(() => api = MockApiClient());

  void stubGet(String path, Object? body) => when(
    () => api.get<Object?>(
      path,
      queryParameters: any(named: 'queryParameters'),
      options: any(named: 'options'),
    ),
  ).thenAnswer((_) async => body);

  Map<String, dynamic>? capturedQuery(String path) =>
      verify(
            () => api.get<Object?>(
              path,
              queryParameters: captureAny(named: 'queryParameters'),
              options: any(named: 'options'),
            ),
          ).captured.single
          as Map<String, dynamic>?;

  group('ReportsRemoteDataSourceImpl', () {
    late ReportsRemoteDataSourceImpl source;

    setUp(() => source = ReportsRemoteDataSourceImpl(api));

    test('dashboard sends the period', () async {
      stubGet('reports/dashboard', envelope(dashboardJson()));

      final model = await source.dashboard(
        ReportQuery(
          from: DateTime.utc(2026, 10),
          to: DateTime.utc(2026, 10, 31),
        ),
      );

      expect(model.activeProjects, 4);
      expect(capturedQuery('reports/dashboard'), {
        'from': '2026-10-01',
        'to': '2026-10-31',
      });
    });

    test('project statement puts the project in the path only', () async {
      const path = 'reports/projects/$projectId/statement';
      stubGet(path, envelope(projectStatementJson()));

      await source.projectStatement(
        const StatementParams(
          subjectId: projectId,
          query: ReportQuery(projectId: projectId),
        ),
      );

      expect(capturedQuery(path), isEmpty);
    });

    test('vendor statement uses the vendor path', () async {
      const path = 'reports/vendors/$vendorId/statement';
      stubGet(path, envelope(vendorStatementJson()));

      final model = await source.vendorStatement(
        const StatementParams(subjectId: vendorId),
      );

      expect(model.vendor.id, vendorId);
    });

    test('payroll sends employeeId', () async {
      stubGet('reports/payroll', envelope(payrollJson()));

      await source.payroll(const ReportQuery(employeeId: 'e1'));

      expect(capturedQuery('reports/payroll'), {'employeeId': 'e1'});
    });

    test('vehicles sends vehicleId and projectId', () async {
      stubGet('reports/vehicles', envelope(vehiclesJson()));

      await source.vehicles(
        const ReportQuery(vehicleId: 'v1', projectId: 'p1'),
      );

      expect(capturedQuery('reports/vehicles'), {
        'vehicleId': 'v1',
        'projectId': 'p1',
      });
    });

    test('cashbook sends accountId', () async {
      stubGet('reports/cashbook', envelope(cashbookJson()));

      await source.cashbook(const ReportQuery(accountId: 'a1'));

      expect(capturedQuery('reports/cashbook'), {'accountId': 'a1'});
    });

    test('profit and loss parses the report', () async {
      stubGet('reports/profit-loss', envelope(profitLossJson()));

      final model = await source.profitLoss(const ReportQuery());

      expect(model.revenue, hasLength(2));
    });

    test('lets ServerException through', () async {
      when(
        () => api.get<Object?>(
          'reports/payroll',
          queryParameters: any(named: 'queryParameters'),
          options: any(named: 'options'),
        ),
      ).thenThrow(
        const ServerException('No', code: 'FORBIDDEN', statusCode: 403),
      );

      expect(
        () => source.payroll(const ReportQuery()),
        throwsA(isA<ServerException>()),
      );
    });
  });

  group('ExportsRemoteDataSourceImpl', () {
    late ExportsRemoteDataSourceImpl source;

    setUp(() => source = ExportsRemoteDataSourceImpl(api));

    test('createExport posts the body with the idempotency key', () async {
      final key = IdempotencyKey('key-1');
      when(
        () => api.post<Object?>(
          'exports',
          data: any(named: 'data'),
          options: any(named: 'options'),
        ),
      ).thenAnswer((_) async => envelope(exportJobJson()));

      final model = await source.createExport(
        ExportRequestModel.fromJson(exportRequestJson()),
        idempotencyKey: key,
      );

      expect(model.id, exportId);
      final captured = verify(
        () => api.post<Object?>(
          'exports',
          data: captureAny(named: 'data'),
          options: captureAny(named: 'options'),
        ),
      ).captured;
      expect(captured[0], exportRequestJson());
      expect((captured[1] as ApiRequestOptions).idempotencyKey, key);
    });

    test('listExports sends paging only and parses the page', () async {
      stubGet('exports', pagedEnvelope([exportJobJson()], page: 2));

      final page = await source.listExports(
        const PageRequest(page: 2, search: 'ignored'),
      );

      expect(page.items.single.id, exportId);
      expect(capturedQuery('exports'), {'page': 2, 'pageSize': 25});
    });

    test('getExport reads one job', () async {
      stubGet('exports/$exportId', envelope(exportJobJson()));

      expect((await source.getExport(exportId)).id, exportId);
    });

    test('listShares parses the plain array', () async {
      stubGet('shares', envelope([shareJson()]));

      expect((await source.listShares()).single.id, shareId);
    });

    test('listShares rejects a malformed body', () async {
      stubGet('shares', envelope({'not': 'a list'}));

      expect(source.listShares, throwsA(isA<ServerException>()));
    });

    test('createShare posts the request', () async {
      when(
        () => api.post<Object?>('shares', data: any(named: 'data')),
      ).thenAnswer((_) async => envelope(shareJson()));

      final model = await source.createShare(
        const ShareRequestModel(exportId: 'e1', expiresInHours: 24),
      );

      expect(model.id, shareId);
    });

    test('revokeShare deletes the share', () async {
      when(
        () => api.delete<Object?>('shares/$shareId'),
      ).thenAnswer((_) async => null);

      await source.revokeShare(shareId);

      verify(() => api.delete<Object?>('shares/$shareId')).called(1);
    });
  });

  group('ReportLookupRemoteDataSourceImpl', () {
    late ReportLookupRemoteDataSourceImpl source;

    setUp(() => source = ReportLookupRemoteDataSourceImpl(api));

    test('projects ask for 200 of one client, archived included', () async {
      stubGet(
        'projects',
        pagedEnvelope([
          {
            'id': projectId,
            'name': 'Villa',
            'clientName': 'Rahul',
            'isArchived': true,
          },
        ]),
      );

      final options = await source.options(
        const ReportLookupQuery(kind: ReportLookupKind.project, clientId: 'c1'),
      );

      expect(options.items.single.label, 'Villa');
      expect(options.items.single.isArchived, isTrue);
      expect(capturedQuery('projects'), {
        'page': 1,
        'pageSize': 200,
        'clientId': 'c1',
        'includeArchived': 'true',
      });
    });

    test('sends the typed text as the server search', () async {
      stubGet(
        'vendors',
        pagedEnvelope([
          {'id': 'v1', 'name': 'Sri Traders', 'category': 'Cement'},
        ]),
      );

      await source.options(
        const ReportLookupQuery(kind: ReportLookupKind.vendor, search: ' sri '),
      );

      expect(capturedQuery('vendors'), {
        'page': 1,
        'pageSize': 200,
        'search': 'sri',
        'includeArchived': 'true',
      });
    });

    test('employees and vehicles do not send includeArchived', () async {
      stubGet(
        'employees',
        pagedEnvelope([
          {'id': 'e1', 'fullName': 'Ravi', 'role': 'Mason'},
        ]),
      );

      await source.options(
        const ReportLookupQuery(kind: ReportLookupKind.employee),
      );

      expect(capturedQuery('employees'), {'page': 1, 'pageSize': 200});
    });

    test('cash accounts read the unpaged list', () async {
      stubGet(
        'cash-accounts',
        envelope([
          {'id': 'a1', 'name': 'Bank', 'type': 'Bank'},
        ]),
      );

      final options = await source.options(
        const ReportLookupQuery(kind: ReportLookupKind.account),
      );

      expect(options.items.single.detail, 'Bank');
      expect(options.totalCount, 1);
    });
  });
}
