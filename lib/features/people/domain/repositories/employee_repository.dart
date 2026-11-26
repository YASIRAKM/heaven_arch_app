import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee_draft.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee_list_query.dart';

/// The `/employees` API. Employee advances belong to the advances module.
abstract interface class EmployeeRepository {
  FutureEither<Paged<Employee>> getEmployees(EmployeeListQuery query);

  FutureEither<Employee> getEmployee(String employeeId);

  FutureEither<Employee> createEmployee(EmployeeDraft draft);

  FutureEither<Employee> updateEmployee(String employeeId, EmployeeDraft draft);

  /// `DELETE /employees/{id}`: the server deactivates and soft-deletes the
  /// employee. There is no restore endpoint, and the soft-delete filter also
  /// hides the employee's rows from `GET /attendance` and `/attendance/{id}`.
  FutureEither<Unit> archiveEmployee(String employeeId);
}
