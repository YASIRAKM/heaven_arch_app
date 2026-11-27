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
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_draft.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_enums.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_ledger_period.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_list_query.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_payment_draft.dart';
import 'package:heavens_architecture/features/vendors/domain/repositories/vendor_cash_accounts_repository.dart';
import 'package:heavens_architecture/features/vendors/domain/repositories/vendors_repository.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/vendors_providers.dart';
import 'package:heavens_architecture/features/vendors/presentation/vendors_routes.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/vendor_fixtures.dart';

class _MockRepository extends Mock implements VendorsRepository {}

class _MockAccounts extends Mock implements VendorCashAccountsRepository {}

const _compact = Size(400, 800);
const _expanded = Size(1280, 800);

void main() {
  late _MockRepository repository;
  late _MockAccounts accounts;

  setUpAll(() {
    registerFallbackValue(const VendorListQuery());
    registerFallbackValue(const VendorLedgerPeriod());
    registerFallbackValue(VendorDraft(name: 'x', openingBalance: Decimal.zero));
    registerFallbackValue(samplePaymentDraft());
    registerFallbackValue(IdempotencyKey('fallback'));
  });

  setUp(() {
    repository = _MockRepository();
    accounts = _MockAccounts();
    when(
      () => accounts.getCashAccounts(),
    ).thenAnswer((_) async => Right([sampleCashAccount()]));
    when(
      () => repository.getVendors(any()),
    ).thenAnswer((_) async => Right(pagedVendors()));
    when(
      () => repository.getVendor(any()),
    ).thenAnswer((_) async => Right(sampleVendor()));
    when(
      () => repository.getVendorLedger(any(), any()),
    ).thenAnswer((_) async => Right(sampleLedger()));
    when(
      () => repository.getVendorPayments(any()),
    ).thenAnswer((_) async => Right([samplePayment()]));
  });

  Future<GoRouter> pumpRoutes(
    WidgetTester tester, {
    required String location,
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
          routes: vendorsRoutes(),
        ),
        GoRoute(
          path: AppRoutes.cashbook,
          builder: (context, state) => Text('Cashbook ${state.uri}'),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          vendorsRepositoryProvider.overrideWithValue(repository),
          vendorCashAccountsRepositoryProvider.overrideWithValue(accounts),
          currentUserRoleProvider.overrideWithValue(role),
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

  group('VendorDirectoryPage', () {
    for (final size in [_compact, _expanded]) {
      testWidgets('lists vendors at ${size.width.toInt()} wide', (
        tester,
      ) async {
        await pumpRoutes(tester, location: '/money/vendors', size: size);

        expect(find.text('Bright Electricals'), findsWidgets);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('reads the archived filter from the URL', (tester) async {
      await pumpRoutes(tester, location: '/money/vendors?status=all');

      final query =
          verify(() => repository.getVendors(captureAny())).captured.last
              as VendorListQuery;
      expect(query.includeArchived, isTrue);
    });

    testWidgets('the filter chip puts the filter in the URL', (tester) async {
      final router = await pumpRoutes(tester, location: '/money/vendors');

      await tester.tap(find.text('Including archived'));
      await tester.pumpAndSettle();

      expect(
        router.routeInformationProvider.value.uri.queryParameters['status'],
        'all',
      );
    });

    testWidgets('Open statement goes to the vendor', (tester) async {
      final router = await pumpRoutes(tester, location: '/money/vendors');

      await tester.tap(find.text('Open statement').first);
      await tester.pumpAndSettle();

      expect(
        router.routeInformationProvider.value.uri.path,
        '/money/vendors/$vendorId',
      );
      expect(find.text('Supplier statement'), findsOneWidget);
    });

    testWidgets('adding a vendor saves it and opens it', (tester) async {
      when(
        () => repository.createVendor(any()),
      ).thenAnswer((_) async => Right(sampleVendor()));
      final router = await pumpRoutes(tester, location: '/money/vendors');

      await tester.tap(find.text('Add vendor').first);
      await tester.pumpAndSettle();
      await tester.enterText(
        find.descendant(
          of: find.byKey(const ValueKey('field-name')),
          matching: find.byType(EditableText),
        ),
        'Bright Electricals',
      );
      await tester.tap(find.text('Save vendor'));
      await tester.pumpAndSettle();

      final draft =
          verify(() => repository.createVendor(captureAny())).captured.single
              as VendorDraft;
      expect(draft.name, 'Bright Electricals');
      expect(draft.openingBalance.toString(), '0');
      expect(
        router.routeInformationProvider.value.uri.path,
        '/money/vendors/$vendorId',
      );
    });

    testWidgets('a duplicate name keeps the form open with the message', (
      tester,
    ) async {
      when(() => repository.createVendor(any())).thenAnswer(
        (_) async => const Left(
          Failure.conflict(
            message: "A vendor named 'Bright' already exists.",
            code: 'DUPLICATE_RECORD',
          ),
        ),
      );
      await pumpRoutes(tester, location: '/money/vendors');

      await tester.tap(find.text('Add vendor').first);
      await tester.pumpAndSettle();
      await tester.enterText(
        find.descendant(
          of: find.byKey(const ValueKey('field-name')),
          matching: find.byType(EditableText),
        ),
        'Bright',
      );
      await tester.tap(find.text('Save vendor'));
      await tester.pumpAndSettle();

      expect(
        find.textContaining("A vendor named 'Bright' already exists."),
        findsOneWidget,
      );
      expect(find.text('Save vendor'), findsOneWidget);
    });
  });

  group('VendorDetailPage', () {
    for (final size in [_compact, _expanded]) {
      testWidgets('owner sees the statement at ${size.width.toInt()} wide', (
        tester,
      ) async {
        await pumpRoutes(
          tester,
          location: '/money/vendors/$vendorId',
          size: size,
        );

        expect(find.text('Supplier statement'), findsOneWidget);
        expect(find.text('Edit vendor'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('viewer sees the profile only and no ledger request', (
      tester,
    ) async {
      await pumpRoutes(
        tester,
        location: '/money/vendors/$vendorId?tab=statement',
        role: UserRole.viewer,
      );

      expect(find.text('Contact & notes'), findsOneWidget);
      expect(find.text('Edit vendor'), findsNothing);
      verifyNever(() => repository.getVendorLedger(any(), any()));
    });

    testWidgets('the tab and period come from the URL', (tester) async {
      await pumpRoutes(
        tester,
        location: '/money/vendors/$vendorId?from=2026-09-01&to=2026-09-30',
      );

      verify(
        () => repository.getVendorLedger(
          vendorId,
          VendorLedgerPeriod(
            from: DateTime.utc(2026, 9),
            to: DateTime.utc(2026, 9, 30),
          ),
        ),
      ).called(1);
    });

    testWidgets('selecting Payments loads payments', (tester) async {
      final router = await pumpRoutes(
        tester,
        location: '/money/vendors/$vendorId',
      );

      await tester.tap(find.text('Payments'));
      await tester.pumpAndSettle();

      expect(
        router.routeInformationProvider.value.uri.queryParameters['tab'],
        'payments',
      );
      expect(find.text('Reference: UPI-1793039273'), findsOneWidget);
    });

    testWidgets('an unknown vendor shows not found with a way back', (
      tester,
    ) async {
      when(() => repository.getVendor(any())).thenAnswer(
        (_) async => const Left(Failure.notFound(message: 'Vendor not found')),
      );
      final router = await pumpRoutes(
        tester,
        location: '/money/vendors/unknown',
      );

      expect(find.text("Not found, or you don't have access."), findsOneWidget);
      await tester.tap(find.text('Back to vendors'));
      await tester.pumpAndSettle();
      expect(router.routeInformationProvider.value.uri.path, '/money/vendors');
    });

    testWidgets('editing re-sends the existing opening balance and date', (
      tester,
    ) async {
      when(
        () => repository.updateVendor(any(), any()),
      ).thenAnswer((_) async => Right(sampleVendor()));
      await pumpRoutes(tester, location: '/money/vendors/$vendorId');

      await tester.tap(find.text('Edit vendor').first);
      await tester.pumpAndSettle();
      await tester.enterText(
        find.descendant(
          of: find.byKey(const ValueKey('field-phone')),
          matching: find.byType(EditableText),
        ),
        '9000000000',
      );
      await tester.tap(find.text('Save vendor'));
      await tester.pumpAndSettle();

      final captured = verify(
        () => repository.updateVendor(captureAny(), captureAny()),
      ).captured;
      expect(captured[0], vendorId);
      final draft = captured[1] as VendorDraft;
      expect(draft.phone, '9000000000');
      expect(draft.openingBalance, Decimal.parse('5000'));
      expect(draft.openingBalanceDate, DateTime.utc(2026, 9, 30));
    });

    testWidgets('archiving confirms and reloads the vendor', (tester) async {
      when(
        () => repository.archiveVendor(any()),
      ).thenAnswer((_) async => const Right(unit));
      await pumpRoutes(tester, location: '/money/vendors/$vendorId');

      await tester.tap(find.text('Archive vendor').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Archive vendor').last);
      await tester.pumpAndSettle();

      verify(() => repository.archiveVendor(vendorId)).called(1);
      verify(() => repository.getVendor(vendorId)).called(2);
    });

    testWidgets('Edit vendor does not promise a reversal it cannot make', (
      tester,
    ) async {
      when(() => repository.getVendorLedger(any(), any())).thenAnswer(
        (_) async => Right(sampleLedger(entries: [openingEntry()])),
      );
      await pumpRoutes(tester, location: '/money/vendors/$vendorId');

      await tester.tap(find.text('Edit vendor').first);
      await tester.pumpAndSettle();

      expect(find.textContaining('Correct it only once'), findsOneWidget);
      expect(find.textContaining('History is kept'), findsNothing);
      expect(find.textContaining('already corrected once'), findsNothing);
    });

    testWidgets('Edit vendor warns when the opening was already corrected', (
      tester,
    ) async {
      when(() => repository.getVendorLedger(any(), any())).thenAnswer(
        (_) async => Right(sampleLedger(entries: correctedOpeningEntries())),
      );
      await pumpRoutes(tester, location: '/money/vendors/$vendorId');

      await tester.tap(find.text('Edit vendor').first);
      await tester.pumpAndSettle();

      expect(
        find.textContaining('this opening balance was already corrected once'),
        findsOneWidget,
      );
      verify(
        () => repository.getVendorLedger(vendorId, const VendorLedgerPeriod()),
      ).called(greaterThanOrEqualTo(1));
    });

    testWidgets('Edit vendor cautions when the statement cannot be read', (
      tester,
    ) async {
      when(() => repository.getVendorLedger(any(), any())).thenAnswer(
        (_) async => const Left(Failure.network(message: 'Offline')),
      );
      await pumpRoutes(
        tester,
        location: '/money/vendors/$vendorId?tab=profile',
      );

      await tester.tap(find.text('Edit vendor').first);
      await tester.pumpAndSettle();

      expect(
        find.textContaining('Could not check the statement'),
        findsOneWidget,
      );
      expect(find.text('Save vendor'), findsOneWidget);
    });

    testWidgets('editing can correct the opening balance', (tester) async {
      when(
        () => repository.updateVendor(any(), any()),
      ).thenAnswer((_) async => Right(sampleVendor()));
      await pumpRoutes(tester, location: '/money/vendors/$vendorId');

      await tester.tap(find.text('Edit vendor').first);
      await tester.pumpAndSettle();
      await tester.enterText(
        find.descendant(
          of: find.byKey(const ValueKey('field-openingBalance')),
          matching: find.byType(EditableText),
        ),
        '6000',
      );
      await tester.tap(find.text('Save vendor'));
      await tester.pumpAndSettle();

      final draft =
          verify(
                () => repository.updateVendor(vendorId, captureAny()),
              ).captured.single
              as VendorDraft;
      expect(draft.openingBalance, Decimal.parse('6000'));
      expect(draft.openingBalanceDate, DateTime.utc(2026, 9, 30));
    });
  });

  group('Record vendor payment', () {
    Future<void> openForm(WidgetTester tester, {Size size = _expanded}) async {
      await pumpRoutes(
        tester,
        location: '/money/vendors/$vendorId',
        size: size,
      );
      await tester.tap(find.text('Record payment').first);
      await tester.pumpAndSettle();
    }

    Future<void> fillAndSubmit(WidgetTester tester) async {
      await tester.enterText(
        find.descendant(
          of: find.byKey(const ValueKey('field-amount')),
          matching: find.byType(EditableText),
        ),
        '4000',
      );
      await tester.tap(find.byType(DropdownButtonFormField<Object?>).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('UPI').last);
      await tester.pumpAndSettle();
      await tester.enterText(
        find.descendant(
          of: find.byKey(const ValueKey('field-reference')),
          matching: find.byType(EditableText),
        ),
        'UPI-1',
      );
      await tester.tap(find.text('Record payment').last);
      await tester.pumpAndSettle();
    }

    for (final size in [_compact, _expanded]) {
      testWidgets(
        'records a payment with a key and confirms at '
        '${size.width.toInt()} wide',
        (tester) async {
          when(
            () => repository.recordVendorPayment(any(), any(), any()),
          ).thenAnswer((_) async => Right(samplePayment()));
          await openForm(tester, size: size);

          await fillAndSubmit(tester);

          final captured = verify(
            () => repository.recordVendorPayment(
              vendorId,
              captureAny(),
              captureAny(),
            ),
          ).captured;
          final draft = captured[0] as VendorPaymentDraft;
          expect(draft.amount, Decimal.parse('4000'));
          expect(draft.mode, PaymentMode.upi);
          expect(draft.reference, 'UPI-1');
          expect(draft.cashAccountId, isNull);
          expect(draft.projectId, isNull);
          expect(captured[1], isA<IdempotencyKey>());
          expect(find.textContaining('Payment of'), findsOneWidget);
          // Confirmed by the server: the vendor reloads.
          verify(() => repository.getVendor(vendorId)).called(2);
        },
      );
    }

    testWidgets('a failure keeps the form open with the message', (
      tester,
    ) async {
      when(
        () => repository.recordVendorPayment(any(), any(), any()),
      ).thenAnswer(
        (_) async => const Left(
          Failure.businessRule(
            message: 'No cash or bank account exists.',
            code: 'BUSINESS_RULE_VIOLATION',
          ),
        ),
      );
      await openForm(tester);

      await fillAndSubmit(tester);

      expect(
        find.textContaining('No cash or bank account exists.'),
        findsOneWidget,
      );
      expect(find.text('Record vendor payment'), findsOneWidget);
    });

    testWidgets('a retry of the same submit reuses the idempotency key', (
      tester,
    ) async {
      when(
        () => repository.recordVendorPayment(any(), any(), any()),
      ).thenAnswer(
        (_) async => const Left(Failure.network(message: 'Offline')),
      );
      await openForm(tester);
      await fillAndSubmit(tester);

      await tester.tap(find.text('Record payment').last);
      await tester.pumpAndSettle();

      final keys = verify(
        () => repository.recordVendorPayment(any(), any(), captureAny()),
      ).captured;
      expect(keys, hasLength(2));
      expect(keys[0], keys[1]);
    });

    testWidgets('the accounts load into Paid from', (tester) async {
      await openForm(tester);

      await tester.tap(find.byType(DropdownButtonFormField<Object?>).last);
      await tester.pumpAndSettle();

      expect(find.text('HDFC Current · Bank (default)'), findsWidgets);
      verify(() => accounts.getCashAccounts()).called(1);
    });

    testWidgets('a viewer is not offered Record payment', (tester) async {
      await pumpRoutes(
        tester,
        location: '/money/vendors/$vendorId',
        role: UserRole.viewer,
      );

      expect(find.text('Record payment'), findsNothing);
      verifyNever(() => accounts.getCashAccounts());
    });

    testWidgets(
      'payment View in cashbook hands off sourceType, sourceId and date',
      (
        tester,
      ) async {
        final router = await pumpRoutes(
          tester,
          location: '/money/vendors/$vendorId?tab=payments',
        );

        await tester.tap(find.text('View in cashbook').first);
        await tester.pumpAndSettle();

        final uri = router.routeInformationProvider.value.uri;
        expect(uri.path, '/money/cashbook');
        expect(uri.queryParameters['sourceType'], 'VendorPayment');
        expect(uri.queryParameters['sourceId'], 'pay-1');
        expect(uri.queryParameters['from'], '2026-10-15');
        expect(uri.queryParameters['to'], '2026-10-15');
      },
    );
  });
}
