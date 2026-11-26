import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/people/data/datasources/employee_remote_data_source.dart';
import 'package:heavens_architecture/features/people/data/models/employee_request_model.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee_draft.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee_list_query.dart';
import 'package:heavens_architecture/features/people/domain/repositories/employee_repository.dart';

final class EmployeeRepositoryImpl implements EmployeeRepository {
  const EmployeeRepositoryImpl({required EmployeeRemoteDataSource remote})
    : _remote = remote;

  final EmployeeRemoteDataSource _remote;

  @override
  FutureEither<Paged<Employee>> getEmployees(EmployeeListQuery query) =>
      guard(() async {
        final page = await _remote.getEmployees(query);
        return page.map((model) => model.toEntity());
      });

  @override
  FutureEither<Employee> getEmployee(String employeeId) =>
      guard(() async => (await _remote.getEmployee(employeeId)).toEntity());

  @override
  FutureEither<Employee> createEmployee(EmployeeDraft draft) => guard(
    () async => (await _remote.createEmployee(
      EmployeeRequestModel.fromDraft(draft),
    )).toEntity(),
  );

  @override
  FutureEither<Employee> updateEmployee(
    String employeeId,
    EmployeeDraft draft,
  ) => guard(
    () async => (await _remote.updateEmployee(
      employeeId,
      EmployeeRequestModel.fromDraft(draft),
    )).toEntity(),
  );

  @override
  FutureEither<Unit> archiveEmployee(String employeeId) => guard(() async {
    await _remote.archiveEmployee(employeeId);
    return unit;
  });
}
