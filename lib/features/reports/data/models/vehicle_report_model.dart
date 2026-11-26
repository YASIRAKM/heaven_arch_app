import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/features/reports/data/models/report_meta_model.dart';
import 'package:heavens_architecture/features/reports/domain/entities/vehicle_report.dart';

part 'vehicle_report_model.freezed.dart';
part 'vehicle_report_model.g.dart';

/// Wire form of `VehicleReportDto`.
@freezed
abstract class VehicleReportModel with _$VehicleReportModel {
  const factory VehicleReportModel({
    required ReportMetaModel meta,
    required List<VehicleReportRowModel> rows,
    @DecimalConverter() required Decimal totalIncome,
    @DecimalConverter() required Decimal totalExpenses,
    @DecimalConverter() required Decimal totalMargin,
  }) = _VehicleReportModel;

  const VehicleReportModel._();

  factory VehicleReportModel.fromJson(Map<String, dynamic> json) =>
      _$VehicleReportModelFromJson(json);

  VehicleReport toEntity() => VehicleReport(
    meta: meta.toEntity(),
    rows: [for (final row in rows) row.toEntity()],
    totalIncome: totalIncome,
    totalExpenses: totalExpenses,
    totalMargin: totalMargin,
  );
}

/// Wire form of `VehicleReportRow`. `expenses` is a JSON object of category
/// name to amount; the values are read as decimals in [toEntity], because a
/// converter does not apply to map values.
@freezed
abstract class VehicleReportRowModel with _$VehicleReportRowModel {
  const factory VehicleReportRowModel({
    required String vehicleId,
    required String vehicleName,
    required String registrationNumber,
    @DecimalConverter() required Decimal income,
    required Map<String, Object?> expenses,
    @DecimalConverter() required Decimal totalExpenses,
    @DecimalConverter() required Decimal margin,
  }) = _VehicleReportRowModel;

  const VehicleReportRowModel._();

  factory VehicleReportRowModel.fromJson(Map<String, dynamic> json) =>
      _$VehicleReportRowModelFromJson(json);

  VehicleReportRow toEntity() => VehicleReportRow(
    vehicleId: vehicleId,
    vehicleName: vehicleName,
    registrationNumber: registrationNumber,
    income: income,
    expenses: {
      for (final MapEntry(:key, :value) in expenses.entries)
        key: _amount(value),
    },
    totalExpenses: totalExpenses,
    margin: margin,
  );

  static Decimal _amount(Object? value) {
    if (value == null) {
      throw const ServerException('Unexpected response from the server.');
    }
    return decimalFromJson(value);
  }
}
