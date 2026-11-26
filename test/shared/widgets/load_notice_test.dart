import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/shared/widgets/load_notice.dart';

import '../../helpers/pump_app.dart';

void main() {
  testWidgets('says what is missing and retries a retryable failure', (
    tester,
  ) async {
    var retries = 0;
    await tester.pumpApp(
      Scaffold(
        body: LoadNotice(
          subject: 'Period totals',
          error: const Failure.network(),
          retryLabel: 'Retry totals',
          onRetry: () => retries++,
        ),
      ),
    );

    expect(find.textContaining('Period totals could not be loaded.'), findsOne);
    await tester.tap(find.text('Retry totals'));
    expect(retries, 1);
  });

  testWidgets('offers no retry for a forbidden failure', (tester) async {
    await tester.pumpApp(
      Scaffold(
        body: LoadNotice(
          subject: 'Record counts',
          error: const Failure.forbidden(message: 'Not allowed.'),
          retryLabel: 'Retry counts',
          onRetry: () {},
        ),
      ),
    );

    expect(find.text('Retry counts'), findsNothing);
  });

  testWidgets('hides the button when onRetry is null', (tester) async {
    await tester.pumpApp(
      const Scaffold(
        body: LoadNotice(
          subject: 'Project names',
          error: Failure.network(),
          retryLabel: 'Retry names',
          onRetry: null,
        ),
      ),
    );

    expect(find.text('Retry names'), findsNothing);
  });
}
