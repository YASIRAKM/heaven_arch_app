import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/attendance/data/datasources/attendance_remote_data_source.dart';
import 'package:heavens_architecture/features/attendance/data/models/attendance_request_model.dart';
import 'package:heavens_architecture/features/attendance/data/models/attendance_update_request_model.dart';
import 'package:heavens_architecture/features/attendance/data/models/bulk_attendance_request_model.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_bulk_request.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_bulk_result.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_change.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_entry.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_list_query.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/features/attendance/domain/repositories/attendance_repository.dart';

final class AttendanceRepositoryImpl implements AttendanceRepository {
  const AttendanceRepositoryImpl({required AttendanceRemoteDataSource remote})
    : _remote = remote;

  final AttendanceRemoteDataSource _remote;

  @override
  FutureEither<Paged<AttendanceRecord>> getAttendance(
    AttendanceListQuery query,
  ) => guard(() async {
    final page = await _remote.getAttendance(query);
    return page.map((model) => model.toEntity());
  });

  @override
  FutureEither<AttendanceRecord> getAttendanceRecord(String attendanceId) =>
      guard(
        () async =>
            (await _remote.getAttendanceRecord(attendanceId)).toEntity(),
      );

  @override
  FutureEither<AttendanceRecord> recordAttendance(AttendanceEntry entry) =>
      guard(
        () async => (await _remote.createAttendance(
          AttendanceRequestModel.fromEntry(entry),
        )).toEntity(),
      );

  @override
  FutureEither<AttendanceRecord> updateAttendance(AttendanceChange change) =>
      guard(
        () async => (await _remote.updateAttendance(
          change.attendanceId,
          AttendanceUpdateRequestModel.fromChange(change),
        )).toEntity(),
      );

  @override
  FutureEither<AttendanceBulkResult> recordAttendanceBulk(
    AttendanceBulkRequest request,
  ) => guard(
    () async => (await _remote.bulkAttendance(
      BulkAttendanceRequestModel.fromRequest(request),
    )).toEntity(),
  );
}
