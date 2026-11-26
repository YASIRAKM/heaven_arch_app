import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status.dart';

part 'attendance_list_query.freezed.dart';

/// `GET /attendance?from&to&employeeId&projectId&status&page&pageSize`.
/// [from] and [to] are inclusive date-only values.
@freezed
abstract class AttendanceListQuery with _$AttendanceListQuery {
  const factory AttendanceListQuery({
    DateTime? from,
    DateTime? to,
    String? employeeId,
    String? projectId,
    AttendanceStatus? status,
    @Default(1) int page,
    @Default(PageRequest.defaultPageSize) int pageSize,
  }) = _AttendanceListQuery;
}
