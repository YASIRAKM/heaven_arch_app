import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';
import 'package:heavens_architecture/shared/widgets/brand_lockup.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/empty_state.dart';
import 'package:heavens_architecture/shared/widgets/error_state.dart';
import 'package:heavens_architecture/shared/widgets/labeled_text_field.dart';
import 'package:heavens_architecture/shared/widgets/loading_state.dart';
import 'package:heavens_architecture/shared/widgets/metric_grid.dart';
import 'package:heavens_architecture/shared/widgets/page_header.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../helpers/layout_matrix.dart';
import '../../helpers/pump_app.dart';

const _longText =
    'A long message that has to wrap on a narrow screen with large text '
    'instead of overflowing or being cut off at the edge.';

const _metrics = [
  MetricData(
    label: 'Remaining credit',
    value: '₹6,56,200.00',
    icon: LucideIcons.circleDollarSign,
    note: 'Approved credits less debits',
    tone: MetricTone.positive,
  ),
  MetricData(
    label: 'Bills to review',
    value: '12',
    icon: LucideIcons.clipboardCheck,
    tone: MetricTone.warning,
  ),
  MetricData(label: 'Crew', value: '48', icon: LucideIcons.users),
  MetricData(label: 'Projects', value: '7', icon: LucideIcons.folderKanban),
];

Future<void> setWidth(WidgetTester tester, double width) async {
  tester.view.physicalSize = Size(width, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

void main() {
  group('PageHeader', () {
    Widget header() => Scaffold(
      body: PageHeader(
        title: 'Bills review',
        eyebrow: 'Money',
        subtitle: _longText,
        icon: LucideIcons.receipt,
        actions: [
          FilledButton(onPressed: () {}, child: const Text('Add bill')),
        ],
      ),
    );

    // Pages scroll, so a header taller than a short screen must not overflow.
    testLayoutMatrix(
      'PageHeader',
      () => Scaffold(
        body: SingleChildScrollView(
          child: PageHeader(
            title: 'Bills review',
            eyebrow: 'Money',
            subtitle: _longText,
            icon: LucideIcons.receipt,
            actions: [
              FilledButton(onPressed: () {}, child: const Text('Add bill')),
            ],
          ),
        ),
      ),
    );

    testWidgets('marks the title as a heading', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpApp(header());
      expect(
        tester.getSemantics(find.text('Bills review')),
        matchesSemantics(label: 'Bills review', isHeader: true),
      );
      handle.dispose();
    });

    testWidgets('puts actions below the title on compact', (tester) async {
      await setWidth(tester, 400);
      await tester.pumpApp(header());
      final title = tester.getBottomLeft(find.text('Bills review'));
      final action = tester.getTopLeft(find.text('Add bill'));
      expect(action.dy, greaterThan(title.dy));
    });

    testWidgets('puts actions flush on the right edge on expanded', (
      tester,
    ) async {
      await setWidth(tester, 1280);
      await tester.pumpApp(header());
      final title = tester.getTopRight(find.text('Bills review'));
      final action = tester.getTopLeft(find.text('Add bill'));
      final actionRight = tester.getTopRight(
        find.widgetWithText(FilledButton, 'Add bill'),
      );
      expect(action.dy, lessThan(title.dy + 60));
      expect(actionRight.dx, 1280);
    });
  });

  group('MetricGrid', () {
    testLayoutMatrix(
      'MetricGrid',
      () => const Scaffold(
        body: SingleChildScrollView(child: MetricGrid(metrics: _metrics)),
      ),
    );

    double firstCardWidth(WidgetTester tester) =>
        tester.getSize(find.byKey(const ValueKey('Remaining credit'))).width;

    testWidgets('uses 4 columns on expanded', (tester) async {
      await setWidth(tester, 1280);
      await tester.pumpApp(const Scaffold(body: MetricGrid(metrics: _metrics)));
      expect(firstCardWidth(tester), lessThan(1280 / 3));
    });

    testWidgets('uses 2 columns on medium', (tester) async {
      await setWidth(tester, 800);
      await tester.pumpApp(const Scaffold(body: MetricGrid(metrics: _metrics)));
      expect(firstCardWidth(tester), closeTo((800 - 14) / 2, 0.5));
    });

    testWidgets('drops to 1 column when cells would be narrow', (tester) async {
      await setWidth(tester, 280);
      await tester.pumpApp(const Scaffold(body: MetricGrid(metrics: _metrics)));
      expect(firstCardWidth(tester), 280);
    });

    testWidgets('reads label, value and note together', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpApp(const Scaffold(body: MetricGrid(metrics: _metrics)));
      expect(
        find.bySemanticsLabel(
          'Remaining credit: ₹6,56,200.00. Approved credits less debits',
        ),
        findsOneWidget,
      );
      handle.dispose();
    });
  });

  group('StatusBadge', () {
    testLayoutMatrix(
      'StatusBadge',
      () => const Scaffold(
        body: StatusBadge(label: _longText, tone: StatusTone.warning),
      ),
    );

    for (final tone in StatusTone.values) {
      testWidgets('always shows its text for $tone', (tester) async {
        await tester.pumpApp(
          Scaffold(
            body: StatusBadge(label: 'Posted', tone: tone),
          ),
        );
        expect(find.textContaining('Posted'), findsOneWidget);
      });
    }

    testWidgets('pairs success with an icon, not just color', (tester) async {
      await tester.pumpApp(
        const Scaffold(
          body: StatusBadge(label: 'Paid', tone: StatusTone.success),
        ),
      );
      expect(find.byIcon(LucideIcons.check), findsOneWidget);
    });
  });

  group('Callout', () {
    for (final tone in CalloutTone.values) {
      testLayoutMatrix(
        'Callout $tone',
        () => Scaffold(
          body: Callout(message: _longText, tone: tone),
        ),
      );
    }

    testWidgets('is announced as a live region', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpApp(const Scaffold(body: Callout(message: 'Saved')));
      expect(
        tester.getSemantics(find.byType(Callout)),
        matchesSemantics(label: 'Saved', isLiveRegion: true),
      );
      handle.dispose();
    });
  });

  group('EmptyState', () {
    testLayoutMatrix(
      'EmptyState',
      () => Scaffold(
        body: EmptyState(
          title: 'No matching records',
          message: _longText,
          action: OutlinedButton(onPressed: () {}, child: const Text('Clear')),
        ),
      ),
    );

    testWidgets('shows title, message and action', (tester) async {
      await tester.pumpApp(
        Scaffold(
          body: EmptyState(
            title: 'Nothing yet',
            message: 'Add one',
            action: TextButton(onPressed: () {}, child: const Text('Add')),
          ),
        ),
      );
      expect(find.text('Nothing yet'), findsOneWidget);
      expect(find.text('Add one'), findsOneWidget);
      expect(find.text('Add'), findsOneWidget);
    });
  });

  group('LoadingState', () {
    testLayoutMatrix('LoadingState', () => const LoadingState());

    testWidgets('announces its message', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpApp(const LoadingState(message: 'Loading bills'));
      expect(find.bySemanticsLabel('Loading bills'), findsOneWidget);
      handle.dispose();
    });

    testWidgets('stops the spinner when motion is reduced', (tester) async {
      await tester.pumpApp(
        const MediaQuery(
          data: MediaQueryData(disableAnimations: true),
          child: LoadingState(),
        ),
      );
      final spinner = tester.widget<CircularProgressIndicator>(
        find.byType(CircularProgressIndicator),
      );
      expect(spinner.value, isNotNull);
    });
  });

  group('ErrorState', () {
    testLayoutMatrix(
      'ErrorState',
      () => Scaffold(
        body: ErrorState(message: _longText, onRetry: () {}),
      ),
    );

    testWidgets('calls onRetry', (tester) async {
      var retries = 0;
      await tester.pumpApp(
        Scaffold(
          body: ErrorState(message: 'Offline', onRetry: () => retries++),
        ),
      );
      await tester.tap(find.text('Try again'));
      expect(retries, 1);
    });

    testWidgets('hides retry when there is no callback', (tester) async {
      await tester.pumpApp(
        const Scaffold(body: ErrorState(message: 'Offline')),
      );
      expect(find.text('Try again'), findsNothing);
    });
  });

  group('BrandLockup', () {
    testLayoutMatrix(
      'BrandLockup',
      () => const Scaffold(body: Center(child: BrandLockup())),
    );

    testWidgets('has one accessible name', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpApp(const Scaffold(body: BrandLockup()));
      expect(
        find.bySemanticsLabel('WorkLedger, Heavens Architectures'),
        findsOneWidget,
      );
      handle.dispose();
    });
  });

  group('LabeledTextField', () {
    late TextEditingController controller;

    setUp(() => controller = TextEditingController());
    tearDown(() => controller.dispose());

    testLayoutMatrix(
      'LabeledTextField',
      () => Scaffold(
        body: LabeledTextField(
          label: 'Business name',
          controller: TextEditingController(),
          helperText: _longText,
          errorText: _longText,
        ),
      ),
    );

    testWidgets('the label is the accessible name', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpApp(
        Scaffold(
          body: LabeledTextField(label: 'Email', controller: controller),
        ),
      );
      final node = tester.getSemantics(find.byType(TextField));
      expect(node.label, contains('Email'));
      handle.dispose();
    });

    testWidgets('shows a server error next to the field', (tester) async {
      await tester.pumpApp(
        Scaffold(
          body: LabeledTextField(
            label: 'Email',
            controller: controller,
            errorText: 'Already in use',
          ),
        ),
      );
      expect(find.text('Already in use'), findsOneWidget);
    });

    testWidgets('wraps a long error instead of cutting it off', (tester) async {
      await setWidth(tester, 320);
      await tester.pumpApp(
        Scaffold(
          body: LabeledTextField(
            label: 'Email',
            controller: controller,
            errorText: _longText,
          ),
        ),
      );
      final error = tester.widget<Text>(find.text(_longText));
      expect(error.maxLines, greaterThan(1));
    });

    testWidgets('runs the validator through the Form', (tester) async {
      final key = GlobalKey<FormState>();
      await tester.pumpApp(
        Scaffold(
          body: Form(
            key: key,
            child: LabeledTextField(
              label: 'Email',
              controller: controller,
              validator: (value) => 'Required',
            ),
          ),
        ),
      );
      expect(key.currentState!.validate(), isFalse);
      await tester.pump();
      expect(find.text('Required'), findsOneWidget);
    });
  });

  group('failureMessage', () {
    test('uses the server message', () {
      expect(failureMessage(const Failure.server(message: 'Nope')), 'Nope');
    });

    test('uses the default network message', () {
      expect(
        failureMessage(const Failure.network()),
        'No internet connection',
      );
    });

    test('hides storage details from the user', () {
      expect(
        failureMessage(const Failure.cache(message: 'prefs write failed')),
        isNot(contains('prefs')),
      );
    });

    test('covers unauthorized and unexpected', () {
      expect(failureMessage(const Failure.unauthorized()), isNotEmpty);
      expect(failureMessage(const Failure.unexpected()), isNotEmpty);
    });
  });
}
