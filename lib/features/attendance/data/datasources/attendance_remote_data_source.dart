import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/api_envelope.dart';
import 'package:heavens_architecture/core/network/query_parameters.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/attendance/data/models/attendance_record_model.dart';
import 'package:heavens_architecture/features/attendance/data/models/attendance_request_model.dart';
import 'package:heavens_architecture/features/attendance/data/models/attendance_update_request_model.dart';
import 'package:heavens_architecture/features/attendance/data/models/attendance_wire.dart';
import 'package:heavens_architecture/features/attendance/data/models/bulk_attendance_request_model.dart';
import 'package:heavens_architecture/features/attendance/data/models/bulk_attendance_result_model.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_list_query.dart';

/// Calls `/attendance`. Throws `ServerException` / `NetworkException`.
abstract interface class AttendanceRemoteDataSource {
  Future<Paged<AttendanceRecordModel>> getAttendance(AttendanceListQuery query);

  Future<AttendanceRecordModel> getAttendanceRecord(String attendanceId);

  Future<AttendanceRecordModel> createAttendance(AttendanceRequestModel body);

  Future<AttendanceRecordModel> updateAttendance(
    String attendanceId,
    AttendanceUpdateRequestModel body,
  );

  Future<BulkAttendanceResultModel> bulkAttendance(
    BulkAttendanceRequestModel body,
  );
}

final class AttendanceRemoteDataSourceImpl
    implements AttendanceRemoteDataSource {
  const AttendanceRemoteDataSourceImpl(this._api);

  final ApiClient _api;

  static const _path = 'attendance';

  static String _one(String attendanceId) =>
      '$_path/${Uri.encodeComponent(attendanceId)}';

  @override
  Future<Paged<AttendanceRecordModel>> getAttendance(
    AttendanceListQuery query,
  ) async {
    final status = query.status;
    final body = await _api.get<Object>(
      _path,
      queryParameters: buildQueryParameters(
        page: PageRequest(page: query.page, pageSize: query.pageSize),
        filters: {
          'from': query.from,
          'to': query.to,
          'employeeId': query.employeeId,
          'projectId': query.projectId,
          'status': status == null ? null : AttendanceWire.statusToWire(status),
        },
      ),
    );
    return unwrapPaged(body, AttendanceRecordModel.fromJson);
  }

  @override
  Future<AttendanceRecordModel> getAttendanceRecord(String attendanceId) async {
    final body = await _api.get<Object>(_one(attendanceId));
    return unwrapObject(body, AttendanceRecordModel.fromJson);
  }

  @override
  Future<AttendanceRecordModel> createAttendance(
    AttendanceRequestModel body,
  ) async {
    final response = await _api.post<Object>(_path, data: body.toJson());
    return unwrapObject(response, AttendanceRecordModel.fromJson);
  }

  @override
  Future<AttendanceRecordModel> updateAttendance(
    String attendanceId,
    AttendanceUpdateRequestModel body,
  ) async {
    final response = await _api.put<Object>(
      _one(attendanceId),
      data: body.toJson(),
    );
    return unwrapObject(response, AttendanceRecordModel.fromJson);
  }

  @override
  Future<BulkAttendanceResultModel> bulkAttendance(
    BulkAttendanceRequestModel body,
  ) async {
    final response = await _api.post<Object>(
      '$_path/bulk',
      data: body.toJson(),
    );
    return unwrapObject(response, BulkAttendanceResultModel.fromJson);
  }
}
