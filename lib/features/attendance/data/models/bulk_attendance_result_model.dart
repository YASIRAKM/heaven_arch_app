import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/attendance/data/models/attendance_record_model.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_bulk_result.dart';

part 'bulk_attendance_result_model.freezed.dart';
part 'bulk_attendance_result_model.g.dart';

/// `BulkAttendanceResult`.
@freezed
abstract class BulkAttendanceResultModel with _$BulkAttendanceResultModel {
  const factory BulkAttendanceResultModel({
    required int created,
    required int updated,
    required int skipped,
    required List<AttendanceRecordModel> records,
  }) = _BulkAttendanceResultModel;

  const BulkAttendanceResultModel._();

  factory BulkAttendanceResultModel.fromJson(Map<String, dynamic> json) =>
      _$BulkAttendanceResultModelFromJson(json);

  AttendanceBulkResult toEntity() => AttendanceBulkResult(
    created: created,
    updated: updated,
    skipped: skipped,
    records: [for (final record in records) record.toEntity()],
  );
}
