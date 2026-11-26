import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/date_only_converter.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:heavens_architecture/features/attendance/data/models/attendance_wire.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';

part 'attendance_record_model.freezed.dart';
part 'attendance_record_model.g.dart';

/// `AttendanceDto` (`AttendanceContracts.cs`).
@freezed
abstract class AttendanceRecordModel with _$AttendanceRecordModel {
  const factory AttendanceRecordModel({
    required String id,
    required String employeeId,
    required String employeeName,
    @DateOnlyConverter() required DateTime workDate,
    required String status,
    @DecimalConverter() required Decimal units,
    required String? projectId,
    required String? projectName,
    @DecimalConverter() required Decimal overtimeHours,
    @DecimalConverter() required Decimal overtimeShifts,
    required String? note,
    required String? createdByUserId,
    @UtcDateTimeConverter() required DateTime createdAtUtc,
    @UtcDateTimeConverter() required DateTime updatedAtUtc,
  }) = _AttendanceRecordModel;

  const AttendanceRecordModel._();

  factory AttendanceRecordModel.fromJson(Map<String, dynamic> json) =>
      _$AttendanceRecordModelFromJson(json);

  AttendanceRecord toEntity() => AttendanceRecord(
    id: id,
    employeeId: employeeId,
    employeeName: employeeName,
    workDate: workDate,
    status: AttendanceWire.statusFromWire(status),
    units: units,
    projectId: projectId,
    projectName: projectName,
    overtimeHours: overtimeHours,
    overtimeShifts: overtimeShifts,
    note: note,
    createdByUserId: createdByUserId,
    createdAtUtc: createdAtUtc,
    updatedAtUtc: updatedAtUtc,
  );
}
