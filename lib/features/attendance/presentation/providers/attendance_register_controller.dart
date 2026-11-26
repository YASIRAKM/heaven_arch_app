import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_route_query.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_async.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_period_controller.dart';
import 'package:heavens_architecture/features/attendance/presentation/providers/attendance_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'attendance_register_controller.g.dart';

/// One page of the register for [query], which comes from the URL.
@Riverpod(retry: noAutoRetry)
class AttendanceRegisterController extends _$AttendanceRegisterController {
  @override
  Future<Paged<AttendanceRecord>> build(AttendanceRouteQuery query) async {
    final period = await ref.watch(
      attendancePeriodControllerProvider(query.view, query.date).future,
    );
    final result = await ref
        .watch(getAttendanceProvider)
        .call(query.toListQuery(period));
    return futureOf(result);
  }
}
