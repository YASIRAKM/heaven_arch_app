import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/features/attendance/domain/repositories/attendance_repository.dart';

/// One attendance row by id.
final class GetAttendanceRecord implements UseCase<AttendanceRecord, String> {
  const GetAttendanceRecord(this._repository);

  final AttendanceRepository _repository;

  @override
  FutureEither<AttendanceRecord> call(String params) =>
      _repository.getAttendanceRecord(params);
}
