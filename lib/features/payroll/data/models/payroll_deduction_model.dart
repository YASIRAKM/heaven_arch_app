import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/date_only_converter.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_deduction.dart';

part 'payroll_deduction_model.freezed.dart';
part 'payroll_deduction_model.g.dart';

/// Wire shape of `PayrollDeductionDto`.
@freezed
abstract class PayrollDeductionModel with _$PayrollDeductionModel {
  const factory PayrollDeductionModel({
    required String id,
    required String employeeId,
    required String employeeName,
    @DateOnlyConverter() required DateTime deductionDate,
    @DecimalConverter() required Decimal amount,
    required String reason,
    required bool isApproved,
    @UtcDateTimeConverter() required DateTime createdAtUtc,
    String? appliedToPaymentId,
  }) = _PayrollDeductionModel;

  const PayrollDeductionModel._();

  factory PayrollDeductionModel.fromJson(Json json) =>
      _$PayrollDeductionModelFromJson(json);

  PayrollDeduction toEntity() => PayrollDeduction(
    id: id,
    employeeId: employeeId,
    employeeName: employeeName,
    deductionDate: deductionDate,
    amount: amount,
    reason: reason,
    isApproved: isApproved,
    appliedToPaymentId: appliedToPaymentId,
    createdAtUtc: createdAtUtc,
  );
}
