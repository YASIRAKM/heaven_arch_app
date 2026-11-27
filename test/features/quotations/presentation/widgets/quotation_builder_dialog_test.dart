import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/quotations/domain/calculations/quotation_preview_calculator.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_draft.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_kind.dart';
import 'package:heavens_architecture/features/quotations/presentation/widgets/quotation_builder_dialog.dart';
import 'package:heavens_architecture/shared/widgets/labeled_text_field.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';
import 'package:heavens_architecture/shared/widgets/submit_button.dart';

import '../../../../helpers/pump_app.dart';
import '../../fixtures/quotation_fixtures.dart';

/// Plays the page: holds busy and failure state and records submissions.
final class _Host {
  _Host({this.initial});

  final QuotationDraft? initial;
  final ValueNotifier<bool> busy = ValueNotifier(false);
  final failure = ValueNotifier<Failure?>(null);
  final drafts = <QuotationDraft>[];

  Widget dialog() => ListenableBuilder(
    listenable: Listenable.merge([busy, failure]),
    builder: (context, _) => QuotationBuilderDialog(
      title: 'Create quotation',
      submitLabel: 'Save draft',
      projectName: 'Greenfield Residence · Northstar Homes',
      today: DateTime(2026, 10, 28),
      initial: initial,
      templates: [template()],
      preview: QuotationPreviewCalculator.calculate,
      isSubmitting: busy.value,
      failure: failure.value,
      onSubmit: drafts.add,
      onCancel: () => Navigator.of(context).pop(),
    ),
  );
}

Future<_Host> _open(
  WidgetTester tester, {
  double width = 1280,
  QuotationDraft? initial,
}) async {
  tester.view.physicalSize = Size(width, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final host = _Host(initial: initial);
  await tester.pumpApp(
    Scaffold(
      body: Builder(
        builder: (context) => TextButton(
          onPressed: () => showRecordFormDialog<void>(
            context: context,
            builder: (_) => host.dialog(),
          ),
          child: const Text('Open'),
        ),
      ),
    ),
  );
  await tester.tap(find.text('Open'));
  await tester.pumpAndSettle();
  return host;
}

Finder _field(String label) => find.descendant(
  of: find.byWidgetPredicate((w) => w is LabeledTextField && w.label == label),
  matching: find.byType(EditableText),
);

Future<void> _save(WidgetTester tester) async {
  await tester.tap(find.text('Save draft'));
  await tester.pumpAndSettle();
}

void main() {
  for (final width in [360.0, 1280.0]) {
    testWidgets('lays out a loaded template at ${width.toInt()} wide', (
      tester,
    ) async {
      await _open(tester, width: width);

      await tester.tap(find.textContaining('Residential construction'));
      await tester.pumpAndSettle();

      expect(find.textContaining('Phase 01'), findsOneWidget);
      expect(find.text('Grand total'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('fits 320 wide at 2x text with a loaded template', (
    tester,
  ) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await _open(tester, width: 320);

    await tester.ensureVisible(find.textContaining('Residential construction'));
    await tester.tap(find.textContaining('Residential construction'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Phase 01'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('an empty builder asks for a title and a phase', (tester) async {
    final host = await _open(tester);

    await _save(tester);

    expect(find.text('This field is required.'), findsOneWidget);
    expect(
      find.text('Add at least one phase, or start from a template.'),
      findsOneWidget,
    );
    expect(host.drafts, isEmpty);
  });

  testWidgets('a template and a title make a draft', (tester) async {
    final host = await _open(tester);

    await tester.tap(find.textContaining('Residential construction'));
    await tester.pumpAndSettle();
    await tester.enterText(_field('Title'), '  G+1 residence ');
    await tester.tap(find.text('Variation'));
    await tester.pumpAndSettle();
    await _save(tester);

    final draft = host.drafts.single;
    expect(draft.title, 'G+1 residence');
    expect(draft.kind, QuotationKind.additional);
    expect(draft.quotationDate, DateTime.utc(2026, 10, 28));
    expect(draft.phases.single.name, 'RCC Belt');
    expect(draft.phases.single.sortOrder, 1);
    expect(draft.phases.single.lines.single.laborAmount, d('20000'));
  });

  testWidgets('typed amounts update the preview totals', (tester) async {
    await _open(tester);

    await tester.tap(find.text('Add phase'));
    await tester.pumpAndSettle();
    await tester.enterText(_field('Labour cost'), '1000.50');
    await tester.enterText(_field('Material cost'), '499.50');
    await tester.pump();

    expect(
      find.textContaining('preview grand total ₹1,500.00'),
      findsOneWidget,
    );
  });

  testWidgets('blank amounts are sent as zero', (tester) async {
    final host = await _open(tester);

    await tester.tap(find.text('Add phase'));
    await tester.pumpAndSettle();
    await tester.enterText(_field('Title'), 'Fees only');
    await tester.enterText(_field('Phase 1 name'), 'Design');
    await tester.enterText(_field('Line 1 description'), '2D plan');
    await _save(tester);

    final line = host.drafts.single.phases.single.lines.single;
    expect(line.laborAmount, d('0'));
    expect(line.materialAmount, d('0'));
    expect(line.itemNo, '1.1');
  });

  testWidgets('editing starts from the saved draft', (tester) async {
    await _open(tester, initial: draft());

    expect(find.text('G+1 residence'), findsOneWidget);
    expect(find.text('RCC Belt'), findsOneWidget);
    expect(find.textContaining('Residential construction'), findsNothing);
  });

  testWidgets('server field errors appear on the field and in the message', (
    tester,
  ) async {
    final host = await _open(tester, initial: draft());

    host.failure.value = const Failure.validation(
      message: 'One or more validation errors occurred.',
      fields: {
        'Title': ['Title must be 200 characters or fewer.'],
        'phases[0].lines[0].description': ['Description is required.'],
      },
    );
    await tester.pumpAndSettle();

    expect(find.text('Title must be 200 characters or fewer.'), findsOneWidget);
    expect(
      find.textContaining('Phase 1, line 1: Description is required.'),
      findsOneWidget,
    );

    await tester.enterText(_field('Title'), 'Shorter title');
    await tester.pump();
    expect(find.text('Title must be 200 characters or fewer.'), findsNothing);
  });

  testWidgets('saving is blocked while a save is in flight', (tester) async {
    final host = await _open(tester, initial: draft());

    host.busy.value = true;
    await tester.pump();
    await tester.tap(find.byType(SubmitButton), warnIfMissed: false);
    await tester.pump();

    expect(host.drafts, isEmpty);
  });

  group('describeBuilderFailure', () {
    test('leaves top-level validation errors to their fields', () {
      const failure = Failure.validation(
        message: 'Invalid',
        fields: {
          'title': ['Required'],
        },
      );

      expect(describeBuilderFailure(failure), isNull);
    });

    test('locates nested errors by phase and line', () {
      const failure = Failure.validation(
        message: 'Invalid',
        fields: {
          'phases[1]': ['A phase needs a line.'],
          'phases[0].lines[2].laborAmount': ['Too large.'],
        },
      );

      expect(
        describeBuilderFailure(failure),
        'Invalid\nPhase 2: A phase needs a line.\nPhase 1, line 3: Too large.',
      );
    });

    test('shows any other failure message', () {
      const failure = Failure.invalidState(message: 'The project is closed.');

      expect(describeBuilderFailure(failure), 'The project is closed.');
    });
  });
}
