import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_list_query.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_period.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record_set.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_async.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'attendance_day_records_controller.g.dart';

/// Every row already recorded on [date] that the caller can see, so quick
/// entry can show which employees the server will skip or replace.
@Riverpod(retry: noAutoRetry)
class AttendanceDayRecordsController extends _$AttendanceDayRecordsController {
  @override
  Future<AttendanceRecordSet> build(DateTime date) async {
    final day = AttendancePeriod.day(date);
    return futureOf(
      await ref
          .watch(getAttendanceInPeriodProvider)
          .call(AttendanceListQuery(from: day.from, to: day.to)),
    );
  }
}
