import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/attendance/data/datasources/attendance_lookup_remote_data_source.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_employee_option.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_project_option.dart';
import 'package:heavens_architecture/features/attendance/domain/repositories/attendance_lookup_repository.dart';

final class AttendanceLookupRepositoryImpl
    implements AttendanceLookupRepository {
  const AttendanceLookupRepositoryImpl({
    required AttendanceLookupRemoteDataSource remote,
  }) : _remote = remote;

  final AttendanceLookupRemoteDataSource _remote;

  @override
  FutureEither<List<AttendanceEmployeeOption>> getActiveEmployees() =>
      guard(() async {
        final models = await _remote.getActiveEmployees();
        return [for (final model in models) model.toEntity()];
      });

  @override
  FutureEither<List<AttendanceProjectOption>> getProjects() => guard(() async {
    final models = await _remote.getProjects();
    return [for (final model in models) model.toEntity()];
  });

  @override
  FutureEither<int> getWeekStartDay() =>
      guard(() async => (await _remote.getBusinessWeek()).weekStartDay);
}
