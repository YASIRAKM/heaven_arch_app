import 'package:freezed_annotation/freezed_annotation.dart';

part 'attendance_project_option.freezed.dart';

/// Project lifecycle (API `ProjectStatus`), as far as allocation needs it.
enum ProjectOptionStatus { planned, active, onHold, closed, unknown }

/// A project a day can be allocated to (from `GET /projects`).
@freezed
abstract class AttendanceProjectOption with _$AttendanceProjectOption {
  const factory AttendanceProjectOption({
    required String id,
    required String name,
    required ProjectOptionStatus status,
    String? clientName,
  }) = _AttendanceProjectOption;

  const AttendanceProjectOption._();

  /// The server refuses attendance on a project closed by settlement
  /// (`PROJECT_CLOSED`), so closed projects are not offered.
  bool get acceptsAttendance => status != ProjectOptionStatus.closed;
}
