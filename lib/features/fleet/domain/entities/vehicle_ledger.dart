import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_enums.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle_transaction.dart';

part 'vehicle_ledger.freezed.dart';

/// Expense total for one category (`CategoryAmountDto`).
@freezed
abstract class CategoryAmount with _$CategoryAmount {
  const factory CategoryAmount({
    required VehicleTransactionCategory category,
    required Decimal amount,
    required int count,
  }) = _CategoryAmount;
}

/// A vehicle's entries for a period with the server's totals
/// (`VehicleTransactionsDto`). Margin is income minus categorised expenses,
/// vehicle-level only: it is not project credit or company profit and loss.
@freezed
abstract class VehicleLedger with _$VehicleLedger {
  const factory VehicleLedger({
    required String vehicleId,
    required String vehicleName,
    required DateTime from,
    required DateTime to,
    required Decimal income,
    required Decimal expenses,
    required Decimal margin,
    required List<CategoryAmount> expenseByCategory,
    required List<VehicleTransaction> transactions,
  }) = _VehicleLedger;
}
