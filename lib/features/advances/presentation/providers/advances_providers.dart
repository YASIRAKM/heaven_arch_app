import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/advances/data/datasources/advances_remote_data_source.dart';
import 'package:heavens_architecture/features/advances/data/repositories/advances_repositories_impl.dart';
import 'package:heavens_architecture/features/advances/domain/repositories/advances_repositories.dart';
import 'package:heavens_architecture/features/advances/domain/usecases/cancel_employee_advance.dart';
import 'package:heavens_architecture/features/advances/domain/usecases/get_advance_employee.dart';
import 'package:heavens_architecture/features/advances/domain/usecases/get_advance_project_summary.dart';
import 'package:heavens_architecture/features/advances/domain/usecases/list_cash_accounts.dart';
import 'package:heavens_architecture/features/advances/domain/usecases/list_client_advances.dart';
import 'package:heavens_architecture/features/advances/domain/usecases/list_employee_advances.dart';
import 'package:heavens_architecture/features/advances/domain/usecases/pay_employee_advance.dart';
import 'package:heavens_architecture/features/advances/domain/usecases/record_client_advance.dart';
import 'package:heavens_architecture/features/advances/domain/usecases/search_advance_employees.dart';
import 'package:heavens_architecture/features/advances/domain/usecases/search_advance_projects.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'advances_providers.g.dart';

// Composition root of the advances feature: data source → repositories →
// use cases. The only place that names concrete data classes.

@riverpod
AdvancesRemoteDataSource advancesRemoteDataSource(Ref ref) =>
    AdvancesRemoteDataSourceImpl(ref.watch(apiClientProvider));

@riverpod
ClientAdvancesRepository clientAdvancesRepository(Ref ref) =>
    ClientAdvancesRepositoryImpl(ref.watch(advancesRemoteDataSourceProvider));

@riverpod
EmployeeAdvancesRepository employeeAdvancesRepository(Ref ref) =>
    EmployeeAdvancesRepositoryImpl(ref.watch(advancesRemoteDataSourceProvider));

@riverpod
CashAccountsRepository cashAccountsRepository(Ref ref) =>
    CashAccountsRepositoryImpl(ref.watch(advancesRemoteDataSourceProvider));

@riverpod
ListClientAdvances listClientAdvances(Ref ref) =>
    ListClientAdvances(ref.watch(clientAdvancesRepositoryProvider));

@riverpod
RecordClientAdvance recordClientAdvance(Ref ref) =>
    RecordClientAdvance(ref.watch(clientAdvancesRepositoryProvider));

@riverpod
SearchAdvanceProjects searchAdvanceProjects(Ref ref) =>
    SearchAdvanceProjects(ref.watch(clientAdvancesRepositoryProvider));

@riverpod
GetAdvanceProjectSummary getAdvanceProjectSummary(Ref ref) =>
    GetAdvanceProjectSummary(ref.watch(clientAdvancesRepositoryProvider));

@riverpod
ListEmployeeAdvances listEmployeeAdvances(Ref ref) =>
    ListEmployeeAdvances(ref.watch(employeeAdvancesRepositoryProvider));

@riverpod
PayEmployeeAdvance payEmployeeAdvance(Ref ref) =>
    PayEmployeeAdvance(ref.watch(employeeAdvancesRepositoryProvider));

@riverpod
CancelEmployeeAdvance cancelEmployeeAdvance(Ref ref) =>
    CancelEmployeeAdvance(ref.watch(employeeAdvancesRepositoryProvider));

@riverpod
SearchAdvanceEmployees searchAdvanceEmployees(Ref ref) =>
    SearchAdvanceEmployees(ref.watch(employeeAdvancesRepositoryProvider));

@riverpod
GetAdvanceEmployee getAdvanceEmployee(Ref ref) =>
    GetAdvanceEmployee(ref.watch(employeeAdvancesRepositoryProvider));

@riverpod
ListCashAccounts listCashAccounts(Ref ref) =>
    ListCashAccounts(ref.watch(cashAccountsRepositoryProvider));
