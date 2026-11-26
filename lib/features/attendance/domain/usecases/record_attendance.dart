import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_entry.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/features/attendance/domain/repositories/attendance_repository.dart';
import 'package:heavens_architecture/features/attendance/domain/validation/attendance_validator.dart';

/// `POST /attendance`. A second row for the same employee and date is refused
/// by the server with `DUPLICATE_RECORD`.
final class RecordAttendance
    implements UseCase<AttendanceRecord, AttendanceEntry> {
  const RecordAttendance(this._repository);

  final AttendanceRepository _repository;

  @override
  FutureEither<AttendanceRecord> call(AttendanceEntry params) async {
    final errors = AttendanceValidator.validateFields(
      status: params.status,
      overtimeHours: params.overtimeHours,
      overtimeShifts: params.overtimeShifts,
      employeeId: params.employeeId,
      checkEmployee: true,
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
    return _repository.recordAttendance(params);
  }
}
