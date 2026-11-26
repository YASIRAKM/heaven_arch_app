import 'package:freezed_annotation/freezed_annotation.dart';

part 'payroll_lookups.freezed.dart';

/// An active employee to choose in payroll forms. A local, minimal view of
/// `EmployeeDto` until the people feature publishes its domain.
@freezed
abstract class PayrollEmployeeOption with _$PayrollEmployeeOption {
  const factory PayrollEmployeeOption({
    required String id,
    required String fullName,
    String? role,
  }) = _PayrollEmployeeOption;
}

/// A cash, bank or UPI account a payment can be paid from. A local, minimal
/// view of `CashAccountDto` until the cashbook feature publishes its domain.
@freezed
abstract class PayrollCashAccount with _$PayrollCashAccount {
  const factory PayrollCashAccount({
    required String id,
    required String name,
    required bool isDefault,
    required bool isActive,
  }) = _PayrollCashAccount;
}
