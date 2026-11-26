import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_project_view_data.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_view_data.dart';
import 'package:heavens_architecture/features/settlement/presentation/widgets/settlement_project_view.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

import '../../../../helpers/layout_matrix.dart';
import '../../../../helpers/pump_app.dart';
import '../../fixtures/settlement_fixtures.dart';

Widget _view({
  AsyncValue<SettlementProjectViewData>? project,
  AsyncValue<SettlementViewData>? preview,
  AsyncValue<List<SettlementViewData>>? settlements,
  ValueChanged<SettlementViewData>? onOpen,
  VoidCallback? onStart,
  VoidCallback? onBack,
  VoidCallback? onReturn,
  VoidCallback? onRetryPreview,
}) => Scaffold(
  body: SettlementProjectView(
    project: project ?? AsyncValue.data(settlementProjects.first),
    preview: preview ?? AsyncValue.data(settlement(id: null)),
    settlements: settlements ?? AsyncValue.data([settlement()]),
    onOpenSettlement: onOpen ?? (_) {},
    onStartSettlement: onStart,
    startDisabledReason: onStart == null
        ? 'Only an Owner or Administrator can start a settlement.'
        : null,
    returnContext: const ReturnContext(
      path: '/money/settlement',
      label: 'Settlement & closeout',
    ),
    onReturn: onReturn,
    onBack: onBack,
    onRetryPreview: onRetryPreview,
  ),
);

void main() {
  for (final width in [400.0, 1280.0]) {
    group('at ${width.toInt()} wide', () {
      Future<void> size(WidgetTester tester) async {
        tester.view.physicalSize = Size(width, 1400);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
      }

      testWidgets('shows project context, preview figures and history', (
        tester,
      ) async {
        await size(tester);
        await tester.pumpApp(_view(onStart: () {}));

        expect(find.text('Villa - Whitefield'), findsWidgets);
        expect(find.text('Live reconciliation preview'), findsOneWidget);
        expect(find.text('₹7,06,200.00'), findsOneWidget);
        expect(find.text('Receivable from client'), findsWidgets);
        await tester.scrollUntilVisible(
          find.text('Settlement history'),
          300,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.textContaining('ST-2026-0004'), findsOneWidget);
      });

      testWidgets('starts a settlement and opens a saved one', (tester) async {
        await size(tester);
        var started = 0;
        SettlementViewData? opened;
        await tester.pumpApp(
          _view(onStart: () => started++, onOpen: (s) => opened = s),
        );

        await tester.tap(find.text('Start settlement'));
        await tester.scrollUntilVisible(
          find.textContaining('ST-2026-0004'),
          300,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.ensureVisible(find.textContaining('ST-2026-0004'));
        await tester.pumpAndSettle();
        await tester.tap(find.textContaining('ST-2026-0004'));

        expect(started, 1);
        expect(opened?.id, 's1');
      });

      testWidgets('disables Start settlement with a reason', (tester) async {
        await size(tester);
        await tester.pumpApp(_view());

        expect(
          find.byTooltip(
            'Only an Owner or Administrator can start a settlement.',
          ),
          findsOneWidget,
        );
      });

      testWidgets('warns when the project is closed', (tester) async {
        await size(tester);
        await tester.pumpApp(
          _view(project: AsyncValue.data(settlementProjects[1])),
        );

        expect(
          find.textContaining('closed by a finalized settlement'),
          findsOneWidget,
        );
      });

      testWidgets('shows a preview failure with retry', (tester) async {
        await size(tester);
        var retries = 0;
        await tester.pumpApp(
          _view(
            preview: const AsyncValue.error(
              Failure.network(),
              StackTrace.empty,
            ),
            onRetryPreview: () => retries++,
          ),
        );

        await tester.tap(find.text('Try again'));
        expect(retries, 1);
      });

      testWidgets('offers a way back when the project is not found', (
        tester,
      ) async {
        await size(tester);
        var back = 0;
        await tester.pumpApp(
          _view(
            project: const AsyncValue.error(
              Failure.notFound(message: 'Project not found'),
              StackTrace.empty,
            ),
            onBack: () => back++,
          ),
        );

        await tester.tap(find.text('Back to settlements'));
        expect(back, 1);
      });

      testWidgets('shows an empty history', (tester) async {
        await size(tester);
        await tester.pumpApp(_view(settlements: const AsyncValue.data([])));
        await tester.scrollUntilVisible(
          find.textContaining('No settlement saved yet'),
          300,
          scrollable: find.byType(Scrollable).first,
        );

        expect(find.textContaining('No settlement saved yet'), findsOneWidget);
      });
    });
  }

  testLayoutMatrix('settlement project', () => _view(onStart: () {}));
}
