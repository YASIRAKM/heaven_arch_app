import 'package:heavens_architecture/core/json/json_read.dart';
import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/api_envelope.dart';
import 'package:heavens_architecture/core/network/api_request_options.dart';
import 'package:heavens_architecture/core/network/query_parameters.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/advances/data/models/advance_models.dart';
import 'package:heavens_architecture/features/advances/data/models/advance_party_models.dart';

/// HTTP calls for the advances flows. Throws `ServerException` or
/// `NetworkException` (through [ApiClient]); repositories map them.
abstract interface class AdvancesRemoteDataSource {
  Future<List<ClientAdvanceModel>> listClientAdvances(String projectId);

  Future<ClientAdvanceModel> recordClientAdvance(
    String projectId,
    ClientAdvanceRequestModel request,
    IdempotencyKey key,
  );

  Future<Paged<AdvanceProjectModel>> searchProjects({
    String? search,
    int page = 1,
  });

  Future<AdvanceProjectSummaryModel> getProjectSummary(String projectId);

  Future<List<EmployeeAdvanceModel>> listEmployeeAdvances(String employeeId);

  Future<EmployeeAdvanceModel> payEmployeeAdvance(
    String employeeId,
    EmployeeAdvanceRequestModel request,
    IdempotencyKey key,
  );

  Future<EmployeeAdvanceModel> cancelEmployeeAdvance(
    String employeeId,
    String advanceId,
    String reason,
  );

  Future<Paged<AdvanceEmployeeModel>> searchEmployees({
    String? search,
    int page = 1,
  });

  Future<AdvanceEmployeeModel> getEmployee(String employeeId);

  Future<List<CashAccountOptionModel>> listCashAccounts();
}

final class AdvancesRemoteDataSourceImpl implements AdvancesRemoteDataSource {
  const AdvancesRemoteDataSourceImpl(this._client);

  final ApiClient _client;

  static String _project(String id) => 'projects/${Uri.encodeComponent(id)}';

  static String _employee(String id) => 'employees/${Uri.encodeComponent(id)}';

  @override
  Future<List<ClientAdvanceModel>> listClientAdvances(String projectId) async {
    final body = await _client.get<Object?>('${_project(projectId)}/advances');
    return unwrapList(body, ClientAdvanceModel.fromJson);
  }

  @override
  Future<ClientAdvanceModel> recordClientAdvance(
    String projectId,
    ClientAdvanceRequestModel request,
    IdempotencyKey key,
  ) async {
    final body = await _client.post<Object?>(
      '${_project(projectId)}/advances',
      data: request.toJson(),
      options: ApiRequestOptions(idempotencyKey: key),
    );
    return unwrapObject(body, ClientAdvanceModel.fromJson);
  }

  @override
  Future<Paged<AdvanceProjectModel>> searchProjects({
    String? search,
    int page = 1,
  }) async {
    final body = await _client.get<Object?>(
      'projects',
      queryParameters: buildQueryParameters(
        page: PageRequest(page: page, search: search),
      ),
    );
    return unwrapPaged(body, AdvanceProjectModel.fromJson);
  }

  @override
  Future<AdvanceProjectSummaryModel> getProjectSummary(String projectId) async {
    final body = await _client.get<Object?>(_project(projectId));
    return unwrapObject(body, AdvanceProjectSummaryModel.fromJson);
  }

  @override
  Future<List<EmployeeAdvanceModel>> listEmployeeAdvances(
    String employeeId,
  ) async {
    final body = await _client.get<Object?>(
      '${_employee(employeeId)}/advances',
    );
    return unwrapList(body, EmployeeAdvanceModel.fromJson);
  }

  @override
  Future<EmployeeAdvanceModel> payEmployeeAdvance(
    String employeeId,
    EmployeeAdvanceRequestModel request,
    IdempotencyKey key,
  ) async {
    final body = await _client.post<Object?>(
      '${_employee(employeeId)}/advances',
      data: request.toJson(),
      options: ApiRequestOptions(idempotencyKey: key),
    );
    return unwrapObject(body, EmployeeAdvanceModel.fromJson);
  }

  @override
  Future<EmployeeAdvanceModel> cancelEmployeeAdvance(
    String employeeId,
    String advanceId,
    String reason,
  ) async {
    final body = await _client.post<Object?>(
      '${_employee(employeeId)}/advances/'
      '${Uri.encodeComponent(advanceId)}/cancel',
      data: {'reason': reason.trim()},
    );
    return unwrapObject(body, EmployeeAdvanceModel.fromJson);
  }

  @override
  Future<Paged<AdvanceEmployeeModel>> searchEmployees({
    String? search,
    int page = 1,
  }) async {
    final body = await _client.get<Object?>(
      'employees',
      queryParameters: buildQueryParameters(
        // Inactive employees are listed too: .NET lists and cancels their
        // advances (only paying a new one is refused), and payroll skips
        // them, so an open advance can only be cleared by cancelling it.
        page: PageRequest(page: page, search: search),
      ),
    );
    return unwrapPaged(body, AdvanceEmployeeModel.fromJson);
  }

  @override
  Future<AdvanceEmployeeModel> getEmployee(String employeeId) async {
    final body = await _client.get<Object?>(_employee(employeeId));
    return unwrapObject(body, AdvanceEmployeeModel.fromJson);
  }

  @override
  Future<List<CashAccountOptionModel>> listCashAccounts() async {
    final body = await _client.get<Object?>('cash-accounts');
    return unwrapList(body, CashAccountOptionModel.fromJson);
  }
}
