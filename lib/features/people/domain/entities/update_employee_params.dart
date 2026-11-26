import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee_draft.dart';

part 'update_employee_params.freezed.dart';

/// `PUT /employees/{employeeId}` input.
@freezed
abstract class UpdateEmployeeParams with _$UpdateEmployeeParams {
  const factory UpdateEmployeeParams({
    required String employeeId,
    required EmployeeDraft draft,
  }) = _UpdateEmployeeParams;
}
