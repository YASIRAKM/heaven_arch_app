import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/asset_expense.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_params.dart';
import 'package:heavens_architecture/features/equipment/domain/equipment_rules.dart';
import 'package:heavens_architecture/features/equipment/domain/repositories/equipment_repository.dart';

/// Adds equipment, an overhead or a site expense (`POST /assets-and-expenses`, idempotent).
///
/// Mirrors the server's field rules first, so an invalid draft never reaches
/// the API; the server's answer still decides.
final class CreateAssetExpense
    implements UseCase<AssetExpense, CreateAssetExpenseParams> {
  const CreateAssetExpense(this._repository);

  final EquipmentWriter _repository;

  @override
  FutureEither<AssetExpense> call(CreateAssetExpenseParams params) async {
    final invalid = EquipmentRules.checkDraft(params.draft);
    if (invalid != null) return Left(invalid);
    return _repository.createAssetExpense(params);
  }
}
