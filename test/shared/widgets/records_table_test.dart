import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/shared/widgets/records_table.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

import '../../helpers/layout_matrix.dart';
import '../../helpers/pump_app.dart';

final class _Bill {
  const _Bill(this.id, this.vendor, this.amount);

  final String id;
  final String vendor;
  final String amount;
}

const _bills = [
  _Bill('b1', 'Sharma Traders', '₹42,300.00'),
  _Bill('b2', 'Metro Cement', '₹1,18,650.50'),
];

final _columns = <RecordColumn<_Bill>>[
  RecordColumn(
    label: 'Vendor',
    width: 300,
    cell: (context, row) => Text(row.vendor),
  ),
  RecordColumn(
    label: 'Status',
    width: 200,
    cell: (context, row) =>
        const StatusBadge(label: 'Posted', tone: StatusTone.success),
  ),
  RecordColumn(
    label: 'Amount',
    width: 200,
    numeric: true,
    cell: (context, row) => Text(row.amount),
  ),
];

Widget _table({
  List<_Bill> rows = _bills,
  ValueChanged<_Bill>? onAction,
  String? actionLabel,
  RecordsMediumLayout mediumLayout = RecordsMediumLayout.cards,
  int? page,
  int? totalPages,
  ValueChanged<int>? onPageChanged,
}) => Scaffold(
  body: RecordsTable<_Bill>(
    columns: _columns,
    rows: rows,
    rowKey: (row) => row.id,
    actionLabel: actionLabel,
    onAction: onAction,
    mediumLayout: mediumLayout,
    page: page,
    totalPages: totalPages,
    onPageChanged: onPageChanged,
  ),
);

Future<void> setWidth(WidgetTester tester, double width) async {
  tester.view.physicalSize = Size(width, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

void main() {
  testLayoutMatrix(
    'RecordsTable',
    () => _table(actionLabel: 'Open', page: 1, totalPages: 3),
  );
  testLayoutMatrix('Empty RecordsTable', () => _table(rows: const []));

  group('layout by screen class', () {
    testWidgets('table with a header row on expanded', (tester) async {
      await setWidth(tester, 1280);
      await tester.pumpApp(_table());
      expect(find.byType(Card), findsNothing);
      expect(find.text('Sharma Traders'), findsOneWidget);
      expect(find.text('Vendor'), findsOneWidget);
    });

    testWidgets('cards with labels on compact', (tester) async {
      await setWidth(tester, 400);
      await tester.pumpApp(_table());
      expect(find.byType(Card), findsNWidgets(2));
      expect(find.text('Amount'), findsNWidgets(2));
    });

    testWidgets('cards on medium by default', (tester) async {
      await setWidth(tester, 800);
      await tester.pumpApp(_table());
      expect(find.byType(Card), findsNWidgets(2));
    });

    testWidgets('table on medium when a module asks for it', (tester) async {
      await setWidth(tester, 800);
      await tester.pumpApp(_table(mediumLayout: RecordsMediumLayout.table));
      expect(find.byType(Card), findsNothing);
    });
  });

  group('behavior', () {
    testWidgets('shows the empty state when there are no rows', (tester) async {
      await setWidth(tester, 1280);
      await tester.pumpApp(_table(rows: const []));
      expect(find.text('No matching records'), findsOneWidget);
      expect(find.text('Vendor'), findsNothing);
    });

    testWidgets('row action passes its row on expanded', (tester) async {
      await setWidth(tester, 1280);
      _Bill? opened;
      await tester.pumpApp(
        _table(actionLabel: 'Open', onAction: (row) => opened = row),
      );
      await tester.tap(find.text('Open').last);
      expect(opened?.id, 'b2');
    });

    testWidgets('row action passes its row on compact', (tester) async {
      await setWidth(tester, 400);
      _Bill? opened;
      await tester.pumpApp(
        _table(actionLabel: 'Open', onAction: (row) => opened = row),
      );
      await tester.tap(find.text('Open').first);
      expect(opened?.id, 'b1');
    });

    testWidgets('builds rows lazily', (tester) async {
      await setWidth(tester, 1280);
      final many = [
        for (var i = 0; i < 500; i++) _Bill('b$i', 'Vendor $i', '₹$i.00'),
      ];
      await tester.pumpApp(_table(rows: many));
      expect(find.text('Vendor 0'), findsOneWidget);
      expect(find.text('Vendor 499'), findsNothing);
    });

    testWidgets('scrolls sideways below the minimum width', (tester) async {
      await setWidth(tester, 700);
      await tester.pumpApp(_table(mediumLayout: RecordsMediumLayout.table));
      final scrollable = tester.state<ScrollableState>(
        find.byType(Scrollable).first,
      );
      expect(scrollable.position.maxScrollExtent, greaterThan(0));
    });

    testWidgets('arrow keys scroll the focused table', (tester) async {
      await setWidth(tester, 700);
      await tester.pumpApp(_table(mediumLayout: RecordsMediumLayout.table));
      final focus = tester.widget<Focus>(
        find
            .descendant(
              of: find.byType(RecordsTable<_Bill>),
              matching: find.byType(Focus),
            )
            .first,
      );
      (focus.focusNode ?? Focus.of(tester.element(find.text('Vendor'))))
          .requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      final scrollable = tester.state<ScrollableState>(
        find.byType(Scrollable).first,
      );
      expect(scrollable.position.pixels, greaterThan(0));
    });

    testWidgets('exposes column headers to semantics', (tester) async {
      await setWidth(tester, 1280);
      final handle = tester.ensureSemantics();
      await tester.pumpApp(_table());
      await tester.pump();
      expect(tester.takeException(), isNull);
      expect(find.bySemanticsLabel('Vendor'), findsOneWidget);
      handle.dispose();
    });
  });

  group('paging', () {
    testWidgets('next and previous report the new page', (tester) async {
      await setWidth(tester, 1280);
      final pages = <int>[];
      await tester.pumpApp(
        _table(page: 2, totalPages: 3, onPageChanged: pages.add),
      );
      await tester.tap(find.byTooltip('Next page'));
      await tester.tap(find.byTooltip('Previous page'));
      expect(pages, [3, 1]);
    });

    testWidgets('disables previous on the first page', (tester) async {
      await setWidth(tester, 1280);
      final pages = <int>[];
      await tester.pumpApp(
        _table(page: 1, totalPages: 3, onPageChanged: pages.add),
      );
      await tester.tap(find.byTooltip('Previous page'), warnIfMissed: false);
      expect(pages, isEmpty);
    });

    testWidgets('disables next on the last page', (tester) async {
      await setWidth(tester, 1280);
      final pages = <int>[];
      await tester.pumpApp(
        _table(page: 3, totalPages: 3, onPageChanged: pages.add),
      );
      await tester.tap(find.byTooltip('Next page'), warnIfMissed: false);
      expect(pages, isEmpty);
    });

    testWidgets('has no footer when the list is not paged', (tester) async {
      await setWidth(tester, 1280);
      await tester.pumpApp(_table());
      expect(find.byTooltip('Next page'), findsNothing);
    });
  });
}
