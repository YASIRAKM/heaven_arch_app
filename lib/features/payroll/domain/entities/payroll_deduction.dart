import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'payroll_deduction.freezed.dart';

/// A reasoned deduction for one employee (`PayrollDeductionDto`). Approved
/// deductions dated inside a week are applied when that week is generated;
/// once applied ([appliedToPaymentId] set) the server refuses edits.
@freezed
abstract class PayrollDeduction with _$PayrollDeduction {
  const factory PayrollDeduction({
    required String id,
    required String employeeId,
    required String employeeName,

    /// Date-only.
    required DateTime deductionDate,
    required Decimal amount,
    required String reason,
    required bool isApproved,
    required DateTime createdAtUtc,
    String? appliedToPaymentId,
  }) = _PayrollDeduction;

  const PayrollDeduction._();

  bool get isApplied => appliedToPaymentId != null;
}
