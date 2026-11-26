import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_employee_option.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_project_option.dart';

/// Reference data the attendance screens need from other API modules
/// (`/employees`, `/projects`, `/business`). Read only.
abstract interface class AttendanceLookupRepository {
  /// Active employees, by name (first 200, the API's page limit).
  FutureEither<List<AttendanceEmployeeOption>> getActiveEmployees();

  /// Projects visible to the caller (first 200). Supervisors see assigned
  /// projects only.
  FutureEither<List<AttendanceProjectOption>> getProjects();

  /// The business's first day of the week, `DateTime.monday` to
  /// `DateTime.sunday`.
  FutureEither<int> getWeekStartDay();
}
