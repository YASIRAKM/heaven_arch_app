import 'package:freezed_annotation/freezed_annotation.dart';

part 'attendance_employee_option.freezed.dart';

/// An active employee the attendance form can pick (from `GET /employees`).
/// Defined here, not taken from the people feature, so attendance owns the
/// small shape it needs.
@freezed
abstract class AttendanceEmployeeOption with _$AttendanceEmployeeOption {
  const factory AttendanceEmployeeOption({
    required String id,
    required String fullName,
    String? role,
  }) = _AttendanceEmployeeOption;
}
