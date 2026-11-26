import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/shared/widgets/metric_grid.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_list_scaffold.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';
import 'package:heavens_architecture/shared/widgets/module/module_records_card.dart';
import 'package:heavens_architecture/shared/widgets/records_table.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../helpers/async_values.dart';
import '../../../helpers/layout_matrix.dart';
import '../../../helpers/pump_app.dart';
import 'module_fakes.dart';

Paged<SampleClient> _page({
  List<SampleClient> items = sampleClients,
  int page = 1,
  int totalPages = 1,
}) => Paged(
  items: items,
  page: page,
  pageSize: 25,
  totalCount: items.length,
  totalPages: totalPages,
);

final _columns = <RecordColumn<SampleClient>>[
  RecordColumn(label: 'Client', width: 260, cell: (_, row) => Text(row.name)),
  RecordColumn(label: 'Place', width: 180, cell: (_, row) => Text(row.place)),
  RecordColumn(
    label: 'Remaining credit',
    width: 180,
    numeric: true,
    cell: (_, row) => Text(row.credit),
  ),
];

Widget _scaffold({
  AsyncValue<Paged<SampleClient>>? records,
  ModuleRecordsQuery query = const ModuleRecordsQuery(),
  ModuleOptionSet<Object?>? views,
  ModuleAction? primaryAction,
  ValueChanged<SampleClient>? onRowAction,
  VoidCallback? onRetry,
}) => Scaffold(
  body: ModuleListScaffold<SampleClient>(
    title: 'Clients',
    subtitle: 'Relationships, contacts and client-owned work in one place.',
    records: records ?? AsyncValue.data(_page()),
    columns: _columns,
    rowKey: (row) => row.id,
    metrics: const [
      MetricData(label: 'Active clients', value: '24', icon: LucideIcons.users),
    ],
    views: views,
    query: query,
    primaryAction: primaryAction,
    rowActionLabel: 'Open profile',
    onRowAction: onRowAction,
    onRetry: onRetry,
    emptyCopy: const ModuleEmptyCopy(
      emptyTitle: 'No clients yet',
      emptyMessage: 'Add your first client.',
    ),
  ),
);

Future<void> _setWidth(WidgetTester tester, double width) async {
  tester.view.physicalSize = Size(width, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

ModuleOptionSet<SampleFilter> _filters(ValueChanged<SampleFilter> onChanged) =>
    ModuleOptionSet(
      options: const [
        ModuleOption(value: SampleFilter.all, label: 'All clients'),
        ModuleOption(value: SampleFilter.active, label: 'Active'),
        ModuleOption(value: SampleFilter.onHold, label: 'On hold'),
      ],
      selected: SampleFilter.all,
      onChanged: onChanged,
    );

void main() {
  testLayoutMatrix(
    'ModuleListScaffold',
    () => _scaffold(
      query: ModuleRecordsQuery(
        onSearchChanged: (_) {},
        filters: _filters((_) {}),
      ),
      primaryAction: ModuleAction(label: 'Add client', onPressed: () {}),
    ),
  );

  for (final (width, label) in [(400.0, 'compact'), (1280.0, 'expanded')]) {
    group('at $label width', () {
      testWidgets('shows the records', (tester) async {
        await _setWidth(tester, width);
        await tester.pumpApp(_scaffold());
        expect(find.text('Northstar Homes'), findsOneWidget);
        expect(find.text('3 records'), findsOneWidget);
        expect(
          find.byType(Card),
          label == 'compact' ? findsNWidgets(3) : findsNothing,
        );
      });

      testWidgets('shows loading before data arrives', (tester) async {
        await _setWidth(tester, width);
        await tester.pumpApp(_scaffold(records: const AsyncValue.loading()));
        expect(find.text('Loading records'), findsOneWidget);
      });

      testWidgets('shows an error with retry', (tester) async {
        await _setWidth(tester, width);
        var retried = false;
        await tester.pumpApp(
          _scaffold(
            records: const AsyncValue.error(
              Failure.network(),
              StackTrace.empty,
            ),
            onRetry: () => retried = true,
          ),
        );
        expect(find.text('No internet connection'), findsOneWidget);
        await tester.tap(find.text('Try again'));
        expect(retried, isTrue);
      });

      testWidgets('row action passes the row', (tester) async {
        await _setWidth(tester, width);
        SampleClient? opened;
        await tester.pumpApp(_scaffold(onRowAction: (row) => opened = row));
        await tester.tap(find.text('Open profile').first);
        expect(opened, sampleClients.first);
      });

      testWidgets('filter chips report the typed value', (tester) async {
        await _setWidth(tester, width);
        SampleFilter? chosen;
        await tester.pumpApp(
          _scaffold(
            query: ModuleRecordsQuery(
              filters: _filters((value) => chosen = value),
            ),
          ),
        );
        await tester.ensureVisible(find.text('On hold'));
        await tester.tap(find.text('On hold'));
        expect(chosen, SampleFilter.onHold);
      });
    });
  }

  group('behavior', () {
    testWidgets('empty list shows the nothing-yet copy and action', (
      tester,
    ) async {
      await _setWidth(tester, 1280);
      var added = false;
      await tester.pumpApp(
        Scaffold(
          body: ModuleListScaffold<SampleClient>(
            title: 'Clients',
            records: AsyncValue.data(_page(items: const [])),
            columns: _columns,
            rowKey: (row) => row.id,
            emptyCopy: ModuleEmptyCopy(
              emptyTitle: 'No clients yet',
              emptyAction: ModuleAction(
                label: 'Add first client',
                onPressed: () => added = true,
              ),
            ),
          ),
        ),
      );
      expect(find.text('No clients yet'), findsOneWidget);
      await tester.tap(find.text('Add first client'));
      expect(added, isTrue);
    });

    testWidgets('filtered empty list shows no-match copy and clears', (
      tester,
    ) async {
      await _setWidth(tester, 1280);
      var cleared = false;
      await tester.pumpApp(
        _scaffold(
          records: AsyncValue.data(_page(items: const [])),
          query: ModuleRecordsQuery(
            search: 'zzz',
            onSearchChanged: (_) {},
            isFiltered: true,
            onClearFilters: () => cleared = true,
          ),
        ),
      );
      expect(find.text('No matching records'), findsOneWidget);
      expect(find.text('No clients yet'), findsNothing);
      await tester.tap(find.text('Clear filters'));
      expect(cleared, isTrue);
    });

    testWidgets('a refresh keeps the old rows and shows progress', (
      tester,
    ) async {
      await _setWidth(tester, 1280);
      await tester.pumpApp(
        _scaffold(
          records: refreshingValue(_page()),
        ),
      );
      expect(find.text('Northstar Homes'), findsOneWidget);
      expect(find.byType(LinearProgressIndicator), findsOneWidget);
    });

    testWidgets('a failed refresh keeps the rows and explains', (
      tester,
    ) async {
      await _setWidth(tester, 1280);
      await tester.pumpApp(
        _scaffold(
          records: failedRefreshValue(_page(), const Failure.network()),
          onRetry: () {},
        ),
      );
      expect(find.text('Northstar Homes'), findsOneWidget);
      expect(find.text('No internet connection'), findsOneWidget);
    });

    testWidgets('search reports each edit and can be cleared', (tester) async {
      await _setWidth(tester, 1280);
      final edits = <String>[];
      await tester.pumpApp(
        _scaffold(query: ModuleRecordsQuery(onSearchChanged: edits.add)),
      );
      await tester.enterText(find.byType(TextField), 'north');
      await tester.pump();
      await tester.tap(find.byTooltip('Clear search'));
      expect(edits, ['north', '']);
    });

    testWidgets('the footer pages through results', (tester) async {
      await _setWidth(tester, 1280);
      int? requested;
      await tester.pumpApp(
        _scaffold(
          records: AsyncValue.data(_page(totalPages: 3)),
          query: ModuleRecordsQuery(onPageChanged: (p) => requested = p),
        ),
      );
      expect(find.text('Page 1 of 3'), findsOneWidget);
      await tester.tap(find.byTooltip('Next page'));
      expect(requested, 2);
    });

    testWidgets('one page shows no footer', (tester) async {
      await _setWidth(tester, 1280);
      await tester.pumpApp(_scaffold());
      expect(find.textContaining('Page 1'), findsNothing);
    });

    testWidgets('sub-views switch and the primary action runs', (
      tester,
    ) async {
      await _setWidth(tester, 400);
      SampleCategory? view;
      var added = false;
      await tester.pumpApp(
        _scaffold(
          views: ModuleOptionSet<SampleCategory>(
            options: const [
              ModuleOption(
                value: SampleCategory.newBuilding,
                label: 'Equipment register',
              ),
              ModuleOption(
                value: SampleCategory.renovation,
                label: 'Overhead transactions',
              ),
            ],
            selected: SampleCategory.newBuilding,
            onChanged: (value) => view = value,
          ),
          primaryAction: ModuleAction(
            label: 'Add client',
            emphasis: ModuleActionEmphasis.primary,
            onPressed: () => added = true,
          ),
        ),
      );
      await tester.tap(find.text('Overhead transactions'));
      await tester.tap(find.text('Add client'));
      expect(view, SampleCategory.renovation);
      expect(added, isTrue);
    });

    testWidgets('a disabled action explains why', (tester) async {
      await _setWidth(tester, 1280);
      await tester.pumpApp(
        _scaffold(
          primaryAction: const ModuleAction(
            label: 'Add client',
            onPressed: null,
            disabledReason: 'Your role cannot add clients',
          ),
        ),
      );
      expect(find.byTooltip('Your role cannot add clients'), findsOneWidget);
    });

    testWidgets('scrolling the rows scrolls the header away', (tester) async {
      tester.view.physicalSize = const Size(400, 500);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final many = [
        for (var i = 0; i < 30; i++)
          SampleClient('c$i', 'Client $i', 'Place', '—'),
      ];
      await tester.pumpApp(
        _scaffold(records: AsyncValue.data(_page(items: many))),
      );
      expect(find.text('Clients'), findsOneWidget);
      await tester.drag(
        find.byType(NestedScrollView),
        const Offset(0, -400),
      );
      await tester.pumpAndSettle();
      expect(find.text('Clients').hitTestable(), findsNothing);
    });
  });
}
