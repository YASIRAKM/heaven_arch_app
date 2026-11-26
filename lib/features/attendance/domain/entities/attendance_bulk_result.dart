import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';

part 'attendance_bulk_result.freezed.dart';

/// `BulkAttendanceResult`, counted by the server.
@freezed
abstract class AttendanceBulkResult with _$AttendanceBulkResult {
  const factory AttendanceBulkResult({
    required int created,
    required int updated,
    required int skipped,
    required List<AttendanceRecord> records,
  }) = _AttendanceBulkResult;
}
