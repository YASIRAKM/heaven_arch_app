import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/date_only_converter.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:heavens_architecture/features/people/data/models/wage_type_wire.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee.dart';

part 'employee_model.freezed.dart';
part 'employee_model.g.dart';

/// `EmployeeDto` (`EmployeeContracts.cs`).
@freezed
abstract class EmployeeModel with _$EmployeeModel {
  const factory EmployeeModel({
    required String id,
    required String fullName,
    required String? role,
    required String? phone,
    required String? email,
    @DateOnlyConverter() required DateTime joiningDate,
    required String wageType,
    @DecimalConverter() required Decimal dailyRate,
    @DecimalConverter() required Decimal monthlySalary,
    @DecimalConverter() required Decimal effectiveDailyRate,
    @DecimalConverter() required Decimal hourlyOtRate,
    @DecimalConverter() required Decimal shiftOtRate,
    required String? payeeDetails,
    required bool isActive,
    required String? notes,
    @DecimalConverter() required Decimal openAdvances,
    @UtcDateTimeConverter() required DateTime createdAtUtc,
    @UtcDateTimeConverter() required DateTime updatedAtUtc,
  }) = _EmployeeModel;

  const EmployeeModel._();

  factory EmployeeModel.fromJson(Map<String, dynamic> json) =>
      _$EmployeeModelFromJson(json);

  Employee toEntity() => Employee(
    id: id,
    fullName: fullName,
    role: role,
    phone: phone,
    email: email,
    joiningDate: joiningDate,
    wageType: wageTypeFromWire(wageType),
    dailyRate: dailyRate,
    monthlySalary: monthlySalary,
    effectiveDailyRate: effectiveDailyRate,
    hourlyOtRate: hourlyOtRate,
    shiftOtRate: shiftOtRate,
    payeeDetails: payeeDetails,
    isActive: isActive,
    notes: notes,
    openAdvances: openAdvances,
    createdAtUtc: createdAtUtc,
    updatedAtUtc: updatedAtUtc,
  );
}
