import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_async.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'attendance_detail_controller.g.dart';

/// One attendance row, re-fetched from the id in the path.
@Riverpod(retry: noAutoRetry)
class AttendanceDetailController extends _$AttendanceDetailController {
  @override
  Future<AttendanceRecord> build(String attendanceId) async =>
      futureOf(await ref.watch(getAttendanceRecordProvider).call(attendanceId));
}
