import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_status.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_summary.dart';
import 'package:heavens_architecture/features/quotations/presentation/widgets/quotation_detail_view.dart';

import '../../../../helpers/layout_matrix.dart';
import '../../../../helpers/pump_app.dart';
import '../../fixtures/quotation_fixtures.dart';

void main() {
  Widget view({
    AsyncValue<Quotation>? record,
    AsyncValue<List<QuotationSummary>>? revisions,
    QuotationDetailActions actions = const QuotationDetailActions(),
    VoidCallback? onBack,
    ValueChanged<String>? onOpenRevision,
    ValueChanged<String>? onOpenProject,
  }) => Scaffold(
    body: QuotationDetailView(
      quotation: record ?? AsyncData(quotation()),
      revisions:
          revisions ??
          AsyncData([
            summary(status: QuotationStatus.rejected, total: '4500000'),
            summary(id: revisionId, version: 2),
          ]),
      actions: actions,
      onBack: onBack ?? () {},
      onOpenRevision: onOpenRevision ?? (_) {},
      onOpenProject: onOpenProject ?? (_) {},
      onRetry: () {},
      onRetryRevisions: () {},
    ),
  );

  void setSize(WidgetTester tester, double width) {
    tester.view.physicalSize = Size(width, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
  }

  for (final width in [400.0, 1280.0]) {
    group('at $width wide', () {
      testWidgets('shows totals, phases, flow and revision history', (
        tester,
      ) async {
        setSize(tester, width);
        await tester.pumpApp(view());

        expect(find.text('QT-2043 · Initial'), findsOneWidget);
        expect(find.text('Grand total'), findsOneWidget);
        expect(find.text('Design & Permissions fees'), findsOneWidget);
        // Phases render numbered: "01 · Site & foundation".
        expect(find.textContaining('Site & foundation'), findsWidgets);
        expect(find.bySemanticsLabel('Step 1, Draft, current'), findsOneWidget);
        expect(find.text('Revision history'), findsOneWidget);
        expect(find.textContaining('Change from v1: +'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });

      testWidgets('a missing record shows not found with a way back', (
        tester,
      ) async {
        setSize(tester, width);
        var back = 0;
        await tester.pumpApp(
          view(
            record: const AsyncError<Quotation>(
              Failure.notFound(message: 'x'),
              StackTrace.empty,
            ),
            onBack: () => back++,
          ),
        );

        expect(find.text("Not found, or you don't have access."), findsWidgets);
        await tester.tap(find.text('Back to quotations'));
        expect(back, 1);
      });
    });
  }

  testWidgets('shows only the actions it is given', (tester) async {
    setSize(tester, 1280);
    var approved = 0;
    await tester.pumpApp(
      view(
        record: AsyncData(quotation(status: QuotationStatus.submitted)),
        actions: QuotationDetailActions(
          onApprove: () => approved++,
          onReject: () {},
        ),
      ),
    );

    expect(find.text('Edit draft'), findsNothing);
    expect(find.text('Submit for review'), findsNothing);
    await tester.tap(find.text('Approve quotation'));
    expect(approved, 1);
  });

  testWidgets('a blocked revise is shown disabled', (tester) async {
    setSize(tester, 1280);
    await tester.pumpApp(
      view(
        actions: const QuotationDetailActions(
          reviseBlockedReason: 'A revision is already open.',
        ),
      ),
    );

    final button = tester.widget<ButtonStyleButton>(
      find
          .ancestor(
            of: find.text('Revise'),
            matching: find.bySubtype<ButtonStyleButton>(),
          )
          .first,
    );
    expect(button.onPressed, isNull);
  });

  testWidgets('a rejected version shows its reason', (tester) async {
    setSize(tester, 1280);
    await tester.pumpApp(
      view(
        record: AsyncData(
          quotation(
            status: QuotationStatus.rejected,
            rejectReason: 'Roof rate too high',
          ),
        ),
      ),
    );

    expect(find.text('Rejected: Roof rate too high'), findsOneWidget);
  });

  testWidgets('another revision and the project can be opened', (
    tester,
  ) async {
    setSize(tester, 1280);
    String? revision;
    String? projectOpened;
    await tester.pumpApp(
      view(
        onOpenRevision: (id) => revision = id,
        onOpenProject: (id) => projectOpened = id,
      ),
    );

    await tester.tap(find.textContaining('v2 ·'));
    await tester.tap(find.text('Open project workspace'));

    expect(revision, revisionId);
    expect(projectOpened, projectId);
  });

  testWidgets('a failed revision list shows a retry', (tester) async {
    setSize(tester, 1280);
    await tester.pumpApp(
      view(
        revisions: const AsyncError<List<QuotationSummary>>(
          Failure.network(),
          StackTrace.empty,
        ),
      ),
    );

    expect(find.text('No internet connection'), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
  });

  testLayoutMatrix('Quotation detail', view);
}
