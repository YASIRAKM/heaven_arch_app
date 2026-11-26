import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_project_option.dart';
import 'package:heavens_architecture/features/attendance/domain/repositories/attendance_lookup_repository.dart';

/// Projects a day of attendance can be allocated to.
final class GetAttendanceProjects
    implements UseCase<List<AttendanceProjectOption>, NoParams> {
  const GetAttendanceProjects(this._repository);

  final AttendanceLookupRepository _repository;

  /// Only projects that still accept attendance (not closed).
  @override
  FutureEither<List<AttendanceProjectOption>> call(NoParams params) async {
    final result = await _repository.getProjects();
    return result.map(
      (projects) => [
        for (final project in projects)
          if (project.acceptsAttendance) project,
      ],
    );
  }
}
