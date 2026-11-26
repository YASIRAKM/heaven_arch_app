import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/asset_expense.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_enums.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_lookup_option.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_params.dart';
import 'package:heavens_architecture/features/equipment/domain/usecases/correct_asset_expense.dart';
import 'package:heavens_architecture/features/equipment/domain/usecases/create_asset_expense.dart';
import 'package:heavens_architecture/features/equipment/domain/usecases/get_asset_expense.dart';
import 'package:heavens_architecture/features/equipment/domain/usecases/get_asset_expenses.dart';
import 'package:heavens_architecture/features/equipment/domain/usecases/get_equipment_cash_account_options.dart';
import 'package:heavens_architecture/features/equipment/domain/usecases/get_equipment_project_options.dart';
import 'package:heavens_architecture/features/equipment/domain/usecases/get_equipment_vehicle_options.dart';
import 'package:heavens_architecture/features/equipment/domain/usecases/get_equipment_vendor_options.dart';
import 'package:heavens_architecture/features/equipment/domain/usecases/void_asset_expense.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/equipment_fixtures.dart';
import '../../helpers/equipment_mocks.dart';

void main() {
  late MockEquipmentRepository repository;
  late MockEquipmentLookupRepository lookup;
  const failure = Failure.notFound(message: 'Asset or expense not found');

  setUpAll(registerEquipmentFallbacks);

  setUp(() {
    repository = MockEquipmentRepository();
    lookup = MockEquipmentLookupRepository();
  });

  group('reads delegate and return the repository result', () {
    test('GetAssetExpenses returns the page', () async {
      when(() => repository.getAssetExpenses(any())).thenAnswer(
        (_) async => Right<Failure, Paged<AssetExpense>>(pageOf([overhead])),
      );

      final result = await GetAssetExpenses(repository)(
        const AssetExpenseListQuery(kind: AssetExpenseKind.overhead),
      );

      expect(result.getRight().toNullable(), pageOf([overhead]));
    });

    test('GetAssetExpense returns the failure unchanged', () async {
      when(
        () => repository.getAssetExpense(overheadId),
      ).thenAnswer((_) async => const Left<Failure, AssetExpense>(failure));

      final result = await GetAssetExpense(repository)(overheadId);

      expect(result.getLeft().toNullable(), failure);
    });

    test('VoidAssetExpense passes the reason through', () async {
      when(
        () => repository.voidAssetExpense(any()),
      ).thenAnswer((_) async => const Right<Failure, void>(null));

      await VoidAssetExpense(repository)(
        const VoidAssetExpenseParams(expenseId: overheadId, reason: 'Twice'),
      );

      final params =
          verify(
                () => repository.voidAssetExpense(captureAny()),
              ).captured.single
              as VoidAssetExpenseParams;
      expect(params.reason, 'Twice');
    });
  });

  group('writes check the validator rules first', () {
    test('CreateAssetExpense sends a valid draft with its key', () async {
      when(
        () => repository.createAssetExpense(any()),
      ).thenAnswer((_) async => Right<Failure, AssetExpense>(overhead));
      final key = IdempotencyKey('intent-1');

      final result = await CreateAssetExpense(repository)(
        CreateAssetExpenseParams(draft: overheadDraft, idempotencyKey: key),
      );

      expect(result.getRight().toNullable(), overhead);
      final params =
          verify(
                () => repository.createAssetExpense(captureAny()),
              ).captured.single
              as CreateAssetExpenseParams;
      expect(params.idempotencyKey, key);
    });

    test('CreateAssetExpense stops a site expense without a project', () async {
      final result = await CreateAssetExpense(repository)(
        CreateAssetExpenseParams(
          draft: overheadDraft.copyWith(kind: AssetExpenseKind.siteExpense),
        ),
      );

      expect(result.getLeft().toNullable(), isA<ValidationFailure>());
      verifyNever(() => repository.createAssetExpense(any()));
    });

    test(
      'CorrectAssetExpense returns the repository failure unchanged',
      () async {
        const closed = Failure.invalidState(
          message: 'Project is closed.',
          code: 'PROJECT_CLOSED',
        );
        when(
          () => repository.correctAssetExpense(any()),
        ).thenAnswer((_) async => const Left<Failure, AssetExpense>(closed));

        final result = await CorrectAssetExpense(repository)(
          CorrectAssetExpenseParams(
            expenseId: overheadId,
            draft: overheadDraft,
          ),
        );

        expect(result.getLeft().toNullable(), closed);
      },
    );

    test('CorrectAssetExpense stops an amount owed with no vendor', () async {
      final result = await CorrectAssetExpense(repository)(
        CorrectAssetExpenseParams(
          expenseId: overheadId,
          draft: overheadDraft.copyWith(paidFromCashAccount: false),
        ),
      );

      expect(result.getLeft().toNullable(), isA<ValidationFailure>());
      verifyNever(() => repository.correctAssetExpense(any()));
    });
  });

  group('lookups', () {
    Either<Failure, List<EquipmentLookupOption>> ok(
      EquipmentLookupOption o,
    ) => Right([o]);

    test('GetEquipmentProjectOptions returns the projects', () async {
      when(lookup.getProjectOptions).thenAnswer((_) async => ok(projectOption));

      final result = await GetEquipmentProjectOptions(lookup)(const NoParams());

      expect(result.getRight().toNullable(), [projectOption]);
    });

    test('GetEquipmentVehicleOptions returns the vehicles', () async {
      when(lookup.getVehicleOptions).thenAnswer((_) async => ok(vehicleOption));

      final result = await GetEquipmentVehicleOptions(lookup)(const NoParams());

      expect(result.getRight().toNullable(), [vehicleOption]);
    });

    test('GetEquipmentVendorOptions returns the vendors', () async {
      when(lookup.getVendorOptions).thenAnswer((_) async => ok(vendorOption));

      final result = await GetEquipmentVendorOptions(lookup)(const NoParams());

      expect(result.getRight().toNullable(), [vendorOption]);
    });

    test(
      'GetEquipmentCashAccountOptions returns the failure unchanged',
      () async {
        const forbidden = Failure.forbidden(message: 'No access');
        when(lookup.getCashAccountOptions).thenAnswer(
          (_) async =>
              const Left<Failure, List<EquipmentLookupOption>>(forbidden),
        );

        final result = await GetEquipmentCashAccountOptions(lookup)(
          const NoParams(),
        );

        expect(result.getLeft().toNullable(), forbidden);
      },
    );
  });
}
