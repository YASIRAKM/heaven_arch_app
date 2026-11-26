import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/date_only_converter.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/features/attendance/data/models/attendance_wire.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_entry.dart';

part 'attendance_request_model.freezed.dart';
part 'attendance_request_model.g.dart';

/// `AttendanceRequest` body for `POST /attendance` and each bulk row.
@freezed
abstract class AttendanceRequestModel with _$AttendanceRequestModel {
  const factory AttendanceRequestModel({
    required String employeeId,
    @DateOnlyConverter() required DateTime workDate,
    required String status,
    required String? projectId,
    @DecimalConverter() required Decimal overtimeHours,
    @DecimalConverter() required Decimal overtimeShifts,
    required String? note,
  }) = _AttendanceRequestModel;

  const AttendanceRequestModel._();

  factory AttendanceRequestModel.fromJson(Map<String, dynamic> json) =>
      _$AttendanceRequestModelFromJson(json);

  factory AttendanceRequestModel.fromEntry(AttendanceEntry entry) =>
      AttendanceRequestModel(
        employeeId: entry.employeeId,
        workDate: entry.workDate,
        status: AttendanceWire.statusToWire(entry.status),
        projectId: entry.projectId,
        overtimeHours: entry.overtimeHours,
        overtimeShifts: entry.overtimeShifts,
        note: _blankToNull(entry.note),
      );
}

String? _blankToNull(String? value) {
  final trimmed = value?.trim();
  return trimmed == null || trimmed.isEmpty ? null : trimmed;
}
