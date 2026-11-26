import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee_list_query.dart';
import 'package:heavens_architecture/features/people/domain/repositories/employee_repository.dart';

/// How many employees match the query's filters, read from the server's
/// paging `totalCount`. Asks for one row so a count costs one small call.
final class CountEmployees implements UseCase<int, EmployeeListQuery> {
  const CountEmployees(this._repository);

  final EmployeeRepository _repository;

  @override
  FutureEither<int> call(EmployeeListQuery params) async {
    final result = await _repository.getEmployees(
      params.copyWith(page: 1, pageSize: 1),
    );
    return result.map((page) => page.totalCount);
  }
}
