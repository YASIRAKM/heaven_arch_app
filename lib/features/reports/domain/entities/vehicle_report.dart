import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_meta.dart';

part 'vehicle_report.freezed.dart';

/// Vehicle income, costs and margin (`VehicleReportDto`).
@freezed
abstract class VehicleReport with _$VehicleReport {
  const factory VehicleReport({
    required ReportMeta meta,
    required List<VehicleReportRow> rows,
    required Decimal totalIncome,
    required Decimal totalExpenses,
    required Decimal totalMargin,
  }) = _VehicleReport;
}

/// One vehicle's figures (`VehicleReportRow`). [expenses] is keyed by the
/// server's category name (`Fuel`, `DriverBata`, ...), shown as sent.
@freezed
abstract class VehicleReportRow with _$VehicleReportRow {
  const factory VehicleReportRow({
    required String vehicleId,
    required String vehicleName,
    required String registrationNumber,
    required Decimal income,
    required Map<String, Decimal> expenses,
    required Decimal totalExpenses,
    required Decimal margin,
  }) = _VehicleReportRow;
}
