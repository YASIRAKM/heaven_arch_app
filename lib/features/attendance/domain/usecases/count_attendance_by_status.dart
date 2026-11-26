import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_list_query.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status_counts.dart';
import 'package:heavens_architecture/features/attendance/domain/repositories/attendance_repository.dart';

/// Attendance rows per status, for the register's metrics.
final class CountAttendanceByStatus
    implements UseCase<AttendanceStatusCounts, AttendanceListQuery> {
  const CountAttendanceByStatus(this._repository);

  final AttendanceRepository _repository;

  /// Counts rows per status for the query's period and scope (its own status
  /// and page are ignored) from the server's paging totals, one small call
  /// per status, so the figures cover every page.
  @override
  FutureEither<AttendanceStatusCounts> call(AttendanceListQuery params) async {
    final results = await Future.wait([
      for (final status in AttendanceStatus.recordable)
        _repository.getAttendance(
          params.copyWith(status: status, page: 1, pageSize: 1),
        ),
    ]);
    final totals = <int>[];
    for (final result in results) {
      switch (result) {
        case Left(:final value):
          return Left(value);
        case Right(:final value):
          totals.add(value.totalCount);
      }
    }
    return Right(
      AttendanceStatusCounts(
        fullDay: totals[0],
        halfDay: totals[1],
        absent: totals[2],
        leave: totals[3],
      ),
    );
  }
}
