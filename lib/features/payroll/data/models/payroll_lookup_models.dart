import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_lookups.dart';

part 'payroll_lookup_models.freezed.dart';
part 'payroll_lookup_models.g.dart';

/// The fields of `EmployeeDto` that payroll forms need. Other fields in the
/// payload are ignored.
@freezed
abstract class PayrollEmployeeOptionModel with _$PayrollEmployeeOptionModel {
  const factory PayrollEmployeeOptionModel({
    required String id,
    required String fullName,
    String? role,
  }) = _PayrollEmployeeOptionModel;

  const PayrollEmployeeOptionModel._();

  factory PayrollEmployeeOptionModel.fromJson(Json json) =>
      _$PayrollEmployeeOptionModelFromJson(json);

  PayrollEmployeeOption toEntity() =>
      PayrollEmployeeOption(id: id, fullName: fullName, role: role);
}

/// The fields of `CashAccountDto` that the mark-paid form needs.
@freezed
abstract class PayrollCashAccountModel with _$PayrollCashAccountModel {
  const factory PayrollCashAccountModel({
    required String id,
    required String name,
    required bool isDefault,
    required bool isActive,
  }) = _PayrollCashAccountModel;

  const PayrollCashAccountModel._();

  factory PayrollCashAccountModel.fromJson(Json json) =>
      _$PayrollCashAccountModelFromJson(json);

  PayrollCashAccount toEntity() => PayrollCashAccount(
    id: id,
    name: name,
    isDefault: isDefault,
    isActive: isActive,
  );
}
