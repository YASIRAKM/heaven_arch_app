import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/attendance/data/models/attendance_wire.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_project_option.dart';

part 'attendance_project_option_model.freezed.dart';
part 'attendance_project_option_model.g.dart';

/// The fields of `ProjectDto` the attendance form needs.
@freezed
abstract class AttendanceProjectOptionModel
    with _$AttendanceProjectOptionModel {
  const factory AttendanceProjectOptionModel({
    required String id,
    required String name,
    required String status,
    required String? clientName,
  }) = _AttendanceProjectOptionModel;

  const AttendanceProjectOptionModel._();

  factory AttendanceProjectOptionModel.fromJson(Map<String, dynamic> json) =>
      _$AttendanceProjectOptionModelFromJson(json);

  AttendanceProjectOption toEntity() => AttendanceProjectOption(
    id: id,
    name: name,
    status: AttendanceWire.projectStatusFromWire(status),
    clientName: clientName,
  );
}
