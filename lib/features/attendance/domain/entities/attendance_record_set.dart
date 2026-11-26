import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';

part 'attendance_record_set.freezed.dart';

/// Every attendance row of a period, read page by page from
/// `GET /attendance`. [totalCount] is the server's count for the query; when
/// the read stopped at the page cap, [records] holds fewer rows.
@freezed
abstract class AttendanceRecordSet with _$AttendanceRecordSet {
  const factory AttendanceRecordSet({
    required List<AttendanceRecord> records,
    required int totalCount,
  }) = _AttendanceRecordSet;

  const AttendanceRecordSet._();

  /// False when the server has more rows than were read.
  bool get isComplete => records.length >= totalCount;

  /// The row for [employeeId], if the set has one. A set read for one day
  /// holds at most one row per employee (one per employee per date).
  AttendanceRecord? forEmployee(String employeeId) =>
      records.where((r) => r.employeeId == employeeId).firstOrNull;
}
