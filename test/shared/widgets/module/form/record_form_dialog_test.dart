import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/api_error_codes.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_validators.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_values.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';

import '../../../../helpers/layout_matrix.dart';
import '../../../../helpers/pump_app.dart';
import '../module_fakes.dart';

const _owner = TextFieldSpec(
  key: 'clientOwner',
  label: 'Client owner',
  readOnly: true,
);
const _name = TextFieldSpec(key: 'name', label: 'Project name', required: true);
const _email = TextFieldSpec(
  key: 'email',
  label: 'Email',
  kind: TextFieldKind.email,
);
const _category = SelectFieldSpec<SampleCategory>(
  key: 'category',
  label: 'Category',
  required: true,
  options: [
    ModuleOption(value: SampleCategory.newBuilding, label: 'New Building'),
    ModuleOption(value: SampleCategory.renovation, label: 'Renovation'),
  ],
);
const _amount = NumberFieldSpec(
  key: 'amount',
  label: 'Amount',
  unit: '₹',
  rule: NumberRule.positive,
  required: true,
);
const _notes = TextAreaFieldSpec(key: 'notes', label: 'Notes');
final _date = DateFieldSpec(key: 'targetDate', label: 'Target date');

final _fields = <RecordFieldSpec<Object?>>[
  _owner,
  _name,
  _email,
  _category,
  _amount,
  _date,
  _notes,
];

final RecordFormValues _initial = const RecordFormValues.empty()
    .set(_owner, 'Northstar Homes')
    .set(_category, SampleCategory.renovation);

/// Plays the page: holds busy and failure state and records callbacks.
final class _Host {
  final ValueNotifier<bool> busy = ValueNotifier(false);
  final failure = ValueNotifier<Failure?>(null);
  final keys = SequentialKeyGenerator();
  final submissions = <RecordFormSubmission>[];
  int cancelled = 0;

  Widget dialog() => ListenableBuilder(
    listenable: Listenable.merge([busy, failure]),
    builder: (context, _) => RecordFormDialog(
      title: 'Add project',
      subtitle: 'Northstar Homes',
      note: 'The owner is inherited from this client.',
      fields: _fields,
      initialValues: _initial,
      submitLabel: 'Save project',
      keyGenerator: keys,
      isSubmitting: busy.value,
      failure: failure.value,
      onSubmit: submissions.add,
      onCancel: () {
        cancelled++;
        Navigator.of(context).pop();
      },
    ),
  );
}

Future<void> _setSize(WidgetTester tester, Size size) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

Future<_Host> _open(WidgetTester tester, {double width = 1280}) async {
  await _setSize(tester, Size(width, 900));
  final host = _Host();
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

Future<void> _fillValid(WidgetTester tester) async {
  await tester.enterText(find.byType(TextFormField).at(1), 'Garden Villa');
  await tester.enterText(find.byType(TextFormField).at(3), '1250.50');
}

Future<void> _save(WidgetTester tester) async {
  await tester.ensureVisible(find.text('Save project'));
  await tester.tap(find.text('Save project'));
  await tester.pump();
}

void main() {
  // No Scaffold: a dialog route has none, and a Scaffold would subtract the
  // keyboard a second time.
  testLayoutMatrix('RecordFormDialog', () => _Host().dialog());

  for (final (width, label) in [(400.0, 'compact'), (1280.0, 'expanded')]) {
    group('at $label width', () {
      testWidgets('uses the right chrome', (tester) async {
        await _open(tester, width: width);
        final form = tester.getSize(find.byType(Form));
        if (label == 'compact') {
          expect(tester.getSize(find.byType(Dialog)).width, width);
          expect(form.width, greaterThan(width - 40));
        } else {
          expect(form.width, lessThanOrEqualTo(720));
        }
        expect(find.text('Add project'), findsOneWidget);
        expect(find.text('Northstar Homes'), findsWidgets);
      });

      testWidgets('shows the prototype validation messages', (tester) async {
        final host = await _open(tester, width: width);
        await tester.enterText(find.byType(TextFormField).at(2), 'aarav@x');
        await tester.enterText(find.byType(TextFormField).at(3), '0');
        await _save(tester);

        expect(find.text(RecordFormValidators.requiredMessage), findsWidgets);
        expect(find.text(RecordFormValidators.emailMessage), findsOneWidget);
        expect(find.text(RecordFormValidators.positiveMessage), findsOneWidget);
        expect(host.submissions, isEmpty);
      });

      testWidgets('submits typed values with a key', (tester) async {
        final host = await _open(tester, width: width);
        await _fillValid(tester);
        await _save(tester);

        final values = host.submissions.single.values;
        expect(values.get(_name), 'Garden Villa');
        expect(values.get(_owner), 'Northstar Homes');
        expect(values.get(_amount), Decimal.parse('1250.5'));
        expect(values.get(_category), SampleCategory.renovation);
        expect(values.get(_email), isNull);
        expect(host.submissions.single.idempotencyKey.value, 'key-1');
      });
    });
  }

  group('idempotency', () {
    testWidgets('a retry of the same values reuses the key', (tester) async {
      final host = await _open(tester);
      await _fillValid(tester);
      await _save(tester);
      host.failure.value = const Failure.network();
      await tester.pump();
      await _save(tester);

      expect(host.submissions.map((s) => s.idempotencyKey.value), [
        'key-1',
        'key-1',
      ]);
    });

    testWidgets('changed values get a new key', (tester) async {
      final host = await _open(tester);
      await _fillValid(tester);
      await _save(tester);
      await tester.enterText(find.byType(TextFormField).at(1), 'Lake Villa');
      await _save(tester);

      expect(host.submissions.last.idempotencyKey.value, 'key-2');
    });

    testWidgets('an idempotency conflict forces a new key', (tester) async {
      final host = await _open(tester);
      await _fillValid(tester);
      await _save(tester);
      host.failure.value = const Failure.conflict(
        message: 'Key reused with a different body.',
        code: ApiErrorCodes.idempotencyConflict,
      );
      await tester.pump();
      await _save(tester);

      expect(host.submissions.last.idempotencyKey.value, 'key-2');
    });
  });

  group('server errors', () {
    testWidgets('show on the matching field and in the callout', (
      tester,
    ) async {
      final host = await _open(tester);
      await _fillValid(tester);
      host.failure.value = const Failure.validation(
        message: 'One or more fields are invalid.',
        fields: {
          'Name': ['A project with this name exists.'],
          'siteId': ['Site is closed.'],
        },
      );
      await tester.pump();

      expect(find.text('A project with this name exists.'), findsOneWidget);
      expect(find.textContaining('Site is closed.'), findsOneWidget);
      expect(find.text('Garden Villa'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField).at(1), 'Garden V');
      await tester.pump();
      expect(find.text('A project with this name exists.'), findsNothing);
    });

    testWidgets('a non-field failure shows its message', (tester) async {
      final host = await _open(tester);
      host.failure.value = const Failure.forbidden(
        message: 'Your role cannot add projects.',
      );
      await tester.pump();
      expect(find.text('Your role cannot add projects.'), findsOneWidget);
    });
  });

  group('while submitting', () {
    testWidgets('disables actions and cannot be dismissed', (tester) async {
      final host = await _open(tester);
      host.busy.value = true;
      await tester.pump();

      await tester.tap(find.text('Cancel'), warnIfMissed: false);
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.tapAt(const Offset(5, 5));
      await tester.pump();

      expect(host.cancelled, 0);
      expect(find.byType(Dialog), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('Escape closes it when idle', (tester) async {
      await _open(tester);
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(find.byType(Dialog), findsNothing);
    });
  });

  testWidgets('Ctrl+Enter submits from the keyboard', (tester) async {
    final host = await _open(tester);
    await _fillValid(tester);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pump();
    expect(host.submissions, hasLength(1));
  });

  testWidgets('a select change is submitted', (tester) async {
    final host = await _open(tester);
    await _fillValid(tester);
    await tester.tap(find.text('Renovation'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('New Building').last);
    await tester.pumpAndSettle();
    await _save(tester);
    expect(
      host.submissions.single.values.get(_category),
      SampleCategory.newBuilding,
    );
  });

  testWidgets('a picked date is submitted as a calendar date', (tester) async {
    final host = await _open(tester);
    await _fillValid(tester);
    await tester.ensureVisible(find.text('Choose a date'));
    await tester.tap(find.text('Choose a date'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    await _save(tester);

    final date = host.submissions.single.values.get(_date)!;
    final now = DateTime.now();
    expect(date, DateTime.utc(now.year, now.month, now.day));
  });

  testWidgets(
    'compact full-screen dialog pins AppBar BackButton and footer Cancel while body scrolls',
    (tester) async {
      await _open(tester, width: 390);
      await tester.drag(
        find.byType(SingleChildScrollView),
        const Offset(0, -300),
      );
      await tester.pumpAndSettle();

      final backFinder = find.descendant(
        of: find.byType(Dialog),
        matching: find.byType(BackButton),
      );
      final cancelFinder = find.text('Cancel');
      expect(backFinder, findsOneWidget);
      expect(find.byTooltip('Close'), findsNothing);
      expect(cancelFinder, findsOneWidget);
      expect(tester.getTopLeft(backFinder).dy, greaterThanOrEqualTo(0));
      expect(tester.getBottomLeft(cancelFinder).dy, lessThanOrEqualTo(900));

      await tester.tap(backFinder);
      await tester.pumpAndSettle();
      expect(find.byType(Dialog), findsNothing);
    },
  );
}
