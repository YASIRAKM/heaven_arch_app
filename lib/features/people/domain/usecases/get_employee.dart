import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee.dart';
import 'package:heavens_architecture/features/people/domain/repositories/employee_repository.dart';

/// One employee by id.
final class GetEmployee implements UseCase<Employee, String> {
  const GetEmployee(this._repository);

  final EmployeeRepository _repository;

  @override
  FutureEither<Employee> call(String params) => _repository.getEmployee(params);
}
