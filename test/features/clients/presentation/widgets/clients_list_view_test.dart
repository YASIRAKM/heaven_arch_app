import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client.dart';
import 'package:heavens_architecture/features/clients/presentation/models/clients_list_args.dart';
import 'package:heavens_architecture/features/clients/presentation/widgets/clients_list_view.dart';

import '../../../../helpers/layout_matrix.dart';
import '../../../../helpers/pump_app.dart';
import '../../fixtures/clients_fixtures.dart';

void main() {
  Widget view({
    AsyncValue<Paged<Client>>? clients,
    AsyncValue<int> count = const AsyncData(24),
    ClientsListArgs args = const ClientsListArgs(),
    ValueChanged<Client>? onOpen,
    ValueChanged<ClientListFilter>? onFilter,
    VoidCallback? onAdd,
    VoidCallback? onRetry,
  }) => Scaffold(
    body: ClientsListView(
      clients:
          clients ??
          AsyncData(
            pageOf([
              sampleClient(),
              sampleClient(
                id: 'c2',
                name: 'Cedar Grove Living',
                isArchived: true,
                phone: null,
                email: null,
              ),
            ]),
          ),
      activeClientCount: count,
      args: args,
      onSearchChanged: (_) {},
      onFilterChanged: onFilter ?? (_) {},
      onPageChanged: (_) {},
      onClearFilters: () {},
      onOpenClient: onOpen ?? (_) {},
      onRetry: onRetry ?? () {},
      onAddClient: onAdd,
    ),
  );

  Future<void> setWidth(WidgetTester tester, double width) async {
    tester.view.physicalSize = Size(width, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
  }

  for (final width in [400.0, 1280.0]) {
    group('at $width wide', () {
      testWidgets('shows rows, contact, status and the metric', (
        tester,
      ) async {
        await setWidth(tester, width);
        await tester.pumpApp(view());

        expect(find.text('Northstar Homes'), findsWidgets);
        expect(
          find.text('+91 98765 01234 · aarav@northstarhomes.in'),
          findsOneWidget,
        );
        expect(find.text('Not provided'), findsWidgets);
        expect(find.text('Archived'), findsOneWidget);
        expect(find.text('24'), findsOneWidget);
      });

      testWidgets('row action opens the client', (tester) async {
        await setWidth(tester, width);
        Client? opened;
        await tester.pumpApp(view(onOpen: (c) => opened = c));

        await tester.tap(find.text('Open profile').first);

        expect(opened?.id, 'c1');
      });

      testWidgets('shows the empty copy with Add client', (tester) async {
        await setWidth(tester, width);
        await tester.pumpApp(
          view(clients: AsyncData(pageOf(const [])), onAdd: () {}),
        );

        expect(find.text('No clients yet'), findsOneWidget);
        expect(find.text('Add client'), findsWidgets);
      });

      testWidgets('shows the no-match copy when filtered', (tester) async {
        await setWidth(tester, width);
        await tester.pumpApp(
          view(
            clients: AsyncData(pageOf(const [])),
            args: const ClientsListArgs(search: 'zzz'),
          ),
        );

        expect(find.text('No matching clients'), findsOneWidget);
      });

      testWidgets('shows loading', (tester) async {
        await setWidth(tester, width);
        await tester.pumpApp(view(clients: const AsyncLoading()));

        expect(find.byType(CircularProgressIndicator), findsWidgets);
      });

      testWidgets('shows the error with retry', (tester) async {
        await setWidth(tester, width);
        var retried = false;
        await tester.pumpApp(
          view(
            clients: const AsyncError(Failure.network(), StackTrace.empty),
            onRetry: () => retried = true,
          ),
        );

        await tester.tap(find.text('Try again').first);

        expect(retried, isTrue);
      });
    });
  }

  testWidgets('filter chips report the chosen filter', (tester) async {
    await setWidth(tester, 1280);
    ClientListFilter? chosen;
    await tester.pumpApp(view(onFilter: (f) => chosen = f));

    await tester.tap(find.text('All clients'));

    expect(chosen, ClientListFilter.all);
  });

  testWidgets('Add client is disabled without permission', (tester) async {
    await setWidth(tester, 1280);
    await tester.pumpApp(view());

    final button = tester.widget<ButtonStyleButton>(
      find.ancestor(
        of: find.text('Add client'),
        matching: find.bySubtype<ButtonStyleButton>(),
      ),
    );
    expect(button.onPressed, isNull);
  });

  testWidgets('the metric shows a dash while the count loads', (tester) async {
    await setWidth(tester, 1280);
    await tester.pumpApp(view(count: const AsyncLoading()));

    expect(find.text('—'), findsOneWidget);
  });

  testLayoutMatrix('ClientsListView', view);
}
