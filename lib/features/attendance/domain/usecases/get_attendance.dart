import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_list_query.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/features/attendance/domain/repositories/attendance_repository.dart';

/// One page of attendance rows, newest date first.
final class GetAttendance
    implements UseCase<Paged<AttendanceRecord>, AttendanceListQuery> {
  const GetAttendance(this._repository);

  final AttendanceRepository _repository;

  @override
  FutureEither<Paged<AttendanceRecord>> call(AttendanceListQuery params) =>
      _repository.getAttendance(params);
}
