import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/equipment/data/datasources/equipment_remote_data_source.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/asset_expense.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_params.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/overhead_period_total.dart';
import 'package:heavens_architecture/features/equipment/domain/repositories/equipment_repository.dart';

final class EquipmentRepositoryImpl implements EquipmentRepository {
  const EquipmentRepositoryImpl(this._remote);

  final EquipmentRemoteDataSource _remote;

  @override
  FutureEither<Paged<AssetExpense>> getAssetExpenses(
    AssetExpenseListQuery query,
  ) => guard(
    () async =>
        (await _remote.getAssetExpenses(query)).map((m) => m.toEntity()),
  );

  @override
  FutureEither<AssetExpense> getAssetExpense(String expenseId) =>
      guard(() async => (await _remote.getAssetExpense(expenseId)).toEntity());

  @override
  FutureEither<AssetExpense> createAssetExpense(
    CreateAssetExpenseParams params,
  ) => guard(() async => (await _remote.createAssetExpense(params)).toEntity());

  @override
  FutureEither<AssetExpense> correctAssetExpense(
    CorrectAssetExpenseParams params,
  ) =>
      guard(() async => (await _remote.correctAssetExpense(params)).toEntity());

  @override
  FutureEither<void> voidAssetExpense(VoidAssetExpenseParams params) =>
      guard(() => _remote.voidAssetExpense(params));

  @override
  FutureEither<OverheadPeriodTotal> getMonthToDateOverheads() =>
      guard(_remote.getMonthToDateOverheads);
}
