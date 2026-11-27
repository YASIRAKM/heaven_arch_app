import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/reports/domain/entities/export_job.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_enums.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_lookup.dart';
import 'package:heavens_architecture/features/reports/domain/entities/share_link.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_family.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_labels.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_result.dart';
import 'package:heavens_architecture/features/reports/presentation/models/reports_route_state.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/export_history_view.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/export_result_dialog.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/report_catalogue_view.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/report_filter_bar.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/report_lookup_field.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/report_preview_view.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/share_link_dialog.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/share_links_view.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';

import '../../../../helpers/layout_matrix.dart';
import '../../../../helpers/pump_app.dart';
import '../../fixtures/reports_fixtures.dart';

const _sizes = [Size(400, 900), Size(1280, 900)];
const _listSizes = [Size(400, 2400), Size(1280, 2400)];

void _setSize(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

ModuleOptionSet<ReportsView> _views({
  ReportsView selected = ReportsView.catalogue,
  ValueChanged<ReportsView>? onChanged,
}) => ModuleOptionSet<ReportsView>(
  options: [
    for (final view in ReportsView.values)
      ModuleOption(value: view, label: view.label),
  ],
  selected: selected,
  onChanged: onChanged ?? (_) {},
);

Widget _page(Widget child) => Scaffold(body: child);

void main() {
  group('ReportCatalogueView', () {
    Widget catalogue({
      List<ReportFamily>? families,
      bool isFiltered = false,
      ValueChanged<ReportFamily>? onOpenPreview,
      ValueChanged<ReportGroup?>? onGroupChanged,
      VoidCallback? onRunPreview,
    }) => _page(
      ReportCatalogueView(
        families: families ?? ReportFamily.visible(role: UserRole.owner),
        availableCount: 7,
        views: _views(),
        group: null,
        search: '',
        isFiltered: isFiltered,
        onSearchChanged: (_) {},
        onGroupChanged: onGroupChanged ?? (_) {},
        onClearFilters: () {},
        onOpenPreview: onOpenPreview ?? (_) {},
        onRunPreview: onRunPreview ?? () {},
      ),
    );

    for (final size in _listSizes) {
      testWidgets('lists families and metrics at ${size.width.toInt()} wide', (
        tester,
      ) async {
        _setSize(tester, size);
        await tester.pumpApp(catalogue());
        await tester.pumpAndSettle();

        expect(find.text('Reports & exports'), findsWidgets);
        expect(find.text('Report families'), findsOneWidget);
        expect(find.text('Client / project ledger'), findsWidgets);
        expect(find.textContaining('Reports are read-only'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('opens the preview of a row', (tester) async {
      _setSize(tester, const Size(1280, 900));
      ReportFamily? opened;
      await tester.pumpApp(
        catalogue(
          families: const [ReportFamily.profitLoss],
          onOpenPreview: (f) => opened = f,
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open preview').first);

      expect(opened, ReportFamily.profitLoss);
    });

    testWidgets('reports a group chip and Run preview', (tester) async {
      _setSize(tester, const Size(1280, 900));
      ReportGroup? group;
      var ran = false;
      await tester.pumpApp(
        catalogue(
          onGroupChanged: (g) => group = g,
          onRunPreview: () => ran = true,
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Operations'));
      await tester.tap(find.text('Run preview').first);

      expect(group, ReportGroup.operations);
      expect(ran, isTrue);
    });

    testLayoutMatrix('the catalogue', catalogue);

    testWidgets('shows the no-match copy when filtered to nothing', (
      tester,
    ) async {
      _setSize(tester, const Size(400, 2400));
      await tester.pumpApp(catalogue(families: const [], isFiltered: true));
      await tester.pumpAndSettle();

      expect(find.text('No matching reports'), findsOneWidget);
    });
  });

  group('ExportHistoryView', () {
    Widget history(
      AsyncValue<Paged<ExportJob>> exports, {
      ValueChanged<ExportJob>? onGetLink,
      bool ownOnly = false,
    }) => _page(
      ExportHistoryView(
        exports: exports,
        views: _views(selected: ReportsView.exports),
        ownOnly: ownOnly,
        onPageChanged: (_) {},
        onRetry: () {},
        onGetLink: onGetLink ?? (_) {},
        onRunPreview: () {},
      ),
    );

    final page = Paged(
      items: [exportJob()],
      page: 1,
      pageSize: 25,
      totalCount: 1,
      totalPages: 1,
    );

    for (final size in _listSizes) {
      testWidgets(
        'shows a job with text status at ${size.width.toInt()} wide',
        (
          tester,
        ) async {
          _setSize(tester, size);
          ExportJob? asked;
          await tester.pumpApp(
            history(AsyncData(page), onGetLink: (j) => asked = j),
          );
          await tester.pumpAndSettle();

          expect(find.text('Project statement'), findsWidgets);
          expect(find.textContaining('Ready'), findsWidgets);
          await tester.tap(find.text('Get link').first);
          expect(asked?.id, exportId);
          expect(tester.takeException(), isNull);
        },
      );
    }

    testWidgets('says "Your exports" for limited roles', (tester) async {
      _setSize(tester, const Size(1280, 900));
      await tester.pumpApp(history(AsyncData(page), ownOnly: true));
      await tester.pumpAndSettle();

      expect(find.text('Your exports'), findsOneWidget);
    });

    testWidgets('shows the error state', (tester) async {
      _setSize(tester, const Size(400, 900));
      await tester.pumpApp(
        history(
          const AsyncError(Failure.network(), StackTrace.empty),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Try again'), findsOneWidget);
    });

    testWidgets('shows the empty state', (tester) async {
      _setSize(tester, const Size(400, 900));
      await tester.pumpApp(history(AsyncData(Paged<ExportJob>.empty())));
      await tester.pumpAndSettle();

      expect(find.text('No exports yet'), findsOneWidget);
    });
  });

  group('ShareLinksView', () {
    for (final size in _listSizes) {
      testWidgets('shows link state as text at ${size.width.toInt()} wide', (
        tester,
      ) async {
        _setSize(tester, size);
        ShareLink? managed;
        await tester.pumpApp(
          _page(
            ShareLinksView(
              shares: AsyncData([
                shareLink(),
                shareLink(revokedAtUtc: DateTime.utc(2026)).copyWith(id: 's2'),
              ]),
              now: DateTime.utc(2026, 10, 26),
              views: _views(selected: ReportsView.shares),
              onRetry: () {},
              onManage: (link) => managed = link,
              onRunPreview: () {},
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.textContaining('Active'), findsWidgets);
        expect(find.text('Revoked'), findsWidgets);
        await tester.tap(find.text('Manage').first);
        expect(managed, isNotNull);
        expect(tester.takeException(), isNull);
      });
    }
  });

  group('ReportPreviewView', () {
    Widget preview({
      ReportFamily family = ReportFamily.profitLoss,
      AsyncValue<ReportResult>? report,
      ReportLookupKind? missingSubject,
      bool periodInvalid = false,
      VoidCallback? onExport,
      VoidCallback? onBack,
      VoidCallback? onRetry,
      List<ReportPickerData> pickers = const [],
    }) => _page(
      ReportPreviewView(
        family: family,
        report: report,
        missingSubject: missingSubject,
        periodInvalid: periodInvalid,
        backLabel: 'reports',
        onBack: onBack ?? () {},
        onRetry: onRetry ?? () {},
        onExport: onExport,
        filters: ReportFilterBar(
          from: null,
          to: null,
          periodError: periodInvalid
              ? "'from' must be on or before 'to'."
              : null,
          onFromChanged: (_) {},
          onToChanged: (_) {},
          onClearDates: () {},
          pickers: pickers,
        ),
      ),
    );

    final results = <String, ReportResult>{
      'business summary': ReportResult.dashboard(dashboardReport()),
      'project statement': ReportResult.projectStatement(projectStatement()),
      'vendor statement': ReportResult.vendorStatement(vendorStatement()),
      'payroll': ReportResult.payroll(payrollReport()),
      'vehicles': ReportResult.vehicles(vehicleReport()),
      'cashbook': ReportResult.cashbook(cashbookReport()),
      'profit and loss': ReportResult.profitLoss(profitLossReport()),
    };

    for (final size in _sizes) {
      for (final MapEntry(key: name, value: result) in results.entries) {
        testWidgets('renders the $name at ${size.width.toInt()} wide', (
          tester,
        ) async {
          _setSize(tester, size);
          await tester.pumpApp(
            preview(report: AsyncData(result), onExport: () {}),
          );
          await tester.pumpAndSettle();

          expect(find.text('Period and sources'), findsOneWidget);
          expect(find.text('Asia/Kolkata'), findsOneWidget);
          expect(tester.takeException(), isNull);
        });
      }
    }

    testWidgets('shows inclusions and reversed entries as text', (
      tester,
    ) async {
      _setSize(tester, const Size(1280, 1400));
      await tester.pumpApp(
        preview(
          family: ReportFamily.projectStatement,
          report: AsyncData(ReportResult.projectStatement(projectStatement())),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.textContaining('all project ledger entries including reversals'),
        findsOneWidget,
      );
      await tester.scrollUntilVisible(
        find.text('Reversed'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Reversed'), findsOneWidget);
    });

    for (final MapEntry(key: name, value: result) in results.entries) {
      if (name != 'profit and loss') {
        testLayoutMatrix(
          '$name preview',
          () => preview(report: AsyncData(result), onExport: () {}),
        );
      }
    }

    testLayoutMatrix(
      'the profit and loss preview',
      () => preview(
        report: AsyncData(ReportResult.profitLoss(profitLossReport())),
        onExport: () {},
      ),
    );

    testWidgets('asks for the required record instead of loading', (
      tester,
    ) async {
      _setSize(tester, const Size(400, 900));
      await tester.pumpApp(
        preview(
          family: ReportFamily.projectStatement,
          missingSubject: ReportLookupKind.project,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Choose a project'), findsOneWidget);
    });

    testWidgets('shows the period error inline', (tester) async {
      _setSize(tester, const Size(400, 900));
      await tester.pumpApp(preview(periodInvalid: true));
      await tester.pumpAndSettle();

      expect(find.text("'from' must be on or before 'to'."), findsOneWidget);
      expect(find.text('Check the period'), findsOneWidget);
    });

    testWidgets('offers retry on a network error', (tester) async {
      _setSize(tester, const Size(1280, 900));
      var retried = false;
      await tester.pumpApp(
        preview(
          report: const AsyncError(Failure.network(), StackTrace.empty),
          onRetry: () => retried = true,
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Try again'));
      expect(retried, isTrue);
    });

    testWidgets('offers a way back when not found', (tester) async {
      _setSize(tester, const Size(1280, 900));
      var back = 0;
      await tester.pumpApp(
        preview(
          report: const AsyncError(
            Failure.notFound(message: 'Not found'),
            StackTrace.empty,
          ),
          onBack: () => back++,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Try again'), findsNothing);
      await tester.tap(find.widgetWithText(OutlinedButton, 'Back to reports'));
      expect(back, 1);
    });

    testWidgets('shows loading and disables Export without a report', (
      tester,
    ) async {
      _setSize(tester, const Size(1280, 900));
      await tester.pumpApp(preview(report: const AsyncLoading()));
      await tester.pump();

      expect(find.text('Loading report'), findsOneWidget);
      final button = tester.widget<ButtonStyleButton>(
        find.ancestor(
          of: find.text('Export'),
          matching: find.byWidgetPredicate((w) => w is ButtonStyleButton),
        ),
      );
      expect(button.onPressed, isNull);
    });

    testWidgets('shows a picker that failed to load with a retry', (
      tester,
    ) async {
      _setSize(tester, const Size(1280, 900));
      var retried = false;
      await tester.pumpApp(
        preview(
          report: AsyncData(ReportResult.profitLoss(profitLossReport())),
          pickers: [
            ReportPickerData(
              kind: ReportLookupKind.client,
              options: const AsyncError(Failure.network(), StackTrace.empty),
              selectedId: null,
              isRequired: false,
              onChanged: (_) {},
              onSearch: (_) {},
              onRetry: () => retried = true,
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(
        find.byTooltip('Load Client (narrows the project list) choices again'),
      );
      expect(retried, isTrue);
    });

    testWidgets('shows a loaded picker with its selection', (tester) async {
      _setSize(tester, const Size(1280, 900));
      await tester.pumpApp(
        preview(
          report: AsyncData(ReportResult.profitLoss(profitLossReport())),
          pickers: [
            ReportPickerData(
              kind: ReportLookupKind.client,
              options: const AsyncData(clientLookup),
              selectedId: clientOptions.first.id,
              isRequired: false,
              onChanged: (_) {},
              onSearch: (_) {},
              onRetry: () {},
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(DropdownMenu<String>), findsOneWidget);
      expect(find.text('Client (narrows the project list)'), findsWidgets);
    });
  });

  group('dialogs', () {
    testWidgets('export result shows the link, copies it and opens it', (
      tester,
    ) async {
      _setSize(tester, const Size(1280, 900));
      String? copied;
      String? opened;
      var shared = false;
      await tester.pumpApp(
        ExportResultDialog(
          job: exportJob(),
          downloadLink: 'https://api.example.com/api/v1/files/1',
          onCopyLink: (link) => copied = link,
          onOpenLink: (link) => opened = link,
          onClose: () {},
          onCreateShare: () => shared = true,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Export ready'), findsOneWidget);
      expect(find.text('10.4 KB'), findsOneWidget);
      await tester.tap(find.text('Copy link'));
      await tester.tap(find.text('Open link'));
      await tester.tap(find.text('Create share link'));
      expect(copied, 'https://api.example.com/api/v1/files/1');
      expect(opened, 'https://api.example.com/api/v1/files/1');
      expect(shared, isTrue);
    });

    testLayoutMatrix(
      'export result dialog',
      () => ExportResultDialog(
        job: exportJob(),
        downloadLink: 'https://api.example.com/api/v1/files/1',
        onCopyLink: (_) {},
        onOpenLink: (_) {},
        onClose: () {},
        onCreateShare: () {},
      ),
    );

    testLayoutMatrix(
      'share link dialog',
      () => ShareLinkDialog(
        link: shareLink(),
        url: 'https://api.example.com/api/v1/shared/t',
        state: ShareLinkState.active,
        onCopyLink: (_) {},
        onOpenLink: (_) {},
        onClose: () {},
        onRevoke: () {},
      ),
    );

    testWidgets('a failed export shows the server error and no share', (
      tester,
    ) async {
      _setSize(tester, const Size(400, 900));
      await tester.pumpApp(
        ExportResultDialog(
          job: exportJob(
            status: ExportStatus.failed,
            downloadUrl: null,
            error: 'Report too large',
          ),
          downloadLink: null,
          onCopyLink: (_) {},
          onClose: () {},
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Export failed'), findsOneWidget);
      expect(find.text('Report too large'), findsOneWidget);
      expect(find.text('Create share link'), findsNothing);
    });

    testWidgets('share link dialog offers revoke only when allowed', (
      tester,
    ) async {
      _setSize(tester, const Size(1280, 900));
      var revoked = false;
      await tester.pumpApp(
        ShareLinkDialog(
          link: shareLink(),
          url: 'https://api.example.com/api/v1/shared/t',
          state: ShareLinkState.active,
          onCopyLink: (_) {},
          onClose: () {},
          onRevoke: () => revoked = true,
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.text('https://api.example.com/api/v1/shared/t'),
        findsOneWidget,
      );
      await tester.tap(find.text('Revoke link'));
      expect(revoked, isTrue);
    });
  });

  group('lookup picker text', () {
    test('a long list says how much is shown and to search', () {
      const result = ReportLookupResult(
        options: projectOptions,
        totalCount: 340,
      );

      expect(
        lookupHint(result, searching: false, hasSearch: false),
        'Showing the first 1 of 340. Type to search them all.',
      );
      expect(
        lookupHint(result, searching: false, hasSearch: true),
        'Showing the first 1 of 340 matches. Type more to narrow.',
      );
      expect(
        lookupHint(result, searching: true, hasSearch: true),
        'Searching…',
      );
      expect(
        lookupHint(projectLookup, searching: false, hasSearch: false),
        isNull,
      );
    });

    test('an archived record is marked', () {
      expect(
        lookupOptionLabel(
          const ReportLookupOption(
            id: 'v1',
            label: 'Sri Traders',
            detail: 'Cement',
            isArchived: true,
          ),
        ),
        'Sri Traders (archived) · Cement',
      );
    });
  });
}
