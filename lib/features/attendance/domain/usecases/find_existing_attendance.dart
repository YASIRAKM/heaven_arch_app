import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_entry.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_list_query.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/features/attendance/domain/repositories/attendance_repository.dart';

/// Finds an existing attendance row for one employee and date.
final class FindExistingAttendance
    implements UseCase<AttendanceRecord?, AttendanceEntry> {
  const FindExistingAttendance(this._repository);

  final AttendanceRepository _repository;

  /// The row already recorded for the entry's employee and date, or null.
  /// Used after `DUPLICATE_RECORD` to direct the user to that row (UX 4.4).
  @override
  FutureEither<AttendanceRecord?> call(AttendanceEntry params) async {
    final result = await _repository.getAttendance(
      AttendanceListQuery(
        employeeId: params.employeeId,
        from: params.workDate,
        to: params.workDate,
        pageSize: 1,
      ),
    );
    return result.map((page) => page.items.firstOrNull);
  }
}
