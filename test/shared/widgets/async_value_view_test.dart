import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/labeled_text_field.dart';
import 'package:heavens_architecture/shared/widgets/records_table.dart';

import '../../helpers/async_values.dart';
import '../../helpers/pump_app.dart';

Widget _view(AsyncValue<String> value, {VoidCallback? onBack}) => Scaffold(
  body: AsyncValueView<String>(
    value: value,
    onRetry: () {},
    onBack: onBack,
    data: (context, data, status) => Text(
      '$data refreshing=${status.isRefreshing} error=${status.error != null}',
    ),
  ),
);

void main() {
  group('AsyncValueView', () {
    testWidgets('shows loading first', (tester) async {
      await tester.pumpApp(_view(const AsyncValue.loading()));
      expect(find.text('Loading'), findsOneWidget);
    });

    testWidgets('shows data', (tester) async {
      await tester.pumpApp(_view(const AsyncValue.data('rows')));
      expect(find.text('rows refreshing=false error=false'), findsOneWidget);
    });

    testWidgets('keeps data while refreshing', (tester) async {
      await tester.pumpApp(
        _view(refreshingValue('rows')),
      );
      expect(find.text('rows refreshing=true error=false'), findsOneWidget);
    });

    testWidgets('keeps data when a refresh fails', (tester) async {
      await tester.pumpApp(
        _view(failedRefreshValue('rows', const Failure.network())),
      );
      expect(find.text('rows refreshing=false error=true'), findsOneWidget);
    });

    testWidgets('forbidden offers back, not retry', (tester) async {
      var back = false;
      await tester.pumpApp(
        _view(
          const AsyncValue.error(
            Failure.forbidden(message: 'Not allowed for your role.'),
            StackTrace.empty,
          ),
          onBack: () => back = true,
        ),
      );
      expect(find.text('Not allowed for your role.'), findsOneWidget);
      await tester.tap(find.text('Back'));
      expect(back, isTrue);
    });

    test('unknown errors get generic text', () {
      expect(asyncErrorMessage(StateError('x')), 'Something went wrong.');
    });
  });

  testWidgets('RecordsTable nested mode uses the primary controller', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpApp(
      Scaffold(
        body: RecordsTable<int>(
          columns: [
            RecordColumn(label: 'N', width: 300, cell: (_, n) => Text('$n')),
          ],
          rows: const [1, 2, 3],
          rowKey: (n) => n,
          nestedScroll: true,
        ),
      ),
    );
    final list = tester.widget<ListView>(find.byType(ListView));
    expect(list.primary, isTrue);
    expect(list.controller, isNull);
  });

  testWidgets('LabeledTextField marks required fields and shows a unit', (
    tester,
  ) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    await tester.pumpApp(
      Scaffold(
        body: LabeledTextField(
          label: 'Daily wage',
          controller: controller,
          isRequired: true,
          suffixText: '₹ / day',
        ),
      ),
    );
    expect(find.text('₹ / day'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('Daily wage, required')), findsWidgets);
  });
}
