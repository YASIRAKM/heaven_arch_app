import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// Scrolls the page until the first match of [finder] is built and on
/// screen.
///
/// The module scaffolds build their records lazily below the header, metrics
/// and filters, so rows (and controls below the fold) do not exist in the
/// tree until the page has scrolled to them. [finder] may match several
/// widgets (for example a row action repeated per row); the first is shown.
Future<void> revealPayroll(WidgetTester tester, Finder finder) async {
  final scrollable = find.byType(Scrollable).first;
  for (var i = 0; i < 50 && finder.evaluate().isEmpty; i++) {
    await tester.drag(scrollable, const Offset(0, -200));
    await tester.pump();
  }
  expect(finder, findsWidgets);
  await tester.ensureVisible(finder.first);
  // A bounded pump, not pumpAndSettle: a refreshing list shows an
  // indeterminate progress bar that never settles.
  await tester.pump(const Duration(milliseconds: 300));
}
