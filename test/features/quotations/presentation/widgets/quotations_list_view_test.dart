import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_project.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_status.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_summary.dart';
import 'package:heavens_architecture/features/quotations/presentation/models/quotation_list_filter.dart';
import 'package:heavens_architecture/features/quotations/presentation/models/quotation_list_metrics.dart';
import 'package:heavens_architecture/features/quotations/presentation/widgets/quotations_list_view.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

import '../../../../helpers/layout_matrix.dart';
import '../../../../helpers/pump_app.dart';
import '../../fixtures/quotation_fixtures.dart';

Paged<T> _page<T>(List<T> items) => Paged(
  items: items,
  page: 1,
  pageSize: items.length,
  totalCount: items.length,
  totalPages: 1,
);

final List<QuotationSummary> _rows = [
  summary(status: QuotationStatus.submitted),
  summary(id: 'q2', number: 'QT-2049', title: 'Electrical variation'),
];

void main() {
  Widget view({
    AsyncValue<Paged<QuotationSummary>>? records,
    AsyncValue<Paged<QuotationProject>>? projects,
    String? selectedProjectId = projectId,
    QuotationListFilter filter = QuotationListFilter.all,
    String search = '',
    VoidCallback? onCreate,
    ValueChanged<QuotationSummary>? onOpen,
    ValueChanged<QuotationListFilter>? onFilterChanged,
    VoidCallback? onRetry,
    ReturnContext? returnContext,
    VoidCallback? onReturn,
  }) => Scaffold(
    body: QuotationsListView(
      projects: projects ?? AsyncData(_page([project])),
      selectedProjectId: selectedProjectId,
      records: records ?? AsyncData(_page(_rows)),
      metrics: QuotationListMetrics.from(_rows),
      filter: filter,
      search: search,
      onProjectSelected: (_) {},
      onFilterChanged: onFilterChanged ?? (_) {},
      onSearchChanged: (_) {},
      onClearFilters: () {},
      onOpen: onOpen ?? (_) {},
      onCreate: onCreate,
      onRetry: onRetry ?? () {},
      returnContext: returnContext,
      onReturn: onReturn,
    ),
  );

  void setSize(WidgetTester tester, double width) {
    tester.view.physicalSize = Size(width, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
  }

  for (final width in [400.0, 1280.0]) {
    group('at $width wide', () {
      testWidgets('shows header, callout, metrics and rows', (tester) async {
        setSize(tester, width);
        await tester.pumpApp(view(onCreate: () {}));

        expect(find.text('Quotations & variations'), findsOneWidget);
        expect(
          find.textContaining('Only an approved quotation or variation'),
          findsOneWidget,
        );
        expect(find.text('Awaiting review'), findsOneWidget);
        expect(find.text('QT-2043 · Initial'), findsWidgets);
        expect(find.text('Submitted'), findsWidgets);
        expect(tester.takeException(), isNull);
      });

      testWidgets('shows a loading state', (tester) async {
        setSize(tester, width);
        await tester.pumpApp(
          view(records: const AsyncLoading<Paged<QuotationSummary>>()),
        );
        await tester.pump();

        expect(find.text('QT-2043 · Initial'), findsNothing);
        expect(tester.takeException(), isNull);
      });

      testWidgets('shows an error with a retry', (tester) async {
        setSize(tester, width);
        var retried = 0;
        await tester.pumpApp(
          view(
            records: const AsyncError<Paged<QuotationSummary>>(
              Failure.network(),
              StackTrace.empty,
            ),
            onRetry: () => retried++,
          ),
        );

        expect(find.text('No internet connection'), findsWidgets);
        await tester.tap(find.text('Try again').first);
        expect(retried, 1);
      });

      testWidgets('an empty project offers to create a quotation', (
        tester,
      ) async {
        setSize(tester, width);
        await tester.pumpApp(
          view(
            records: AsyncData(_page(const <QuotationSummary>[])),
            onCreate: () {},
          ),
        );

        expect(find.text('No quotations yet'), findsOneWidget);
        expect(find.text('Create quotation'), findsWidgets);
      });
    });
  }

  testWidgets('without a project it asks for one and disables create', (
    tester,
  ) async {
    setSize(tester, 1280);
    var created = 0;
    await tester.pumpApp(
      view(
        selectedProjectId: null,
        records: AsyncData(_page(const <QuotationSummary>[])),
        onCreate: () => created++,
      ),
    );

    expect(find.text('Choose a project'), findsWidgets);
    final button = tester.widget<ButtonStyleButton>(
      find
          .ancestor(
            of: find.text('Create quotation'),
            matching: find.bySubtype<ButtonStyleButton>(),
          )
          .first,
    );
    expect(button.onPressed, isNull);
    expect(created, 0);
  });

  testWidgets('no create action when the role cannot write', (tester) async {
    setSize(tester, 1280);
    await tester.pumpApp(view());

    expect(find.text('Create quotation'), findsNothing);
  });

  testWidgets('the row action opens the quotation', (tester) async {
    setSize(tester, 1280);
    QuotationSummary? opened;
    await tester.pumpApp(view(onOpen: (row) => opened = row));

    await tester.tap(find.text('Review details').first);

    expect(opened?.id, quotationId);
  });

  testWidgets('a filter chip reports the filter', (tester) async {
    setSize(tester, 1280);
    QuotationListFilter? chosen;
    await tester.pumpApp(view(onFilterChanged: (f) => chosen = f));

    await tester.tap(find.widgetWithText(ChoiceChip, 'Approved'));

    expect(chosen, QuotationListFilter.approved);
  });

  testWidgets('a handoff shows a return link', (tester) async {
    setSize(tester, 1280);
    var returned = 0;
    await tester.pumpApp(
      view(
        returnContext: const ReturnContext(
          path: '/projects/p1/workspace/quotations',
          label: 'Project workspace',
        ),
        onReturn: () => returned++,
      ),
    );

    await tester.tap(find.text('Back to Project workspace'));
    expect(returned, 1);
  });

  testLayoutMatrix('Quotations list', () => view(onCreate: () {}));
}
