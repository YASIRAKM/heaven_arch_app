import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/features/attendance/data/models/attendance_wire.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_change.dart';

part 'attendance_update_request_model.freezed.dart';
part 'attendance_update_request_model.g.dart';

/// `AttendanceUpdateRequest` body for `PUT /attendance/{id}`.
@freezed
abstract class AttendanceUpdateRequestModel
    with _$AttendanceUpdateRequestModel {
  const factory AttendanceUpdateRequestModel({
    required String status,
    required String? projectId,
    @DecimalConverter() required Decimal overtimeHours,
    @DecimalConverter() required Decimal overtimeShifts,
    required String? note,
  }) = _AttendanceUpdateRequestModel;

  const AttendanceUpdateRequestModel._();

  factory AttendanceUpdateRequestModel.fromJson(Map<String, dynamic> json) =>
      _$AttendanceUpdateRequestModelFromJson(json);

  factory AttendanceUpdateRequestModel.fromChange(AttendanceChange change) {
    final note = change.note?.trim();
    return AttendanceUpdateRequestModel(
      status: AttendanceWire.statusToWire(change.status),
      projectId: change.projectId,
      overtimeHours: change.overtimeHours,
      overtimeShifts: change.overtimeShifts,
      note: note == null || note.isEmpty ? null : note,
    );
  }
}
