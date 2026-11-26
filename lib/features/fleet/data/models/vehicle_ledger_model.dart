import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/fleet/data/models/fleet_wire.dart';
import 'package:heavens_architecture/features/fleet/data/models/vehicle_transaction_model.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_enums.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle_ledger.dart';

/// Reads `VehicleTransactionsDto` into a [VehicleLedger]. Read only: the API
/// never accepts this shape, so there is no `toJson`.
abstract final class VehicleLedgerModel {
  static VehicleLedger fromJson(Json json) => VehicleLedger(
    vehicleId: FleetWire.string(json, 'vehicleId'),
    vehicleName: FleetWire.string(json, 'vehicleName'),
    from: FleetWire.dateOnly(json, 'from'),
    to: FleetWire.dateOnly(json, 'to'),
    income: FleetWire.decimal(json, 'income'),
    expenses: FleetWire.decimal(json, 'expenses'),
    margin: FleetWire.decimal(json, 'margin'),
    expenseByCategory: [
      for (final item in FleetWire.objects(json, 'expenseByCategory'))
        CategoryAmount(
          category: FleetWire.enumFromWire(
            item['category'],
            VehicleTransactionCategory.values,
            VehicleTransactionCategory.unknown,
          ),
          amount: FleetWire.decimal(item, 'amount'),
          count: FleetWire.integer(item, 'count'),
        ),
    ],
    transactions: [
      for (final item in FleetWire.objects(json, 'transactions'))
        VehicleTransactionModel.fromJson(item).toEntity(),
    ],
  );
}
