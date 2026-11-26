import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/reports/domain/entities/export_job.dart';
import 'package:heavens_architecture/features/reports/domain/entities/export_request.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_enums.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_lookup.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_query.dart';
import 'package:heavens_architecture/features/reports/domain/entities/share_link.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_family.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_result.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/export_action_controller.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/export_history_controller.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/report_lookup_controller.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/report_mutation.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/report_preview_controller.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/reports_providers.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/share_action_controller.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/share_links_controller.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/reports_fixtures.dart';
import '../../helpers/reports_mocks.dart';

void main() {
  late MockReportsRepository reports;
  late MockExportsRepository exports;
  late MockReportLookupRepository lookups;

  setUpAll(registerReportsFallbacks);

  setUp(() {
    reports = MockReportsRepository();
    exports = MockExportsRepository();
    lookups = MockReportLookupRepository();
  });

  ProviderContainer container() => ProviderContainer.test(
    overrides: [
      reportsRepositoryProvider.overrideWithValue(reports),
      exportsRepositoryProvider.overrideWithValue(exports),
      reportLookupRepositoryProvider.overrideWithValue(lookups),
    ],
  );

  Paged<ExportJob> pageOf(List<ExportJob> jobs) => Paged(
    items: jobs,
    page: 1,
    pageSize: 25,
    totalCount: jobs.length,
    totalPages: 1,
  );

  group('ReportPreviewController', () {
    test('loads a profit and loss report', () async {
      when(
        () => reports.profitLoss(any()),
      ).thenAnswer((_) async => Right(profitLossReport()));
      final c = container();
      const request = ReportPreviewRequest(family: ReportFamily.profitLoss);

      expect(
        c.read(reportPreviewControllerProvider(request)).isLoading,
        isTrue,
      );
      final result = await c.read(
        reportPreviewControllerProvider(request).future,
      );

      expect(result, isA<ProfitLossResult>());
    });

    test('sends the project statement subject from the query', () async {
      when(
        () => reports.projectStatement(any()),
      ).thenAnswer((_) async => Right(projectStatement()));
      final c = container();
      const request = ReportPreviewRequest(
        family: ReportFamily.projectStatement,
        query: ReportQuery(projectId: projectId),
      );

      final result = await c.read(
        reportPreviewControllerProvider(request).future,
      );

      expect(result.meta.filters['projectId'], projectId);
      final params = verify(
        () => reports.projectStatement(captureAny()),
      ).captured.single;
      expect(
        params,
        const StatementParams(
          subjectId: projectId,
          query: ReportQuery(projectId: projectId),
        ),
      );
    });

    test('reports a failure as an error from one request', () async {
      when(() => reports.payroll(any())).thenAnswer(
        (_) async => const Left(Failure.forbidden(message: 'No')),
      );
      final c = container();
      const request = ReportPreviewRequest(family: ReportFamily.payroll);
      final sub = c.listen(reportPreviewControllerProvider(request), (_, _) {});
      addTearDown(sub.close);

      await expectLater(
        c.read(reportPreviewControllerProvider(request).future),
        throwsA(isA<ForbiddenFailure>()),
      );

      expect(sub.read().error, isA<ForbiddenFailure>());
      verify(() => reports.payroll(any())).called(1);
    });

    test(
      'fails a vendor statement without a vendor and sends nothing',
      () async {
        final c = container();
        const request = ReportPreviewRequest(
          family: ReportFamily.vendorStatement,
        );

        await expectLater(
          c.read(reportPreviewControllerProvider(request).future),
          throwsA(isA<ValidationFailure>()),
        );
        verifyNever(() => reports.vendorStatement(any()));
      },
    );
  });

  group('ExportHistoryController', () {
    test('loads the requested page', () async {
      when(
        () => exports.listExports(const PageRequest(page: 2)),
      ).thenAnswer((_) async => Right(pageOf([exportJob()])));
      final c = container();

      final page = await c.read(exportHistoryControllerProvider(2).future);

      expect(page.items.single.id, exportId);
    });

    test('reports a network failure', () async {
      when(
        () => exports.listExports(any()),
      ).thenAnswer((_) async => const Left(Failure.network()));
      final c = container();

      await expectLater(
        c.read(exportHistoryControllerProvider(1).future),
        throwsA(isA<NetworkFailure>()),
      );
    });
  });

  group('ShareLinksController', () {
    test('loads the links', () async {
      when(
        () => exports.listShares(),
      ).thenAnswer((_) async => Right([shareLink()]));
      final c = container();

      final links = await c.read(shareLinksControllerProvider.future);

      expect(links.single.id, shareId);
    });
  });

  group('ReportLookupController', () {
    test('loads projects for one client', () async {
      const query = ReportLookupQuery(
        kind: ReportLookupKind.project,
        clientId: 'c1',
      );
      when(
        () => lookups.options(query),
      ).thenAnswer((_) async => const Right(projectLookup));
      final c = container();

      final options = await c.read(
        reportLookupControllerProvider(query).future,
      );

      expect(options, projectLookup);
    });
  });

  group('ExportActionController', () {
    const request = ExportRequest(
      reportType: ExportReportType.dashboard,
      format: ExportFormat.pdf,
    );
    final key = IdempotencyKey('key-1');

    test('goes running then done and refreshes the history', () async {
      when(
        () => exports.createExport(request, idempotencyKey: key),
      ).thenAnswer((_) async => Right(exportJob()));
      when(
        () => exports.listExports(any()),
      ).thenAnswer((_) async => Right(pageOf(const [])));
      final c = container();
      final history = c.listen(exportHistoryControllerProvider(1), (_, _) {});
      addTearDown(history.close);
      await c.read(exportHistoryControllerProvider(1).future);
      final sub = c.listen(exportActionControllerProvider, (_, _) {});
      addTearDown(sub.close);

      final pending = c
          .read(exportActionControllerProvider.notifier)
          .create(request, idempotencyKey: key);
      expect(sub.read(), const ReportMutationRunning<ExportJob>());
      await pending;

      expect(sub.read(), ReportMutationDone<ExportJob>(exportJob()));
      await c.read(exportHistoryControllerProvider(1).future);
      verify(() => exports.listExports(any())).called(2);
    });

    test('keeps the failure for the form', () async {
      const conflict = Failure.conflict(
        message: 'Key reused',
        code: 'IDEMPOTENCY_CONFLICT',
      );
      when(
        () => exports.createExport(request, idempotencyKey: key),
      ).thenAnswer((_) async => const Left(conflict));
      final c = container();
      final sub = c.listen(exportActionControllerProvider, (_, _) {});
      addTearDown(sub.close);

      await c
          .read(exportActionControllerProvider.notifier)
          .create(request, idempotencyKey: key);

      expect(sub.read().failure, conflict);
    });
  });

  group('ExportLinkController', () {
    test('fetches a fresh link', () async {
      when(
        () => exports.getExport(exportId),
      ).thenAnswer((_) async => Right(exportJob()));
      final c = container();
      final sub = c.listen(exportLinkControllerProvider, (_, _) {});
      addTearDown(sub.close);

      await c.read(exportLinkControllerProvider.notifier).refresh(exportId);

      expect(sub.read(), isA<ReportMutationDone<ExportJob>>());
    });
  });

  group('share mutations', () {
    test('create share invalidates the share list', () async {
      const shareRequest = ShareRequest(exportId: exportId, expiresInHours: 24);
      when(
        () => exports.createShare(shareRequest),
      ).thenAnswer((_) async => Right(shareLink()));
      when(
        () => exports.listShares(),
      ).thenAnswer((_) async => Right([shareLink()]));
      final c = container();
      final list = c.listen(shareLinksControllerProvider, (_, _) {});
      addTearDown(list.close);
      await c.read(shareLinksControllerProvider.future);
      final sub = c.listen(shareActionControllerProvider, (_, _) {});
      addTearDown(sub.close);

      await c.read(shareActionControllerProvider.notifier).create(shareRequest);

      expect(sub.read(), isA<ReportMutationDone<ShareLink>>());
      await c.read(shareLinksControllerProvider.future);
      verify(() => exports.listShares()).called(2);
    });

    test('revoke reports the failure and keeps the list', () async {
      when(() => exports.revokeShare(shareId)).thenAnswer(
        (_) async => const Left(Failure.forbidden(message: 'No')),
      );
      final c = container();
      final sub = c.listen(revokeShareControllerProvider, (_, _) {});
      addTearDown(sub.close);

      await c.read(revokeShareControllerProvider.notifier).revoke(shareId);

      expect(sub.read().failure, isA<ForbiddenFailure>());
    });

    test('revoke success returns the id', () async {
      when(
        () => exports.revokeShare(shareId),
      ).thenAnswer((_) async => const Right(null));
      when(() => exports.listShares()).thenAnswer((_) async => const Right([]));
      final c = container();
      final sub = c.listen(revokeShareControllerProvider, (_, _) {});
      addTearDown(sub.close);

      await c.read(revokeShareControllerProvider.notifier).revoke(shareId);

      expect(sub.read(), const ReportMutationDone<String>(shareId));
    });
  });
}
