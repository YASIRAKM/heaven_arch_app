import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_matrix.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_route_query.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_async.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_period_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'attendance_matrix_controller.g.dart';

/// The weekly matrix for the week containing [scope]'s date, narrowed by its
/// employee and project (status and page do not apply: the matrix shows
/// every status).
@Riverpod(retry: noAutoRetry)
class AttendanceMatrixController extends _$AttendanceMatrixController {
  @override
  Future<AttendanceMatrix> build(AttendanceRouteQuery scope) async {
    final period = await ref.watch(
      attendancePeriodControllerProvider(
        AttendanceView.matrix,
        scope.date,
      ).future,
    );
    // Status and page never narrow the matrix.
    final query = scope.scope.toListQuery(period);
    final set = await futureOf(
      await ref.watch(getAttendanceInPeriodProvider).call(query),
    );
    return AttendanceMatrix.build(period: period, set: set);
  }
}
