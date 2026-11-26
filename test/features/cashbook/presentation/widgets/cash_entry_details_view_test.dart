import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_direction_view.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_entry_view_data.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_movement_links.dart';
import 'package:heavens_architecture/features/cashbook/presentation/widgets/cash_entry_details_view.dart';

import '../../../../helpers/layout_matrix.dart';
import '../../../../helpers/pump_app.dart';
import '../../fixtures/cashbook_fixtures.dart';

Widget _details({
  CashEntryViewData? entry,
  VoidCallback? onToggle,
  VoidCallback? onOpenProject,
  VoidCallback? onClose,
  bool isSubmitting = false,
  Failure? failure,
  List<CashLinkedMovementViewData> linked = const [],
  ValueChanged<String>? onOpenLinked,
}) => Scaffold(
  body: CashEntryDetailsView(
    entry: entry ?? cashEntries[1],
    onClose: onClose ?? () {},
    onToggleReconciled: onToggle,
    reconcileDisabledReason: onToggle == null ? 'Owner or Administrator' : null,
    onOpenProject: onOpenProject,
    isSubmitting: isSubmitting,
    failure: failure,
    linked: linked,
    onOpenLinked: onOpenLinked,
  ),
);

final _transferLeg = CashLinkedMovementViewData(
  id: 'leg-2',
  relation: CashMovementRelation.transferLeg,
  date: DateTime.utc(2026, 10, 6),
  accountName: 'Cash in hand',
  direction: CashDirectionView.inflow,
  amount: Decimal.parse('25000'),
);

void main() {
  for (final width in [400.0, 1280.0]) {
    group('at ${width.toInt()} wide', () {
      testWidgets('shows the movement fields and its reconciliation', (
        tester,
      ) async {
        tester.view.physicalSize = Size(width, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        await tester.pumpApp(_details());

        expect(
          find.text('Client advance — Greenfield Residence'),
          findsWidgets,
        );
        expect(find.text('₹8,00,000.00'), findsOneWidget);
        expect(
          find.textContaining('Unreconciled', findRichText: true),
          findsOneWidget,
        );
        expect(find.text('Mark reconciled'), findsOneWidget);
      });

      testWidgets('reports reconcile, open project and close', (tester) async {
        tester.view.physicalSize = Size(width, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        var toggled = 0;
        var opened = 0;
        var closed = 0;

        await tester.pumpApp(
          _details(
            onToggle: () => toggled++,
            onOpenProject: () => opened++,
            onClose: () => closed++,
          ),
        );
        await tester.tap(find.text('Mark reconciled'));
        await tester.tap(find.text('Open project'));
        await tester.tap(find.text('Close'));

        expect((toggled, opened, closed), (1, 1, 1));
      });

      testWidgets('lists linked movements and reports which one to open', (
        tester,
      ) async {
        tester.view.physicalSize = Size(width, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        final opened = <String>[];

        await tester.pumpApp(
          _details(linked: [_transferLeg], onOpenLinked: opened.add),
        );
        await tester.ensureVisible(find.text('Open'));
        await tester.tap(find.text('Open'));

        expect(find.text('Linked movements'), findsOneWidget);
        expect(find.text('Other side of transfer'), findsOneWidget);
        expect(find.textContaining('Cash in hand'), findsWidgets);
        expect(opened, ['leg-2']);
        expect(tester.takeException(), isNull);
      });

      testWidgets('hides the linked section when nothing is linked', (
        tester,
      ) async {
        tester.view.physicalSize = Size(width, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        await tester.pumpApp(_details());

        expect(find.text('Linked movements'), findsNothing);
      });

      testWidgets('offers Mark unreconciled for a reconciled entry', (
        tester,
      ) async {
        tester.view.physicalSize = Size(width, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        await tester.pumpApp(_details(entry: cashEntries[0], onToggle: () {}));

        expect(find.text('Mark unreconciled'), findsOneWidget);
        expect(find.text('Open project'), findsNothing);
      });

      testWidgets('shows the failure and blocks closing while busy', (
        tester,
      ) async {
        tester.view.physicalSize = Size(width, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        var closed = 0;

        await tester.pumpApp(
          _details(
            onToggle: () {},
            onClose: () => closed++,
            isSubmitting: true,
            failure: const Failure.forbidden(message: 'Not allowed.'),
          ),
        );
        await tester.tap(find.text('Close'));

        expect(find.text('Not allowed.'), findsOneWidget);
        expect(closed, 0);
      });
    });
  }

  testLayoutMatrix(
    'entry details',
    () => _details(
      onToggle: () {},
      onOpenProject: () {},
      linked: [_transferLeg],
      onOpenLinked: (_) {},
    ),
  );
}
