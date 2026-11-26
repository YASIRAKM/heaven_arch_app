import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/asset_expense.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_params.dart';
import 'package:heavens_architecture/features/equipment/domain/equipment_rules.dart';
import 'package:heavens_architecture/features/equipment/domain/repositories/equipment_repository.dart';

/// Corrects a record by reversal and re-posting (`PUT /assets-and-expenses/{expenseId}`).
///
/// Mirrors the server's field rules first, so an invalid draft never reaches
/// the API; the server's answer still decides.
final class CorrectAssetExpense
    implements UseCase<AssetExpense, CorrectAssetExpenseParams> {
  const CorrectAssetExpense(this._repository);

  final EquipmentWriter _repository;

  @override
  FutureEither<AssetExpense> call(CorrectAssetExpenseParams params) async {
    final invalid = EquipmentRules.checkDraft(params.draft);
    if (invalid != null) return Left(invalid);
    return _repository.correctAssetExpense(params);
  }
}
