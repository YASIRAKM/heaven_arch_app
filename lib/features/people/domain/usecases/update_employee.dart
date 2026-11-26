import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee.dart';
import 'package:heavens_architecture/features/people/domain/entities/update_employee_params.dart';
import 'package:heavens_architecture/features/people/domain/repositories/employee_repository.dart';
import 'package:heavens_architecture/features/people/domain/validation/employee_draft_validator.dart';

/// `PUT /employees/{id}` (Owner, Administrator). Rate changes apply to
/// future payroll only; generated payroll keeps its snapshot (server rule).
final class UpdateEmployee implements UseCase<Employee, UpdateEmployeeParams> {
  const UpdateEmployee(this._repository);

  final EmployeeRepository _repository;

  @override
  FutureEither<Employee> call(UpdateEmployeeParams params) async {
    final errors = EmployeeDraftValidator.validate(params.draft);
    if (errors.isNotEmpty) {
      return Left(
        Failure.validation(
          message: EmployeeDraftValidator.message,
          fields: errors,
        ),
      );
    }
    return _repository.updateEmployee(params.employeeId, params.draft);
  }
}
