import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/advances/data/datasources/advances_remote_data_source.dart';
import 'package:heavens_architecture/features/advances/data/models/advance_models.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_parties.dart';
import 'package:heavens_architecture/features/advances/domain/entities/client_advance.dart';
import 'package:heavens_architecture/features/advances/domain/entities/employee_advance.dart';
import 'package:heavens_architecture/features/advances/domain/repositories/advances_repositories.dart';

final class ClientAdvancesRepositoryImpl implements ClientAdvancesRepository {
  const ClientAdvancesRepositoryImpl(this._remote);

  final AdvancesRemoteDataSource _remote;

  @override
  FutureEither<List<ClientAdvance>> listClientAdvances(String projectId) =>
      guard(
        () async => [
          for (final m in await _remote.listClientAdvances(projectId))
            m.toEntity(),
        ],
      );

  @override
  FutureEither<ClientAdvance> recordClientAdvance({
    required String projectId,
    required ClientAdvanceDraft draft,
    required IdempotencyKey key,
  }) => guard(
    () async => (await _remote.recordClientAdvance(
      projectId,
      ClientAdvanceRequestModel(draft),
      key,
    )).toEntity(),
  );

  @override
  FutureEither<Paged<AdvanceProject>> searchProjects({
    String? search,
    int page = 1,
  }) => guard(
    () async => (await _remote.searchProjects(
      search: search,
      page: page,
    )).map((m) => m.toEntity()),
  );

  @override
  FutureEither<AdvanceProjectSummary> getProjectSummary(String projectId) =>
      guard(
        () async => (await _remote.getProjectSummary(projectId)).toEntity(),
      );
}

final class EmployeeAdvancesRepositoryImpl
    implements EmployeeAdvancesRepository {
  const EmployeeAdvancesRepositoryImpl(this._remote);

  final AdvancesRemoteDataSource _remote;

  @override
  FutureEither<List<EmployeeAdvance>> listEmployeeAdvances(
    String employeeId,
  ) => guard(
    () async => [
      for (final m in await _remote.listEmployeeAdvances(employeeId))
        m.toEntity(),
    ],
  );

  @override
  FutureEither<EmployeeAdvance> payEmployeeAdvance({
    required String employeeId,
    required EmployeeAdvanceDraft draft,
    required IdempotencyKey key,
  }) => guard(
    () async => (await _remote.payEmployeeAdvance(
      employeeId,
      EmployeeAdvanceRequestModel(draft),
      key,
    )).toEntity(),
  );

  @override
  FutureEither<EmployeeAdvance> cancelEmployeeAdvance({
    required String employeeId,
    required String advanceId,
    required String reason,
  }) => guard(
    () async => (await _remote.cancelEmployeeAdvance(
      employeeId,
      advanceId,
      reason,
    )).toEntity(),
  );

  @override
  FutureEither<Paged<AdvanceEmployee>> searchEmployees({
    String? search,
    int page = 1,
  }) => guard(
    () async => (await _remote.searchEmployees(
      search: search,
      page: page,
    )).map((m) => m.toEntity()),
  );

  @override
  FutureEither<AdvanceEmployee> getEmployee(String employeeId) =>
      guard(() async => (await _remote.getEmployee(employeeId)).toEntity());
}

final class CashAccountsRepositoryImpl implements CashAccountsRepository {
  const CashAccountsRepositoryImpl(this._remote);

  final AdvancesRemoteDataSource _remote;

  @override
  FutureEither<List<CashAccountOption>> listCashAccounts() => guard(
    () async => [
      for (final m in await _remote.listCashAccounts()) m.toEntity(),
    ],
  );
}
