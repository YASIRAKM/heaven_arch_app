import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/api_envelope.dart';
import 'package:heavens_architecture/core/network/query_parameters.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/attendance/data/models/attendance_employee_option_model.dart';
import 'package:heavens_architecture/features/attendance/data/models/attendance_project_option_model.dart';
import 'package:heavens_architecture/features/attendance/data/models/business_week_model.dart';

/// Reads the reference data attendance needs from `/employees`,
/// `/projects` and `/business`.
abstract interface class AttendanceLookupRemoteDataSource {
  Future<List<AttendanceEmployeeOptionModel>> getActiveEmployees();

  Future<List<AttendanceProjectOptionModel>> getProjects();

  Future<BusinessWeekModel> getBusinessWeek();
}

final class AttendanceLookupRemoteDataSourceImpl
    implements AttendanceLookupRemoteDataSource {
  const AttendanceLookupRemoteDataSourceImpl(this._api);

  final ApiClient _api;

  // One page at the API's maximum size. A business with more active crew or
  // projects than this needs a searchable picker (recorded follow-up).
  static const _firstPage = PageRequest(pageSize: PageRequest.maxPageSize);

  @override
  Future<List<AttendanceEmployeeOptionModel>> getActiveEmployees() async {
    final body = await _api.get<Object>(
      'employees',
      queryParameters: buildQueryParameters(
        page: _firstPage,
        filters: const {'isActive': true},
      ),
    );
    return unwrapPaged(body, AttendanceEmployeeOptionModel.fromJson).items;
  }

  @override
  Future<List<AttendanceProjectOptionModel>> getProjects() async {
    final body = await _api.get<Object>(
      'projects',
      queryParameters: buildQueryParameters(page: _firstPage),
    );
    return unwrapPaged(body, AttendanceProjectOptionModel.fromJson).items;
  }

  @override
  Future<BusinessWeekModel> getBusinessWeek() async {
    final body = await _api.get<Object>('business');
    return unwrapObject(body, BusinessWeekModel.fromJson);
  }
}
