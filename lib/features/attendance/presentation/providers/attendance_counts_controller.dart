import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status_counts.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_route_query.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_async.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_period_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'attendance_counts_controller.g.dart';

/// Rows per status for the register's period and scope. Keyed by
/// [AttendanceRouteQuery.scope], so changing the status chip or page does
/// not refetch the totals.
@Riverpod(retry: noAutoRetry)
class AttendanceCountsController extends _$AttendanceCountsController {
  @override
  Future<AttendanceStatusCounts> build(AttendanceRouteQuery scope) async {
    final period = await ref.watch(
      attendancePeriodControllerProvider(scope.view, scope.date).future,
    );
    final result = await ref
        .watch(countAttendanceByStatusProvider)
        .call(scope.toListQuery(period));
    return futureOf(result);
  }
}
