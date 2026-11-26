import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/advances/presentation/widgets/party_picker_dialog.dart';

import '../../../../helpers/pump_app.dart';

const _options = [
  PartyOption(id: 'p1', title: 'Greenfield Residence', subtitle: 'Northstar'),
  PartyOption(id: 'p2', title: 'Lakeview Renovation', disabledReason: 'Closed'),
];

Paged<PartyOption> _page(List<PartyOption> items) => Paged(
  items: items,
  page: 1,
  pageSize: 25,
  totalCount: items.length,
  totalPages: 1,
);

void main() {
  Future<List<Object>> pump(
    WidgetTester tester, {
    AsyncValue<Paged<PartyOption>>? results,
    Size size = const Size(1280, 900),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final events = <Object>[];
    await tester.pumpApp(
      PartyPickerDialog(
        title: 'Choose project',
        searchHint: 'Search project',
        results: results ?? AsyncData(_page(_options)),
        onSearchChanged: (s) => events.add('search:$s'),
        onSelected: (o) => events.add('selected:${o.id}'),
        onPageChanged: (p) => events.add('page:$p'),
        onRetry: () => events.add('retry'),
        onClose: () => events.add('close'),
        debounce: Duration.zero,
      ),
    );
    await tester.pump();
    return events;
  }

  for (final size in const [Size(400, 900), Size(1280, 900)]) {
    testWidgets('selects an option at ${size.width.toInt()} wide', (
      tester,
    ) async {
      final events = await pump(tester, size: size);

      await tester.tap(find.text('Greenfield Residence'));

      expect(events, ['selected:p1']);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('a disabled option shows why and cannot be chosen', (
    tester,
  ) async {
    final events = await pump(tester);

    await tester.tap(find.text('Lakeview Renovation'));

    expect(events, isEmpty);
    expect(find.text('Closed'), findsOneWidget);
  });

  testWidgets('reports trimmed search text', (tester) async {
    final events = await pump(tester);

    await tester.enterText(find.byType(TextField), ' green ');
    await tester.pump();

    expect(events, ['search:green']);
  });

  testWidgets('shows no matches for an empty page', (tester) async {
    await pump(tester, results: AsyncData(_page(const [])));

    expect(find.text('No matches. Try another search.'), findsOneWidget);
  });

  testWidgets('offers retry after a network failure', (tester) async {
    final events = await pump(
      tester,
      results: const AsyncError(Failure.network(), StackTrace.empty),
    );

    await tester.tap(find.text('Try again'));

    expect(events, ['retry']);
  });

  testWidgets('shows progress while loading', (tester) async {
    await pump(tester, results: const AsyncLoading());

    expect(find.byType(LinearProgressIndicator), findsOneWidget);
  });
}
