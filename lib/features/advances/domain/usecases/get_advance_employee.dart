import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_parties.dart';
import 'package:heavens_architecture/features/advances/domain/repositories/advances_repositories.dart';

/// `GET /employees/{employeeId}`: the employee and open advance balance.
/// Takes the employee id.
final class GetAdvanceEmployee implements UseCase<AdvanceEmployee, String> {
  const GetAdvanceEmployee(this._repository);

  final EmployeeAdvancesRepository _repository;

  @override
  FutureEither<AdvanceEmployee> call(String params) =>
      _repository.getEmployee(params);
}
