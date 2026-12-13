import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/metric_grid.dart';
import 'package:heavens_architecture/shared/widgets/module/detail_field_list.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';
import 'package:heavens_architecture/shared/widgets/module/profile_summary_card.dart';
import 'package:heavens_architecture/shared/widgets/module/record_detail_scaffold.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../helpers/async_values.dart';
import '../../../helpers/layout_matrix.dart';
import '../../../helpers/pump_app.dart';
import 'module_fakes.dart';

Widget _detail({
  AsyncValue<SampleClient>? record,
  VoidCallback? onEdit,
  VoidCallback? onReturn,
  VoidCallback? onBack,
  VoidCallback? onRetry,
}) => Scaffold(
  body: RecordDetailScaffold<SampleClient>(
    record:
        record ??
        const AsyncValue.data(
          SampleClient('c1', 'Northstar Homes', 'Bengaluru', '₹25.4L'),
        ),
    onBack: onBack,
    onRetry: onRetry,
    builder: (context, client, status) => RecordDetailLayout(
      eyebrow: 'Client profile',
      title: client.name,
      subtitle: 'Relationship history and owned projects.',
      isRefreshing: status.isRefreshing,
      refreshError: status.error == null
          ? null
          : asyncErrorMessage(status.error),
      returnContext: onReturn == null
          ? null
          : const ReturnContext(path: '/money/bills', label: 'Bills review'),
      onReturn: onReturn,
      actions: [ModuleAction(label: 'Edit client', onPressed: onEdit)],
      summary: ProfileSummaryCard(
        kicker: 'Client profile',
        title: client.name,
        subtitle: client.place,
        status: const StatusBadge(label: 'Active', tone: StatusTone.success),
      ),
      metrics: [
        MetricData(
          label: 'Remaining project credit',
          value: client.credit,
          icon: LucideIcons.circleDollarSign,
        ),
      ],
      sections: [
        SurfaceCard(
          title: 'Contact & notes',
          child: DetailFieldList(
            layout: DetailFieldLayout.grid,
            fields: [
              DetailField(label: 'Place / site', value: client.place),
              const DetailField(label: 'Email'),
            ],
          ),
        ),
        const SurfaceCard(
          title: 'Owned projects',
          child: DetailFieldList(
            fields: [
              DetailField(label: 'Greenfield Residence', value: 'Active'),
            ],
          ),
        ),
      ],
    ),
  ),
);

Future<void> _setWidth(WidgetTester tester, double width) async {
  tester.view.physicalSize = Size(width, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

void main() {
  testLayoutMatrix('RecordDetailScaffold', () => _detail(onReturn: () {}));

  for (final (width, label) in [(400.0, 'compact'), (1280.0, 'expanded')]) {
    group('at $label width', () {
      testWidgets('shows header, summary, metrics and sections', (
        tester,
      ) async {
        await _setWidth(tester, width);
        await tester.pumpApp(_detail());
        expect(find.text('Northstar Homes'), findsWidgets);
        expect(find.text('NH'), findsOneWidget);
        expect(find.text('Contact & notes'), findsOneWidget);
        expect(find.text('Not provided'), findsOneWidget);
      });

      testWidgets('sections sit side by side only on expanded', (
        tester,
      ) async {
        await _setWidth(tester, width);
        await tester.pumpApp(_detail());
        final first = tester.getTopLeft(find.text('Contact & notes'));
        final second = tester.getTopLeft(find.text('Owned projects'));
        if (label == 'expanded') {
          expect(first.dy, second.dy);
        } else {
          expect(second.dy, greaterThan(first.dy));
        }
      });

      testWidgets('actions and the way back run', (tester) async {
        await _setWidth(tester, width);
        var edited = false;
        var returned = false;
        await tester.pumpApp(
          _detail(
            onEdit: () => edited = true,
            onReturn: () => returned = true,
          ),
        );
        await tester.tap(find.text('Edit client'));
        await tester.tap(find.text('Back to Bills review'));
        expect(edited, isTrue);
        expect(returned, isTrue);
      });
    });
  }

  testWidgets('shows loading', (tester) async {
    await _setWidth(tester, 1280);
    await tester.pumpApp(_detail(record: const AsyncValue.loading()));
    expect(find.text('Loading'), findsOneWidget);
  });

  testWidgets('a missing record offers a way back, not a retry', (
    tester,
  ) async {
    await _setWidth(tester, 1280);
    var back = false;
    await tester.pumpApp(
      _detail(
        record: const AsyncValue.error(
          Failure.notFound(message: 'Client not found.'),
          StackTrace.empty,
        ),
        onBack: () => back = true,
        onRetry: () {},
      ),
    );
    expect(find.text("Not found, or you don't have access."), findsOneWidget);
    expect(find.text('Try again'), findsNothing);
    await tester.tap(find.text('Back'));
    expect(back, isTrue);
  });

  testWidgets('a network failure offers retry', (tester) async {
    await _setWidth(tester, 1280);
    var retried = false;
    await tester.pumpApp(
      _detail(
        record: const AsyncValue.error(Failure.network(), StackTrace.empty),
        onRetry: () => retried = true,
      ),
    );
    await tester.tap(find.text('Try again'));
    expect(retried, isTrue);
  });

  testWidgets('a failed refresh keeps the record and explains', (
    tester,
  ) async {
    await _setWidth(tester, 1280);
    await tester.pumpApp(
      _detail(
        record: failedRefreshValue(
          const SampleClient('c1', 'Northstar Homes', 'B', '—'),
          const Failure.network(),
        ),
      ),
    );
    expect(find.text('No internet connection'), findsOneWidget);
    expect(find.text('Contact & notes'), findsOneWidget);
  });

  testWidgets('ProfileSummaryCard aligns actions to the right edge at 1280', (
    tester,
  ) async {
    await _setWidth(tester, 1280);
    await tester.pumpApp(
      Scaffold(
        body: ProfileSummaryCard(
          kicker: 'Employee',
          title: 'Ravi Kumar',
          actions: [ModuleAction(label: 'Edit employee', onPressed: () {})],
        ),
      ),
    );
    final actionRight = tester.getTopRight(
      find.ancestor(
        of: find.text('Edit employee'),
        matching: find.byType(ModuleActionButton),
      ),
    );
    expect(actionRight.dx, greaterThan(1200));
  });
}
