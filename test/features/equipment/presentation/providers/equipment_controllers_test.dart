import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/asset_expense.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_enums.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_params.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/overhead_period_total.dart';
import 'package:heavens_architecture/features/equipment/presentation/providers/equipment_controllers.dart';
import 'package:heavens_architecture/features/equipment/presentation/providers/equipment_form_options_controller.dart';
import 'package:heavens_architecture/features/equipment/presentation/providers/equipment_mutation_controllers.dart';
import 'package:heavens_architecture/features/equipment/presentation/providers/equipment_providers.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/equipment_fixtures.dart';
import '../../helpers/equipment_mocks.dart';

void main() {
  late MockEquipmentRepository repository;
  late MockEquipmentLookupRepository lookup;
  late ProviderContainer c;
  const failure = Failure.forbidden(message: 'Owner or Administrator only');
  const asset = AssetExpenseKind.asset;

  setUpAll(registerEquipmentFallbacks);

  setUp(() {
    repository = MockEquipmentRepository();
    lookup = MockEquipmentLookupRepository();
    stubEquipmentReads(repository, lookup: lookup);
    c = ProviderContainer.test(
      overrides: [
        equipmentRepositoryProvider.overrideWithValue(repository),
        equipmentLookupRepositoryProvider.overrideWithValue(lookup),
      ],
    );
  });

  void keepAlive(ProviderListenable<Object?> provider) {
    final sub = c.listen(provider, (_, _) {});
    addTearDown(sub.close);
  }

  group('ExpenseListController', () {
    test('goes from loading to the page of one kind', () async {
      keepAlive(expenseListControllerProvider(asset, null));

      expect(
        c.read(expenseListControllerProvider(asset, null)).isLoading,
        isTrue,
      );
      final page = await c.read(
        expenseListControllerProvider(asset, null).future,
      );

      expect(page.items, [mixer]);
      final query =
          verify(
                () => repository.getAssetExpenses(captureAny()),
              ).captured.single
              as AssetExpenseListQuery;
      expect(query.kind, asset);
      expect(query.status, isNull);
    });

    test('goes from loading to the failure, without retrying', () async {
      when(() => repository.getAssetExpenses(any())).thenAnswer(
        (_) async => const Left<Failure, Paged<AssetExpense>>(failure),
      );
      keepAlive(expenseListControllerProvider(asset, null));

      await expectLater(
        c.read(expenseListControllerProvider(asset, null).future),
        throwsA(failure),
      );
      verify(() => repository.getAssetExpenses(any())).called(1);
    });

    test('sends the status and the page from the query', () async {
      const status = ExpenseStatus.voided;
      keepAlive(expenseListControllerProvider(asset, status));
      await c.read(expenseListControllerProvider(asset, status).future);

      c
          .read(expenseListQueryControllerProvider(asset, status).notifier)
          .goToPage(2);
      await c.read(expenseListControllerProvider(asset, status).future);

      final last = verify(
        () => repository.getAssetExpenses(captureAny()),
      ).captured.cast<AssetExpenseListQuery>().last;
      expect(last.status, status);
      expect(last.page.page, 2);
    });
  });

  testWidgets('ExpenseListQueryController applies search after the debounce', (
    tester,
  ) async {
    final sub = c.listen(
      expenseListQueryControllerProvider(asset, null),
      (_, _) {},
    );
    addTearDown(sub.close);
    c.read(expenseListQueryControllerProvider(asset, null).notifier)
      ..goToPage(3)
      ..search('mixer');
    expect(sub.read().search, isNull);

    await tester.pump(ExpenseListQueryController.debounce);

    expect(sub.read().search, 'mixer');
    expect(sub.read().page, 1);
  });

  test('EquipmentCountsController counts active records per kind', () async {
    when(() => repository.getAssetExpenses(any())).thenAnswer((
      invocation,
    ) async {
      final query =
          invocation.positionalArguments.single as AssetExpenseListQuery;
      final total = switch (query.kind) {
        AssetExpenseKind.asset => 38,
        AssetExpenseKind.overhead => 12,
        _ => 5,
      };
      return Right<Failure, Paged<AssetExpense>>(
        Paged(
          items: const [],
          page: 1,
          pageSize: 1,
          totalCount: total,
          totalPages: total,
        ),
      );
    });
    keepAlive(equipmentCountsControllerProvider);

    final counts = await c.read(equipmentCountsControllerProvider.future);

    expect(counts.equipment, 38);
    expect(counts.overheads, 12);
    expect(counts.siteExpenses, 5);
    final queries = verify(
      () => repository.getAssetExpenses(captureAny()),
    ).captured.cast<AssetExpenseListQuery>();
    expect(queries.every((q) => q.status == ExpenseStatus.active), isTrue);
    expect(queries.every((q) => q.page.pageSize == 1), isTrue);
  });

  group('MonthToDateOverheadsController', () {
    test('goes from loading to the server total', () async {
      keepAlive(monthToDateOverheadsControllerProvider);

      expect(c.read(monthToDateOverheadsControllerProvider).isLoading, isTrue);
      final total = await c.read(monthToDateOverheadsControllerProvider.future);

      expect(total, overheadTotal);
    });

    test('goes from loading to the failure, without retrying', () async {
      when(repository.getMonthToDateOverheads).thenAnswer(
        (_) async => const Left<Failure, OverheadPeriodTotal>(failure),
      );
      keepAlive(monthToDateOverheadsControllerProvider);

      await expectLater(
        c.read(monthToDateOverheadsControllerProvider.future),
        throwsA(isA<ForbiddenFailure>()),
      );
      verify(repository.getMonthToDateOverheads).called(1);
    });
  });

  test('ExpenseDetailController loads one record', () async {
    keepAlive(expenseDetailControllerProvider(siteExpenseId));

    final record = await c.read(
      expenseDetailControllerProvider(siteExpenseId).future,
    );

    expect(record, siteExpense);
  });

  test('ExpenseDetailController reports not found', () async {
    when(() => repository.getAssetExpense(any())).thenAnswer(
      (_) async => const Left<Failure, AssetExpense>(
        Failure.notFound(message: 'Asset or expense not found'),
      ),
    );
    keepAlive(expenseDetailControllerProvider('missing'));

    await expectLater(
      c.read(expenseDetailControllerProvider('missing').future),
      throwsA(isA<NotFoundFailure>()),
    );
  });

  test('EquipmentProjectNamesController maps ids to names', () async {
    keepAlive(equipmentProjectNamesControllerProvider);

    final names = await c.read(equipmentProjectNamesControllerProvider.future);

    expect(names, {projectId: 'Villa - Whitefield'});
  });

  test('EquipmentFormOptionsController loads every choice', () async {
    keepAlive(equipmentFormOptionsControllerProvider);

    final options = await c.read(equipmentFormOptionsControllerProvider.future);

    expect(options.projects, [projectOption]);
    expect(options.vehicles, [vehicleOption]);
    expect(options.vendors, [vendorOption]);
    expect(options.cashAccounts, [cashOption]);
  });

  group('mutations', () {
    Future<void> loadScreens() async {
      keepAlive(expenseListControllerProvider(AssetExpenseKind.overhead, null));
      keepAlive(expenseDetailControllerProvider(overheadId));
      await c.read(
        expenseListControllerProvider(AssetExpenseKind.overhead, null).future,
      );
      await c.read(expenseDetailControllerProvider(overheadId).future);
      clearInteractions(repository);
    }

    Future<void> settle() async {
      await c.read(
        expenseListControllerProvider(AssetExpenseKind.overhead, null).future,
      );
      await c.read(expenseDetailControllerProvider(overheadId).future);
    }

    test('create sends the key and refreshes the list', () async {
      when(
        () => repository.createAssetExpense(any()),
      ).thenAnswer((_) async => Right<Failure, AssetExpense>(overhead));
      await loadScreens();
      keepAlive(assetExpenseEditorControllerProvider);
      final key = IdempotencyKey('intent-1');

      await c
          .read(assetExpenseEditorControllerProvider.notifier)
          .create(draft: overheadDraft, idempotencyKey: key);
      await settle();

      final params =
          verify(
                () => repository.createAssetExpense(captureAny()),
              ).captured.single
              as CreateAssetExpenseParams;
      expect(params.idempotencyKey, key);
      expect(c.read(assetExpenseEditorControllerProvider).value, overhead);
      verify(() => repository.getAssetExpenses(any())).called(1);
    });

    test('a retried create reuses the same key', () async {
      when(() => repository.createAssetExpense(any())).thenAnswer(
        (_) async => const Left<Failure, AssetExpense>(
          Failure.network(message: 'offline'),
        ),
      );
      keepAlive(assetExpenseEditorControllerProvider);
      final key = IdempotencyKey('intent-2');
      final notifier = c.read(assetExpenseEditorControllerProvider.notifier);

      await notifier.create(draft: overheadDraft, idempotencyKey: key);
      await notifier.create(draft: overheadDraft, idempotencyKey: key);

      final keys = verify(
        () => repository.createAssetExpense(captureAny()),
      ).captured.cast<CreateAssetExpenseParams>().map((p) => p.idempotencyKey);
      expect(keys, [key, key]);
      expect(
        c.read(assetExpenseEditorControllerProvider).error,
        isA<NetworkFailure>(),
      );
    });

    test('correct refreshes the record and the list', () async {
      when(
        () => repository.correctAssetExpense(any()),
      ).thenAnswer((_) async => Right<Failure, AssetExpense>(overhead));
      await loadScreens();
      keepAlive(assetExpenseEditorControllerProvider);

      await c
          .read(assetExpenseEditorControllerProvider.notifier)
          .correct(expenseId: overheadId, draft: overheadDraft);
      await settle();

      verify(() => repository.getAssetExpense(overheadId)).called(1);
      verify(() => repository.getAssetExpenses(any())).called(1);
    });

    test('a failed correction refreshes nothing', () async {
      const voided = Failure.invalidState(
        message: 'A voided record cannot be edited.',
        code: 'INVALID_STATE',
      );
      when(
        () => repository.correctAssetExpense(any()),
      ).thenAnswer((_) async => const Left<Failure, AssetExpense>(voided));
      await loadScreens();
      keepAlive(assetExpenseEditorControllerProvider);

      await c
          .read(assetExpenseEditorControllerProvider.notifier)
          .correct(expenseId: overheadId, draft: overheadDraft);

      expect(c.read(assetExpenseEditorControllerProvider).error, voided);
      verifyNever(() => repository.getAssetExpenses(any()));
    });

    test('void sends the reason and refreshes the record', () async {
      when(
        () => repository.voidAssetExpense(any()),
      ).thenAnswer((_) async => const Right<Failure, void>(null));
      await loadScreens();
      keepAlive(voidAssetExpenseControllerProvider);

      await c
          .read(voidAssetExpenseControllerProvider.notifier)
          .voidRecord(expenseId: overheadId, reason: 'Entered twice');
      await settle();

      final params =
          verify(
                () => repository.voidAssetExpense(captureAny()),
              ).captured.single
              as VoidAssetExpenseParams;
      expect(params.reason, 'Entered twice');
      expect(c.read(voidAssetExpenseControllerProvider).value, isTrue);
      verify(() => repository.getAssetExpense(overheadId)).called(1);
    });

    test('void reports the failure', () async {
      when(
        () => repository.voidAssetExpense(any()),
      ).thenAnswer((_) async => const Left<Failure, void>(failure));
      keepAlive(voidAssetExpenseControllerProvider);

      await c
          .read(voidAssetExpenseControllerProvider.notifier)
          .voidRecord(expenseId: overheadId, reason: 'x');

      expect(c.read(voidAssetExpenseControllerProvider).error, failure);
    });
  });
}
