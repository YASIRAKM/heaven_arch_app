import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_project_filter.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_project_view_data.dart';
import 'package:heavens_architecture/features/settlement/presentation/widgets/settlement_projects_view.dart';
import 'package:heavens_architecture/shared/widgets/error_state.dart';
import 'package:heavens_architecture/shared/widgets/loading_state.dart';

import '../../../../helpers/layout_matrix.dart';
import '../../../../helpers/pump_app.dart';
import '../../fixtures/settlement_fixtures.dart';

Widget _view({
  AsyncValue<Paged<SettlementProjectViewData>>? projects,
  SettlementProjectFilter filter = SettlementProjectFilter.all,
  String search = '',
  ValueChanged<SettlementProjectFilter>? onFilter,
  ValueChanged<String>? onSearch,
  ValueChanged<SettlementProjectViewData>? onOpen,
  VoidCallback? onRetry,
}) => Scaffold(
  body: SettlementProjectsView(
    projects: projects ?? AsyncValue.data(onePage(settlementProjects)),
    filter: filter,
    onFilterChanged: onFilter ?? (_) {},
    search: search,
    onSearchChanged: onSearch ?? (_) {},
    onOpenProject: onOpen ?? (_) {},
    onRetry: onRetry,
  ),
);

void main() {
  for (final width in [400.0, 1280.0]) {
    group('at ${width.toInt()} wide', () {
      Future<void> size(WidgetTester tester) async {
        tester.view.physicalSize = Size(width, 1000);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
      }

      testWidgets('lists projects with their status', (tester) async {
        await size(tester);
        await tester.pumpApp(_view());

        expect(find.text('Settlement & closeout'), findsOneWidget);
        expect(find.text('Villa - Whitefield'), findsOneWidget);
        expect(find.text('Closed'), findsWidgets);
      });

      testWidgets('opens a project reconciliation', (tester) async {
        await size(tester);
        SettlementProjectViewData? opened;
        await tester.pumpApp(_view(onOpen: (p) => opened = p));

        await tester.ensureVisible(find.text('Open reconciliation').first);
        await tester.tap(find.text('Open reconciliation').first);

        expect(opened?.id, 'p1');
      });

      testWidgets('reports a status filter', (tester) async {
        await size(tester);
        SettlementProjectFilter? chosen;
        await tester.pumpApp(_view(onFilter: (f) => chosen = f));

        final chip = find.byKey(const ValueKey('filter-On hold'));
        await tester.ensureVisible(chip);
        await tester.tap(chip);

        expect(chosen, SettlementProjectFilter.onHold);
      });

      testWidgets('shows loading, then an error with retry', (tester) async {
        await size(tester);
        var retries = 0;
        await tester.pumpApp(_view(projects: const AsyncValue.loading()));
        expect(find.byType(LoadingState), findsOneWidget);

        await tester.pumpApp(
          _view(
            projects: const AsyncValue.error(
              Failure.network(),
              StackTrace.empty,
            ),
            onRetry: () => retries++,
          ),
        );
        expect(find.byType(ErrorState), findsOneWidget);
        await tester.tap(find.text('Try again'));
        expect(retries, 1);
      });

      testWidgets('separates empty from no match', (tester) async {
        await size(tester);
        await tester.pumpApp(
          _view(projects: AsyncValue.data(onePage(const []))),
        );
        expect(find.text('No projects yet'), findsOneWidget);

        await tester.pumpApp(
          _view(
            projects: AsyncValue.data(onePage(const [])),
            search: 'zzz',
          ),
        );
        expect(find.text('No matching projects'), findsOneWidget);
      });
    });
  }

  testLayoutMatrix('settlement projects', _view);
}
