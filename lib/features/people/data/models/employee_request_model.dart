import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/date_only_converter.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/features/people/data/models/wage_type_wire.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee_draft.dart';

part 'employee_request_model.freezed.dart';
part 'employee_request_model.g.dart';

/// `EmployeeRequest` body for `POST /employees` and `PUT /employees/{id}`.
/// Blank optional text is sent as null, as the server stores it.
@freezed
abstract class EmployeeRequestModel with _$EmployeeRequestModel {
  const factory EmployeeRequestModel({
    required String fullName,
    required String? role,
    required String? phone,
    required String? email,
    @DateOnlyConverter() required DateTime joiningDate,
    required String wageType,
    @DecimalConverter() required Decimal dailyRate,
    @DecimalConverter() required Decimal monthlySalary,
    @DecimalConverter() required Decimal hourlyOtRate,
    @DecimalConverter() required Decimal shiftOtRate,
    required String? payeeDetails,
    required bool isActive,
    required String? notes,
  }) = _EmployeeRequestModel;

  const EmployeeRequestModel._();

  factory EmployeeRequestModel.fromJson(Map<String, dynamic> json) =>
      _$EmployeeRequestModelFromJson(json);

  factory EmployeeRequestModel.fromDraft(EmployeeDraft draft) =>
      EmployeeRequestModel(
        fullName: draft.fullName.trim(),
        role: _blankToNull(draft.role),
        phone: _blankToNull(draft.phone),
        email: _blankToNull(draft.email),
        joiningDate: draft.joiningDate,
        wageType: wageTypeToWire(draft.wageType),
        dailyRate: draft.dailyRate,
        monthlySalary: draft.monthlySalary,
        hourlyOtRate: draft.hourlyOtRate,
        shiftOtRate: draft.shiftOtRate,
        payeeDetails: _blankToNull(draft.payeeDetails),
        isActive: draft.isActive,
        notes: _blankToNull(draft.notes),
      );
}

String? _blankToNull(String? value) {
  final trimmed = value?.trim();
  return trimmed == null || trimmed.isEmpty ? null : trimmed;
}
