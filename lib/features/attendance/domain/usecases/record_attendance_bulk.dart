import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_bulk_request.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_bulk_result.dart';
import 'package:heavens_architecture/features/attendance/domain/repositories/attendance_repository.dart';
import 'package:heavens_architecture/features/attendance/domain/validation/attendance_validator.dart';

/// `POST /attendance/bulk`.
final class RecordAttendanceBulk
    implements UseCase<AttendanceBulkResult, AttendanceBulkRequest> {
  const RecordAttendanceBulk(this._repository);

  final AttendanceRepository _repository;

  @override
  FutureEither<AttendanceBulkResult> call(AttendanceBulkRequest params) async {
    final errors = AttendanceValidator.validateBulk(params);
    if (errors.isNotEmpty) {
      return Left(
        Failure.validation(
          message: AttendanceValidator.message,
          fields: errors,
        ),
      );
    }
    return _repository.recordAttendanceBulk(params);
  }
}
