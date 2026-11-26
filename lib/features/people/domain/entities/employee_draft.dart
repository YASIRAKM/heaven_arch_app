import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/people/domain/entities/wage_type.dart';

part 'employee_draft.freezed.dart';

/// The values sent to create or update an employee (`EmployeeRequest`).
/// The same shape serves POST and PUT.
@freezed
abstract class EmployeeDraft with _$EmployeeDraft {
  const factory EmployeeDraft({
    required String fullName,
    required DateTime joiningDate,
    required WageType wageType,
    required Decimal dailyRate,
    required Decimal monthlySalary,
    required Decimal hourlyOtRate,
    required Decimal shiftOtRate,
    required bool isActive,
    String? role,
    String? phone,
    String? email,
    String? payeeDetails,
    String? notes,
  }) = _EmployeeDraft;
}
