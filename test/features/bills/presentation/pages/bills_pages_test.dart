import 'dart:typed_data';

import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/app/theme/app_theme.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/files/files_providers.dart';
import 'package:heavens_architecture/core/network/multipart_body.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/bills/presentation/bills_routes.dart';
import 'package:heavens_architecture/features/bills/presentation/providers/bills_providers.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_file.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_query.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_status.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_return_input.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/file_fakes.dart';
import '../../../materials/fixtures/materials_fixtures.dart';
import '../../../materials/materials_mocks.dart';

const _compact = Size(400, 900);
const _expanded = Size(1280, 900);

void main() {
  late MockMaterialBillRepository bills;
  late FakeFilePickerService picker;

  setUpAll(() {
    registerFallbackValue(const MaterialBillQuery());
    registerFallbackValue(Decimal.zero);
    registerFallbackValue(returnInput);
    registerFallbackValue(IdempotencyKey('fallback'));
    registerFallbackValue(<CaptureFile>[]);
  });

  setUp(() {
    bills = MockMaterialBillRepository();
    picker = FakeFilePickerService([
      UploadFile(
        fileName: 'bill.pdf',
        bytes: Uint8List.fromList(const [0x25, 0x50, 0x44, 0x46]),
        contentType: 'application/pdf',
      ),
    ]);
    when(
      () => bills.getBills(any()),
    ).thenAnswer((_) async => Right(pageOf([bill])));
    when(() => bills.getBill(any())).thenAnswer((_) async => Right(bill));
  });

  Future<GoRouter> pumpAt(
    WidgetTester tester,
    String location, {
    UserRole? role = UserRole.owner,
    Size size = _expanded,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final router = GoRouter(
      initialLocation: location,
      routes: [
        ShellRoute(
          builder: (context, state, child) => Scaffold(body: child),
          routes: billsRoutes(),
        ),
        GoRoute(
          path: AppRoutes.fileViewer,
          name: AppRoutes.fileViewerName,
          builder: (context, state) => Text('File ${state.uri}'),
        ),
        GoRoute(
          path: AppRoutes.projectWorkspaceTab,
          name: AppRoutes.projectWorkspaceTabName,
          builder: (context, state) => Text('Project ${state.uri}'),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          billsMaterialBillRepositoryProvider.overrideWithValue(bills),
          currentUserRoleProvider.overrideWithValue(role),
          filePickerServiceProvider.overrideWithValue(picker),
        ],
        child: MaterialApp.router(
          theme: AppTheme.light(),
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();
    return router;
  }

  void stubBill(MaterialBill value) =>
      when(() => bills.getBill(any())).thenAnswer((_) async => Right(value));

  String detail() => '${AppRoutes.bills}/$billId';

  group('BillsPage', () {
    for (final (name, size) in [
      ('compact', _compact),
      ('expanded', _expanded),
    ]) {
      testWidgets('shows the queue from the server at $name width', (
        tester,
      ) async {
        await pumpAt(tester, AppRoutes.bills, size: size);

        expect(find.text('Bills review'), findsWidgets);
        expect(find.text('Review next bill'), findsWidgets);
        // Compact widths build the rows lazily below the metrics and flow.
        await tester.scrollUntilVisible(
          find.text('W-1793039272'),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.text('W-1793039272'), findsWidgets);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('the status filter comes from the URL', (tester) async {
      await pumpAt(tester, '${AppRoutes.bills}?status=reviewed');

      final queries = verify(
        () => bills.getBills(captureAny()),
      ).captured.cast<MaterialBillQuery>();
      expect(
        queries.where(
          (q) => q.status == MaterialBillStatus.reviewed && q.pageSize == 25,
        ),
        isNotEmpty,
      );
    });

    testWidgets('an empty queue points to Materials & bills', (tester) async {
      when(
        () => bills.getBills(any()),
      ).thenAnswer((_) async => Right(pageOf<MaterialBill>(const [])));

      await pumpAt(tester, AppRoutes.bills);

      expect(find.text('No bills yet'), findsOneWidget);
      expect(find.text('Go to Materials & bills'), findsWidgets);
    });

    testWidgets('a failed load offers a retry', (tester) async {
      when(
        () => bills.getBills(any()),
      ).thenAnswer((_) async => const Left(Failure.network()));

      await pumpAt(tester, AppRoutes.bills);

      expect(find.text('Try again'), findsWidgets);
    });
  });

  group('BillDetailPage', () {
    for (final (name, size) in [
      ('compact', _compact),
      ('expanded', _expanded),
    ]) {
      testWidgets('owner can post, review, edit and void a draft at $name '
          'width', (tester) async {
        await pumpAt(tester, detail(), size: size);

        expect(find.text('Bill W-1793039272'), findsWidgets);
        expect(find.text('Confirm & post bill'), findsWidgets);
        expect(find.text('Mark reviewed'), findsWidgets);
        expect(find.text('Edit bill'), findsWidgets);
        expect(find.text('Void bill'), findsWidgets);
        expect(find.text('Attach files'), findsWidgets);
        expect(tester.takeException(), isNull);
      });

      testWidgets('owner can return and void a posted bill at $name width', (
        tester,
      ) async {
        stubBill(billWith(status: MaterialBillStatus.posted));

        await pumpAt(tester, detail(), size: size);

        expect(find.text('Record return'), findsWidgets);
        expect(find.text('Void bill'), findsWidgets);
        expect(find.text('Confirm & post bill'), findsNothing);
        expect(find.text('Edit bill'), findsNothing);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('posting names the bill and sends the shown net with a key', (
      tester,
    ) async {
      when(
        () => bills.postBill(
          any(),
          confirmedNetAmount: any(named: 'confirmedNetAmount'),
          idempotencyKey: any(named: 'idempotencyKey'),
        ),
      ).thenAnswer(
        (_) async => Right(billWith(status: MaterialBillStatus.posted)),
      );
      await pumpAt(tester, detail());

      expect(find.textContaining('not available'), findsNothing);
      await tester.tap(find.text('Confirm & post bill').first);
      await tester.pumpAndSettle();
      expect(find.textContaining('Villa - Whitefield (Postman)'), findsWidgets);
      expect(find.textContaining('5,398.00'), findsWidgets);
      expect(find.textContaining('not a payment'), findsOneWidget);
      await tester.tap(find.text('Confirm & post'));
      await tester.pumpAndSettle();

      final captured = verify(
        () => bills.postBill(
          billId,
          confirmedNetAmount: captureAny(named: 'confirmedNetAmount'),
          idempotencyKey: captureAny(named: 'idempotencyKey'),
        ),
      ).captured;
      expect(captured.first, Decimal.parse('5398'));
      expect(captured.last, isA<IdempotencyKey>());
      expect(find.textContaining('posted'), findsWidgets);
    });

    testWidgets('a refused net shows the server field reason and reloads '
        'the bill', (tester) async {
      // `ValidationException("confirmedNetAmount", ...)` keeps the generic
      // message and puts the reason in `fields`.
      when(
        () => bills.postBill(
          any(),
          confirmedNetAmount: any(named: 'confirmedNetAmount'),
          idempotencyKey: any(named: 'idempotencyKey'),
        ),
      ).thenAnswer(
        (_) async => const Left(
          Failure.validation(
            message: 'One or more fields are invalid.',
            fields: {
              'confirmedNetAmount': [
                _mismatchReason,
              ],
            },
          ),
        ),
      );
      await pumpAt(tester, detail());
      await tester.tap(find.text('Confirm & post bill').first);
      await tester.pumpAndSettle();
      clearInteractions(bills);

      await tester.tap(find.text('Confirm & post'));
      await tester.pumpAndSettle();

      expect(find.text('Confirm & post'), findsOneWidget);
      expect(find.textContaining('does not match'), findsOneWidget);
      expect(find.textContaining('has been reloaded'), findsOneWidget);
      verify(() => bills.getBill(billId)).called(1);
    });

    testWidgets('a refusal on another field shows it without reloading', (
      tester,
    ) async {
      when(
        () => bills.postBill(
          any(),
          confirmedNetAmount: any(named: 'confirmedNetAmount'),
          idempotencyKey: any(named: 'idempotencyKey'),
        ),
      ).thenAnswer(
        (_) async => const Left(
          Failure.validation(
            message: 'One or more fields are invalid.',
            fields: {
              'lines': ['Add at least one line.'],
            },
          ),
        ),
      );
      await pumpAt(tester, detail());
      await tester.tap(find.text('Confirm & post bill').first);
      await tester.pumpAndSettle();
      clearInteractions(bills);

      await tester.tap(find.text('Confirm & post'));
      await tester.pumpAndSettle();

      expect(find.textContaining('Add at least one line.'), findsOneWidget);
      expect(find.textContaining('has been reloaded'), findsNothing);
      verifyNever(() => bills.getBill(any()));
    });

    testWidgets('voiding a posted bill warns about the reversals', (
      tester,
    ) async {
      stubBill(billWith(status: MaterialBillStatus.posted));
      when(
        () => bills.voidBill(any(), reason: any(named: 'reason')),
      ).thenAnswer(
        (_) async => Right(billWith(status: MaterialBillStatus.voided)),
      );
      await pumpAt(tester, detail());

      await tester.tap(find.text('Void bill').first);
      await tester.pumpAndSettle();
      expect(find.textContaining('reversal entries'), findsOneWidget);
      await tester.enterText(find.byType(TextFormField).last, 'Wrong vendor');
      await tester.tap(find.text('Void bill').last);
      await tester.pumpAndSettle();

      verify(() => bills.voidBill(billId, reason: 'Wrong vendor')).called(1);
      expect(find.textContaining('ledger entries reversed'), findsOneWidget);
    });

    testWidgets('a return previews its amount and sends the items', (
      tester,
    ) async {
      stubBill(billWith(status: MaterialBillStatus.posted));
      when(
        () => bills.recordReturn(
          any(),
          any(),
          idempotencyKey: any(named: 'idempotencyKey'),
        ),
      ).thenAnswer(
        (_) async => Right(billWith(status: MaterialBillStatus.posted)),
      );
      await pumpAt(tester, detail());

      await tester.tap(find.text('Record return').first);
      await tester.pumpAndSettle();
      final fields = find.descendant(
        of: find.byType(Form),
        matching: find.byType(TextFormField),
      );
      // Return date, reason, then item, quantity, unit, rate.
      await tester.enterText(fields.at(1), 'Damaged roll');
      await tester.enterText(fields.at(2), '2.5 sq mm FR wire');
      await tester.enterText(fields.at(3), '1');
      await tester.enterText(fields.at(4), 'ROL');
      await tester.enterText(fields.at(5), '2450');
      await tester.pumpAndSettle();
      expect(find.textContaining('2,450.00'), findsWidgets);
      await tester.tap(find.text('Record return').last);
      await tester.pumpAndSettle();

      final captured = verify(
        () => bills.recordReturn(
          billId,
          captureAny(),
          idempotencyKey: captureAny(named: 'idempotencyKey'),
        ),
      ).captured;
      final input = captured.first as MaterialReturnInput;
      expect(input.reason, 'Damaged roll');
      expect(input.lines.single.itemName, '2.5 sq mm FR wire');
      expect(input.lines.single.quantity, Decimal.one);
      expect(input.lines.single.rate, Decimal.parse('2450'));
      expect(captured.last, isA<IdempotencyKey>());
      expect(find.textContaining('Return recorded'), findsOneWidget);
    });

    testWidgets('a return larger than the bill is refused before sending', (
      tester,
    ) async {
      stubBill(billWith(status: MaterialBillStatus.posted));
      await pumpAt(tester, detail());

      await tester.tap(find.text('Record return').first);
      await tester.pumpAndSettle();
      final fields = find.descendant(
        of: find.byType(Form),
        matching: find.byType(TextFormField),
      );
      await tester.enterText(fields.at(2), 'Wire');
      await tester.enterText(fields.at(3), '3');
      await tester.enterText(fields.at(4), 'ROL');
      await tester.enterText(fields.at(5), '2450');
      await tester.tap(find.text('Record return').last);
      await tester.pumpAndSettle();

      expect(find.textContaining('cannot exceed'), findsOneWidget);
      verifyNever(
        () => bills.recordReturn(
          any(),
          any(),
          idempotencyKey: any(named: 'idempotencyKey'),
        ),
      );
    });

    testWidgets('a return quantity must be above zero', (tester) async {
      stubBill(billWith(status: MaterialBillStatus.posted));
      await pumpAt(tester, detail());

      await tester.tap(find.text('Record return').first);
      await tester.pumpAndSettle();
      final fields = find.descendant(
        of: find.byType(Form),
        matching: find.byType(TextFormField),
      );
      await tester.enterText(fields.at(2), 'Wire');
      await tester.enterText(fields.at(3), '0');
      await tester.enterText(fields.at(4), 'ROL');
      await tester.enterText(fields.at(5), '10');
      await tester.tap(find.text('Record return').last);
      await tester.pumpAndSettle();

      expect(find.text('Enter a quantity greater than zero.'), findsOneWidget);
    });

    testWidgets('attach files uploads the picked file and reports it', (
      tester,
    ) async {
      when(
        () => bills.addAttachments(any(), any()),
      ).thenAnswer((_) async => Right(bill));
      await pumpAt(tester, detail());

      await tester.tap(find.text('Attach files').first);
      await tester.pumpAndSettle();

      final files =
          verify(
                () => bills.addAttachments(billId, captureAny()),
              ).captured.single
              as List<CaptureFile>;
      expect(files.single.fileName, 'bill.pdf');
      expect(find.text('1 file attached.'), findsOneWidget);
    });

    testWidgets('a supervisor may attach but not post, return or void', (
      tester,
    ) async {
      await pumpAt(tester, detail(), role: UserRole.siteSupervisor);

      expect(find.text('Attach files'), findsWidgets);
      expect(find.text('Confirm & post bill'), findsNothing);
      expect(find.text('Void bill'), findsNothing);
    });

    testWidgets('a viewer only reads', (tester) async {
      await pumpAt(tester, detail(), role: UserRole.viewer);

      expect(find.text('Mark reviewed'), findsNothing);
      expect(find.text('Edit bill'), findsNothing);
      expect(find.text('Void bill'), findsNothing);
      expect(find.text('Confirm & post bill'), findsNothing);
      expect(find.text('Attach files'), findsNothing);
    });

    testWidgets('a supervisor may edit a reviewed bill but not void it', (
      tester,
    ) async {
      stubBill(billWith(status: MaterialBillStatus.reviewed));

      await pumpAt(tester, detail(), role: UserRole.siteSupervisor);

      expect(find.text('Edit bill'), findsWidgets);
      expect(find.text('Mark reviewed'), findsNothing);
      expect(find.text('Void bill'), findsNothing);
    });

    testWidgets('a voided bill offers no writes', (tester) async {
      stubBill(billWith(status: MaterialBillStatus.voided));

      await pumpAt(tester, detail());

      expect(find.text('Edit bill'), findsNothing);
      expect(find.text('Void bill'), findsNothing);
      expect(find.text('Record return'), findsNothing);
      expect(find.text('Attach files'), findsNothing);
      expect(find.text('Confirm & post bill'), findsNothing);
    });

    testWidgets('mark reviewed confirms, calls the server and reports', (
      tester,
    ) async {
      when(() => bills.reviewBill(billId)).thenAnswer(
        (_) async => Right(billWith(status: MaterialBillStatus.reviewed)),
      );
      await pumpAt(tester, detail());

      await tester.tap(find.text('Mark reviewed').first);
      await tester.pumpAndSettle();
      expect(find.text('Mark bill as reviewed'), findsOneWidget);
      await tester.tap(find.text('Mark reviewed').last);
      await tester.pumpAndSettle();

      verify(() => bills.reviewBill(billId)).called(1);
      expect(
        find.text('Bill W-1793039272 marked as reviewed.'),
        findsOneWidget,
      );
    });

    testWidgets('a failed review keeps the dialog open with the reason', (
      tester,
    ) async {
      when(() => bills.reviewBill(billId)).thenAnswer(
        (_) async => const Left(
          Failure.invalidState(message: 'Only draft bills can be reviewed.'),
        ),
      );
      await pumpAt(tester, detail());

      await tester.tap(find.text('Mark reviewed').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Mark reviewed').last);
      await tester.pumpAndSettle();

      expect(find.text('Mark bill as reviewed'), findsOneWidget);
      expect(
        find.textContaining('Only draft bills can be reviewed.'),
        findsWidgets,
      );
    });

    testWidgets('a missing bill offers the way back', (tester) async {
      when(() => bills.getBill(any())).thenAnswer(
        (_) async => const Left(Failure.notFound(message: 'Bill not found')),
      );

      await pumpAt(tester, detail());

      expect(find.text('Back to bills'), findsOneWidget);
    });

    testWidgets(
      'tapping a source attachment opens the file viewer with returnTo',
      (
        tester,
      ) async {
        stubBill(bill.copyWith(attachments: capture.attachments));
        final router = await pumpAt(tester, detail());

        final receipt = find.text('receipt.png');
        await tester.scrollUntilVisible(
          receipt,
          200,
          scrollable: find.byType(Scrollable).first,
        );
        while (tester.getCenter(receipt).dy > 850) {
          await tester.drag(
            find.byType(Scrollable).first,
            const Offset(0, -250),
          );
          await tester.pumpAndSettle();
        }
        await tester.tap(receipt);
        await tester.pumpAndSettle();

        final uri = router.routeInformationProvider.value.uri;
        expect(uri.path, '/files/2c4beaba-2ea8-423f-92cb-fc266378de84');
        expect(uri.queryParameters['returnTo'], detail());
      },
    );

    testWidgets('Open project workspace preserves returnTo', (tester) async {
      final router = await pumpAt(tester, detail());

      await tester.tap(find.text('Open project workspace').first);
      await tester.pumpAndSettle();

      final uri = router.routeInformationProvider.value.uri;
      expect(uri.path, '/projects/$projectId/workspace/bills');
      expect(uri.queryParameters['returnTo'], detail());
    });
  });
}

const _mismatchReason =
    'Confirmed total 5398.00 does not match the calculated '
    'net 5400.00. Review the bill and confirm again.';
