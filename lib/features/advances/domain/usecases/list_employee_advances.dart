import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/advances/domain/entities/employee_advance.dart';
import 'package:heavens_architecture/features/advances/domain/repositories/advances_repositories.dart';

/// `GET /employees/{employeeId}/advances` (Owner, Admin). Takes the
/// employee id.
final class ListEmployeeAdvances
    implements UseCase<List<EmployeeAdvance>, String> {
  const ListEmployeeAdvances(this._repository);

  final EmployeeAdvancesRepository _repository;

  @override
  FutureEither<List<EmployeeAdvance>> call(String params) =>
      _repository.listEmployeeAdvances(params);
}
