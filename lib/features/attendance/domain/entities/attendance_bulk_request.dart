import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_entry.dart';

part 'attendance_bulk_request.freezed.dart';

/// `BulkAttendanceRequest`: 1 to 500 rows. Existing employee/date rows are
/// skipped unless [overwriteExisting] is true.
@freezed
abstract class AttendanceBulkRequest with _$AttendanceBulkRequest {
  const factory AttendanceBulkRequest({
    required List<AttendanceEntry> records,
    @Default(false) bool overwriteExisting,
  }) = _AttendanceBulkRequest;
}
