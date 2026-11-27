import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_project_status_view.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_status_view.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_view_data.dart';
import 'package:heavens_architecture/features/settlement/presentation/widgets/finalize_settlement_copy.dart';
import 'package:heavens_architecture/features/settlement/presentation/widgets/settlement_detail_view.dart';

import '../../../../helpers/layout_matrix.dart';
import '../../../../helpers/pump_app.dart';
import '../../fixtures/settlement_fixtures.dart';

Widget _view({
  AsyncValue<SettlementViewData>? value,
  VoidCallback? onFinalize,
  VoidCallback? onReopen,
  VoidCallback? onOpenProject,
  VoidCallback? onBack,
  SettlementProjectStatusView? projectStatus,
  bool closedProject = false,
  VoidCallback? onDownloadCertificate,
  bool isDownloadingCertificate = false,
}) => Scaffold(
  body: SettlementDetailView(
    settlement: value ?? AsyncValue.data(settlement()),
    onOpenProject: onOpenProject ?? () {},
    onFinalize: onFinalize,
    finalizeDisabledReason: onFinalize == null
        ? 'Only an Owner or Administrator can finalize.'
        : null,
    onReopenProject: onReopen,
    reopenDisabledReason: onReopen == null
        ? 'Only an Owner can reopen a project.'
        : null,
    onBack: onBack,
    projectStatus: projectStatus,
    closedProject: closedProject,
    onDownloadCertificate: onDownloadCertificate,
    certificateDisabledReason: onDownloadCertificate == null
        ? 'Only an Owner or Administrator can download the certificate.'
        : null,
    isDownloadingCertificate: isDownloadingCertificate,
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

      testWidgets('a draft offers Finalize, not Reopen', (tester) async {
        await size(tester);
        var finalized = 0;
        await tester.pumpApp(_view(onFinalize: () => finalized++));

        expect(find.text('ST-2026-0004'), findsWidgets);
        expect(find.textContaining('Draft', findRichText: true), findsWidgets);
        expect(find.text('Reopen project'), findsNothing);
        await tester.tap(find.text('Finalize & close project'));
        expect(finalized, 1);
      });

      testWidgets(
        'the settlement that closed the project offers Reopen and its '
        'certificate',
        (tester) async {
          await size(tester);
          var reopened = 0;
          await tester.pumpApp(
            _view(
              value: AsyncValue.data(
                settlement(
                  status: SettlementStatusView.finalized,
                  hasCertificate: true,
                ),
              ),
              onReopen: () => reopened++,
              projectStatus: SettlementProjectStatusView.closed,
              closedProject: true,
            ),
          );

          expect(find.text('Finalize & close project'), findsNothing);
          await tester.tap(find.text('Reopen project'));
          expect(reopened, 1);
          await tester.scrollUntilVisible(
            find.text('Issued'),
            300,
            scrollable: find.byType(Scrollable).first,
          );
          expect(find.text('Issued'), findsOneWidget);
        },
      );

      testWidgets('shows recorded approver when finalizedByUserId is set', (
        tester,
      ) async {
        await size(tester);
        await tester.pumpApp(
          _view(
            value: AsyncValue.data(
              settlement(
                status: SettlementStatusView.finalized,
                hasRecordedApprover: true,
              ),
            ),
          ),
        );

        await tester.scrollUntilVisible(
          find.text('Approver'),
          300,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.text('Approver'), findsOneWidget);
        expect(find.text('Recorded'), findsOneWidget);
      });

      testWidgets('a finalized settlement offers the certificate download', (
        tester,
      ) async {
        await size(tester);
        var downloads = 0;
        await tester.pumpApp(
          _view(
            value: AsyncValue.data(
              settlement(
                status: SettlementStatusView.finalized,
                hasCertificate: true,
              ),
            ),
            onDownloadCertificate: () => downloads++,
          ),
        );

        await tester.tap(find.text('Download certificate'));
        expect(downloads, 1);
      });

      testWidgets('the certificate action is disabled while downloading', (
        tester,
      ) async {
        await size(tester);
        var downloads = 0;
        await tester.pumpApp(
          _view(
            value: AsyncValue.data(
              settlement(status: SettlementStatusView.finalized),
            ),
            onDownloadCertificate: () => downloads++,
            isDownloadingCertificate: true,
          ),
        );

        await tester.tap(find.text('Downloading certificate…'));
        expect(downloads, 0);
      });

      testWidgets('a draft does not offer the certificate', (tester) async {
        await size(tester);
        await tester.pumpApp(_view(onDownloadCertificate: () {}));

        expect(find.text('Download certificate'), findsNothing);
      });

      testWidgets('a finalized settlement on an active project hides Reopen', (
        tester,
      ) async {
        await size(tester);
        await tester.pumpApp(
          _view(
            value: AsyncValue.data(
              settlement(status: SettlementStatusView.finalized),
            ),
            onReopen: () {},
            projectStatus: SettlementProjectStatusView.active,
            closedProject: true,
          ),
        );

        expect(find.text('Reopen project'), findsNothing);
        expect(find.textContaining('reopened since'), findsOneWidget);
      });

      testWidgets('an older finalized settlement does not own a later close', (
        tester,
      ) async {
        await size(tester);
        await tester.pumpApp(
          _view(
            value: AsyncValue.data(
              settlement(status: SettlementStatusView.finalized),
            ),
            onReopen: () {},
            projectStatus: SettlementProjectStatusView.closed,
          ),
        );

        expect(find.text('Reopen project'), findsNothing);
        expect(
          find.textContaining('A later settlement closed the project'),
          findsOneWidget,
        );
      });

      testWidgets('Reopen stays hidden while the project status is unknown', (
        tester,
      ) async {
        await size(tester);
        await tester.pumpApp(
          _view(
            value: AsyncValue.data(
              settlement(status: SettlementStatusView.finalized),
            ),
            onReopen: () {},
            closedProject: true,
          ),
        );

        expect(find.text('Reopen project'), findsNothing);
        expect(
          find.text('Finalized. This snapshot is locked.'),
          findsOneWidget,
        );
      });

      testWidgets('a superseded settlement offers neither', (tester) async {
        await size(tester);
        await tester.pumpApp(
          _view(
            value: AsyncValue.data(
              settlement(status: SettlementStatusView.superseded),
            ),
            onFinalize: () {},
            onReopen: () {},
          ),
        );

        expect(find.text('Finalize & close project'), findsNothing);
        expect(find.text('Reopen project'), findsNothing);
        expect(find.textContaining('A later draft replaced'), findsOneWidget);
      });

      testWidgets('disabled actions explain why', (tester) async {
        await size(tester);
        await tester.pumpApp(_view());

        expect(
          find.byTooltip('Only an Owner or Administrator can finalize.'),
          findsOneWidget,
        );
      });

      testWidgets('not found offers a way back', (tester) async {
        await size(tester);
        var back = 0;
        await tester.pumpApp(
          _view(
            value: const AsyncValue.error(
              Failure.notFound(message: 'Settlement not found'),
              StackTrace.empty,
            ),
            onBack: () => back++,
          ),
        );

        await tester.tap(find.text('Back to settlements'));
        expect(back, 1);
      });
    });
  }

  test('finalize copy names the project, client, amount and direction', () {
    final s = settlement();

    expect(FinalizeSettlementCopy.message(s), contains('Villa - Whitefield'));
    expect(
      FinalizeSettlementCopy.summary(s),
      'ST-2026-0004 · Mr. Rahul Sharma · ₹5,06,200.00 receivable from client',
    );
  });

  testLayoutMatrix('settlement detail', () => _view(onFinalize: () {}));
}
