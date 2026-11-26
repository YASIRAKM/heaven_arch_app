import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/cashbook/presentation/widgets/cashbook_balance_panel.dart';

import '../../../../helpers/layout_matrix.dart';
import '../../../../helpers/pump_app.dart';
import '../../fixtures/cashbook_fixtures.dart';

Widget _panel() => Scaffold(
  body: SingleChildScrollView(
    child: CashbookBalancePanel(summary: cashbookSummary),
  ),
);

void main() {
  testWidgets('shows the server figures, accounts and rule', (tester) async {
    await tester.pumpApp(_panel());

    expect(find.text('Opening-to-closing balance'), findsOneWidget);
    expect(find.text('₹6.25L'), findsOneWidget);
    expect(find.textContaining('Bank · Bank'), findsOneWidget);
    expect(find.text('−₹53,549.00'), findsOneWidget);
    expect(find.textContaining('never the project balance'), findsOneWidget);
  });

  testWidgets('reads the equation terms to assistive technology', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await tester.pumpApp(_panel());

    expect(
      find.bySemanticsLabel(RegExp('^Closing balance ₹6,24,561.00')),
      findsOneWidget,
    );
    handle.dispose();
  });

  testLayoutMatrix('balance panel', _panel);
}
