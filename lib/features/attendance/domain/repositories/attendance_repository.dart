import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_bulk_request.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_bulk_result.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_change.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_entry.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_list_query.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';

/// The `/attendance` API (Owner, Administrator, SiteSupervisor). Site
/// Supervisors only see and write rows on their assigned projects.
abstract interface class AttendanceRepository {
  FutureEither<Paged<AttendanceRecord>> getAttendance(
    AttendanceListQuery query,
  );

  FutureEither<AttendanceRecord> getAttendanceRecord(String attendanceId);

  FutureEither<AttendanceRecord> recordAttendance(AttendanceEntry entry);

  FutureEither<AttendanceRecord> updateAttendance(AttendanceChange change);

  FutureEither<AttendanceBulkResult> recordAttendanceBulk(
    AttendanceBulkRequest request,
  );
}
