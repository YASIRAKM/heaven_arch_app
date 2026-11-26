import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/people/domain/entities/wage_type.dart';

part 'employee.freezed.dart';

/// A crew member as the API returns it (`EmployeeDto`).
///
/// [effectiveDailyRate] and [openAdvances] are server-calculated figures
/// (monthly salary divided by the business divisor; sum of open advances).
/// They are shown, never recomputed here.
@freezed
abstract class Employee with _$Employee {
  const factory Employee({
    required String id,
    required String fullName,
    required DateTime joiningDate,
    required WageType wageType,
    required Decimal dailyRate,
    required Decimal monthlySalary,
    required Decimal effectiveDailyRate,
    required Decimal hourlyOtRate,
    required Decimal shiftOtRate,
    required bool isActive,
    required Decimal openAdvances,
    required DateTime createdAtUtc,
    required DateTime updatedAtUtc,
    String? role,
    String? phone,
    String? email,
    String? payeeDetails,
    String? notes,
  }) = _Employee;
}
