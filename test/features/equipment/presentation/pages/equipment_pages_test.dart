import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/asset_expense.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_enums.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_lookup_option.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_params.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/overhead_period_total.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/equipment_fixtures.dart';
import '../../helpers/equipment_mocks.dart';

void main() {
  late MockEquipmentRepository repository;
  late MockEquipmentLookupRepository lookup;

  setUpAll(registerEquipmentFallbacks);

  setUp(() {
    repository = MockEquipmentRepository();
    lookup = MockEquipmentLookupRepository();
    stubEquipmentReads(repository, lookup: lookup);
  });

  List<AssetExpenseListQuery> listQueries() =>
      verify(
            () => repository.getAssetExpenses(captureAny()),
          ).captured
          .cast<AssetExpenseListQuery>()
          .where((q) => q.page.pageSize != 1)
          .toList();

  group('EquipmentPage', () {
    for (final size in const [Size(400, 900), Size(1280, 900)]) {
      testWidgets(
        'shows the equipment register at ${size.width.toInt()} wide',
        (
          tester,
        ) async {
          await pumpEquipmentRoutes(
            tester,
            location: '/operations/equipment',
            repository: repository,
            lookup: lookup,
            size: size,
          );

          expect(find.text('Equipment & overheads'), findsWidgets);
          expect(find.text('Equipment register'), findsWidgets);
          expect(find.text('Concrete mixer'), findsWidgets);
          expect(find.text('Add equipment'), findsWidgets);
          expect(tester.takeException(), isNull);
        },
      );
    }

    testWidgets('reads the view and status from the URL', (tester) async {
      await pumpEquipmentRoutes(
        tester,
        location: '/operations/equipment?view=overheads&status=voided',
        repository: repository,
        lookup: lookup,
      );

      final query = listQueries().single;
      expect(query.kind, AssetExpenseKind.overhead);
      expect(query.status, ExpenseStatus.voided);
      expect(find.text('Record overhead'), findsWidgets);
    });

    testWidgets('switching view puts it in the URL and clears the status', (
      tester,
    ) async {
      final router = await pumpEquipmentRoutes(
        tester,
        location: '/operations/equipment?status=active',
        repository: repository,
        lookup: lookup,
      );

      await tester.tap(find.text('Site expenses').first);
      await tester.pumpAndSettle();

      expect(
        equipmentLocationOf(router),
        '/operations/equipment?view=site-expenses',
      );
      expect(find.text('Diesel for site generator'), findsWidgets);
    });

    testWidgets('shows the empty state for a view with no records', (
      tester,
    ) async {
      when(() => repository.getAssetExpenses(any())).thenAnswer(
        (_) async => Right<Failure, Paged<AssetExpense>>(pageOf(const [])),
      );

      await pumpEquipmentRoutes(
        tester,
        location: '/operations/equipment?view=overheads',
        repository: repository,
        lookup: lookup,
      );

      expect(find.text('No overheads yet'), findsOneWidget);
    });

    testWidgets('shows the failure with a retry', (tester) async {
      when(() => repository.getAssetExpenses(any())).thenAnswer(
        (_) async => const Left<Failure, Paged<AssetExpense>>(
          Failure.network(message: 'offline'),
        ),
      );

      await pumpEquipmentRoutes(
        tester,
        location: '/operations/equipment',
        repository: repository,
        lookup: lookup,
      );

      expect(find.text('No internet connection'), findsWidgets);
      expect(find.text('Try again'), findsWidgets);
    });

    testWidgets('a supervisor can read but not add', (tester) async {
      await pumpEquipmentRoutes(
        tester,
        location: '/operations/equipment',
        repository: repository,
        lookup: lookup,
        role: UserRole.siteSupervisor,
      );

      expect(find.text('Concrete mixer'), findsWidgets);
      await tester.tap(find.text('Add equipment').first);
      await tester.pumpAndSettle();

      expect(find.byType(RecordFormDialog), findsNothing);
      verifyNever(() => lookup.getCashAccountOptions());
    });

    testWidgets('an owner opens the overhead form with allocation fields', (
      tester,
    ) async {
      await pumpEquipmentRoutes(
        tester,
        location: '/operations/equipment?view=overheads',
        repository: repository,
        lookup: lookup,
      );

      await tester.tap(find.text('Record overhead').first);
      await tester.pumpAndSettle();

      final dialog = find.byType(RecordFormDialog);
      expect(dialog, findsOneWidget);
      for (final label in [
        'Allocate to project',
        'Link to vehicle',
        'Payment',
      ]) {
        expect(
          find.descendant(of: dialog, matching: find.textContaining(label)),
          findsWidgets,
        );
      }
    });

    testWidgets('an owner sees month-to-date overheads from the server', (
      tester,
    ) async {
      await pumpEquipmentRoutes(
        tester,
        location: '/operations/equipment',
        repository: repository,
        lookup: lookup,
      );

      expect(find.text('Month-to-date overheads'), findsOneWidget);
      expect(
        find.text(formatMoneyCompact(overheadTotal.amount)),
        findsOneWidget,
      );
      expect(find.text('Overhead records'), findsNothing);
    });

    testWidgets('a supervisor keeps the count and never calls the dashboard', (
      tester,
    ) async {
      await pumpEquipmentRoutes(
        tester,
        location: '/operations/equipment',
        repository: repository,
        lookup: lookup,
        role: UserRole.siteSupervisor,
      );

      expect(find.text('Overhead records'), findsOneWidget);
      expect(find.text('Month-to-date overheads'), findsNothing);
      verifyNever(repository.getMonthToDateOverheads);
    });

    testWidgets('a failed overhead total shows a notice that reloads it', (
      tester,
    ) async {
      when(repository.getMonthToDateOverheads).thenAnswer(
        (_) async => const Left<Failure, OverheadPeriodTotal>(
          Failure.network(message: 'offline'),
        ),
      );

      await pumpEquipmentRoutes(
        tester,
        location: '/operations/equipment',
        repository: repository,
        lookup: lookup,
      );

      expect(
        find.textContaining('Month-to-date overheads could not be loaded'),
        findsOneWidget,
      );
      expect(find.text('Concrete mixer'), findsWidgets);

      when(repository.getMonthToDateOverheads).thenAnswer(
        (_) async => Right<Failure, OverheadPeriodTotal>(overheadTotal),
      );
      await tester.tap(find.text('Reload overheads'));
      await tester.pumpAndSettle();

      expect(
        find.text(formatMoneyCompact(overheadTotal.amount)),
        findsOneWidget,
      );
      expect(find.text('Reload overheads'), findsNothing);
    });

    testWidgets('failed counts show a notice while the list still loads', (
      tester,
    ) async {
      when(() => repository.getAssetExpenses(any())).thenAnswer((
        invocation,
      ) async {
        final query =
            invocation.positionalArguments.single as AssetExpenseListQuery;
        if (query.page.pageSize == 1) {
          return const Left<Failure, Paged<AssetExpense>>(
            Failure.rateLimited(message: 'Too many requests'),
          );
        }
        return Right<Failure, Paged<AssetExpense>>(pageOf([mixer]));
      });

      await pumpEquipmentRoutes(
        tester,
        location: '/operations/equipment',
        repository: repository,
        lookup: lookup,
      );

      expect(
        find.textContaining('Record counts could not be loaded'),
        findsOneWidget,
      );
      expect(find.text('Reload counts'), findsOneWidget);
      expect(find.text('Concrete mixer'), findsWidgets);
    });

    testWidgets('failed project names show a notice on allocated views', (
      tester,
    ) async {
      when(lookup.getProjectOptions).thenAnswer(
        (_) async => const Left<Failure, List<EquipmentLookupOption>>(
          Failure.network(message: 'offline'),
        ),
      );

      await pumpEquipmentRoutes(
        tester,
        location: '/operations/equipment?view=site-expenses',
        repository: repository,
        lookup: lookup,
      );

      expect(
        find.textContaining('Project names could not be loaded'),
        findsOneWidget,
      );
      expect(find.text('Reload project names'), findsOneWidget);
    });

    testWidgets('opening a record goes to its detail route', (tester) async {
      final router = await pumpEquipmentRoutes(
        tester,
        location: '/operations/equipment',
        repository: repository,
        lookup: lookup,
      );

      await tester.tap(find.text('View record').first);
      await tester.pumpAndSettle();

      expect(
        equipmentLocationOf(router),
        '/operations/equipment/${mixer.id}',
      );
    });
  });

  group('ExpenseDetailPage', () {
    for (final size in const [Size(400, 2400), Size(1280, 2400)]) {
      testWidgets('shows the record at ${size.width.toInt()} wide', (
        tester,
      ) async {
        await pumpEquipmentRoutes(
          tester,
          location: '/operations/equipment/$siteExpenseId',
          repository: repository,
          lookup: lookup,
          size: size,
        );

        expect(find.text('Diesel for site generator'), findsWidgets);
        expect(find.text('Payment & allocation'), findsOneWidget);
        expect(find.text('Villa - Whitefield'), findsWidgets);
        expect(find.text('Correct'), findsOneWidget);
        expect(find.text('Void'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('a failed project name shows a notice, not a silent label', (
      tester,
    ) async {
      when(lookup.getProjectOptions).thenAnswer(
        (_) async => const Left<Failure, List<EquipmentLookupOption>>(
          Failure.network(message: 'offline'),
        ),
      );

      await pumpEquipmentRoutes(
        tester,
        location: '/operations/equipment/$siteExpenseId',
        repository: repository,
        lookup: lookup,
        size: const Size(1280, 2400),
      );

      expect(
        find.textContaining('The project name could not be loaded'),
        findsOneWidget,
      );
      expect(find.text('Reload project name'), findsOneWidget);
    });

    testWidgets('a voided record shows why and offers no changes', (
      tester,
    ) async {
      when(
        () => repository.getAssetExpense(any()),
      ).thenAnswer((_) async => Right<Failure, AssetExpense>(voidedMixer));

      await pumpEquipmentRoutes(
        tester,
        location: '/operations/equipment/${mixer.id}',
        repository: repository,
        lookup: lookup,
        size: const Size(1280, 2400),
      );

      expect(find.textContaining('Entered twice'), findsOneWidget);
      expect(find.text('Correct'), findsNothing);
      expect(find.text('Void'), findsNothing);
    });

    testWidgets('a viewer sees no correct or void', (tester) async {
      await pumpEquipmentRoutes(
        tester,
        location: '/operations/equipment/$overheadId',
        repository: repository,
        lookup: lookup,
        role: UserRole.viewer,
        size: const Size(1280, 2400),
      );

      expect(find.text('Office rent - October'), findsWidgets);
      expect(find.text('Correct'), findsNothing);
      expect(find.text('Void'), findsNothing);
    });

    testWidgets('not found offers a way back', (tester) async {
      when(() => repository.getAssetExpense(any())).thenAnswer(
        (_) async => const Left<Failure, AssetExpense>(
          Failure.notFound(message: 'Asset or expense not found'),
        ),
      );

      final router = await pumpEquipmentRoutes(
        tester,
        location: '/operations/equipment/missing',
        repository: repository,
        lookup: lookup,
      );

      expect(find.text("Not found, or you don't have access."), findsWidgets);
      await tester.tap(find.text('Back to equipment & overheads'));
      await tester.pumpAndSettle();
      expect(equipmentLocationOf(router), '/operations/equipment');
    });

    testWidgets('Open project hands off to the workspace', (tester) async {
      final router = await pumpEquipmentRoutes(
        tester,
        location: '/operations/equipment/$siteExpenseId',
        repository: repository,
        lookup: lookup,
        size: const Size(1280, 2400),
      );

      await tester.tap(find.text('Open project'));
      await tester.pumpAndSettle();

      expect(
        equipmentLocationOf(router),
        startsWith('/projects/$projectId/workspace'),
      );
    });

    testWidgets('void asks for a reason', (tester) async {
      await pumpEquipmentRoutes(
        tester,
        location: '/operations/equipment/$overheadId',
        repository: repository,
        lookup: lookup,
        size: const Size(1280, 2400),
      );

      await tester.tap(find.text('Void'));
      await tester.pumpAndSettle();

      final dialog = find.byType(RecordFormDialog);
      expect(dialog, findsOneWidget);
      expect(
        find.descendant(of: dialog, matching: find.textContaining('Reason')),
        findsWidgets,
      );
    });

    testWidgets('attachment field opens the file viewer with returnTo', (
      tester,
    ) async {
      when(() => repository.getAssetExpense(any())).thenAnswer(
        (_) async => Right<Failure, AssetExpense>(
          siteExpense.copyWith(attachmentId: 'att-42'),
        ),
      );
      final router = await pumpEquipmentRoutes(
        tester,
        location: '/operations/equipment/$siteExpenseId',
        repository: repository,
        lookup: lookup,
        size: const Size(1280, 2400),
      );

      await tester.tap(find.text('View attached file'));
      await tester.pumpAndSettle();

      final uri = Uri.parse(equipmentLocationOf(router));
      expect(uri.path, '/files/att-42');
      expect(
        uri.queryParameters['returnTo'],
        '/operations/equipment/$siteExpenseId',
      );
    });
  });
}
