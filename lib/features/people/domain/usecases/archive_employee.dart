import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/people/domain/repositories/employee_repository.dart';

/// `DELETE /employees/{id}` (Owner, Administrator): deactivate and archive.
final class ArchiveEmployee implements UseCase<Unit, String> {
  const ArchiveEmployee(this._repository);

  final EmployeeRepository _repository;

  @override
  FutureEither<Unit> call(String params) => _repository.archiveEmployee(params);
}
