import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_list_query.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record_set.dart';
import 'package:heavens_architecture/features/attendance/domain/repositories/attendance_repository.dart';

/// Every row of a period (the query's `from`/`to`, employee, project and
/// status), for views that need the whole period at once: the weekly matrix
/// and the rows already recorded on a quick-entry day.
///
/// The API has no matrix or summary endpoint, so this reads
/// `GET /attendance` in pages of the API's maximum size (200), stopping at
/// [maxPages]. A crew of 200 over a week is 1400 rows, inside the cap; a
/// larger read returns a set whose `isComplete` is false.
final class GetAttendanceInPeriod
    implements UseCase<AttendanceRecordSet, AttendanceListQuery> {
  const GetAttendanceInPeriod(this._repository);

  final AttendanceRepository _repository;

  static const maxPages = 10;

  @override
  FutureEither<AttendanceRecordSet> call(AttendanceListQuery params) async {
    final records = <AttendanceRecord>[];
    final seen = <String>{};
    for (var page = 1; ; page++) {
      final result = await _repository.getAttendance(
        params.copyWith(page: page, pageSize: PageRequest.maxPageSize),
      );
      switch (result) {
        case Left(:final value):
          return Left(value);
        case Right(:final value):
          // A row written between two page reads can shift the order; never
          // count one twice.
          records.addAll(value.items.where((r) => seen.add(r.id)));
          if (!value.hasNextPage || value.items.isEmpty || page >= maxPages) {
            return Right(
              AttendanceRecordSet(
                records: List.unmodifiable(records),
                totalCount: value.totalCount,
              ),
            );
          }
      }
    }
  }
}
