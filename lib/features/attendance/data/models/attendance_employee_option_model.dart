import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_employee_option.dart';

part 'attendance_employee_option_model.freezed.dart';
part 'attendance_employee_option_model.g.dart';

/// The fields of `EmployeeDto` the attendance form needs. Other keys in the
/// payload are ignored.
@freezed
abstract class AttendanceEmployeeOptionModel
    with _$AttendanceEmployeeOptionModel {
  const factory AttendanceEmployeeOptionModel({
    required String id,
    required String fullName,
    required String? role,
  }) = _AttendanceEmployeeOptionModel;

  const AttendanceEmployeeOptionModel._();

  factory AttendanceEmployeeOptionModel.fromJson(Map<String, dynamic> json) =>
      _$AttendanceEmployeeOptionModelFromJson(json);

  AttendanceEmployeeOption toEntity() =>
      AttendanceEmployeeOption(id: id, fullName: fullName, role: role);
}
