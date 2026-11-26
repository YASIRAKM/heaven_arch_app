import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/people/data/datasources/employee_remote_data_source.dart';
import 'package:heavens_architecture/features/people/data/repositories/employee_repository_impl.dart';
import 'package:heavens_architecture/features/people/domain/repositories/employee_repository.dart';
import 'package:heavens_architecture/features/people/domain/usecases/archive_employee.dart';
import 'package:heavens_architecture/features/people/domain/usecases/count_employees.dart';
import 'package:heavens_architecture/features/people/domain/usecases/create_employee.dart';
import 'package:heavens_architecture/features/people/domain/usecases/get_employee.dart';
import 'package:heavens_architecture/features/people/domain/usecases/get_employees.dart';
import 'package:heavens_architecture/features/people/domain/usecases/update_employee.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'people_providers.g.dart';

// Composition root of the people feature: data source -> repository -> use
// cases. Only this file names concrete data classes.

@riverpod
EmployeeRemoteDataSource employeeRemoteDataSource(Ref ref) =>
    EmployeeRemoteDataSourceImpl(ref.watch(apiClientProvider));

@riverpod
EmployeeRepository employeeRepository(Ref ref) =>
    EmployeeRepositoryImpl(remote: ref.watch(employeeRemoteDataSourceProvider));

@riverpod
GetEmployees getEmployees(Ref ref) =>
    GetEmployees(ref.watch(employeeRepositoryProvider));

@riverpod
GetEmployee getEmployee(Ref ref) =>
    GetEmployee(ref.watch(employeeRepositoryProvider));

@riverpod
CountEmployees countEmployees(Ref ref) =>
    CountEmployees(ref.watch(employeeRepositoryProvider));

@riverpod
CreateEmployee createEmployee(Ref ref) =>
    CreateEmployee(ref.watch(employeeRepositoryProvider));

@riverpod
UpdateEmployee updateEmployee(Ref ref) =>
    UpdateEmployee(ref.watch(employeeRepositoryProvider));

@riverpod
ArchiveEmployee archiveEmployee(Ref ref) =>
    ArchiveEmployee(ref.watch(employeeRepositoryProvider));
