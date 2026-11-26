import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/date_only_converter.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_wire.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';

part 'payroll_request_models.freezed.dart';
part 'payroll_request_models.g.dart';

/// `GeneratePayrollRequest`.
@freezed
abstract class GeneratePayrollRequestModel with _$GeneratePayrollRequestModel {
  const factory GeneratePayrollRequestModel({
    @DateOnlyConverter() required DateTime weekStart,
    List<String>? employeeIds,
    String? notes,
  }) = _GeneratePayrollRequestModel;

  factory GeneratePayrollRequestModel.fromJson(Json json) =>
      _$GeneratePayrollRequestModelFromJson(json);

  factory GeneratePayrollRequestModel.fromParams(GeneratePayrollParams p) {
    final ids = p.employeeIds;
    return GeneratePayrollRequestModel(
      weekStart: p.weekStart,
      employeeIds: ids == null || ids.isEmpty ? null : List.of(ids),
      notes: p.notes,
    );
  }
}

/// `MarkPaidRequest`. [mode] is the PascalCase wire value.
@freezed
abstract class MarkPaidRequestModel with _$MarkPaidRequestModel {
  const factory MarkPaidRequestModel({
    required String mode,
    @NullableDateOnlyConverter() DateTime? paidDate,
    String? cashAccountId,
    String? paymentReference,
  }) = _MarkPaidRequestModel;

  factory MarkPaidRequestModel.fromJson(Json json) =>
      _$MarkPaidRequestModelFromJson(json);

  factory MarkPaidRequestModel.fromParams(MarkPayrollPaymentPaidParams p) =>
      MarkPaidRequestModel(
        paidDate: p.paidDate,
        mode: PayrollWire.paymentModeToWire(p.mode),
        cashAccountId: p.cashAccountId,
        paymentReference: p.paymentReference,
      );
}

/// `CancelPaymentRequest`.
@freezed
abstract class CancelPaymentRequestModel with _$CancelPaymentRequestModel {
  const factory CancelPaymentRequestModel({required String reason}) =
      _CancelPaymentRequestModel;

  factory CancelPaymentRequestModel.fromJson(Json json) =>
      _$CancelPaymentRequestModelFromJson(json);
}

/// `PayrollDeductionRequest`.
@freezed
abstract class PayrollDeductionRequestModel
    with _$PayrollDeductionRequestModel {
  const factory PayrollDeductionRequestModel({
    required String employeeId,
    @DateOnlyConverter() required DateTime deductionDate,
    @DecimalConverter() required Decimal amount,
    required String reason,
    required bool isApproved,
  }) = _PayrollDeductionRequestModel;

  factory PayrollDeductionRequestModel.fromJson(Json json) =>
      _$PayrollDeductionRequestModelFromJson(json);

  factory PayrollDeductionRequestModel.fromInput(PayrollDeductionInput i) =>
      PayrollDeductionRequestModel(
        employeeId: i.employeeId,
        deductionDate: i.deductionDate,
        amount: i.amount,
        reason: i.reason,
        isApproved: i.isApproved,
      );
}
