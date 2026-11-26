import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_period.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_route_query.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_async.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'attendance_period_controller.g.dart';

/// The business's configured first day of the week (`GET /business`).
@Riverpod(retry: noAutoRetry)
class WeekStartController extends _$WeekStartController {
  @override
  Future<int> build() async =>
      futureOf(await ref.watch(getWeekStartDayProvider).call(const NoParams()));
}

/// The inclusive dates a view covers: the day itself (daily register, quick
/// entry), or the week containing it under the business's week convention
/// (weekly register, matrix).
@Riverpod(retry: noAutoRetry)
class AttendancePeriodController extends _$AttendancePeriodController {
  @override
  Future<AttendancePeriod> build(AttendanceView view, DateTime date) async {
    if (!view.coversWeek) return AttendancePeriod.day(date);
    final weekStart = await ref.watch(weekStartControllerProvider.future);
    return AttendancePeriod.weekContaining(date, weekStart);
  }
}
