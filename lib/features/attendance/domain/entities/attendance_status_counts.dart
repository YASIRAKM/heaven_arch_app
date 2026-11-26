import 'package:freezed_annotation/freezed_annotation.dart';

part 'attendance_status_counts.freezed.dart';

/// Rows per status for one period and scope, from the server's paging
/// totals. Counts rows, not payable units.
@freezed
abstract class AttendanceStatusCounts with _$AttendanceStatusCounts {
  const factory AttendanceStatusCounts({
    required int fullDay,
    required int halfDay,
    required int absent,
    required int leave,
  }) = _AttendanceStatusCounts;

  const AttendanceStatusCounts._();

  int get total => fullDay + halfDay + absent + leave;
}
