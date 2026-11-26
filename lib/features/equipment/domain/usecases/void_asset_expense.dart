import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_params.dart';
import 'package:heavens_architecture/features/equipment/domain/repositories/equipment_repository.dart';

/// Voids a record; the server reverses its postings (`DELETE /assets-and-expenses/{expenseId}`).
final class VoidAssetExpense implements UseCase<void, VoidAssetExpenseParams> {
  const VoidAssetExpense(this._repository);

  final EquipmentWriter _repository;

  @override
  FutureEither<void> call(VoidAssetExpenseParams params) =>
      _repository.voidAssetExpense(params);
}
