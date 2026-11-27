import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_enums.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_parties.dart';
import 'package:heavens_architecture/features/advances/domain/entities/client_advance.dart';
import 'package:heavens_architecture/features/advances/domain/entities/employee_advance.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/advances_fixtures.dart';
import '../../helpers/advances_mocks.dart';
import '../../helpers/advances_router.dart';

void main() {
  late MockClientAdvancesRepository clients;
  late MockEmployeeAdvancesRepository employees;
  late MockCashAccountsRepository accounts;

  setUpAll(() {
    registerFallbackValue(sampleReceiptDraft());
    registerFallbackValue(sampleAdvanceDraft());
    registerFallbackValue(IdempotencyKey('fallback'));
  });

  setUp(() {
    clients = MockClientAdvancesRepository();
    employees = MockEmployeeAdvancesRepository();
    accounts = MockCashAccountsRepository();
    when(() => clients.getProjectSummary(projectId)).thenAnswer(
      (_) async => Right<Failure, AdvanceProjectSummary>(sampleSummary()),
    );
    when(() => clients.listClientAdvances(projectId)).thenAnswer(
      (_) async => Right<Failure, List<ClientAdvance>>([
        sampleReceipt(),
        sampleReceipt(id: 'adv-2', status: RecordStatus.voided),
      ]),
    );
    when(accounts.listCashAccounts).thenAnswer(
      (_) async => const Right<Failure, List<CashAccountOption>>([
        sampleAccount,
      ]),
    );
    when(() => employees.getEmployee(employeeId)).thenAnswer(
      (_) async => Right<Failure, AdvanceEmployee>(sampleEmployee()),
    );
    when(() => employees.listEmployeeAdvances(employeeId)).thenAnswer(
      (_) async => Right<Failure, List<EmployeeAdvance>>([sampleAdvance()]),
    );
  });

  Future<GoRouter> pump(
    WidgetTester tester, {
    String query = '',
    UserRole? role = UserRole.owner,
    Size size = const Size(1280, 900),
  }) => pumpAdvancesRoutes(
    tester,
    location: '/money/advances$query',
    clients: clients,
    employees: employees,
    accounts: accounts,
    role: role,
    size: size,
  );

  /// Scrolls the page's lazy section list until [target] is built. At
  /// 400 wide the records sit below the fold.
  Future<void> reveal(WidgetTester tester, Finder target) async {
    if (target.evaluate().isNotEmpty) return;
    final list = find
        .ancestor(
          of: find.text('Advances').first,
          matching: find.byType(Scrollable),
        )
        .evaluate()
        .first;
    await tester.scrollUntilVisible(
      target,
      300,
      scrollable: find.byElementPredicate((e) => identical(e, list)),
    );
  }

  for (final size in const [Size(400, 900), Size(1280, 900)]) {
    group('at ${size.width.toInt()} wide', () {
      testWidgets('asks for a project before showing receipts', (tester) async {
        await pump(tester, size: size);
        await reveal(tester, find.text('Choose a project'));

        expect(find.text('Choose a project'), findsOneWidget);
        expect(find.text('Client receipts'), findsWidgets);
        verifyNever(() => clients.listClientAdvances(any()));
        expect(tester.takeException(), isNull);
      });

      testWidgets('shows a project receipts and server balance', (
        tester,
      ) async {
        await pump(
          tester,
          query: '?flow=client&projectId=$projectId',
          size: size,
        );

        expect(find.text('Greenfield Residence'), findsWidgets);
        expect(find.text('Remaining project credit'), findsOneWidget);
        await reveal(tester, find.text('RC-105'));
        expect(find.text('RC-105'), findsWidgets);
        expect(tester.takeException(), isNull);
      });

      testWidgets('shows an employee advances', (tester) async {
        await pump(
          tester,
          query: '?flow=employee&employeeId=$employeeId',
          size: size,
        );

        expect(find.text('Ravi Kumar'), findsWidgets);
        expect(find.text('Family function'), findsWidgets);
        expect(find.text('Employee outstanding'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    });
  }

  testWidgets('the status filter comes from the URL', (tester) async {
    await pump(
      tester,
      query: '?flow=client&projectId=$projectId&status=voided',
    );

    expect(find.text('No matching receipts'), findsNothing);
    expect(find.text('Voided'), findsWidgets);
  });

  testWidgets('switching flow keeps the way back and drops the filter', (
    tester,
  ) async {
    final router = await pump(
      tester,
      query:
          '?flow=client&status=active&returnTo=%2Fprojects&returnLabel=Projects',
    );

    await tester.tap(find.text('Employee advances').first);
    await tester.pumpAndSettle();

    final uri = Uri.parse(locationOf(router));
    expect(uri.queryParameters['flow'], 'employee');
    expect(uri.queryParameters['status'], isNull);
    expect(uri.queryParameters['returnTo'], '/projects');
  });

  testWidgets('a viewer reads receipts but cannot record or see accounts', (
    tester,
  ) async {
    await pump(
      tester,
      query: '?flow=client&projectId=$projectId',
      role: UserRole.viewer,
    );

    await tester.tap(find.text('Record client receipt').first);
    await tester.pumpAndSettle();

    expect(find.byType(RecordFormDialog), findsNothing);
    verifyNever(accounts.listCashAccounts);
    expect(find.text('RC-105'), findsWidgets);
  });

  testWidgets('a supervisor never requests employee advances', (tester) async {
    await pump(
      tester,
      query: '?flow=employee&employeeId=$employeeId',
      role: UserRole.siteSupervisor,
    );

    expect(find.text('Not available for your role'), findsOneWidget);
    verifyNever(() => employees.listEmployeeAdvances(any()));
  });

  testWidgets('a closed project cannot take a receipt', (tester) async {
    when(() => clients.getProjectSummary(projectId)).thenAnswer(
      (_) async => Right<Failure, AdvanceProjectSummary>(
        sampleSummary(status: AdvanceProjectStatus.closed),
      ),
    );

    await pump(tester, query: '?flow=client&projectId=$projectId');
    await tester.tap(find.text('Record client receipt').first);
    await tester.pumpAndSettle();

    expect(find.byType(RecordFormDialog), findsNothing);
    expect(
      find.textContaining('closed by a finalized settlement'),
      findsOneWidget,
    );
  });

  testWidgets('the workspace handoff opens the receipt form once', (
    tester,
  ) async {
    final router = await pump(
      tester,
      query: '?flow=client&projectId=$projectId&action=record',
    );

    expect(find.byType(RecordFormDialog), findsOneWidget);
    await tester.tap(find.text('Cancel').last);
    await tester.pumpAndSettle();

    expect(find.byType(RecordFormDialog), findsNothing);
    expect(Uri.parse(locationOf(router)).queryParameters['action'], isNull);
  });

  testWidgets('recording a receipt posts once with a key and closes', (
    tester,
  ) async {
    when(
      () => clients.recordClientAdvance(
        projectId: projectId,
        draft: any(named: 'draft'),
        key: any(named: 'key'),
      ),
    ).thenAnswer((_) async => Right<Failure, ClientAdvance>(sampleReceipt()));
    await pump(tester, query: '?flow=client&projectId=$projectId');

    await tester.tap(find.text('Record client receipt').first);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).at(1), '800000');
    await tester.tap(find.byType(DropdownButtonFormField<Object?>).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('UPI').last);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Record receipt'));
    await tester.tap(find.text('Record receipt'));
    await tester.pumpAndSettle();

    final captured = verify(
      () => clients.recordClientAdvance(
        projectId: projectId,
        draft: captureAny(named: 'draft'),
        key: captureAny(named: 'key'),
      ),
    ).captured;
    final draft = captured[0] as ClientAdvanceDraft;
    expect(draft.amount, d('800000'));
    expect(draft.mode, PaymentMode.upi);
    expect(captured[1], IdempotencyKey('key-1'));
    expect(find.byType(RecordFormDialog), findsNothing);
    expect(find.textContaining('Receipt of'), findsOneWidget);
  });

  testWidgets('a failed receipt keeps the form open with the message', (
    tester,
  ) async {
    when(
      () => clients.recordClientAdvance(
        projectId: projectId,
        draft: any(named: 'draft'),
        key: any(named: 'key'),
      ),
    ).thenAnswer(
      (_) async => const Left<Failure, ClientAdvance>(
        Failure.businessRule(message: 'No cash or bank account exists.'),
      ),
    );
    await pump(tester, query: '?flow=client&projectId=$projectId');

    await tester.tap(find.text('Record client receipt').first);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).at(1), '500');
    await tester.tap(find.byType(DropdownButtonFormField<Object?>).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cash').last);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Record receipt'));
    await tester.tap(find.text('Record receipt'));
    await tester.pumpAndSettle();

    expect(find.byType(RecordFormDialog), findsOneWidget);
    expect(find.text('No cash or bank account exists.'), findsWidgets);
  });

  testWidgets('an open advance offers cancel to an owner', (tester) async {
    await pump(tester, query: '?flow=employee&employeeId=$employeeId');

    await tester.tap(find.text('View advance').first);
    await tester.pumpAndSettle();

    expect(find.text('Cancel advance'), findsOneWidget);
  });

  testWidgets('a recovered advance offers no cancel', (tester) async {
    when(() => employees.listEmployeeAdvances(employeeId)).thenAnswer(
      (_) async => Right<Failure, List<EmployeeAdvance>>([
        sampleAdvance(
          status: AdvanceStatus.recovered,
          recoveredInPaymentId: 'pay-1',
        ),
      ]),
    );
    await pump(tester, query: '?flow=employee&employeeId=$employeeId');

    await tester.tap(find.text('View advance').first);
    await tester.pumpAndSettle();

    expect(find.text('Cancel advance'), findsNothing);
    expect(find.text('Recovered in a paid payroll payment'), findsOneWidget);
  });

  testWidgets(
    'an open advance in an unpaid payroll payment shows that and offers no '
    'cancel',
    (tester) async {
      when(() => employees.listEmployeeAdvances(employeeId)).thenAnswer(
        (_) async => Right<Failure, List<EmployeeAdvance>>([
          sampleAdvance(recoveredInPaymentId: 'pay-1'),
        ]),
      );
      await pump(tester, query: '?flow=employee&employeeId=$employeeId');

      expect(find.text('In unpaid payroll'), findsOneWidget);
      await tester.tap(find.text('View advance').first);
      await tester.pumpAndSettle();

      expect(find.text('Cancel advance'), findsNothing);
      expect(
        find.text('In a payroll payment that is not yet paid'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'an inactive employee cannot be paid but an open advance can be '
    'cancelled',
    (tester) async {
      when(() => employees.getEmployee(employeeId)).thenAnswer(
        (_) async =>
            Right<Failure, AdvanceEmployee>(sampleEmployee(isActive: false)),
      );
      await pump(tester, query: '?flow=employee&employeeId=$employeeId');

      expect(find.textContaining('This employee is inactive'), findsOneWidget);
      await tester.tap(find.text('Issue employee advance').first);
      await tester.pumpAndSettle();
      expect(find.byType(RecordFormDialog), findsNothing);
      verifyNever(
        () => employees.payEmployeeAdvance(
          employeeId: any(named: 'employeeId'),
          draft: any(named: 'draft'),
          key: any(named: 'key'),
        ),
      );

      // The inactive notice pushes the records below the fold.
      await tester.ensureVisible(find.text('View advance').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('View advance').first);
      await tester.pumpAndSettle();
      expect(find.text('Cancel advance'), findsOneWidget);
    },
  );

  testWidgets('the employee picker lists inactive employees with a badge', (
    tester,
  ) async {
    when(
      () => employees.searchEmployees(
        search: any(named: 'search'),
        page: any(named: 'page'),
      ),
    ).thenAnswer(
      (_) async => Right<Failure, Paged<AdvanceEmployee>>(
        Paged(
          items: [sampleEmployee(isActive: false)],
          page: 1,
          pageSize: 25,
          totalCount: 1,
          totalPages: 1,
        ),
      ),
    );
    final router = await pump(tester, query: '?flow=employee');

    await tester.tap(find.text('Choose employee').first);
    await tester.pumpAndSettle();
    expect(find.text('Inactive'), findsOneWidget);

    await tester.tap(find.text('Ravi Kumar'));
    await tester.pumpAndSettle();
    expect(
      router.routeInformationProvider.value.uri.queryParameters['employeeId'],
      employeeId,
    );
  });

  testWidgets('an unknown project shows not found', (tester) async {
    when(() => clients.getProjectSummary('nope')).thenAnswer(
      (_) async => const Left<Failure, AdvanceProjectSummary>(
        Failure.notFound(message: 'Project not found.'),
      ),
    );
    when(() => clients.listClientAdvances('nope')).thenAnswer(
      (_) async => const Left<Failure, List<ClientAdvance>>(
        Failure.notFound(message: 'Project not found.'),
      ),
    );

    await pump(tester, query: '?flow=client&projectId=nope');

    expect(find.text("Not found, or you don't have access."), findsWidgets);
    expect(find.textContaining('could not be loaded'), findsOneWidget);
  });

  testWidgets(
    'client receipt Open cashbook hands off sourceType, sourceId and date',
    (
      tester,
    ) async {
      final router = await pump(
        tester,
        query: '?flow=client&projectId=$projectId',
      );

      final viewReceipt = find.text('View receipt').first;
      await reveal(tester, viewReceipt);
      while (tester.getCenter(viewReceipt).dy > 850) {
        await tester.drag(
          find.byType(Scrollable).first,
          const Offset(0, -250),
        );
        await tester.pumpAndSettle();
      }
      await tester.tap(viewReceipt);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Open cashbook'));
      await tester.pumpAndSettle();

      final uri = router.routeInformationProvider.value.uri;
      expect(uri.path, '/money/cashbook');
      expect(uri.queryParameters['sourceType'], 'ClientAdvance');
      expect(uri.queryParameters['sourceId'], 'adv-1');
      expect(uri.queryParameters['from'], '2026-10-26');
      expect(uri.queryParameters['to'], '2026-10-26');
    },
  );

  testWidgets(
    'employee advance Open cashbook hands off sourceType, sourceId and date',
    (
      tester,
    ) async {
      final router = await pump(
        tester,
        query: '?flow=employee&employeeId=$employeeId',
      );

      final viewAdvance = find.text('View advance').first;
      await reveal(tester, viewAdvance);
      while (tester.getCenter(viewAdvance).dy > 850) {
        await tester.drag(
          find.byType(Scrollable).first,
          const Offset(0, -250),
        );
        await tester.pumpAndSettle();
      }
      await tester.tap(viewAdvance);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Open cashbook'));
      await tester.pumpAndSettle();

      final uri = router.routeInformationProvider.value.uri;
      expect(uri.path, '/money/cashbook');
      expect(uri.queryParameters['sourceType'], 'EmployeeAdvance');
      expect(uri.queryParameters['sourceId'], 'ea-1');
      expect(uri.queryParameters['from'], '2026-10-21');
      expect(uri.queryParameters['to'], '2026-10-21');
    },
  );
}
