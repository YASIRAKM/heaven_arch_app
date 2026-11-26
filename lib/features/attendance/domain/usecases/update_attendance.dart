import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_change.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/features/attendance/domain/repositories/attendance_repository.dart';
import 'package:heavens_architecture/features/attendance/domain/validation/attendance_validator.dart';

/// `PUT /attendance/{id}`. Audited by the server; rows in an approved or paid
/// payroll run answer `INVALID_STATE`.
final class UpdateAttendance
    implements UseCase<AttendanceRecord, AttendanceChange> {
  const UpdateAttendance(this._repository);

  final AttendanceRepository _repository;

  @override
  FutureEither<AttendanceRecord> call(AttendanceChange params) async {
    final errors = AttendanceValidator.validateFields(
      status: params.status,
      overtimeHours: params.overtimeHours,
      overtimeShifts: params.overtimeShifts,
      note: params.note,
    );
    if (errors.isNotEmpty) {
      return Left(
        Failure.validation(
          message: AttendanceValidator.message,
          fields: errors,
        ),
      );
    }
    return _repository.updateAttendance(params);
  }
}
