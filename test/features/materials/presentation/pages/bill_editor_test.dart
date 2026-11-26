import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/app/theme/app_theme.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/materials/di/materials_providers.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_draft.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_query.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_target.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_input.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_query.dart';
import 'package:heavens_architecture/features/materials/domain/entities/voice_capture_input.dart';
import 'package:heavens_architecture/features/materials/presentation/materials_routes.dart';
import 'package:heavens_architecture/features/materials/presentation/widgets/bill_editor_fields.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/labeled_text_field.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_validators.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/materials_fixtures.dart';
import '../../materials_mocks.dart';

const _compact = Size(400, 1000);
const _medium = Size(800, 1000);
const _expanded = Size(1280, 1000);

const _backPath = '/back';
const _backText = 'Back screen';

/// Behaviour of the bill editor, the capture review editor and the voice
/// capture form, reached the way users reach them: through the materials
/// routes and their handoffs.
void main() {
  late MockMaterialBillRepository bills;
  late MockCaptureRepository captures;
  late MockMaterialLookupRepository lookups;

  setUpAll(() {
    registerFallbackValue(const MaterialBillQuery());
    registerFallbackValue(const CaptureQuery());
    registerFallbackValue(billInput);
    registerFallbackValue(draft);
    registerFallbackValue(
      const VoiceCaptureInput(target: CaptureTarget.materialBill),
    );
  });

  setUp(() {
    bills = MockMaterialBillRepository();
    captures = MockCaptureRepository();
    lookups = MockMaterialLookupRepository();
    when(
      () => bills.getBills(any()),
    ).thenAnswer((_) async => Right(pageOf([bill])));
    when(() => bills.getBill(any())).thenAnswer((_) async => Right(bill));
    when(
      () => captures.getCaptures(any()),
    ).thenAnswer((_) async => Right(pageOf([capture])));
    when(
      () => captures.getCapture(any()),
    ).thenAnswer((_) async => Right(capture));
    when(
      () => lookups.getVendors(),
    ).thenAnswer((_) async => const Right(vendors));
    when(
      () => lookups.getProjects(),
    ).thenAnswer((_) async => const Right(projects));
  });

  Future<void> pumpAt(
    WidgetTester tester,
    String location, {
    UserRole role = UserRole.owner,
    Size size = _expanded,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final router = GoRouter(
      initialLocation: location,
      routes: [
        GoRoute(
          path: _backPath,
          builder: (context, state) =>
              const Scaffold(body: Center(child: Text(_backText))),
        ),
        ShellRoute(
          builder: (context, state, child) => Scaffold(body: child),
          routes: materialsRoutes(),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          materialBillRepositoryProvider.overrideWithValue(bills),
          captureRepositoryProvider.overrideWithValue(captures),
          materialLookupRepositoryProvider.overrideWithValue(lookups),
          currentUserRoleProvider.overrideWithValue(role),
        ],
        child: MaterialApp.router(
          theme: AppTheme.light(),
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  String handoff(Map<String, String> query) => Uri(
    path: AppRoutes.materials,
    queryParameters: {
      ...query,
      RouteQuery.returnTo: _backPath,
      RouteQuery.returnLabel: 'Caller',
    },
  ).toString();

  Finder field(String label, {int index = 0}) => find
      .descendant(
        of: find.byWidgetPredicate(
          (w) => w is LabeledTextField && w.label == label,
        ),
        matching: find.byType(TextFormField),
      )
      .at(index);

  Future<void> tapVisible(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> pickOption(
    WidgetTester tester,
    String fieldKey,
    String option,
  ) async {
    await tapVisible(tester, find.byKey(ValueKey(fieldKey)));
    await tester.tap(find.text(option).last);
    await tester.pumpAndSettle();
  }

  group('new bill from the project workspace handoff', () {
    for (final (name, size) in [
      ('compact', _compact),
      ('medium', _medium),
      ('expanded', _expanded),
    ]) {
      testWidgets(
        'sends the entered bill, previews the net and returns at $name width',
        (tester) async {
          when(
            () => bills.createBill(any()),
          ).thenAnswer((_) async => Right(bill));
          await pumpAt(
            tester,
            handoff({'projectId': projectId}),
            size: size,
          );

          expect(find.text('Capture bill · manual entry'), findsOneWidget);
          // The project from the handoff is already chosen.
          expect(find.textContaining('Villa - Whitefield'), findsWidgets);

          await pickOption(tester, 'field-vendorId', 'Bright Electricals');
          await tester.enterText(field('Bill / estimate no.'), ' B-77 ');
          await tapVisible(tester, field('Bill date'));
          await tester.tap(find.text('OK'));
          await tester.pumpAndSettle();

          await tester.enterText(field('Particulars'), 'OPC cement');
          await tester.enterText(field('Quantity'), '10');
          await tester.enterText(field('Rate'), '450.5');
          await tapVisible(tester, find.text('Add line'));
          await tester.enterText(field('Particulars', index: 1), 'Torn bag');
          await tester.enterText(field('Quantity', index: 1), '2');
          await tester.enterText(field('Rate', index: 1), '450.5');
          await tapVisible(tester, find.byType(CheckboxListTile).at(1));
          await tester.enterText(field('Freight'), '100');
          await tester.pumpAndSettle();

          // 10 × 450.5 + 100 freight − 2 × 450.5 returned = 3,704.00.
          expect(
            find.text(formatMoney(Decimal.parse('3704'))),
            findsOneWidget,
          );

          await tester.tap(find.text('Save draft'));
          await tester.pumpAndSettle();

          final sent =
              verify(() => bills.createBill(captureAny())).captured.single
                  as MaterialBillInput;
          expect(sent.projectId, projectId);
          expect(sent.vendorId, vendorId);
          expect(sent.billNumber, 'B-77');
          final today = DateTime.now();
          expect(
            (sent.billDate.year, sent.billDate.month, sent.billDate.day),
            (today.year, today.month, today.day),
          );
          expect(sent.freight, Decimal.fromInt(100));
          expect(sent.rounding, Decimal.zero);
          // The line order is the sort order the data layer sends.
          expect(sent.lines.map((l) => l.itemName), ['OPC cement', 'Torn bag']);
          expect(sent.lines.first.quantity, Decimal.fromInt(10));
          expect(sent.lines.first.rate, Decimal.parse('450.5'));
          expect(sent.lines.first.unit, 'NOS');
          expect(sent.lines.first.isReturn, isFalse);
          expect(sent.lines.last.isReturn, isTrue);
          // The handoff returns to the caller after the save.
          expect(find.text(_backText), findsOneWidget);
          expect(tester.takeException(), isNull);
        },
      );
    }

    testWidgets('rejects rounding over 100 and an empty item name', (
      tester,
    ) async {
      await pumpAt(tester, handoff({'projectId': projectId}));

      await pickOption(tester, 'field-vendorId', 'Bright Electricals');
      await tester.enterText(field('Bill / estimate no.'), 'B-1');
      await tapVisible(tester, field('Bill date'));
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      await tester.enterText(field('Rate'), '10');
      await tester.enterText(field('Rounding'), '100.01');
      await tester.tap(find.text('Save draft'));
      await tester.pumpAndSettle();

      expect(find.text(BillEditorRules.roundingMessage), findsOneWidget);
      expect(find.text(RecordFormValidators.requiredMessage), findsOneWidget);
      verifyNever(() => bills.createBill(any()));
    });

    testWidgets('charges refuse a minus sign; the adjustment accepts one', (
      tester,
    ) async {
      await pumpAt(tester, handoff({'projectId': projectId}));

      await tester.enterText(field('Freight'), '-5');
      await tester.enterText(field('Other adjustment'), '-5');
      await tester.pump();

      expect(
        tester.widget<TextFormField>(field('Freight')).controller?.text,
        isEmpty,
      );
      expect(
        tester
            .widget<TextFormField>(field('Other adjustment'))
            .controller
            ?.text,
        '-5',
      );
    });
  });

  group('edit handoff from Bills review', () {
    testWidgets('opens the bill, saves it unchanged and returns', (
      tester,
    ) async {
      when(
        () => bills.updateBill(any(), any()),
      ).thenAnswer((_) async => Right(bill));
      await pumpAt(tester, handoff({'editBill': billId}), size: _medium);

      expect(find.text('Edit bill'), findsOneWidget);
      await tester.tap(find.text('Save changes'));
      await tester.pumpAndSettle();

      final sent =
          verify(
                () => bills.updateBill(billId, captureAny()),
              ).captured.single
              as MaterialBillInput;
      expect(sent.billNumber, 'W-1793039272');
      expect(sent.rounding, Decimal.parse('-0.5'));
      expect(sent.lines, hasLength(3));
      expect(sent.lines[1].rate, Decimal.parse('49.85'));
      // A zero rate is valid.
      expect(sent.lines[2].rate, Decimal.zero);
      expect(find.text(_backText), findsOneWidget);
    });

    testWidgets('shows server field errors on the matching fields', (
      tester,
    ) async {
      when(() => bills.updateBill(any(), any())).thenAnswer(
        (_) async => const Left(
          Failure.validation(
            message: 'One or more fields are invalid.',
            fields: {
              'lines[0].rate': ['Rate must be zero or greater.'],
              'billNumber': ['This bill number is already used.'],
            },
          ),
        ),
      );
      await pumpAt(tester, handoff({'editBill': billId}));

      await tester.tap(find.text('Save changes'));
      await tester.pumpAndSettle();

      expect(find.text('Rate must be zero or greater.'), findsOneWidget);
      expect(find.text('This bill number is already used.'), findsOneWidget);
      expect(find.text('Check the highlighted fields.'), findsOneWidget);
      // The editor stays open with the input kept.
      expect(find.text('Edit bill'), findsOneWidget);

      // Editing a field clears its server error.
      await tester.enterText(field('Bill / estimate no.'), 'W-2');
      await tester.pump();
      expect(find.text('This bill number is already used.'), findsNothing);
    });
  });

  group('project is required for a Site Supervisor', () {
    setUp(() {
      when(
        () => bills.getBill(any()),
      ).thenAnswer((_) async => Right(billWith(projectIdValue: null)));
      when(
        () => bills.updateBill(any(), any()),
      ).thenAnswer((_) async => Right(bill));
    });

    for (final (name, size) in [
      ('compact', _compact),
      ('expanded', _expanded),
    ]) {
      testWidgets('a supervisor must choose a project at $name width', (
        tester,
      ) async {
        await pumpAt(
          tester,
          handoff({'editBill': billId}),
          role: UserRole.siteSupervisor,
          size: size,
        );

        expect(find.text('Project *'), findsOneWidget);
        await tester.tap(find.text('Save changes'));
        await tester.pumpAndSettle();
        expect(
          find.text(RecordFormValidators.requiredMessage),
          findsOneWidget,
        );
        verifyNever(() => bills.updateBill(any(), any()));

        await tapVisible(tester, find.byKey(const ValueKey('field-projectId')));
        expect(find.text('No project'), findsNothing);
        await tester.tap(find.textContaining('Villa - Whitefield').last);
        await tester.pumpAndSettle();
        await tester.tap(find.text('Save changes'));
        await tester.pumpAndSettle();

        final sent =
            verify(
                  () => bills.updateBill(billId, captureAny()),
                ).captured.single
                as MaterialBillInput;
        expect(sent.projectId, projectId);
      });
    }

    testWidgets('an owner may keep a bill with no project', (tester) async {
      await pumpAt(tester, handoff({'editBill': billId}));

      expect(find.text('Project *'), findsNothing);
      expect(find.text('No project'), findsOneWidget);
      await tester.tap(find.text('Save changes'));
      await tester.pumpAndSettle();

      final sent =
          verify(
                () => bills.updateBill(billId, captureAny()),
              ).captured.single
              as MaterialBillInput;
      expect(sent.projectId, isNull);
    });
  });

  group('voice capture', () {
    Future<void> openVoice(WidgetTester tester) async {
      await tester.tap(find.text('Capture bill').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Voice transcript'));
      await tester.pumpAndSettle();
    }

    testWidgets('a supervisor must choose a project before submitting', (
      tester,
    ) async {
      when(
        () => captures.createVoice(any()),
      ).thenAnswer((_) async => Right(capture));
      await pumpAt(
        tester,
        AppRoutes.materials,
        role: UserRole.siteSupervisor,
        size: _compact,
      );
      await openVoice(tester);

      await tester.enterText(field('Transcript'), '50 bags OPC at 498');
      await tester.tap(find.text('Create draft'));
      await tester.pumpAndSettle();
      expect(find.text(RecordFormValidators.requiredMessage), findsOneWidget);
      verifyNever(() => captures.createVoice(any()));

      await tapVisible(tester, find.byKey(const ValueKey('voice-projectId')));
      expect(find.text('No project'), findsNothing);
      await tester.tap(find.textContaining('Villa - Whitefield').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Create draft'));
      await tester.pumpAndSettle();

      final sent =
          verify(() => captures.createVoice(captureAny())).captured.single
              as VoiceCaptureInput;
      expect(sent.transcript, '50 bags OPC at 498');
      expect(sent.projectId, projectId);
      expect(sent.target, CaptureTarget.materialBill);
      // The created capture opens for review.
      expect(find.text('Review draft'), findsWidgets);
    });

    testWidgets('an owner can submit without a project', (tester) async {
      when(
        () => captures.createVoice(any()),
      ).thenAnswer((_) async => Right(capture));
      await pumpAt(tester, AppRoutes.materials, size: _medium);
      await openVoice(tester);

      await tester.enterText(field('Transcript'), '  2 rolls wire  ');
      await tester.tap(find.text('Create draft'));
      await tester.pumpAndSettle();

      final sent =
          verify(() => captures.createVoice(captureAny())).captured.single
              as VoiceCaptureInput;
      expect(sent.transcript, '2 rolls wire');
      expect(sent.projectId, isNull);
    });
  });

  group('capture review', () {
    testWidgets('saves the reviewed draft with the entered line', (
      tester,
    ) async {
      when(
        () => captures.review(any(), any(), target: any(named: 'target')),
      ).thenAnswer((_) async => Right(capture));
      await pumpAt(tester, '${AppRoutes.materials}/$captureId');

      await tester.tap(find.text('Review draft').first);
      await tester.pumpAndSettle();
      expect(find.text('Review capture draft'), findsOneWidget);

      await tester.enterText(field('Particulars'), 'River sand');
      await tester.enterText(field('Quantity'), '3');
      await tester.enterText(field('Rate'), '1200');
      await tester.tap(find.text('Save review'));
      await tester.pumpAndSettle();

      final sent =
          verify(
                () => captures.review(
                  captureId,
                  captureAny(),
                  target: any(named: 'target'),
                ),
              ).captured.single
              as CaptureDraft;
      expect(sent.vendorId, vendorId);
      expect(sent.projectId, projectId);
      expect(sent.lines, hasLength(1));
      expect(sent.lines.single.itemName, 'River sand');
      expect(sent.lines.single.quantity, Decimal.fromInt(3));
      expect(sent.lines.single.rate, Decimal.fromInt(1200));
      expect(find.text('Review capture draft'), findsNothing);
    });
  });
}
