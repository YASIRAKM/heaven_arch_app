import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/shared/bills/bill_flow_panel.dart';

import '../../helpers/pump_app.dart';

void main() {
  testWidgets('materials copy shows the steps and the posting effects', (
    tester,
  ) async {
    await tester.pumpApp(
      const Scaffold(body: SingleChildScrollView(child: BillFlowPanel())),
    );

    expect(find.text('How a bill moves'), findsOne);
    expect(find.text('Capture · review · post'), findsOne);
    expect(find.text('Debited by the net bill'), findsOne);
    expect(find.text('Increased by the net bill'), findsOne);
    expect(find.text('No entry when a bill posts'), findsOne);
    expect(
      find.bySemanticsLabel('Workflow stages: Draft, Reviewed, Posted'),
      findsOne,
    );
  });

  testWidgets('review copy says the effects apply when posted', (
    tester,
  ) async {
    await tester.pumpApp(
      const Scaffold(
        body: SingleChildScrollView(child: BillFlowPanel.review()),
      ),
    );

    expect(find.text('Source and net calculation'), findsOne);
    expect(find.text('Debited by the net bill when posted'), findsOne);
    expect(find.text('Increased by the net bill when posted'), findsOne);
    expect(
      find.bySemanticsLabel('Bill stages: Draft, Reviewed, Posted'),
      findsOne,
    );
  });
}
