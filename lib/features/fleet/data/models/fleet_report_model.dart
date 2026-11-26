import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/fleet/data/models/fleet_wire.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_report.dart';

/// Reads `VehicleReportDto` (`GET /reports/vehicles`). The per-category
/// expense map is not needed by the fleet screens, so only its total is kept.
abstract final class FleetReportModel {
  static FleetReport fromJson(Json json) {
    final meta = json['meta'];
    if (meta is! Json) {
      throw const ServerException('Unexpected response from the server.');
    }
    return FleetReport(
      from: FleetWire.dateOnly(meta, 'from'),
      to: FleetWire.dateOnly(meta, 'to'),
      rows: [
        for (final row in FleetWire.objects(json, 'rows'))
          FleetReportRow(
            vehicleId: FleetWire.string(row, 'vehicleId'),
            vehicleName: FleetWire.string(row, 'vehicleName'),
            registrationNumber: FleetWire.string(row, 'registrationNumber'),
            income: FleetWire.decimal(row, 'income'),
            totalExpenses: FleetWire.decimal(row, 'totalExpenses'),
            margin: FleetWire.decimal(row, 'margin'),
          ),
      ],
      totalIncome: FleetWire.decimal(json, 'totalIncome'),
      totalExpenses: FleetWire.decimal(json, 'totalExpenses'),
      totalMargin: FleetWire.decimal(json, 'totalMargin'),
    );
  }
}
