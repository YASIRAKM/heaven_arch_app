import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_employee_option.dart';
import 'package:heavens_architecture/features/attendance/domain/repositories/attendance_lookup_repository.dart';

/// Employees the attendance form offers. The server refuses inactive ones.
final class GetAttendanceEmployees
    implements UseCase<List<AttendanceEmployeeOption>, NoParams> {
  const GetAttendanceEmployees(this._repository);

  final AttendanceLookupRepository _repository;

  @override
  FutureEither<List<AttendanceEmployeeOption>> call(NoParams params) =>
      _repository.getActiveEmployees();
}
