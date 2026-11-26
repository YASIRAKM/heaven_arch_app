import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/api_error_codes.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/shared/widgets/module/form/confirm_action_dialog.dart';

import '../../../../helpers/layout_matrix.dart';
import '../../../../helpers/pump_app.dart';
import '../module_fakes.dart';

final class _Host {
  final ValueNotifier<bool> busy = ValueNotifier(false);
  final failure = ValueNotifier<Failure?>(null);
  final keys = SequentialKeyGenerator();
  final confirmed = <IdempotencyKey>[];
  int cancelled = 0;

  Widget dialog() => ListenableBuilder(
    listenable: Listenable.merge([busy, failure]),
    builder: (context, _) => ConfirmActionDialog(
      title: 'Confirm and post bill',
      message:
          'Posting debits project credit and increases vendor payable. '
          'It is not a payment.',
      summary: 'MB-018 · Kaveri Cement & Steel · ₹6,40,000.00',
      confirmLabel: 'Post bill',
      keyGenerator: keys,
      isSubmitting: busy.value,
      failure: failure.value,
      onConfirm: confirmed.add,
      onCancel: () => cancelled++,
    ),
  );
}

Future<_Host> _pump(WidgetTester tester, double width) async {
  tester.view.physicalSize = Size(width, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final host = _Host();
  await tester.pumpApp(host.dialog());
  return host;
}

void main() {
  testLayoutMatrix('ConfirmActionDialog', () => _Host().dialog());

  for (final width in [400.0, 1280.0]) {
    testWidgets('names the record and consequence at $width', (tester) async {
      await _pump(tester, width);
      expect(find.textContaining('MB-018'), findsOneWidget);
      expect(find.textContaining('It is not a payment.'), findsOneWidget);
    });

    testWidgets('a retry reuses the key at $width', (tester) async {
      final host = await _pump(tester, width);
      await tester.tap(find.text('Post bill'));
      host.failure.value = const Failure.network();
      await tester.pump();
      await tester.tap(find.text('Post bill'));

      expect(host.confirmed.map((k) => k.value), ['key-1', 'key-1']);
      expect(find.text('No internet connection'), findsOneWidget);
    });
  }

  testWidgets('an idempotency conflict gets a new key', (tester) async {
    final host = await _pump(tester, 1280);
    host.failure.value = const Failure.conflict(
      message: 'Conflict',
      code: ApiErrorCodes.idempotencyConflict,
    );
    await tester.pump();
    await tester.tap(find.text('Post bill'));
    expect(host.confirmed.single.value, 'key-2');
  });

  testWidgets('cannot confirm or cancel while submitting', (tester) async {
    final host = await _pump(tester, 1280);
    host.busy.value = true;
    await tester.pump();
    await tester.tap(find.text('Cancel'), warnIfMissed: false);
    await tester.tap(find.byTooltip('Close'), warnIfMissed: false);
    expect(host.cancelled, 0);
    expect(host.confirmed, isEmpty);
  });
}
