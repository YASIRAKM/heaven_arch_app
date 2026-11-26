import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/asset_expense.dart';
import 'package:heavens_architecture/features/equipment/domain/repositories/equipment_repository.dart';

/// Loads one record (`GET /assets-and-expenses/{expenseId}`).
final class GetAssetExpense implements UseCase<AssetExpense, String> {
  const GetAssetExpense(this._repository);

  final EquipmentReader _repository;

  @override
  FutureEither<AssetExpense> call(String params) =>
      _repository.getAssetExpense(params);
}
