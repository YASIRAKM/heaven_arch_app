import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/attendance/domain/repositories/attendance_lookup_repository.dart';

/// The business's configured first day of the week.
final class GetWeekStartDay implements UseCase<int, NoParams> {
  const GetWeekStartDay(this._repository);

  final AttendanceLookupRepository _repository;

  @override
  FutureEither<int> call(NoParams params) => _repository.getWeekStartDay();
}
