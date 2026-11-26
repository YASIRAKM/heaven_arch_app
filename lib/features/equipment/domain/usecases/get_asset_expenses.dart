import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/asset_expense.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_params.dart';
import 'package:heavens_architecture/features/equipment/domain/repositories/equipment_repository.dart';

/// Lists records (`GET /assets-and-expenses`).
final class GetAssetExpenses
    implements UseCase<Paged<AssetExpense>, AssetExpenseListQuery> {
  const GetAssetExpenses(this._repository);

  final EquipmentReader _repository;

  @override
  FutureEither<Paged<AssetExpense>> call(AssetExpenseListQuery params) =>
      _repository.getAssetExpenses(params);
}
