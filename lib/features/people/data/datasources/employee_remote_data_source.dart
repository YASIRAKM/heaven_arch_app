import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/api_envelope.dart';
import 'package:heavens_architecture/core/network/query_parameters.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/people/data/models/employee_model.dart';
import 'package:heavens_architecture/features/people/data/models/employee_request_model.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee_list_query.dart';

/// Calls `/employees`. Throws `ServerException` / `NetworkException`.
abstract interface class EmployeeRemoteDataSource {
  Future<Paged<EmployeeModel>> getEmployees(EmployeeListQuery query);

  Future<EmployeeModel> getEmployee(String employeeId);

  Future<EmployeeModel> createEmployee(EmployeeRequestModel request);

  Future<EmployeeModel> updateEmployee(
    String employeeId,
    EmployeeRequestModel request,
  );

  Future<void> archiveEmployee(String employeeId);
}

final class EmployeeRemoteDataSourceImpl implements EmployeeRemoteDataSource {
  const EmployeeRemoteDataSourceImpl(this._api);

  final ApiClient _api;

  static const _path = 'employees';

  static String _one(String employeeId) =>
      '$_path/${Uri.encodeComponent(employeeId)}';

  @override
  Future<Paged<EmployeeModel>> getEmployees(EmployeeListQuery query) async {
    final body = await _api.get<Object>(
      _path,
      queryParameters: buildQueryParameters(
        page: PageRequest(
          page: query.page,
          pageSize: query.pageSize,
          search: query.search,
        ),
        filters: {'isActive': query.isActive},
      ),
    );
    return unwrapPaged(body, EmployeeModel.fromJson);
  }

  @override
  Future<EmployeeModel> getEmployee(String employeeId) async {
    final body = await _api.get<Object>(_one(employeeId));
    return unwrapObject(body, EmployeeModel.fromJson);
  }

  @override
  Future<EmployeeModel> createEmployee(EmployeeRequestModel request) async {
    final body = await _api.post<Object>(_path, data: request.toJson());
    return unwrapObject(body, EmployeeModel.fromJson);
  }

  @override
  Future<EmployeeModel> updateEmployee(
    String employeeId,
    EmployeeRequestModel request,
  ) async {
    final body = await _api.put<Object>(
      _one(employeeId),
      data: request.toJson(),
    );
    return unwrapObject(body, EmployeeModel.fromJson);
  }

  @override
  Future<void> archiveEmployee(String employeeId) async {
    await _api.delete<Object>(_one(employeeId));
  }
}
