import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/reports/domain/entities/export_job.dart';
import 'package:heavens_architecture/features/reports/domain/entities/export_request.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_enums.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_lookup.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_query.dart';
import 'package:heavens_architecture/features/reports/domain/entities/share_link.dart';
import 'package:heavens_architecture/features/reports/presentation/models/reports_copy.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/reports_fixtures.dart';
import '../../helpers/reports_mocks.dart';
import '../../helpers/reports_router.dart';

void main() {
  late MockReportsRepository reports;
  late MockExportsRepository exports;
  late MockReportLookupRepository lookups;

  setUpAll(registerReportsFallbacks);

  setUp(() {
    reports = MockReportsRepository();
    exports = MockExportsRepository();
    lookups = MockReportLookupRepository();
    when(() => lookups.options(any())).thenAnswer((invocation) async {
      final query = invocation.positionalArguments.first as ReportLookupQuery;
      return Right<Failure, ReportLookupResult>(
        query.kind == ReportLookupKind.project ? projectLookup : clientLookup,
      );
    });
    when(
      () => reports.profitLoss(any()),
    ).thenAnswer((_) async => Right(profitLossReport()));
    when(() => exports.listExports(any())).thenAnswer(
      (_) async => Right(
        Paged<ExportJob>(
          items: [exportJob()],
          page: 1,
          pageSize: 25,
          totalCount: 1,
          totalPages: 1,
        ),
      ),
    );
    when(
      () => exports.listShares(),
    ).thenAnswer((_) async => Right<Failure, List<ShareLink>>([shareLink()]));
  });

  Future<GoRouter> pump(
    WidgetTester tester,
    String location, {
    UserRole? role = UserRole.owner,
    Size size = const Size(1280, 900),
  }) => pumpReportsRoutes(
    tester,
    location: location,
    reports: reports,
    exports: exports,
    lookups: lookups,
    role: role,
    size: size,
  );

  group('catalogue', () {
    for (final size in const [Size(400, 2400), Size(1280, 2400)]) {
      testWidgets('Owner sees every family and the share tab at '
          '${size.width.toInt()} wide', (tester) async {
        await pump(tester, '/money/reports', size: size);

        expect(find.text('Report catalogue'), findsOneWidget);
        expect(find.text('Share links'), findsOneWidget);
        // The last family; compact cards are tall, so scroll to it.
        await tester.dragUntilVisible(
          find.text('Business summary'),
          find.byType(NestedScrollView),
          const Offset(0, -300),
        );
        expect(find.text('Business summary'), findsWidgets);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('Viewer sees only any-member reports and no share tab', (
      tester,
    ) async {
      await pump(tester, '/money/reports', role: UserRole.viewer);

      expect(find.text('Client / project ledger'), findsWidgets);
      expect(find.text('Profit & loss'), findsWidgets);
      expect(find.text('Vendor statement'), findsNothing);
      expect(find.text('Share links'), findsNothing);
    });

    testWidgets('a hidden family deep link falls back to the catalogue', (
      tester,
    ) async {
      await pump(
        tester,
        '/money/reports?report=payroll',
        role: UserRole.viewer,
      );

      expect(find.text('Report catalogue'), findsOneWidget);
      verifyNever(() => reports.payroll(any()));
    });

    testWidgets('Open preview goes to the preview URL', (tester) async {
      final router = await pump(tester, '/money/reports?group=money');

      await tester.tap(find.text('Open preview').first);
      await tester.pumpAndSettle();

      expect(
        locationOf(router),
        startsWith('/money/reports?report='),
      );
    });
  });

  group('preview', () {
    testWidgets('a deep link loads the report with its period', (
      tester,
    ) async {
      await pump(
        tester,
        '/money/reports?report=profitLoss&from=2026-10-01&to=2026-10-31',
      );

      expect(
        find.text(ReportsCopy.previewEyebrow.toUpperCase()),
        findsOneWidget,
      );
      expect(find.text('Period and sources'), findsOneWidget);
      final query =
          verify(() => reports.profitLoss(captureAny())).captured.single
              as ReportQuery;
      expect(query.from, DateTime.utc(2026, 10));
      expect(query.to, DateTime.utc(2026, 10, 31));
    });

    testWidgets('asks for a project before loading a statement', (
      tester,
    ) async {
      await pump(
        tester,
        '/money/reports?report=projectStatement',
        size: const Size(400, 900),
      );

      expect(
        find.text('This report needs a project. Pick one above to load it.'),
        findsOneWidget,
      );
      verifyNever(() => reports.projectStatement(any()));
    });

    testWidgets('Viewer must choose a project for profit and loss', (
      tester,
    ) async {
      await pump(
        tester,
        '/money/reports?report=profitLoss',
        role: UserRole.viewer,
      );

      expect(
        find.text('This report needs a project. Pick one above to load it.'),
        findsOneWidget,
      );
      verifyNever(() => reports.profitLoss(any()));
    });

    testWidgets('an invalid period is shown and not sent', (tester) async {
      await pump(
        tester,
        '/money/reports?report=profitLoss&from=2026-10-31&to=2026-10-01',
      );

      expect(find.text("'from' must be on or before 'to'."), findsOneWidget);
      verifyNever(() => reports.profitLoss(any()));
    });

    testWidgets('exports with the preview filters and shows the result', (
      tester,
    ) async {
      when(
        () => exports.createExport(
          any(),
          idempotencyKey: any(named: 'idempotencyKey'),
        ),
      ).thenAnswer((_) async => Right(exportJob()));
      await pump(tester, '/money/reports?report=profitLoss&from=2026-10-01');

      await tester.tap(find.text('Export'));
      await tester.pumpAndSettle();
      expect(find.byType(RecordFormDialog), findsOneWidget);
      await tester.tap(find.text('Create export'));
      await tester.pumpAndSettle();

      final request =
          verify(
                () => exports.createExport(
                  captureAny(),
                  idempotencyKey: any(named: 'idempotencyKey'),
                ),
              ).captured.single
              as ExportRequest;
      expect(request.reportType, ExportReportType.profitLoss);
      expect(request.format, ExportFormat.pdf);
      expect(request.from, DateTime.utc(2026, 10));
      expect(find.byType(RecordFormDialog), findsNothing);
      expect(find.text('Export ready'), findsOneWidget);
      expect(
        find.text('https://api.example.com/api/v1/files/6302518b?token=abc'),
        findsOneWidget,
      );
    });

    testWidgets('a client without a project warns the figures are '
        'business-wide, in the preview and the export form', (tester) async {
      await pump(
        tester,
        '/money/reports?report=profitLoss&clientId=${clientOptions.first.id}',
      );

      const notice =
          'These figures are business-wide until you choose a project. '
          'The client only narrows the project list.';
      expect(find.text(notice), findsOneWidget);
      final query =
          verify(() => reports.profitLoss(captureAny())).captured.single
              as ReportQuery;
      expect(query.projectId, isNull);

      await tester.tap(find.text('Export'));
      await tester.pumpAndSettle();
      expect(find.textContaining(notice), findsWidgets);
    });

    testWidgets('no client notice once a project is chosen', (tester) async {
      await pump(
        tester,
        '/money/reports?report=profitLoss'
        '&clientId=${clientOptions.first.id}&projectId=$projectId',
      );

      expect(
        find.textContaining('The client only narrows the project list.'),
        findsNothing,
      );
    });

    testWidgets('typing in a picker searches the server after a pause', (
      tester,
    ) async {
      await pump(tester, '/money/reports?report=vendorStatement');

      await tester.enterText(
        find.descendant(
          of: find.byType(DropdownMenu<String>),
          matching: find.byType(TextField),
        ),
        'sri',
      );
      await tester.pump(const Duration(milliseconds: 100));
      verifyNever(
        () => lookups.options(
          const ReportLookupQuery(kind: ReportLookupKind.vendor, search: 'sri'),
        ),
      );
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pumpAndSettle();

      verify(
        () => lookups.options(
          const ReportLookupQuery(kind: ReportLookupKind.vendor, search: 'sri'),
        ),
      ).called(1);
    });

    testWidgets('a failed export keeps the form open with the message', (
      tester,
    ) async {
      when(
        () => exports.createExport(
          any(),
          idempotencyKey: any(named: 'idempotencyKey'),
        ),
      ).thenAnswer(
        (_) async => const Left(Failure.rateLimited(message: 'Slow down')),
      );
      await pump(tester, '/money/reports?report=profitLoss');

      await tester.tap(find.text('Export'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Create export'));
      await tester.pumpAndSettle();

      expect(find.byType(RecordFormDialog), findsOneWidget);
      expect(find.textContaining('Slow down'), findsOneWidget);
    });
  });

  group('export history', () {
    testWidgets('Get link fetches a fresh link and shows it', (tester) async {
      when(
        () => exports.getExport(exportId),
      ).thenAnswer((_) async => Right(exportJob()));
      await pump(tester, '/money/reports?view=exports');

      await tester.tap(find.text('Get link').first);
      await tester.pumpAndSettle();

      verify(() => exports.getExport(exportId)).called(1);
      expect(find.text('Export ready'), findsOneWidget);
    });
  });

  group('share links', () {
    testWidgets('Viewer is sent to the catalogue', (tester) async {
      await pump(tester, '/money/reports?view=shares', role: UserRole.viewer);

      expect(find.text('Report catalogue'), findsOneWidget);
      verifyNever(() => exports.listShares());
    });

    testWidgets('Owner revokes a link after confirming', (tester) async {
      when(
        () => exports.revokeShare(shareId),
      ).thenAnswer((_) async => const Right(null));
      await pump(tester, '/money/reports?view=shares');

      await tester.tap(find.text('Manage').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Revoke link'));
      await tester.pumpAndSettle();
      expect(find.text('Revoke share link'), findsOneWidget);
      await tester.tap(find.text('Revoke link').last);
      await tester.pumpAndSettle();

      verify(() => exports.revokeShare(shareId)).called(1);
      expect(find.text('Share link revoked'), findsOneWidget);
      verify(() => exports.listShares()).called(2);
    });
  });
}
