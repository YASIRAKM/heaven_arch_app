import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'fleet_report.freezed.dart';

/// One vehicle's totals in the fleet report (`VehicleReportRow`).
@freezed
abstract class FleetReportRow with _$FleetReportRow {
  const factory FleetReportRow({
    required String vehicleId,
    required String vehicleName,
    required String registrationNumber,
    required Decimal income,
    required Decimal totalExpenses,
    required Decimal margin,
  }) = _FleetReportRow;
}

/// Period totals for the whole fleet (`GET /reports/vehicles`). Active
/// transactions only; voided ones are excluded by the server.
@freezed
abstract class FleetReport with _$FleetReport {
  const factory FleetReport({
    required DateTime from,
    required DateTime to,
    required List<FleetReportRow> rows,
    required Decimal totalIncome,
    required Decimal totalExpenses,
    required Decimal totalMargin,
  }) = _FleetReport;
}
