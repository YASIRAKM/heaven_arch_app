import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/date_only_converter.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_wire.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run.dart';

part 'payroll_run_model.freezed.dart';
part 'payroll_run_model.g.dart';

/// Wire shape of `PayrollRunDto`.
@freezed
abstract class PayrollRunModel with _$PayrollRunModel {
  const factory PayrollRunModel({
    required String id,
    @DateOnlyConverter() required DateTime weekStart,
    @DateOnlyConverter() required DateTime weekEnd,
    required String status,
    @DecimalConverter() required Decimal totalRegularPay,
    @DecimalConverter() required Decimal totalOtPay,
    @DecimalConverter() required Decimal totalAdvances,
    @DecimalConverter() required Decimal totalDeductions,
    @DecimalConverter() required Decimal totalNetPay,
    required int paymentCount,
    required int paidCount,
    @UtcDateTimeConverter() required DateTime generatedAtUtc,
    String? approvedByUserId,
    @NullableUtcDateTimeConverter() DateTime? approvedAtUtc,
    String? notes,
  }) = _PayrollRunModel;

  const PayrollRunModel._();

  factory PayrollRunModel.fromJson(Json json) =>
      _$PayrollRunModelFromJson(json);

  PayrollRun toEntity() => PayrollRun(
    id: id,
    weekStart: weekStart,
    weekEnd: weekEnd,
    status: PayrollWire.runStatus(status),
    totalRegularPay: totalRegularPay,
    totalOtPay: totalOtPay,
    totalAdvances: totalAdvances,
    totalDeductions: totalDeductions,
    totalNetPay: totalNetPay,
    paymentCount: paymentCount,
    paidCount: paidCount,
    generatedAtUtc: generatedAtUtc,
    approvedByUserId: approvedByUserId,
    approvedAtUtc: approvedAtUtc,
    notes: notes,
  );
}
