import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/asset_expense.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_params.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/overhead_period_total.dart';

/// Reads assets, overheads and site expenses. Any member may read; Site
/// Supervisors and Viewers see records on assigned projects only.
abstract interface class EquipmentReader {
  FutureEither<Paged<AssetExpense>> getAssetExpenses(
    AssetExpenseListQuery query,
  );

  FutureEither<AssetExpense> getAssetExpense(String expenseId);

  /// Month-to-date overheads (`GET /reports/dashboard`, Owner and
  /// Administrator only; other roles get a forbidden failure). No range is
  /// sent, so the server resolves it (`DateRange.Resolve`: the 1st of the
  /// current month to today, in the business timezone).
  FutureEither<OverheadPeriodTotal> getMonthToDateOverheads();
}

/// Writes records (Owner and Administrator). Each write posts a cashbook
/// outflow or vendor liability, plus a project site-expense debit when a
/// project is set.
abstract interface class EquipmentWriter {
  FutureEither<AssetExpense> createAssetExpense(
    CreateAssetExpenseParams params,
  );

  FutureEither<AssetExpense> correctAssetExpense(
    CorrectAssetExpenseParams params,
  );

  FutureEither<void> voidAssetExpense(VoidAssetExpenseParams params);
}

/// The equipment feature's full repository.
abstract interface class EquipmentRepository
    implements EquipmentReader, EquipmentWriter {}
