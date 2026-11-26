import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee_list_query.dart';
import 'package:heavens_architecture/features/people/domain/repositories/employee_repository.dart';

/// One page of the employee directory.
final class GetEmployees
    implements UseCase<Paged<Employee>, EmployeeListQuery> {
  const GetEmployees(this._repository);

  final EmployeeRepository _repository;

  @override
  FutureEither<Paged<Employee>> call(EmployeeListQuery params) =>
      _repository.getEmployees(params);
}
