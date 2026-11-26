import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee_draft.dart';
import 'package:heavens_architecture/features/people/domain/repositories/employee_repository.dart';
import 'package:heavens_architecture/features/people/domain/validation/employee_draft_validator.dart';

/// `POST /employees` (Owner, Administrator). Mirrored validation runs first.
final class CreateEmployee implements UseCase<Employee, EmployeeDraft> {
  const CreateEmployee(this._repository);

  final EmployeeRepository _repository;

  @override
  FutureEither<Employee> call(EmployeeDraft params) async {
    final errors = EmployeeDraftValidator.validate(params);
    if (errors.isNotEmpty) {
      return Left(
        Failure.validation(
          message: EmployeeDraftValidator.message,
          fields: errors,
        ),
      );
    }
    return _repository.createEmployee(params);
  }
}
