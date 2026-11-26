import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/app/theme/app_theme.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cash_account.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_enums.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_inputs.dart';
import 'package:heavens_architecture/features/cashbook/presentation/cashbook_routes.dart';
import 'package:heavens_architecture/features/cashbook/presentation/providers/cashbook_providers.dart';
import 'package:heavens_architecture/features/cashbook/presentation/widgets/cash_entry_details_view.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/cashbook_domain_fixtures.dart';
import '../../helpers/cashbook_mocks.dart';

void main() {
  late MockCashbookRepository cashbook;
  late MockCashAccountsRepository accounts;

  setUpAll(() {
    registerFallbackValue(sampleEntryDraft());
    registerFallbackValue(const CashbookPeriod());
    registerFallbackValue(IdempotencyKey('fallback'));
  });

  setUp(() {
    cashbook = MockCashbookRepository();
    accounts = MockCashAccountsRepository();
    when(() => cashbook.getCashbook(any())).thenAnswer(
      (_) async => Right<Failure, Cashbook>(
        sampleCashbook(
          entries: [
            sampleEntry(
              sourceType: CashSourceTypes.vendorPayment,
              sourceId: 'vp-1',
              description: 'Paid Kaveri Cement',
            ),
          ],
        ),
      ),
    );
    when(accounts.listAccounts).thenAnswer(
      (_) async => Right<Failure, List<CashAccount>>([
        sampleCashAccount(),
        sampleBankAccount(),
      ]),
    );
  });

  Future<GoRouter> pump(
    WidgetTester tester, {
    String query = '',
    UserRole? role = UserRole.owner,
    Size size = const Size(1280, 900),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final router = GoRouter(
      initialLocation: '/money/cashbook$query',
      routes: [
        ...cashbookRoutes(),
        GoRoute(
          path: AppRoutes.projectWorkspace,
          name: AppRoutes.projectWorkspaceName,
          builder: (context, state) => Text('Stub workspace ${state.uri}'),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          cashbookRepositoryProvider.overrideWithValue(cashbook),
          cashbookAccountsRepositoryProvider.overrideWithValue(accounts),
          idempotencyKeyGeneratorProvider.overrideWithValue(
            SequenceKeyGenerator(),
          ),
          currentUserRoleProvider.overrideWithValue(role),
        ],
        child: MaterialApp.router(
          theme: AppTheme.light(),
          routerConfig: router,
          builder: (context, child) => Scaffold(body: child),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return router;
  }

  for (final size in const [Size(400, 900), Size(1280, 900)]) {
    group('at ${size.width.toInt()} wide', () {
      testWidgets('shows the server totals for the URL period', (
        tester,
      ) async {
        await pump(
          tester,
          query: '?from=2026-10-01&to=2026-12-31',
          size: size,
        );

        expect(find.text('Cashbook & daybook'), findsWidgets);
        expect(find.text('Closing balance'), findsWidgets);
        verify(
          () => cashbook.getCashbook(
            CashbookPeriod(
              from: DateTime.utc(2026, 10),
              to: DateTime.utc(2026, 12, 31),
            ),
          ),
        ).called(1);
        expect(tester.takeException(), isNull);
      });

      testWidgets('opens a handed-off payment movement', (tester) async {
        await pump(
          tester,
          query: '?sourceType=VendorPayment&sourceId=vp-1',
          size: size,
        );

        expect(find.byType(CashEntryDetailsView), findsOneWidget);
        expect(find.text('Paid Kaveri Cement'), findsWidgets);
        expect(tester.takeException(), isNull);
      });
    });
  }

  testWidgets('a voided payment hands off to its original movement', (
    tester,
  ) async {
    when(() => cashbook.getCashbook(any())).thenAnswer(
      (_) async => Right<Failure, Cashbook>(
        sampleCashbook(
          entries: [
            sampleEntry(
              id: 'pay-rev',
              sourceType: CashSourceTypes.vendorPayment,
              sourceId: 'vp-1',
              direction: CashDirection.inflow,
              description: 'Reversal: Paid Kaveri Cement (duplicate)',
            ).copyWith(reversesEntryId: 'pay'),
            sampleEntry(
              id: 'pay',
              sourceType: CashSourceTypes.vendorPayment,
              sourceId: 'vp-1',
              description: 'Paid Kaveri Cement',
            ).copyWith(isReversed: true),
          ],
        ),
      ),
    );

    await pump(tester, query: '?sourceType=VendorPayment&sourceId=vp-1');

    final details = tester.widget<CashEntryDetailsView>(
      find.byType(CashEntryDetailsView),
    );
    expect(details.entry.id, 'pay');
    expect(details.linked.single.id, 'pay-rev');
  });

  testWidgets('opens the other side of a transfer from its details', (
    tester,
  ) async {
    when(() => cashbook.getCashbook(any())).thenAnswer(
      (_) async => Right<Failure, Cashbook>(
        sampleCashbook(
          entries: [
            sampleEntry(id: 'out', sourceId: 'tr-1'),
            sampleEntry(
              id: 'in',
              sourceId: 'tr-1',
              direction: CashDirection.inflow,
              accountName: 'Cash in hand',
            ),
          ],
        ),
      ),
    );

    await pump(tester, query: '?sourceType=CashTransfer&sourceId=tr-1');
    expect(
      tester
          .widget<CashEntryDetailsView>(find.byType(CashEntryDetailsView))
          .entry
          .id,
      'out',
    );
    await tester.ensureVisible(find.text('Open'));
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    final details = tester.widget<CashEntryDetailsView>(
      find.byType(CashEntryDetailsView),
    );
    expect(details.entry.id, 'in');
    expect(details.linked.single.id, 'out');
  });

  testWidgets('shows the error with retry when the read fails', (tester) async {
    when(() => cashbook.getCashbook(any())).thenAnswer(
      (_) async => const Left<Failure, Cashbook>(
        Failure.forbidden(message: 'You cannot view the cashbook.'),
      ),
    );

    await pump(tester);

    expect(find.textContaining('You cannot view the cashbook.'), findsWidgets);
  });

  testWidgets('records a movement with an idempotency key', (tester) async {
    when(
      () => cashbook.addManualEntry(
        draft: any(named: 'draft'),
        key: any(named: 'key'),
      ),
    ).thenAnswer((_) async => Right<Failure, CashbookEntry>(sampleEntry()));
    await pump(tester);

    await tester.tap(find.text('Record cash movement').first);
    await tester.pumpAndSettle();
    expect(find.byType(RecordFormDialog), findsOneWidget);

    await tester.tap(
      find.byType(DropdownButtonFormField<Object?>).first,
      warnIfMissed: false,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Outflow').last);
    await tester.pumpAndSettle();
    final fields = find.descendant(
      of: find.byType(RecordFormDialog),
      matching: find.byType(TextFormField),
    );
    await tester.enterText(fields.at(fields.evaluate().length - 2), '118');
    await tester.enterText(fields.last, 'Bank charges');
    await tester.tap(find.text('Record movement'));
    await tester.pumpAndSettle();

    final captured = verify(
      () => cashbook.addManualEntry(
        draft: captureAny(named: 'draft'),
        key: captureAny(named: 'key'),
      ),
    ).captured;
    final draft = captured[0] as ManualCashEntryDraft;
    expect(draft.amount, d('118'));
    expect(draft.accountId, cashAccountId);
    expect(captured[1], IdempotencyKey('key-1'));
    expect(find.byType(RecordFormDialog), findsNothing);
    expect(find.text('Cash movement recorded.'), findsOneWidget);
  });

  testWidgets('disables writes for a Viewer', (tester) async {
    await pump(tester, role: UserRole.viewer);

    await tester.tap(find.text('Record cash movement').first);
    await tester.pumpAndSettle();

    expect(find.byType(RecordFormDialog), findsNothing);
  });

  testWidgets('lists accounts on the Accounts tab', (tester) async {
    await pump(tester, query: '?tab=accounts');

    expect(find.text('Cash in hand'), findsWidgets);
    expect(find.text('Add account'), findsWidgets);
  });
}
